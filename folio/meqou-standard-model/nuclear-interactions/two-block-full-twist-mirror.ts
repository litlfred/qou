import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-block-full-twist-mirror",
  title: "Two protons and two neutrons joined by a full twist",
  lean: { ref: "qou:QOU.QBeta.PairMonodromySymmetry.fullTwist_pp_eq_nn" },
  proofs: ["prf:two-block-full-twist-mirror"],
  uses: ["prop:hecke-weight-trace-charge-symmetric", "meqou-foundations:prop:uq-sl2-bialgebra"],
  tags: ["charge-symmetry", "isospin", "full-twist", "two-nucleon"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, braid trace cluster). Lean, sorry-free: `PairMonodromySymmetry.fullTwist_pp_eq_nn` (last formula) and `rd_sym` (first formula, for every Y that is fixed by the reflection and commutes with the tensor product of the two half twists). The reflection is `θ` on three strands and `Θ` on six; the steps are `Θ_X`, `Θ_Mt`, `D_X`, `D_M`, `θ_word`, `Δ_word`. In Lean the first basis index is u, `P true` has two u and `P false` one, and `Mt` is the square of the word `cw`." },
  ],
});
