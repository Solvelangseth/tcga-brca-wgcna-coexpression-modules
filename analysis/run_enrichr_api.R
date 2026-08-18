suppressPackageStartupMessages({
  library(enrichR)
  library(dplyr)
  library(purrr)
})

setEnrichrSite("Enrichr")

setwd("/Users/solvelangseth/bin315/new_project")

module_files <- list.files(pattern = "^Enrichr_top50_.*_module\\.txt$")

libraries <- c("GO_Biological_Process_2026", "KEGG_2026")

cat("Querying Enrichr for", length(module_files), "modules x", length(libraries), "libraries\n")

results <- map(module_files, function(f) {
  module <- sub("^Enrichr_top50_(.*)_module\\.txt$", "\\1", f)
  genes <- readLines(f)
  genes <- genes[nzchar(genes)]
  cat("  module:", module, "(", length(genes), "genes)\n")
  enr <- enrichr(genes, libraries)
  list(module = module, n_genes = length(genes), enrichment = enr)
})

names(results) <- vapply(results, function(x) x$module, character(1))

saveRDS(results, "enrichr_results.rds")

summary_tbl <- map_dfr(results, function(r) {
  go <- r$enrichment[["GO_Biological_Process_2026"]]
  kegg <- r$enrichment[["KEGG_2026"]]

  go_top <- if (!is.null(go) && nrow(go) > 0) go[order(go$Adjusted.P.value), ][1, ] else NULL
  kegg_top <- if (!is.null(kegg) && nrow(kegg) > 0) kegg[order(kegg$Adjusted.P.value), ][1, ] else NULL

  tibble(
    module = r$module,
    top_GO_term = if (!is.null(go_top)) go_top$Term else NA_character_,
    GO_adj_p = if (!is.null(go_top)) go_top$Adjusted.P.value else NA_real_,
    top_KEGG_term = if (!is.null(kegg_top)) kegg_top$Term else NA_character_,
    KEGG_adj_p = if (!is.null(kegg_top)) kegg_top$Adjusted.P.value else NA_real_
  )
})

print(summary_tbl)
saveRDS(summary_tbl, "enrichr_summary.rds")
cat("\nSaved enrichr_results.rds and enrichr_summary.rds\n")
