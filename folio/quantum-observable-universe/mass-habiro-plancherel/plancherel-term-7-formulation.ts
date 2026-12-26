import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:plancherel-term-7-formulation",
  tracking: ["qou-j4cz"],
  title:
    "Universal residue at curvature-rank $k \\geq 4$ (Molien-weighted log functional)",
  lean: {
    ref: "qou:QOU.WedderburnMass.PlancherelTerm7.plancherel_term_7_rescaling",
    validation: "not_checked",
  },
  uses: [
    "prop:spectral-sequence-collapse",
    "prop:molien-weight-probability",
    "prop:cell-depth-truncation",
    "def:deep-block-trace-mass",
    "prop:plancherel-term-7-rescaling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Restated with the owner's definition B (card 2026-12-26 08:15Z, option \"B: log of the deep-block trace\", bean qou-j4cz): m^{>=4}_tau(x) = log|tau(E_{>=4} x)| (def:deep-block-trace-mass), one grading a(lambda) = sum_i C(lambda_i, 2) for Phi_k and E_k (the grading of the cell-depth idempotents; the old Lean docstring used height - 1), block value tau(e_lambda x), and alpha fixed to 1/W_{>=4} by rescaling. prop:plancherel-term-7-rescaling proves that and refutes the restated identity for n >= 5 on one-signed arguments (Lean: every one-signed argument at n = 5; that x = 1 is one, tau(e_lambda) = w_lambda > 0, is a prose step resting on ocneanuWeight_zero_eq_molienWeight and molienWeight_pos). Kept as a conjecture with the counterexample as a remark: retirement needs the owner's consent. lean.ref retargeted from the def QOU.WedderburnMass.plancherel_term_7 (dim_q^2 weight, height - 1 grading) to the theorem plancherel_term_7_rescaling; the old sibling .lean is in fsh-guts under retired-blocks/mass-habiro-plancherel-2026-12-26.",
    },
    { kind: "note", date: "2026-12-26", body: "Relocated from prose (restatement under definition B): original wording: \"There is a constant $\\alpha$, independent of the knot $\\mathcal{K}$ and of $\\mathcal{T}$, such that the high-tower part of the mass functional, $\\mathfrak{m}^{\\geq 4}_{q,\\mathcal{K}}(\\mathcal{T})$ (the mass functional minus its contributions from the strata $k \\leq 3$), is ... $= \\alpha \\cdot \\sum_{k \\geq 4}\\Phi_k$. The proposed value of the constant is $\\alpha = m_e \\cdot 8G$. It is a physical normalisation and is not part of the conjecture's formal content.\" Rescaling now forces alpha = 1/W_{>=4}." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split per bean qou-j4cz: positivity and normalisation of the Molien weight are now prop:molien-weight-probability, proved in Lean (QOU.MassTheory.MolienWeightProbability; the Molien-weighted Phi_k is molienPhi there). The extraction claim stays a conjecture, stated with an unspecified constant alpha; the value m_e 8G is a proposed physical normalisation outside the formal statement.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1), tracked by qou-j4cz. No theorem states the claim: the Lean plancherel_term_7 is a def over abstract blocks with the dim_q^2/[n]! weight, not the Molien weight of the statement, and alpha = m_e 8G is a physical constant. The prf: block is kept as a sketch.",
    },
    { kind: "note", date: "2026-12-03", body: "Moved from the prose by the old-language sweep (#11104): the functional was formerly defined against $\\dim_q^2 V_\\lambda/[n]_q!$ and now uses the Molien weight." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration plancherel_term_7 is a definition of the sum of curvature-rank log functionals over $k \\ge 4$; no property of the residue functional stated in the proposition is formalised." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **One caution on citing the identity.** `molienSum_eq_qFactorial` is $" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): it remains valid within a single $n$, by `QOU.BraidKnot.WLambdaNormalizationInvariance.ratio_invariant`." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Measurements: [`2026-09-04-plancherel-convention-gap.md`](../../../docs/audits/2026-09-04-plancherel-convention-gap.md); producers [`probes/molien_feray_meliot_bridge_probe.py`](../../../computations/probes/molien_feray_meliot_bridge_probe.py), [`probes/plancherel_deformation_uniqueness_probe.py`](../../../computations/probes/plancherel_deformation_uniqueness_probe.py), [`audits/w_lambda_family_consumer_audit.py`](../../../computations/audits/w_lambda_family_consumer_audit.py); registry [§B-norm](../../../docs/coordination/trace-convention-registry.md)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): So [`fr_pullback_k3_test.py`](../../../computations/fr_pullback_k3_test.py) computes and reports **both arms**, Molien primary." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): All six candidates in [`beta_ew_delta_I_321_and_wedderburn.py`](../../../computations/beta_ew_delta_I_321_and_wedderburn.py) are ratios" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): Measured instances: [`probes/deuteron_fpn_wlambda_wiring.py`](../../../computations/probes/deuteron_fpn_wlambda_wiring.py) and [`yekutieli_volume_join.py`](../../../computations/yekutieli_volume_join.py)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): $\\tau(T_w) = \\delta_{w,1}$: `QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight` identifies the Ocneanu weight at $z = 0$ with the Molien weight, and `QOU.SchurWeyl.sum_dim_molienWeight_eq_one` is the normalisation $\\tau(1) = 1$." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (at $n = 4$, `QOU.QBeta.MolienJonesMarkovN4.n4_markov_normalisation`)" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): of `QOU.QBeta.MolienJonesMarkovN3` and `QOU.QBeta.MolienJonesMarkovN4`, a generating function" },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body: "Restated on owner approval from the Molien critical analysis: normalisation is shared by every Markov trace, so the distinguishing property is the z = 0 symmetrising trace; the κ-forcing scan over c ∈ [−3,3] replaced by the n = 2 argument; the n ≤ 9 Féray–Méliot check replaced by the hook-sum identity; the unreproduced \"≈ 0.457 at n = 6\" replaced by measured values (0.922 at q₀, 0.061 at q = 2, balanced convention); \"Molien\" disambiguated; Wenzl-family remark added. Steinberg's coinvariant theorem is named in prose; no bibliography key exists for it yet.",
    },
    {
      kind: "note",
      body: "An earlier version of the citation-caution paragraph wrote the Molien weight without the q^{-κ_λ} factor.",
    },
    {
      kind: "status",
      date: "2026-09-05",
      body:
        "**Weight family fixed to Molien.** The functional was defined " +
        "against `dim_q^2/[n]_q!` until this date; the replacement to " +
        "`f^lambda q^{-kappa} dim_q/[n]_q!` follows an owner ruling on " +
        "bean `qou-oots`. The two are not one normalisation apart — they " +
        "differ by up to 1831x per partition at n = 9 (= A = 3). The " +
        "requirement set R1/R2/R3 does NOT separate Molien from " +
        "`dim_q^2/D^2` (R2 asks only that the normaliser be " +
        "n-independent, and both satisfy it), so the second is retained " +
        "as a labelled comparison arm rather than dropped, and " +
        "`fr_pullback_k3_test.py` reports both. The two arms DISAGREE on " +
        "the best k=3 knot: Molien ranks 5_2 (+21.4%, with 6_1 worse " +
        "than baseline), `dim_q^2/D^2` ranks 6_1 (+1.7%).",
      see: "computations/fr_pullback_k3_test.py",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module `mass-habiro-plancherel/plancherel-term-7-formulation.lean` " +
        "uses `Real.exp`, `Real.log`. These are real-analytic constructs " +
        "with no generic-`CommRing` counterpart, so the `ℝ` " +
        "specialisation is forced by the statement itself rather than " +
        "chosen. The block therefore sits on the archimedean side of the " +
        "§7c wall by construction.",
    },
  ],
});
