import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-reflection-parity",
  title: "Reflection parity of the harmonics of Bring's surface",
  lean: { ref: "qou:QOU.Brings.ReflectionParityBlock.reflection_parity_block" },
  uses: ["prop:bring-harmonic-types", "lem:bring-map-euler-characteristic"],
  cites: ["edge1978"],
  tags: ["brings-surface", "harmonics", "representation-theory", "maass", "reflection", "combinatorial-map"],
  proofs: ["prf:bring-reflection-parity"],
  authorNotes: [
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
        "Formalised as one theorem (owner ruling 2026-12-11, Formalise now): `QOU.Brings.ReflectionParityBlock.reflection_parity_block` in `QOU/BringsSurface/BringReflectionParityBlock.lean`, sorry-free. New in it: the symmetry group of the map is computed, not assumed. Every dart permutation commuting with right multiplication by `S` and `A` is a left multiplication (`aut_eq_left_mul`, via `closure_S_A`), every orientation-reversing one is `x ↦ gxT` (`antiAut_eq`), so there are exactly 240 (`symmetry_group_card`). Cited, not formalised: that the isometry group of the hyperbolic surface equals the symmetry group of its (2,4,5) map [edge1978], the Hopf trace formula and the Hodge identification of harmonic 1-forms with H¹ used in reading item 3.",
    },
  ],
});
