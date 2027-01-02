import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:conj:hyperbolic-volume-transcendence",
  label: "rem:observables-algebraic-independence",
  title:
    "Observational signatures if the QOU volumes are algebraically independent",
  tags: [
    "transcendence",
    "falsifiability",
    "lattice-qcd",
    "proton-decay",
    "observations",
  ],
  uses: ["rem:implications-algebraic-independence"],
  cites: ["yekutieli2010"],
});
