import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:kazhdan-lusztig-classical-limit",
  title:
    "As $q \\to 1$, the KLR canonical basis flattens to the Kazhdan–Lusztig basis of $S_n$, recovering Pauli/Bose statistics",
  lean: { ref: "qou:QOU.BraidsAndKnots.KazhdanLusztigClassicalLimit", validation: "stub" },
  uses: [
    "conj:hecke-anyonic-aether",
    "prop:hecke-simple-modules-restricted",
  ],
  cites: [
    "kassel1995",
    "khovanovlauda2009",
    "kashiwara1991",
    "lecouvey2007",
  ],
  tags: [
    "tier:S",
    "classical-limit",
    "kazhdan-lusztig-basis",
    "klr-canonical-basis",
    "symmetric-group",
    "pauli-exclusion",
    "bose-einstein",
    "decategorification",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The $q = 1$ specialisation is proved in Lean (work item qou-gmfz): `QOU.Hecke.ClassicalSpecialisation.specialiseEquiv : IwahoriHecke R 1 n ≃ₐ[R] MonoidAlgebra R (Equiv.Perm (Fin (n + 1)))` over every commutative ring, with `specialise_Tw : T_w ↦ w⁻¹` (HeckeTemperleyLieb/HeckeClassicalSpecialisation.lean; axioms propext, Classical.choice, Quot.sound). Cited in the status paragraph on the owner's card \"Open a math PR for the q = 1 Hecke specialisation (qou-gmfz)?\" (tap 18:06:06Z, option \"PR, cite it in the block\"). The conjecture itself (τ-compatibility, monoidality, the KL basis) is unchanged." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: INTENT-MISMATCH. \"KL is a monoidal functor mod H_n(R,q) → mod ℤ[S_n]\": the module category of a single Hecke algebra carries no tensor product (H_n(q) is not a Hopf algebra). Monoidality needs the tower ⊕_n H_n with induction product. The q → 1 specialisation of the KL basis itself is classical (Kazhdan–Lusztig 1979).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
