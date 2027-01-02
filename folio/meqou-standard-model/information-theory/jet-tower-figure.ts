import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:jet-tower",
  caption:
    "The jet tower $R_N = \\mathbb{Q}[t]/(t^{N+1})$, $N = 0, \\dots, 4$, carrying the $q$-exponential at the illustrative $q = 3/2$: level $N$ holds the jet $\\sum_{n \\le N} t^n/[n]_q!$, with exact coefficients $1, 1, 2/5, 8/95, 64/6175$, drawn against $\\exp_q$. Each level is the truncation of the one above it.",
  uses: ["meqou-geometry-and-mass:thm:graded-observational-completeness-and-inner-outer-ca", "meqou-geometry-and-mass:prop:q-exponential-taylor"],
  tags: ["jet-tower", "q-exponential", "illustrative-q"],
});
