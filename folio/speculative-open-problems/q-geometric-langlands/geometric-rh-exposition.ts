import { remark } from "../../schema/builders";

export default remark({
  interprets: "quantum-observable-universe:thm:hasse-weil-bound",
  label: "rem:geometric-rh-exposition",
  title: "Castelnuovo--Severi positivity and Frobenius eigenvalues over $\\mathbb{F}_q$",
  tags: ["exposition", "weil-bound", "unitary", "chern-classes", "flatness"],
  uses: ["quantum-observable-universe:thm:hasse-weil-bound", "rem:unitary-stability", "quantum-observable-universe:rem:yekutieli-stokes"],
  cites: [
    "yekutieli2015",
  ],
});
