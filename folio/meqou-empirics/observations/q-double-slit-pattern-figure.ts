import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  label: "fig:q-double-slit-pattern",
  caption:
    "Massive-particle double-slit intensity $I_q$ against $x = d\\sin\\theta/\\lambda$ for illustrative $q = 1, 6/5, 3/2$ and $d/a = 3$, with the spin-core terms omitted; grey is the $q = 1$ Fraunhofer pattern. Each pattern is the classical one stretched by $q$: fringe centres at $x = mq$ (ticks) and envelope zeros at $x = \\pm 3q$ (dashed), where the order $m = \\pm 3$ is missing.",
  uses: ["rem:double-slit-massive-pattern"],
  tags: ["double-slit", "interference"],
});
