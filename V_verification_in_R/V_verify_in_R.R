## V. Independent verification in R of every statistic first computed in Python (20 November 2026).
## Run from the repository working root: Rscript V/V_verify_in_R.R <root> <dir with diab_ec_counts.mtx etc.>
suppressPackageStartupMessages({library(metafor); library(coin); library(Matrix); library(glmnet); library(pROC)})
a <- commandArgs(trailingOnly = TRUE); R <- a[1]; C8 <- a[2]; out <- file.path(R, "V"); set.seed(20261120)
res <- list(); add <- function(item, python, r, tol) res[[length(res) + 1]] <<- data.frame(item = item, python = python, R = r, abs_diff = abs(python - r), tolerance = tol, agrees = abs(python - r) <= tol)
## ---- E1 census trend
x <- read.csv(file.path(R, "A/A_census_final_extraction.csv")); x <- x[x$include == "yes" & x$fulltext_used == "yes", ]
x$auto <- as.integer(x$readout_primary %in% c("S", "P")); m <- glm(auto ~ year, binomial, x); ci <- suppressMessages(confint.default(m))
py <- read.csv(file.path(R, "E/E1_census_trend_tests.csv"))
add("E1 odds ratio per year", py$value[2], exp(coef(m)[2]), 0.001); add("E1 OR lower", py$lo[2], exp(ci[2, 1]), 0.001); add("E1 OR upper", py$hi[2], exp(ci[2, 2]), 0.001)
## permutation of the linear-by-linear statistic, two-sided as twice the smaller tail (as in the Python run)
st <- sum(x$year * x$auto); pm <- replicate(200000, sum(x$year * sample(x$auto))); add("E1 Cochran-Armitage permutation p (twice the smaller tail)", py$p[1], min(1, 2 * min(mean(pm <= st), mean(pm >= st))), 0.01)
tb <- table(x$year, x$auto); add("E1 Cochran-Armitage asymptotic p (prop.trend.test) against permutation p", py$p[1], prop.trend.test(tb[, 2], rowSums(tb), score = as.numeric(rownames(tb)))$p.value, 0.15)
## note: coin::independence_test with approximate() defines the two-sided p value differently for this integer-valued statistic; the asymptotic value is compared with a wide tolerance for that reason
## ---- E2 pooling
load2 <- function(f) rbind(read.csv(file.path(R, "B/out", f)), NULL)
P <- rbind(read.csv(file.path(R, "B/out/B_trend_models.csv")), read.csv(file.path(R, "B/out/B_masld_lipidfree_sensitivity.csv")))
L <- rbind(read.csv(file.path(R, "B/out_L/B_trend_models.csv")), read.csv(file.path(R, "B/out_L/B_masld_lipidfree_sensitivity.csv")))
keys <- c("AIP per stage step, staging without lipid criteria", "AIP per additional CKLM axis, lipid-free cardiometabolic axis", "AIP, MASLD vs not, adjusted lipid-free stage>=2", "AIP, steatosis (CAP >= 302) vs none, adjusted lipid-free stage>=2", "AIP, CKD vs not, adjusted lipid-free stage>=2")
pe <- read.csv(file.path(R, "E/E2_nhanes_pooled_two_cycles.csv"))
for (i in seq_along(keys)) { p <- P[P$model == keys[i], ]; l <- L[L$model == keys[i], ]
  f <- rma(yi = c(p$beta, l$beta), sei = c((p$hi - p$lo) / 3.919928, (l$hi - l$lo) / 3.919928), method = "FE")
  add(paste("E2 pooled", pe$contrast[i]), pe$pooled_beta[i], as.numeric(f$b), 0.001); add(paste("E2 pooled lower", pe$contrast[i]), pe$pooled_lo[i], f$ci.lb, 0.001)
  add(paste("E2 pooled upper", pe$contrast[i]), pe$pooled_hi[i], f$ci.ub, 0.001); add(paste("E2 Q p", pe$contrast[i]), pe$Q_p[i], f$QEp, 0.001) }
## ---- E3 GPIHBP1 sample level
g <- read.csv(file.path(R, "E/E3_gpihbp1_by_sample.csv")); g <- g[g$n_endothelial_cells >= 100, ]
## three cultured samples are tied at 0, so stats::wilcox.test falls back to a normal approximation (0.018); the exact conditional test is taken from coin
g$setting <- factor(g$setting); add("E3 exact Wilcoxon p", read.csv(file.path(R, "E/E3_gpihbp1_sample_level_test.csv"))$exact_two_sided_p, as.numeric(pvalue(wilcox_test(pct ~ setting, data = g, distribution = "exact"))), 0.0005)
## Wilson limits recomputed
pt <- prop.test(g$k_detected_reconstructed_from_pct[1], g$n_endothelial_cells[1], correct = FALSE)$conf.int * 100
add("E3 Wilson lower, first sample", g$wilson_lo[1], pt[1], 0.01); add("E3 Wilson upper, first sample", g$wilson_hi[1], pt[2], 0.01)
## ---- C8 classifier, R reimplementation (glmnet ridge logistic; lambda = 1/(C * n_train), C = 0.01)
X <- t(readMM(file.path(C8, "diab_ec_counts.mtx"))); genes <- readLines(file.path(C8, "diab_ec_genes.txt"))[seq_len(ncol(X))]
md <- read.csv(file.path(C8, "diab_ec_meta.csv"), row.names = 1); X <- as(X, "CsparseMatrix")
X <- Diagonal(x = 1e4 / rowSums(X)) %*% X; X@x <- log1p(X@x); keep <- !grepl("^(MT-|RPL|RPS|MALAT1$)", genes)
smp <- md$sample; uniq <- sort(unique(smp)); truth <- setNames(sapply(uniq, function(s) md$condition[smp == s][1] == "Diabetic"), uniq)
fit_pred <- function(tr, te, y) { Xt <- X[tr, ]; mu <- colMeans(Xt); v <- colMeans(Xt^2) - mu^2
  disp <- ifelse(mu > 0.01, v / pmax(mu, 1e-9), 0) * keep; idx <- order(-disp)[1:2000]; sd <- sqrt(pmax(v[idx], 1e-8))
  A <- sweep(sweep(as.matrix(Xt[, idx]), 2, mu[idx]), 2, sd, "/"); B <- sweep(sweep(as.matrix(X[te, idx]), 2, mu[idx]), 2, sd, "/")
  yt <- y[tr]; wt <- ifelse(yt == 1, length(yt) / (2 * sum(yt == 1)), length(yt) / (2 * sum(yt == 0)))
  lam <- 1 / (0.01 * length(yt)); f <- glmnet(A, yt, family = "binomial", alpha = 0, weights = wt, standardize = FALSE, lambda = lam * c(100, 30, 10, 3, 1), thresh = 1e-9, maxit = 1e6)
  as.numeric(predict(f, B, s = lam, type = "response")) }
loso <- function(lab) { y <- as.integer(lab[smp]); pr <- numeric(length(y)); for (s in uniq) { te <- which(smp == s); pr[te] <- fit_pred(setdiff(seq_along(y), te), te, y) }
  list(auc = as.numeric(auc(roc(y, pr, quiet = TRUE, direction = "<"))), pr = pr) }
t0 <- loso(truth); nul <- t(combn(uniq, 2)); na <- apply(nul, 1, function(cc) loso(setNames(!(uniq %in% cc), uniq))$auc)
nd <- data.frame(samples_labeled_control = apply(nul, 1, paste, collapse = ","), pooled_heldout_auc_R = na)
pyn <- read.csv(file.path(R, "C4/C8_permutation_null.csv")); nd <- merge(nd, pyn[, 1:2], by = "samples_labeled_control"); write.csv(nd, file.path(out, "V_C8_permutation_null_R_vs_python.csv"), row.names = FALSE)
pys <- read.csv(file.path(R, "C4/C8_summary.csv")); add("C8 AUC, whole samples held out", pys$pooled_heldout_auc, t0$auc, 0.02)
add("C8 rank of true labeling among 10", pys$rank_among_10_labelings, sum(na >= t0$auc - 1e-12), 0); add("C8 exact permutation p", pys$exact_permutation_p, sum(na >= t0$auc - 1e-12) / 10, 0)
ps <- sapply(uniq, function(s) mean(t0$pr[smp == s])); pyp <- read.csv(file.path(R, "C4/C8_heldout_by_sample.csv"))
for (s in uniq) add(paste("C8 mean predicted probability,", s), pyp$mean_predicted_probability_diabetic[pyp$sample == s], ps[[s]], 0.05)
## cell-level 5-fold cross-validation (folds differ from the Python run; agreement is expected to two decimals)
y <- as.integer(truth[smp]); fold <- integer(length(y)); for (cl in 0:1) fold[y == cl] <- sample(rep(1:5, length.out = sum(y == cl)))
pr <- numeric(length(y)); for (k in 1:5) { te <- which(fold == k); pr[te] <- fit_pred(which(fold != k), te, y) }
add("C8b AUC, cells held out (5-fold)", read.csv(file.path(R, "C4/C8b_cell_level_cv.csv"))$cell_level_5fold_auc, as.numeric(auc(roc(y, pr, quiet = TRUE, direction = "<"))), 0.01)
res <- do.call(rbind, res); write.csv(res, file.path(out, "V_R_verification.csv"), row.names = FALSE)
writeLines(capture.output(sessionInfo()), file.path(out, "V_sessionInfo.txt")); print(res, digits = 4, row.names = FALSE); cat("all agree:", all(res$agrees), "\n")
