import { remark } from "../../schema/builders";

export default remark({
  label: "rem:weinberg-angle-categorical",
  renamedFrom: ["conj:weinberg-angle-categorical"],
  title:
    "Reading: Weinberg angle $\\theta_W$ as Hecke-eigenvalue ratio on the EW Hoefsmit projectors",
  cites: ["glashow1961", "weinberg1967", "pdg2024"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.WeinbergAngleCategorical",
    validation: "not_checked",
  },
  tags: [
    "tier:E",
    "weinberg-angle",
    "electroweak-mixing",
    "hoefsmit-projector",
    "hecke-eigenvalue",
    "frobenius-trace",
    "categorical-physics",
    "reading",
    "tier-a",
  ],
  uses: ["meqou-foundations:def:writhe-character", "rem:flavor-charge-assignments", "def:nuclear-isospin"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Relabelled from conjecture to remark by the Jan 1 one-rule sort (owner card tap 2027-01-01 20:19:14Z, \"Yes, all four\", card cmsg_01CLiYvjTLE97k3bqmy2GDQMS9zJpGnE5J4dB2HqDkxk2X): the block defines cot theta_W as a trace ratio, which collapses to q^-4 for single-generator projectors (Lean trB_eq_q4_trW), a negative result; an unfitted categorical theta_W is an open problem, not a statement with a truth value. No number changed. Old text in fsh-guts under retired-blocks/one-rule-2027-01-01-b9cj-cj04-cj06/." },
    { kind: "status", date: "2026-12-25", body: "Hypercharge convention (owner card 2026-12-25, \"Q = T₃ + Y everywhere\"; docs/audits/2026-12-25-hypercharge-pdg-convention.md). Neutral exchange was g'^2 (Y/2)(Y'/2) with Q = T_3 + Y/2; now g'^2 YY' with Q = T_3 + Y." },
    { kind: "status", date: "2026-12-15", body: "Braid side proved in Lean (PR #14954, issue #14953): `trB_eq_q4_trW` and `collapse_of_sym` in weinberg-angle-categorical.lean show that for symmetric projectors c·(σ + q⁻¹) of single generators, tr_M(e_B σ₅⁸) = q⁴ tr_M(e_W σ₁⁴), so the definition collapses to cot θ_W = q⁻⁴ for every q. The block stays retired; the collapse is the formal reason the evaluation is q⁻⁴ and cannot be tuned without changing the projectors." },
    { kind: "deprecated", date: "2026-12-04", body: "Retired (conjecture audit 2026-11-28, standing pick of the recommended option, 2026-12-04). This block defines cot θ_W as a Hecke-eigenvalue ratio rather than conjecturing anything, and its own evaluation (cot = q⁻⁴ ≈ 0.659 at q₀) misses the target 1.82; choosing a projector to hit the target would be a fit. Kept as a recorded negative result, not deleted.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE (definition), negative result. cos θ_W, sin θ_W are *defined* (\":=\"), with a square root that does not exist in a general ring R. The .md's own evaluation gives cot θ_W = q⁻⁴ ≈ 0.659 against 1.82, and proposes adjusting multiplicities until it matches, which would be a fit.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "note",
      date: "2026-11-22",
      body: "Gating role for Coulomb added 2026-11-22 (issue #9102, PR #9103; audit `docs/audits/2026-11-21-neutron-heavier-sign.md` §28–§29). Split: `QOU/QBeta/NeutralExchangeSplit.lean` (`neutralExchange_split`). Coulomb on nucleons iff the Z part is removed, for every s²; e² = 0 iff g′² = 0: `QOU/QBeta/CoulombNeedsZRemoval.lean` (`coulombShape_iff_Z_removed`, `photon_coupling_eq_zero_iff`). Both sorry-free. Related beans: `qou-zd6l` (vev automorphism, no instance), `qou-h72x` (sin²θ_W numbers inconclusive), `qou-z3x8` (electroweak scale v, no derivation), `qou-fbrp` (T₃ into Y and the normalisation).",
    },
    {
      kind: "status",
      body: "**Open.** The statement is currently a structural proposal;\nthe simple-multiplicity reading numerically fails. To promote\nto a `proposition`, the authoring sequence is:\n\n1. Discharge [`prop:categorical-linking-operation`](#prop:categorical-linking-operation)\n   first — needed to formalise the $W^3$–$B$ interaction.\n2. Discharge [`thm:hoefsmit-ew-cell-content`](#thm:hoefsmit-ew-cell-content)\n   structural assignment (which slot is $W^3$ vs $B$).\n3. Compute $\\cos\\theta_W, \\sin\\theta_W$ from the corrected\n   Hoefsmit-projector traces (using non-uniform multiplicities\n   + linking operation).\n4. Verify against CODATA $\\sin^2\\theta_W$ at the appropriate\n   precision (CODATA-$\\theta_W$ has relative uncertainty\n   $\\sim 10^{-3}$, much weaker than CODATA-$G_F$).",
    },
  ],
});
