import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-kms-passivity-and-neutron-lifetime",
  lean: {
    ref: "qou:QOU.PredictedSpectra.weak_kms_passivity_and_neutron_lifetime_full",
    validation: "leanok",
  },
  title:
    "Reflection-depleted axial coupling, unitary Cayley Cabibbo weight, KMS ground-state passivity, and conditional neutron lifetime",
  uses: [
    "def:aether-parameter",
    "def:Q-value-transition",
    "def:beta-decay-skein",
    "def:hadron-half-life",
  ],
  cites: [
    "pusz-woronowicz1978",
    "feshbach1958",
  ],
  computation: {
    engine: "python",
    script:
      "computations/probes/weak_kms_passivity_couplings_and_tau_n_probe.py",
    witness:
      "computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:weak-kms-passivity-and-neutron-lifetime"],
  tags: [
    "beta-decay",
    "axial-coupling",
    "cabibbo-angle",
    "kms-passivity",
    "proton-stability",
    "neutron-lifetime",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Restated (owner card 2026-12-11, \"Apply all\"): item 4 now carries the radiative factor r_rad = (1 + delta_R')(1 + Delta_R^V) > 0 (Lean radCorr, radCorr_pos in NeutronLifetimeWeakBridgeClass) in the rate relation and the conclusion; the empirical table and the order-of-magnitude paragraph moved to a measured-comparison remark outside the statement (its lifetime rows take r_rad = 1).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Result-completeness drain: lean.ref now points at the sibling bundle `weak_kms_passivity_and_neutron_lifetime_full`, which checks every listed identity (skein excess, g_A closed form and bar invariance, cleared Cayley normalisation and Padé inversion, passivity, Γ_p = 0, and the item-4 bridge). Item 4 now states the radiative factor r > 0 that the Lean rate law carries (hidden hypothesis made explicit). The numerical comparison moved to rem:weak-kms-neutron-lifetime-comparison.",
    },
    {
      kind: "status",
      date: "2026-12-02",
      body:
        "Proved sorry-free over `[CommRing R]`, `[Field F]`, and `[IsStrictOrderedRing R]` (`0` `ℝ`, `0` custom axioms, `0` global instances) in `QOU/StandardModel/WeakDecayKMSPassivityAndCouplings.lean` (`qTwoUnit_sq_sub_one`, `axial_reflection_depletion_cleared`, `gAZero_eq_five_thirds_qThree_div_qTwo_sq`, `cabibbo_cayley_unitarity`, `isPassive_groundState`, `proton_groundState_exact_stability`, plus `§3b-cond` hypothesis classes `WeakAxialAndCabibboCayleyClass` and `NeutronLifetimeWeakBridgeClass` with constructive `ℚ` consistency witnesses). Certified 85-dps proton-pinned evaluation in `computations/probes/weak-kms-passivity-couplings-and-tau-n-probe.witness.json`.",
    },
  ],
});
