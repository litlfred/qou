import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:hasse-weil-bound",
  label: "rem:geometric-rh-exposition",
  title: "Castelnuovo--Severi positivity and Frobenius eigenvalues over $\\mathbb{F}_q$",
  tags: ["exposition", "weil-bound", "unitary", "chern-classes", "flatness"],
  uses: ["rem:unitary-stability", "quantum-observable-universe:rem:yekutieli-stokes"],
  cites: [
    "yekutieli2015",
  ],
});
