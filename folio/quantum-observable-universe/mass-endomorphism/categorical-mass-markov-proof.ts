import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-mass-markov",
  title: "Proof of Categorical mass as Markov trace",
  uses: ["prop:categorical-mass-markov", "thm:jones-markov-trace", "prop:quantum-schur-weyl-duality", "thm:hecke-radical-is-tl-kernel"],
  computation: {
    engine: "sympy",
    script: "computations/markov/markov_trace_canonical.py",
    // The body already told the reader to reproduce with this script. It just
    // could not be DECLARED, because the script emitted no witness -- so the
    // nine values in its convention C-vs-D table were traceable only by
    // coincidence, matching decimals in `alpha-k-jones-markov-h3` and
    // `gram-matrix-dual`, neither of which is what the block cites (qou-ft3p).
    witness: [
      "computations/markov/markov-trace-canonical.witness.json",
    ],
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Proof rewritten to prove the current statement (mass as a definition on H_n/rad; quotient, non-degeneracy, three-row radical, no bialgebra counit, framing-corrected Markov invariance). The former three-step chain (Step 1: mass integrand = identity under the hypothesis int_A = counit; Step 2: Jimbo/Turaev realisation; Step 3: mass = trace of cycle; Scope item 3 on the Drinfeld-Kohno/KZ holonomy at real q0 via Kohno Thm 1.2.8, 2.2.4 and Remark 1.3.14) argued from int_A = epsilon, which the statement now excludes (QOU.SchurWeyl.MarkovQuotientCounit.no_algHom_eq_quotTrace). The KZ holonomy discussion belongs with prop:drinfeld-kohno-theorem; recover it from git history of this file at qou bfcf998. Lean: TraceQuotGeneric.traceRadicalIdeal_eq_ker, traceQuotEquiv; MarkovQuotientCounit.wtrace_not_multiplicative, no_algHom_eq_quotTrace, singleLevelMass (sorry-free); MassTraceMarkovClass.holTrace_eq_of_markovEquiv for the class invariance." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Step 1 in `QOU.Torsion.MassTraceIdentity`, Step 2 in `QOU.Torsion.MassTraceMarkov`, on top of the Markov-trace arc `QOU.IwahoriHecke.{QTraceCyclic, MarkovPeel, NegativePeel, MarkovNormalized}`. The descent to braid classes is proved in `QOU.Torsion.MassTraceMarkovClass`: on\n\n (`QOU.QBeta.TemperleyLiebTower`, §T4). That\n\n (`QOU.Mass.KZUnitModulusPrune.exp_I_ne_real_gt_one`, proved). The real" },
    {
      kind: "refined-framing",
      date: "2026-08-09",
      body: "**Convention change, 2026-08-09 (owner ruling; bean `qou-wgta` item 19).**\nThis table published **convention C** ($z = 1/(q^{1/2}+q^{-1/2}) \\approx 0.499$),\nwhich has been excised. Measured at the proton pin $q_0 =\n1.1099785827513808\\ldots$, 12 significant figures:\n\n<!-- literal-source: C column is preserved history, no producer (qou-ft3p) -->\n| quantity | convention C (was) | convention D (now) |\n|:---|---:|---:|\n| $z$ | $0.499320334184$ | $0.612688037146$ |\n| $z^2$ | $0.249320796129$ | $0.375386630862$ |\n| $hz^2+z$ | $0.551443414318$ | $0.691166478358$ |\n| $4_1$ | $0.182304485938$ | $0.280195642273$ |\n\nThe **convention-C column has no producer by design**: C was excised by the\nowner ruling of 2026-08-09, so nothing in the repo computes it and no\nwitness can carry it. The **convention-D column is witnessed** by\n`computations/markov/markov-trace-canonical.witness.json` (6 assertions at\n$10^{-40}$) — the script this note already names below as the reproducer,\nwhich until now emitted no witness at all (bean `qou-ft3p`).\n\n$h$ is convention-independent. The $4_1$ closed form is new here: it was\n\"(see witness)\", and the witness held the C value. Reproduce with\n`python3 computations/markov/markov_trace_canonical.py`, whose prop-table\ncheck now gates at $10^{-40}$ rather than $10^{-9}$.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ## Role in the unified mass formula\n\nThis proposition supplies the $k = 0$ stratum of the curvature-rank decomposition ([unified mass formula](#conj:unified-curvature-rank-mass-formula)): $\\mathfrak{m}^{(0)}_{q,\\mathcal{K}}(1) = |\\!\\int_A\\! \\rho(\\beta_\\mathcal{K})|$ is the descended Frobenius integral, equal to $E_\\infty^{0,*}$ of the GB spectral sequence.\n\nThe integral $\\int_A \\rho(\\beta_\\mathcal{K})$ is **vortex-specific**, distinguishing $\\varrho_{\\mathfrak{p}}$ from $\\varrho_{\\mathfrak{n}}$ and capturing fine isotope variations. The vortex-independent constant offset is the Frobenius co-Casimir $m_e \\cdot \\tau(C_{\\dim_q})$ ([Frobenius universal](#thm:frobenius-codim-universal)). The full mass is:\n\n$$\n  \\mathfrak{m}_{q,\\mathcal{K}}\n  \\;=\\; \\sum_{k \\geq 0} \\alpha_k \\cdot \\mathfrak{m}^{(k)}_{q,\\mathcal{K}}(1)\n       \\;+\\; m_e \\cdot \\tau(C_{\\dim_q}),\n$$\n\nwith this proposition governing the $k = 0$ component." },
  ],
});
