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
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner, 2026-12-07: \"check didnt miss a non-comm factor somewhere\" then \"lean prove, update siblings, paper and comptute\". Added the comparison section on the pivot past the weak vertex: $K F K^{-1} = q^{-2} F$ and the three-strand pivotal trace $[2]_q^3$ (Lean `QOU.Nuclear.PivotVertex`, CommRing, sorry-free). Probe `computations/probes/pivot_vertex_qbeta/probe.py`. Comparison only; the scored cell is unchanged.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (Lean `commutant_trace_eq` in `QOU/BraidsAndKnots/NucleonIsospinExclusions.lean`)." },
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
