import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:electroweak-higgs-torus-link-triplet",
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
    "def:spin-involution",
    "prop:force-carrier-bring-uniqueness",
    "prop:torus-knot-genus-four-unique",
    "conj:n-v-bring-action",
    "def:hecke-normal-form",
    "rem:hecke-algebra-from-braiding",
    "def:coulomb-charge",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean re-encoded on actual braid words (commit 9c7e8c31897, owner ruling 2026-12-11 \"Re-encode 3 Lean files\"); supersedes the 2026-07-05 \"four §3b classes\" status note, the 2026-07-05 W/Z note's `which_slot_is_W_free` / `t3Label` on `EWSectorAssignment`, and the 2026-11-28 audit's \"free `crossings` field\" (all retired with the old Lean, fsh-guts aaf1aa4ea22). Now: `IsEWCarrier` (two components and canonical genus 0 < g < 4, both computed from the word `PosBraid 1`); `isEWCarrier_iff` / `isEWCarrier_torusLink_iff`: the rule holds exactly for T(2,4), T(2,6), T(2,8). C1 is the class `EWSelectionPrinciple L` on an assignment `L : EWBoson → PosBraid 1` (selected + injective); C2 is the theorem `ew_enumeration`; the crossing order is `CrossingOrdered L`; `ewTriplet_iff`: (C1 ∧ crossing order) ↔ `EWHiggsTorusLinkTriplet L`. `mirror_selection` + `mirror_not_triplet`: the W/Z slot is not fixed by C1. Sector: `sector_not_forced_by_link` (bar-even and bar-odd parts of `carrierBlock q w` both nonzero when (q^c)^2 ≠ ±1, ring-first, q a unit), so `ewSectorAssignment` is a labelling choice (a def); `sectorState_H`, `sectorState_WZ`. Prose table and C2/C_sector sections rewritten to match (2026-12-11). Residual: whether the physical bosons satisfy C1 and the crossing order; the identification of physical particles is a naming. Cites added: stallings1978, cromwell1989 (Seifert-algorithm surface minimal for positive braids; cited, not used in the proof)." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: NOT-A-CONJECTURE (identification) + VACUOUS-LEAN. Topological base checks out: Seifert genera of T(2,4), T(2,6), T(2,8) are 1, 2, 3; T(2,9), T(3,5) are the coprime solutions of (p−1)(q−1) = 8. The particle identification is a naming with no mathematical content to be false. Lean field `crossings` is free and set to (4,6,8) by the field itself.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    { kind: "status", date: "2026-12-01", body: "Sharper wording (owner card answer relayed by the M_tower lead ~14:16Z 2026-12-01, verbatim \"Sharper wording (Rec.)\"): [2]_q/2 = cosh ln q is the normalised trace of the pivotal element K on V₁, a single forced state; the remaining choice is the scale 1/dim V₁ of the one trace on End(V₁⊗V₃⊗V₅⊗V₇) that the tree evaluates. Replaces the 2026-12-01 \"pivotal-to-classical ratio\" wording (#10668). Lean QOU/MassTheory/MTower/HalfRatioState.lean: `half_ratio_is_normalised_trace_of_K`, `tracial_normalised_eq_half_trace`, `half_ratio_cosh`, `ew_tree_trace_scale`; audit docs/audits/2026-12-01-mass-states-downstream.md §6. No value change; the number of choices is unchanged." },
    { kind: "status", date: "2026-12-01", body: "[2]_q/2 relabelled as the ratio qdim V₁ / dim V₁ of the pivotal and the classical state on the fundamental, forced by neither; it stays a named choice of the electroweak tree (conj:electroweak-higgs-torus-link-triplet, Scope). Owner card answer relayed by the M_tower lead (~13:58Z 2026-12-01), verbatim \"Relabel + research (Rec.)\"; audit docs/audits/2026-12-01-mass-states-downstream.md (mismatch 2); Lean QOU/MassTheory/MTower/MassStatesDownstream.lean `ew_half_is_state_ratio`, `ew_half_ne_markov`. No value change." },
    { kind: "caveat", date: "2026-11-29", body: "Owner ruling 2026-11-29 (PR #10328, option E(ii)): scope note added. The W and Z carriers T(2,4), T(2,6) are the same links as the muon and tau closures; consumers (10 blocks, 8 scripts, 2 Lean files) read only k, so no number moves. Evidence: report E, /mnt/project-files/lepton-ratio-2026-11-29/tau-options/report-E.md." },
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the scope caveat on the -29.37 ppb miss is formalised in Lean as `QOU.StandardModel.EwVevDecomposition`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): As formalized in [`QOU/StandardModel/ElectroweakBringSchwingerBridge.lean`](../lean/QOU/StandardModel/ElectroweakBringSchwingerBridge.lean) and verified at 50 dps in [`electroweak_bring_schwinger_bridge_probe.py`](../../../computations/probes/electroweak_bring_schwinger_bridge_probe.py): | `ewFixedPoint_iff_cubic` | conditional on `ElectroweakVevFixedPointClass` | the first-principles derivation of `ElectroweakVevFixedPointClass`" },
    {
      kind: "caveat",
      date: "2026-11-20",
      body: "**Two quantities are both called N_v (owner chose to record this, 2026-11-20).** `conj:electroweak-higgs-torus-link-triplet` and `ElectroweakBringSchwingerBridge.lean` define $N_v = v/m_p \\approx 262.418$ ($q\\,\\tfrac{[2]_q}{2}[4]_q[6]_q[8]_q + 1/\\pi$ minus the 1-loop term), with no $\\mathcal{N}_{\\rm sym}$ factor. `computations/n_sym_numerical_anchor.py` defines $N_v = v/(E_\\times \\mu_0) = 3v/m_e \\approx 1.4455 \\times 10^6$ and divides by $\\prod_{k=2,3,4} [2k]_q^2/[2]_q \\approx 6782.9$ to get the anchor $\\mathcal{N}_{\\rm sym}(q_0) \\approx 213.11$. Under the block's $N_v$ the same quotient is $\\approx 0.0387$. So 213.11 exists only under the script's definition; it is also back-solved from $G_F$, so it is a fit either way. No numbers are changed here.",
      see: "computations/n_sym_numerical_anchor.py",
    },
    {
      kind: "status",
      date: "2026-07-05",
      body:
        "SUPERSEDED 2026-12-11 by the 2026-12-11 status note (the Lean was re-encoded on braid words; the four classes below no longer exist). " +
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
