import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-lagrangian-exists",
  title: "Existence of the categorical Lagrangian",
  lean: { ref: "qou:QOU.CategoricalLagrangian.exists",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-lagrangian",
    "prop:categorical-dirac-operator-exists",
  ],
  proofs: ["prf:categorical-lagrangian-exists"],
  tags: ["existence", "lagrangian"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "Lean takes FrobeniusHopfData, which asks for a perfect pairing on all of A and the relation between product and coproduct of a Frobenius algebra. Most Hopf objects fail that relation, for example a group algebra R[G] with G nontrivial. The proof uses only the product, the antipode and the map A → unit, so it holds for every quantum universe with an invariant integral, as on the page." },
  ],
});
