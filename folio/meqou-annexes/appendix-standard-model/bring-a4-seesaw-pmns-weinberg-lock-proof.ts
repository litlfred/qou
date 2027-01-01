import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-a4-seesaw-pmns-weinberg-lock",
  of: "thm:bring-a4-seesaw-pmns-weinberg-lock",
  title:
    "Proof of pre-fibre $\\Lambda^0 K^5$ Type-I seesaw splitting, radical-free tribimaximal projector decomposition, and charged-lepton skew-Cayley PMNS reactor--solar--Jarlskog transfer",
  uses: [
    "thm:bring-a4-seesaw-pmns-weinberg-lock",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "rem:lepton-word-gauge-ledger",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BringA4SeesawPMNS.bring_a4_seesaw_pmns_package",
    validation: "leanok",
  },
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/bring_ngen3_pmns_overlap_probe.py",
    witness:
      "computations/eightfold_way/bring-ngen3-pmns-overlap.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/StandardModel/BringA4SeesawPMNS.lean`: Item 1 via `even_exterior_k5_singlet_decomposition`, `nuR_majorana_sm_neutral_and_bl_charge_two`, and `seesaw_two_by_two_trace_det_and_splitting`; Item 2 via `a4_tbm_cleared6_projectors_complete_idempotent_orthogonal` and `a4_magic_vandermonde_orthogonality`; Item 3 via `charged_lepton_cabibbo_lifts_theta13`; Item 4 via `charged_lepton_tm2_solar_and_jarlskog_laws`.",
    },
  ],
});
