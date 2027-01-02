import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strand-pair-endomorphisms",
  title: "What can happen to two copies of a strand",
  tags: ["exterior-power", "degree", "force", "hecke", "pre-transcription"],
  proofs: ["prf:strand-pair-endomorphisms"],
  lean: { ref: "qou:CategoryTheory.TensorSquare.halves_scalar", validation: "leanok" },
  uses: ["prop:strand-dimension-duality", "def:strand-force", "def:elementary-strand", "def:strand-degree"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 19:22:26Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMJMAum6G56iQtBs4cKKk1mE), verbatim option \"Yes, make it a theorem\" on \"Move the splitting part of F40 from choice to theorem?\". Lean: litlfred/mathlib4 PR 43, MathlibContrib/CategoryTheory/TensorSquareEndomorphisms.lean, namespace CategoryTheory.TensorSquare; compiled, no sorry, standard axioms only. Item 1 reducedAdjoint_scalar_iff (with ReducedAdjoint.ofIsLimit); item 2 endomorphism_eq_of_quadratic and reducedAdjoint_scalar, with degree_three_condition for k = 3; item 3 halves_scalar. The loop value is a hypothesis there. Item 4 and the unit condition for general k are by hand. PR 43 merged 2026-12-29 (c4620056a4); the pin of mathlibContrib has to contain it." },
  ],
});
