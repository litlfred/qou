import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:affine-causal-cone",
  caption:
    "The causal cone of the $f_q$ iteration for illustrative $q = 3/2, 2, 3$: fibres reached after each tick (shaded) and the cone $|x| \\le c_q t$ of slope $c_q = q^{-1}/\\hbar_q = 1/(q - 1)$. The cone widens as $q \\to 1^+$ and narrows as $q \\to \\infty$.",
  uses: ["meqou-foundations:def:information-speed-of-light", "meqou-foundations:ex:q-connection"],
  tags: ["causal-cone", "speed-of-light", "illustrative-q"],
});
