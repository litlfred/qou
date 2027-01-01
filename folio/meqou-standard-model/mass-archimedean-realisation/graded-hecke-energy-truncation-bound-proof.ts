import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-hecke-energy-degree-bound",
  of: "thm:graded-hecke-energy-degree-bound",
  renamedFrom: [
    "prf:graded-hecke-energy-truncation-bound",
    "prf:graded-hecke-energy-truncation-bound-sketch",
    "rem:graded-hecke-energy-truncation-bound-sketch",
  ],
  title: "Proof that $P_K(q)$ has at most as many nonzero grades as its module has degrees of generators",
  uses: ["thm:graded-hecke-energy-degree-bound", "thm:hecke-level-one-klr"],
});
