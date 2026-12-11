import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-formula-algebraic",
  title: "Proof of Topological mass formula (algebraic, $\\mathbb{Q}(q)$-side)",
  uses: ["prop:topological-mass-formula-algebraic", "conj:full-pole-structure-mass-trace"],
});
