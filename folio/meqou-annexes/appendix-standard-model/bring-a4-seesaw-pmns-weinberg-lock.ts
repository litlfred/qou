import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bring-a4-seesaw-pmns-weinberg-lock",
  lean: {
    ref: "qou:QOU.StandardModel.BringA4SeesawPMNS.bring_a4_seesaw_pmns_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre $\\Lambda^0 K^5$ Type-I seesaw splitting, radical-free tribimaximal projector decomposition, and charged-lepton skew-Cayley PMNS reactor--solar--Jarlskog transfer",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:gauge-action-groupoid",
    "prop:even-strand-generation",
    "rem:lepton-word-gauge-ledger",
  ],
  cites: [
    "minkowski1977",
    "harrison2002",
    "altarelli-feruglio2006",
    "ma-rajasekaran2001",
    "lam2008-horizontal-symmetry",
    "antusch-king2005-charged-lepton",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/standard_model/seesaw_pmns_weinberg_lock_probe.py",
    witness: "computations/standard_model/seesaw-pmns-weinberg-lock.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:bring-a4-seesaw-pmns-weinberg-lock"],
  tags: [
    "appendix",
    "standard-model",
    "neutrino",
    "seesaw",
    "pmns-mixing",
    "tribimaximal",
    "bring-curve",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ/ℂ`, `outside boundary: 0`) in `QOU/StandardModel/BringA4SeesawPMNS.lean` (`even_exterior_k5_singlet_decomposition`, `nuR_majorana_sm_neutral_and_bl_charge_two`, `seesaw_two_by_two_trace_det_and_splitting`, `seesaw_hierarchy_strict_suppression`, `a4_tbm_cleared6_projectors_complete_idempotent_orthogonal`, `a4_magic_vandermonde_orthogonality`, `charged_lepton_cabibbo_lifts_theta13`, `charged_lepton_tm2_solar_and_jarlskog_laws`, `bringA4SeesawPMNS_consequences`, `bringA4SeesawPMNS_consistent`, and bundled package `bring_a4_seesaw_pmns_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `selected = none`) in `computations/standard_model/seesaw-pmns-weinberg-lock.witness.json` for Wave-6B bean `qou-w6s6`.",
    },
  ],
});
