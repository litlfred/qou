import { remark } from "../../schema/builders";

export default remark({
  label: "rem:analytic-obstructions",
  title:
    "Analytic obstructions: what breaks under surreal replacement",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "analytic",
    "hilbert-space",
    "measure-theory",
    "hyperbolic-volume",
    "obstruction",
  ],
  interprets: "def:quantum-observable-universe",
  uses: [
    "def:ecalle-borel-resummation",
    "def:birthday-grading",
    "def:classical-limit-functor",
    "speculative-open-problems:rem:kashaev-volume-density",
  ],
  cites: [
    "alling1987",
    "conway1976",
    "costin-ehrlich-friedman2015",
    "berarducci-mantova2018",
  ],
});
