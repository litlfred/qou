import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutron-qvalue-symbolic",
  proofs: ["prf:neutron-qvalue-symbolic"],
  lean: { ref: "qou:QOU.ParticleInteractions.neutron_qvalue_symbolic", validation: "not_checked" },
  title: "Symbolic $Q$-value of free neutron decay",
  uses: [
    "def:sector-labelled-mass",
    "def:typed-crossing-operator",
    "rem:energy-scale-planck",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): KMS relation $\\mathrm{tr}(K F X) = q^{-2}\\,\\mathrm{tr}(K X F)$: `lower_kms`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Pivotal trace $[2]_q^3$: `pivot_trace_three`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Bar image of the $\\beta^-$ relation: `QOU.Nuclear.PivotVertex.pivot_conj_lower`, `bar_lower_eq_raise_coeff`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Trace on $W_{\\mathfrak{n}}$: `epsFlavourV3_eq_neg_h_trace`." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): Conjecture C1 is the Lean class `DecayFunctionalIsWeightTrace`; the theorem is `QOU.QBeta.DecayConjectures.sectorDecay_isWeightTrace`; the isospin-commutator form is `QOU.QBeta.FlavourDecayIsospinCommutator.isWeightTrace_iff_eq_epsIso`." },
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner, 2026-12-07: \"check didnt miss a non-comm factor somewhere\" then \"lean prove, update siblings, paper and comptute\". Added the comparison section on the pivot past the weak vertex: $K F K^{-1} = q^{-2} F$ and the three-strand pivotal trace $[2]_q^3$ (Lean `QOU.Nuclear.PivotVertex`, CommRing, sorry-free). Probe `computations/probes/pivot_vertex_qbeta/probe.py`. Comparison only; the scored cell is unchanged.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (Lean `commutant_trace_eq` in `QOU/BraidsAndKnots/NucleonIsospinExclusions.lean`)." },
    {
      kind: "caveat",
      date: "2026-05-24",
      body:
        "**Ansatz dependency flagged (PR #1127).** The relation " +
        "$\\mathfrak{Q}_\\beta = |\\Delta(\\mathrm{net})| \\cdot \\mathfrak{E}_0$ used in " +
        "this proposition is stated **\"by construction\"** in " +
        "[`pre-archimedean-derivation-chain.md`](../braids-and-knots/pre-archimedean-derivation-chain.md):391 " +
        "and is **not derived** from the canonical per-braid mass " +
        "formula ([`conj:per-braid-mass-tower`](../braids-and-knots/per-braid-mass-tower.md)), which uses " +
        "Markov-trace **weighted** sums (`tr_M(γ)=z`, `tr_M(σ_i)=z²`, " +
        "`tr_M(L_+)=z³`, …) — different from the unweighted `net` " +
        "sum used here. The +0.17% match between this proposition's " +
        "prediction (0.7836 MeV) and CODATA (0.7823 MeV) is either " +
        "(a) genuine N=0 brane-tower truncation residual, or " +
        "(b) numerical coincidence at $q_0 \\approx 1.110$ from a " +
        "wrong leading-order operator. **Resolution open**; see " +
        "[`docs/audits/2026-05-24-q-beta-net-ansatz-fitting-finding.md`](../../../docs/audits/2026-05-24-q-beta-net-ansatz-fitting-finding.md). " +
        "Until resolved, this block's claim **\"genuine prediction " +
        "from two leptonic inputs only\"** is **conditional on the " +
        "ansatz** $\\mathfrak{Q}_\\beta = |\\Delta(\\mathrm{net})| \\cdot \\mathfrak{E}_0$. " +
        "**Update 2026-11-15 (owner: replace convention-C values with convention-D values even where worse).** " +
        "The block now states the ruled base, the Markov trace at $z_D$, giving 0.4447 MeV (-43.16 %). " +
        "The unweighted `net` sum above is the trace at $z = 1$ and is kept only as retired Form A.",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body:
        "Owner card 2026-11-16 (prose + canonical E0). The element Delta is unchanged. E0 is now the tower-summed form of `computations/qbeta/qbeta_e0.py::canonical`, so the base moves 0.4447 -> 0.4491 MeV (-43.16% -> -42.59%). Added: the typed-crossing rule is labelled as the only u/d-breaking input (a definition; see #8111), a note that Delta has a sign-block part invisible to the convention-D trace, and the Form B paragraph no longer calls Form A an equivalent basis. Other blocks that still print 0.4447 MeV are not changed here.",
    },
    {
      kind: "status",
      date: "2026-11-16",
      body:
        "Owner ruling 2026-11-16: L+ and L- join the gamma-gamma word rule. The element Delta is therefore no longer guaranteed canonical, and 0.4491 MeV is provisional until the element is reselected over {V, V^-1, L+, L-} (bean qou-99qc).",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body:
        "Owner ruling 2026-11-20 (D1 = A, PR #8586): the SCORED $\\mathfrak{Q}_\\beta$ on the L2 scorecard is now the $T^3$ weight split of the $z_D$ trace on the gamma-gamma + reading-3 base $V^3 = (\\sigma_0\\sigma_1^{-1})^3$, " +
        "$|\\varepsilon_{\\mathrm{flavour}}(V^3)|\\,E_0 = 0.325433929$ MeV ($-58.402\\%$; tower $E_0$, proton $q_0$; Lean `QOU.QBeta.FlavourWeightSplit`). " +
        "The $\\Delta_S$ value 0.4491 MeV in this block is kept as a labelled UNSCORED history cell, as is the nuc11_interleaved cell (0.6519 MeV) the scorecard carried until this date. " +
        "D2 (same day): that number is $\\mathfrak{Q}_\\beta$, not $m_n - m_p$; under it $m_n - m_p = 0.8364$ MeV ($-35.3\\%$). The sign of the mass ordering stays open (bean qou-99qc).",
    },
  ],
  tags: [
    "beta-decay",
    "q-value",
    "symbolic",
    "neutron",
    "typed-crossing",
    "prediction",
    "ansatz-dependent",
  ],
  computation: {
    engine: "python",
    script: "computations/codata_masses.py",
    witness: "computations/codata-masses.witness.json",
    status: "verified",
  },
});
