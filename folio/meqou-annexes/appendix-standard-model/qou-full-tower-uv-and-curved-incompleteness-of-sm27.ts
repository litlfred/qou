import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.qou_full_tower_incompleteness_and_restrictions_package",
    validation: "leanok",
  },
  title:
    "Full-tower incompleteness of the $27$-term Physics Standard Model across $(2,1)$-hook two-doublet, higher-fold threshold, and local-$q(x)$ skein sectors, the winding-$9$ inequality of the odd ladder, and algebraic exclusion of tree-level $\\bar\\theta_{\\mathrm{QCD}} \\neq 0$",
  uses: [
    "prop:qou-flat-d4-operator-exhaustion",
    "meqou-foundations:def:aether-parameter",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-foundations:prop:kron-reduction",
    "thm:two-stage-weinberg-chiral-threshold-rg",
    "meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3",
    "meqou-foundations:prop:tetrahedral-drift-sweedler-euler",
  ],
  cites: [
    "amaldi-deboer-furstenau1991",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/sm_completeness_and_obstructions_probe.py",
    witness:
      "computations/standard_model/sm-completeness-and-obstructions.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:qou-full-tower-uv-and-curved-incompleteness-of-sm27"],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "type-b-hecke",
    "strong-cp",
    "three-generations",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "Statement reworded on the owner tap 2026-12-26 21:09:35Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMFqZW3vDETEpLa9njbVCoe7), verbatim option \"UV hook state, flag its mass\": H₂ is a non-carrier Hecke (2,1)-hook state in the UV, the electroweak doublet is the T(2,8) carrier of N12. No mathematical change. Former wording: \"at $M_{H_2}$):*\"; \"(cross-doublet equipartition portal):*\".",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ/ℂ`) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean` (`qou_full_tower_incompleteness_and_restrictions_package`, bundling `qou_minus_physics_sm27_type_b_second_doublet`, `qou_minus_physics_sm27_threshold_contact_jets`, `qou_minus_physics_sm27_local_q_skein_dispersion`, `qou_forbids_fourth_odd_torus_generation`, and `qou_forbids_nonzero_tree_theta_qcd`), with sibling `qou-full-tower-uv-and-curved-incompleteness-of-sm27.lean` and 85-dps suppression witness `computations/standard_model/sm-completeness-and-obstructions.witness.json` (bean qou-w8a4).",
    },
  ],
});
