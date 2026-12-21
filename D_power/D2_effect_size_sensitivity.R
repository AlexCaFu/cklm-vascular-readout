## D2 (21 November 2026): the same exact power formula as D_power_batch_sensitivity.R for other standardized differences.
## The difference of 0.8 used in the article is an assumption; this table shows what smaller or larger differences require.
src <- readLines("D_power_batch_sensitivity.R"); i <- grep("expand.grid\\(d = 0.8", src); stopifnot(length(i) == 1)
src[i] <- sub("d = 0.8", "d = c(0.5, 0.8, 1.0)", sub("k = 4:40", "k = 4:80", src[i])); j <- grep("^mink <- aggregate", src); src <- src[1:(j - 1)]
eval(parse(text = src[!grepl("write.csv|sessionInfo", src)]))
mink <- aggregate(k ~ d + s_don + s_bat + b + m, data = ex[ex$power_exact >= 0.80, ], FUN = min)
write.csv(mink, "D2_min_donors_80_by_effect_size.csv", row.names = FALSE); print(mink[mink$b == 2 & mink$m == 5, ], row.names = FALSE)
