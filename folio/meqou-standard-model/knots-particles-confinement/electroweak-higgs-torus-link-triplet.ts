import { identification } from "../../schema/builders";

export default identification({
  label: "ident:electroweak-higgs-torus-link-triplet",
  title:
    "$(W^\\pm, Z, H) \\leftrightarrow (T(2,4), T(2,6), T(2,8))$ — non-Bring even-twist 2-component torus-link triplet",
  lean: {
    ref: "qou:QOU.ParticleInteractions.EWHiggsTorusLinkTriplet",
    validation: "not_checked",
  },
  uses: [
    "prop:electroweak-triplet-bring-embedding",
    "thm:ew-triplet-far-commuting-minimal",
    "thm:ew-triplet-charge-spin-from-involution",
    "prop:higgs-doublet-one-strand",
    "def:spin-involution",
    "prop:force-carrier-bring-uniqueness",
    "meqou-geometry-and-mass:prop:torus-knot-generators",
    "meqou-foundations:def:hecke-normal-form",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
    "meqou-foundations:def:writhe-character",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Owner card tap by Carl 2026-12-26 13:12:03Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM4ZtW16ujmMHUm2HxYRrynC), verbatim option \"The doublet; h is its A+ part\" on \"What does the Higgs carrier knot stand for: the doublet or the boson h?\"; supersedes the 2026-12-04 \"Leave both open\" ruling. Basis: docs/audits/2026-12-26-higgs-carrier-criterion.md; Lean QOU.StandardModel.HiggsCarrierCriterion (t28_unique_K2_K3_K4x, survivors, no_candidate_h_two_comp_budget, doublet_never_cp_fixed). Former wording of the last sentence of the bar-grading paragraph: \"The boson is the electroweak-slot link $T(2,8) = A_+$ of $\\sigma_5^8$.\"" },
    { kind: "status", date: "2026-12-25", body: "Hypercharge phrase reworded (two places); former wording: hypercharge-neutral bidoublet with Y(Phi) = 0. Owner card tap 2026-12-25 17:28:51Z, option \"Reword both\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMBDCdzfpzsJ2Sf2ZG2vnTrq). Basis: QOU.StandardModel.HiggsGaugeEmbeddingPremise / HiggsCovariantShadowObstruction (a vacuum invariant under SU(2)_L x U(1)_Y gives zero W and Z mass)." },
    { kind: "note", date: "2026-12-24", body: "Loop sign promoted to σ = −1 (custodial SU(2)_L × SU(2)_R bidoublet closure) by owner ruling 2026-12-24 22:35Z (\"promote the σ = -1 custodial\"), superseding the 2026-12-19 σ = +1 ruling via [`ElectroweakVevCustodialClosure.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/ElectroweakVevCustodialClosure.lean) (PR #18917). Item 1 updated: N_v = 262.418168859, v = 246.21964360 GeV (−29.22 ppb, −0.114σ, 78.51× collapse from +2294.15 ppb / +8.920σ), G_F = 1.1663787682 × 10^{-5} GeV^{-2} (+58.44 ppb, +0.114σ). Audit: docs/audits/2026-12-24-ew-vev-custodial-closure.md." },
    { kind: "note", date: "2026-12-19", body: "Loop sign σ = +1 by owner ruling 2026-12-19 (\"Switch to σ=+1\"), for consistency with the electromagnetic relation. Values in item 1 updated: N_v 262.418778554, v +2294 ppb (+8.92σ), G_F −4588 ppb. The former −29.22 ppb belonged to σ = −1, which is the recorded fallback. Audit: docs/audits/2026-12-19-vev-loop-sign-plus.md." },
    { kind: "status", date: "2026-12-19", body: "Owner card answer (Carl, 01:09:45Z 2026-12-19, card cmsg_01CLiYvjTLE97k3bqmy2GDQMEwEyAai33xN8tg5iF1GLS5), verbatim \"Keep ε as a named premise\": the loop sign in Scope was named as the premise that the vev loop is closed through ε (−[2]_q), the EM loop through ev (+[2]_q) (superseded as active default by the 12:16Z σ = +1 ruling above; retained as the named premise of the σ = −1 fallback). Lean: QOU/StandardModel/EwLoopClosedThroughEps.lean (on QOU/StandardModel/VevDoubletLoopClosure.lean), class `EwLoopClosedThroughEps` (no instance), `ewLoopClosedThroughEps_signs`. Evidence: /mnt/project-files/ew-vev-attack-2026-12-18/DBL/result.md." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): Q2 wording; original: \"and why it takes this form is not derived here.\"" },
    { kind: "note", date: "2026-12-14", body: "Braid origin of [4][6][8] (owner card 2026-12-14, option \"Draft PR, Lean + remark\"): the bar-odd part of each carrier word is σ^{2k} − σ^{−2k} = h[2k]ε with ε = (2σ − h)/[2], ε² = 1. Lean QOU/StandardModel/ElectroweakCarrierBarParts.lean: `carrier_bar_parts`, `sign_sq`, `carrier_triple_bar_odd` (ring-first, sorry-free). The tree prefactor q[2]/(2h³) and α_v·N_v = 1 remain open; preregistration and outcome in /mnt/project-files/ew-vev-ratio-2026-12-14/PREREG.md. No value change." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE (identification) + VACUOUS-LEAN. Topological base checks out: Seifert genera of T(2,4), T(2,6), T(2,8) are 1, 2, 3; T(2,9), T(3,5) are the coprime solutions of (p−1)(q−1) = 8. The particle identification is a naming with no mathematical content to be false. Lean field `crossings` is free and set to (4,6,8) by the field itself.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "status", date: "2026-12-01", body: "Sharper wording (owner card answer relayed by the M_tower lead ~14:16Z 2026-12-01, verbatim \"Sharper wording (Rec.)\"): [2]_q/2 = cosh ln q is the normalised trace of the pivotal element K on V₁, a single forced state; the remaining choice is the scale 1/dim V₁ of the one trace on End(V₁⊗V₃⊗V₅⊗V₇) that the tree evaluates. Replaces the 2026-12-01 \"pivotal-to-classical ratio\" wording (#10668). Lean QOU/MassTheory/MTower/HalfRatioState.lean: `half_ratio_is_normalised_trace_of_K`, `tracial_normalised_eq_half_trace`, `half_ratio_cosh`, `ew_tree_trace_scale`; audit docs/audits/2026-12-01-mass-states-downstream.md §6. No value change; the number of choices is unchanged." },
    { kind: "status", date: "2026-12-01", body: "[2]_q/2 relabelled as the ratio qdim V₁ / dim V₁ of the pivotal and the classical state on the fundamental, forced by neither; it stays a named choice of the electroweak tree (ident:electroweak-higgs-torus-link-triplet, Scope). Owner card answer relayed by the M_tower lead (~13:58Z 2026-12-01), verbatim \"Relabel + research (Rec.)\"; audit docs/audits/2026-12-01-mass-states-downstream.md (mismatch 2); Lean QOU/MassTheory/MTower/MassStatesDownstream.lean `ew_half_is_state_ratio`, `ew_half_ne_markov`. No value change." },
    { kind: "caveat", date: "2026-11-29", body: "Owner ruling 2026-11-29 (PR #10328, option E(ii)): scope note added. The W and Z carriers T(2,4), T(2,6) are the same links as the muon and tau closures; consumers (10 blocks, 8 scripts, 2 Lean files) read only k, so no number moves. Evidence: report E, /mnt/project-files/lepton-ratio-2026-11-29/tau-options/report-E.md." },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the scope caveat on the -29.37 ppb miss is formalised in Lean as `QOU.StandardModel.EwVevDecomposition`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): As formalized in [`QOU/StandardModel/ElectroweakBringSchwingerBridge.lean`](../../quantum-observable-universe/lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean) and verified at 50 dps in [`electroweak_bring_schwinger_bridge_probe.py`](../../../computations/probes/electroweak_bring_schwinger_bridge_probe.py): | `ewFixedPoint_iff_cubic` | conditional on `ElectroweakVevFixedPointClass` | the first-principles derivation of `ElectroweakVevFixedPointClass`" },
    {
      kind: "caveat",
      date: "2026-11-20",
      body: "**Two quantities are both called N_v (owner chose to record this, 2026-11-20).** `ident:electroweak-higgs-torus-link-triplet` and `ElectroweakBringSchwingerBridge.lean` define $N_v = v/m_p \\approx 262.418$ ($q\\,\\tfrac{[2]_q}{2}[4]_q[6]_q[8]_q + 1/\\pi$ minus the 1-loop term), with no $\\mathcal{N}_{\\rm sym}$ factor. `computations/n_sym_numerical_anchor.py` defines $N_v = v/(E_\\times \\mu_0) = 3v/m_e \\approx 1.4455 \\times 10^6$ and divides by $\\prod_{k=2,3,4} [2k]_q^2/[2]_q \\approx 6782.9$ to get the anchor $\\mathcal{N}_{\\rm sym}(q_0) \\approx 213.11$. Under the block's $N_v$ the same quotient is $\\approx 0.0387$. So 213.11 exists only under the script's definition; it is also back-solved from $G_F$, so it is a fit either way. No numbers are changed here.",
      see: "computations/n_sym_numerical_anchor.py",
    },
    {
      kind: "status",
      date: "2026-07-05",
      body:
        "Top node of the electroweak identification conjecture lattice, " +
        "NARROWED 2026-07-05 (Lean file: four §3b classes — C1 selection " +
        "[primary, physics postulate only], C2 enumeration [dependent on C1], " +
        "C_sector sector assignment [primary], C_top identification " +
        "[dependent on C1/C_sector]). The genus / enumeration / far-commuting " +
        "minimality half is discharged to the sorry-free " +
        "`prop:electroweak-triplet-bring-embedding` + " +
        "`thm:ew-triplet-far-commuting-minimal`. Charge and spin (the former " +
        "C3, C4 — previously two independent open primary conjectures) are now " +
        "PROVED consequences of the single sector postulate via " +
        "`thm:ew-triplet-charge-spin-from-involution` (spin involution " +
        "def:spin-involution: H in A+ => scalar+neutral; W± in A- => vector " +
        "T3=±1; Z in A- vector neutral via Weinberg mixing). Residual: C1 " +
        "selection (strong corpus grounding, genus-4 saturation of " +
        "{T(2,9),T(3,5)}) + the sector assignment + bare label map.",
    },
    {
      kind: "note",
      date: "2026-07-05",
      body:
        "σ₅⁸ = B vs H bar-grading is now DERIVED-FROM-SPIN, not merely stated " +
        "(Task 2, 2026-07-05). The slot σ₅⁸ (= T(2,8)) carries BOTH gauge " +
        "bosons, bar-graded: Higgs BOSON H = A+ (bar-even, scalar), B (U(1)_Y " +
        "hypercharge) = A- (bar-odd, vector). Formerly an owner ruling, this is " +
        "now the sorry-free `ew_sigma5_bargrade_forced` in " +
        "thm:ew-triplet-charge-spin-from-involution: the sector→spin map is " +
        "injective and inverts (spin ⇒ sector), so H scalar (spin 0) ⇒ A+ and " +
        "B vector (spin 1) ⇒ A- are FORCED. Residual postulate: only that both " +
        "inhabit the one σ₅⁸ slot. weinberg-angle-categorical (reads A- = B) and " +
        "this block (reads A+ = H) agree by derivation. 4₁ in " +
        "self-dual-higgs-real-volume is the Higgs MASS MECHANISM (muon scale " +
        "m_μ/m_e = Vol(4₁)/ℏ_q²), NOT the 125-GeV boson H = T(2,8) = A+.",
    },
    {
      kind: "note",
      date: "2026-07-05",
      body:
        "Task 1 (which-slot-is-W) HONEST — W = σ₁⁴ is a FREE LABEL, not forced. " +
        "Corpus has no crossing→charge principle that selects the neutral slot: " +
        "def:coulomb-charge Q = ½·writhe on σ₁^{2k} gives Q = k > 0 for all " +
        "three carriers (makes W,Z,H all charged); writhe→Y falsified " +
        "(2026-06-02-u1-hypercharge-assignment.md; only writhe→I₃ survives). " +
        "Proved sorry-free: which_slot_is_W_free (two labelings W=σ₁⁴ and " +
        "mirror W=σ₃⁶ both admissible). The crossing→isospin label is now an " +
        "explicit content-bearing free-label field `t3Label` on EWSectorAssignment " +
        "(w_charged: t3Label 2 = 1 is the paper's choice; z_neutral, higgs_neutral). " +
        "Paper's W=σ₁⁴ rests only on mass ordering 4<6<8 (necessary, not " +
        "sufficient). Forcing it needs a genuine crossing/linking→T₃ map the " +
        "framework does not yet supply.",
    },
  ],
  computation: {
    engine: "python",
    script: "computations/probes/ew_higgs_sdp_probe.py",
    witness: "computations/probes/ew-higgs-sdp-probe.witness.json",
    status: "verified",
  },
  tags: [
    "electroweak",
    "higgs",
    "torus-link",
    "non-bring",
    "psd-feasibility",
    "weak-sector",
    "force-carrier",
    "open-problem",
  ],
});
