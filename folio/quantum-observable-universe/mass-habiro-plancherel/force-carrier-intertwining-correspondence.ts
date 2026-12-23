import { remark } from "../../schema/builders";

/**
 * Exact Wedderburn channels of the torus-knot force carriers T(2,9) and
 * T(3,5) on four strands, at generic q. Record:
 * computations/force_carrier_h4_channels/ (exact sympy over Q(q)).
 */
export default remark({
  label: "rem:force-carrier-channels-generic-q",
  renamedFrom: ["conj:force-carrier-intertwining-correspondence"],
  title: "The force carriers $T_{2,9}$ and $T_{3,5}$ on four strands meet every Wedderburn block",
  uses: ["conj:e-hartree-categorical-derivation"],
  tags: [
    "force-carrier",
    "wedderburn-channel",
    "hecke-algebra",
    "torus-knot",
    "bound-state",
    "negative-result",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Was conj:force-carrier-intertwining-correspondence (\"T_{p,q} on n strands lands on the Wedderburn channel (p, 1^{n-p})\"). Recorded as refuted at generic q by the exact H_4 table (owner card \"All six as proposed\", 2026-12-15; issue #14952): every irreducible character is non-zero on both carriers, alone and after the molecular braid σ₁σ₂σ₃. The superseded statement is in fsh-guts retired-content/2026-12-15-t2-restatements/. The Lean sibling's partition-sum lemma is unchanged and no longer referenced." },
    { kind: "status", date: "2026-11-21", body: "Demoted from `conj:force-carrier-intertwining-correspondence` (owner, #8526, 2026-11-21; bean qou-tm3c). The claim that a torus-knot carrier $T_{p,q}$ puts the dominant non-trivial Wedderburn weight of an $n$-strand braid on $(p, 1^{n-p})$ rests on the $n = 4$ computation only, and 'dominant' is not made precise. The Lean proves only that the parts of $(p, 1^{n-p})$ sum to $n$." },
  ],
});
