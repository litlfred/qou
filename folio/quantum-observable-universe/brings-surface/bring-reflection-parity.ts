import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-reflection-parity",
  title: "Reflection parity of the harmonics of Bring's surface",
  lean: { ref: "qou:QOU.Brings.ReflectionParityBlock.reflection_parity_full" },
  uses: ["prop:bring-harmonic-types", "lem:bring-map-euler-characteristic"],
  cites: ["edge1978", "riera-rodriguez-1992"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "reflection", "combinatorial-map"],
  proofs: ["prf:bring-reflection-parity"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Order 240 now rests on the computed map symmetry group plus the citation edge1978 (owner card tap 2026-12-11, verbatim option \"All 9 (Recommended)\"; docs/coordination/owner-rulings.md). The statement says that the orientation-preserving map automorphisms are exactly the 120 left multiplications and the orientation-reversing ones exactly the 120 maps $x \\mapsto gxT$ (proved), and that the isometry group of the hyperbolic surface equals the symmetry group of its $(2,4,5)$ map (cited, edge1978); Riera–Rodríguez 1992 is kept as corroboration. lean.ref moves to the new sibling bundle `QOU.Brings.ReflectionParityBlock.reflection_parity_full`: `reflection_parity_statement` ∧ `reflection_parity_block` ∧ `symmetry_group_card` in full (including faithfulness and disjointness of the two families, which the block theorem drops) ∧ `c_central`. The proof now derives the group: the commuting subgroup contains the generators $S, A$; composing with $c$ turns a reversing automorphism into a preserving one. Still cited: edge1978 for isometries = map symmetries, the Hopf trace formula and Hodge theory used for item 3. Bean qou-aguv (formalising the conformal group) is no longer load-bearing for the order 240." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, rule 2): the hidden input is stated. The full isometry group $S_5 \\times \\langle c\\rangle$ rests on the conformal automorphism group being $S_5$, now cited to Riera–Rodríguez 1992 (who cite González–Rodríguez); the step from there is index-two. Complex conjugation is no longer asserted to equal $c$. lean.ref now names the bundle `reflection_parity_statement` (`QOU/BringsSurface/BringReflectionParityStatement.lean`), which covers items 1–4 (item 4 through `parity_types_from_quotient_spectra`); the old ref covered only the $H^1$ sentence. Formalising the cited input (conformal automorphism group $S_5$) is bean `qou-aguv`.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Bean `qou-u81q`, the recommended next step after `prop:bring-harmonic-types`. Lean, sorry-free, axioms `propext`, `Classical.choice`, `Quot.sound` only: `QOU/BringsSurface/BringReflectionParity.lean`; the Laplace reading (`parity_types_from_quotient_spectra`) is in `QOU/Transcendental/BringsSurface/BringMaassTypes.lean`. Cell counts are computed over all 120 darts by `decide`. No eigenvalue is computed or used.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Supporting module (owner ruling 2026-12-11, Formalise now; not the lean.ref): `QOU.Brings.ReflectionParityBlock.reflection_parity_block` in `QOU/BringsSurface/BringReflectionParityBlock.lean`, sorry-free. The lean.ref bundle `reflection_parity_statement` proves items 1–4 as stated, with the conformal automorphism group $S_5$ cited. This module proves additionally that the symmetry group of the map is computed, not assumed: every dart permutation commuting with right multiplication by `S` and `A` is a left multiplication (`aut_eq_left_mul`, via `closure_S_A`), every orientation-reversing one is `x ↦ gxT` (`antiAut_eq`), so there are exactly 240 (`symmetry_group_card`). This would let the order 240 rest on the map plus the citation that the isometry group of the hyperbolic surface equals the symmetry group of its (2,4,5) map [edge1978], instead of on Riera–Rodríguez (2026-12-11 merge review: offered to the owner). Also cited in the module, not formalised: the Hopf trace formula and the Hodge identification of harmonic 1-forms with H¹ used in reading item 3.",
    },
  ],
});
