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
  interprets: "meqou-foundations:def:quantum-observable-universe",
  uses: [
    "def:ecalle-borel-resummation",
    "meqou-foundations:def:surreal-birthday-grading",
    "meqou-foundations:def:classical-limit-functor",
    "meqou-standard-model:rem:kashaev-volume-density",
  ],
  cites: [
    "alling1987",
    "conway1976",
    "costin-ehrlich-friedman2015",
    "berarducci-mantova2018",
  ],
});
