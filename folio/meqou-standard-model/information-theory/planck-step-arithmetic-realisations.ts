import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:def:planck-time",
  label: "rem:planck-step-arithmetic-realisations",
  title: "Finite-field and $p$-adic Planck dynamics",
  tags: [
    "planck-time",
    "finite-field",
    "p-adic",
    "witt-vector",
    "algebraic-dynamics",
    "information-theory",
  ],
  uses: [
    "meqou-geometry-and-mass:rem:discrete-planck-step",
    "meqou-foundations:rem:witt-lift-qou",
  ],
});
