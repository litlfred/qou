import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:kazhdan-lusztig-classical-limit",
  title:
    "As $q \\to 1$, the KLR canonical basis flattens to the Kazhdan–Lusztig basis of $S_n$, recovering Pauli/Bose statistics",
  lean: { ref: "qou:QOU.BraidsAndKnots.KazhdanLusztigClassicalLimit", validation: "stub" },
  uses: [
    "conj:hecke-anyonic-aether",
    "conj:crystal-graph-realization",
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
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: INTENT-MISMATCH. \"KL is a monoidal functor mod H_n(R,q) → mod ℤ[S_n]\": the module category of a single Hecke algebra carries no tensor product (H_n(q) is not a Hopf algebra). Monoidality needs the tower ⊕_n H_n with induction product. The q → 1 specialisation of the KL basis itself is classical (Kazhdan–Lusztig 1979).", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
  ],
});
