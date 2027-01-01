import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-stage-weinberg-chiral-threshold-rg",
  of: "thm:two-stage-weinberg-chiral-threshold-rg",
  title:
    "Proof of pre-fibre two-stage projective Weinberg threshold matching, Left--Right braided parity coupling-triangle shift, and fixed-$\\mathcal{F}t$ neutron-lifetime axial discriminator",
  uses: [
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-standard-model:prop:magnetic-axial-joint-closure",
    "meqou-standard-model:conj:weinberg-angle-categorical",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.TwoStageWeinbergThresholdRG.two_stage_weinberg_threshold_rg_package",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.py",
    witness:
      "computations/standard_model/weinberg_table37c_rg_and_321_audit_probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/StandardModel/TwoStageWeinbergThresholdRG.lean`: Item 1 via `gqw_two_stage_threshold_identity`; Item 2 via `sm_and_lr_cleared30_beta_identities`; Item 3 via `two_stage_coupling_triangle_shift_law`; Item 4 via `fixed_ft_neutron_rate_axial_discriminator`.",
    },
  ],
});
