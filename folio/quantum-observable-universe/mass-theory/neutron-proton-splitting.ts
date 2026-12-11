import { remark } from "../../schema/builders";

/**
 * Neutron-proton mass splitting from quark crossing change.
 */
export default remark({
  label: "rem:neutron-proton-splitting",
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean strengthened (agent:strengthen-2026-12-11): the traced volumes are now built from the quark words, not taken as parameters. In QOU/LiftingDescent/neutron_proton_splitting.lean, tracedVolumeUud / tracedVolumeUdd are Σ_i log|V̂_i| over the convention-D cleared transfer matrices of PhysicsProofGapsClosure §1 (fourM0Uud, twoM1Uud, fourM0Udd, twoM1Udd) at z = q³/(q²+1); tracedVolumeUud_eq, tracedVolumeUdd_eq give the closed forms; tracedVolume_sub the difference log[q²(q⁴+q²+2)(q⁴+1)/(q²+1)³]; tracedVolume_order proves Φ(udd) ≤ Φ(uud) for q ≥ 1 with equality iff q = 1; neutron_proton_splitting_from_words gives the splitting, its non-negativity, and positivity iff α > 0 and q > 1. Lean ref moved to the word-level theorem. Archimedean (ℝ, Real.log); the closed forms rest on the ring-level conventionD_quark_traced_volumes_closed_form. The binding scale α = m_e·8G stays a free symbol." },
    { kind: "status", date: "2026-12-11", body: "Lean made symbolic (owner ruling 2026-12-11, verbatim option \"Symbolic + remark (Recommended)\"): the pinned decimals (alpha = 3.7449, Phi(uud) = -0.6149, Phi(udd) = -0.8964, class NeutronProtonSplittingNumerics) are gone; QOU.Torsion.neutron_proton_splitting_traced_volume proves, over any linearly ordered commutative ring, that for alpha ≥ 0 and Phi(udd) ≤ Phi(uud) the splitting is alpha·(Phi(uud) - Phi(udd)), non-negative, and positive iff alpha > 0 and the volumes differ. The theorem was renamed from QOU.Torsion.neutron_proton_splitting, which clashed with the theorem of that name in knots-particles-confinement/categorical-neutron.lean; the lean ref was also wrong (QOU.LiftingDescent.*). The numbers and the CODATA comparison are in rem:neutron-proton-mass-splitting-comparison, which already held them. Once symbolic the theorem is elementary (opening an absolute value)." },
    { kind: "note", date: "2026-12-07", body: "Reclassified from a proposition to a remark: its only support is a fit or a comparison with measured data, so it is not proved (owner card 2026-12-07, thread \"Write mass-theory narrative proofs\")." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): the Lean formalization states only the model value." },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**CODATA comparison moved out of Lean (owner decision, bean " +
        "`neutron_proton_splitting`).** The Lean theorem now states only the " +
        "model value `α·|Φ(udd) − Φ(uud)| = 3.7449·0.3476 = 1.30172724`; the " +
        "CODATA-tolerance conjunct and `codataNeutronProtonSplittingMeV` are " +
        "removed. The comparison (+0.65 % vs CODATA 2022 1.29333378 MeV; the " +
        "old prose said 0.63 % and the old Lean said 0.68 % against the " +
        "rounded 1.293) is in the block's comparison paragraph.",
    },
    {
      kind: "status",
      date: "2026-11-15",
      body:
        "**Convention C replaced by convention D (owner ruling 2026-11-15: " +
        "replace convention-C values with convention D even if worse).** The " +
        "Phi pins were computed with z = 4993/10000 (rounded convention-C " +
        "sqrt(q)/(q+1)). Recomputed at 50 dps with z = q^3/(q^2+1) at the " +
        "proton q0, all-pairs strand reading of level1-qvalues.py: " +
        "Phi(uud) = -0.6148859839, Phi(udd) = -0.8963949769, |dPhi| = " +
        "0.2815089929, model value 1.0542 MeV, -18.49 % vs CODATA 2022. The " +
        "adjacent-crossing reading (pn_splitting_proof_provenance_probe.py) " +
        "gives -2.875 % under D but does not reproduce the old neutron value, " +
        "so the all-pairs reading is kept. The C figure (+0.65 %) stays in " +
        "the prose only as a labelled historical comparison.",
    },
    {
      kind: "status",
      date: "2026-08-14",
      body:
        "**Lean carrier restructured — sorry-free (bean `qou-octr`, PR #5019).** " +
        "The flat exact-equality conjunct `m_n − m_p = α·|Φ(udd) − Φ(uud)|` was " +
        "refutable as written (`neutron_proton_splitting_unconstrained_false`) " +
        "and violated the §7ab approximation convention (the block claims ≈ " +
        "with tolerance, never exact =). Now: the corpus values of α, Φ(uud), " +
        "Φ(udd) are provenance-cited hypothesis pins " +
        "(`NeutronProtonSplittingNumerics`; provenance " +
        "`docs/audits/2026-07-11-quark-volume-provenance.md`), and the CODATA " +
        "agreement (0.68 % < 1 %) is derived from them by arithmetic, " +
        "lean-direct exit 0. Open remainder: port the exact closed-form " +
        "traced-volumes to Lean so the pins become theorems.",
    },
  ],
  lean: { ref: "qou:QOU.Torsion.neutron_proton_splitting_from_words", validation: "not_checked" },
  computation: {
    engine: "python",
    script: "computations/markov_free_energy_qvalues.py",
    witness: "computations/markov-free-energy-qvalues.witness.json",
    status: "verified",
  },
  title: "Neutron--proton mass splitting",
  uses: ["thm:wedderburn-mass-formula"],
});
