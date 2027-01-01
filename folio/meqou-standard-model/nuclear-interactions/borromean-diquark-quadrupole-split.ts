import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-diquark-quadrupole-split",
  lean: {
    ref: "qou:QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.borromean_diquark_quadrupole_split_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre $H_3(q)$ Borromean diquark polarization split, Jucys--Murphy central $(2,1)$ reduction, trace-free quark charge quadrupole contraction, and $q^{-1/2}$ framing separation",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:neutron-proton-isospin-two-row-em-bridge",
  ],
  cites: ["hoefsmit1974", "wenzl1988"],
  computation: {
    engine: "mpmath",
    script: "computations/probes/borromean_diquark_quadrupole_split_probe.py",
    witness:
      "computations/probes/borromean-diquark-quadrupole-split-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:borromean-diquark-quadrupole-split"],
  tags: [
    "hecke-algebra",
    "jucys-murphy",
    "isospin",
    "diquark",
    "quadrupole",
    "wedderburn",
    "beta-decay",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` radicals, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean` (`borromeanV3_sub_one_eq`, `jm₂_comm_jm₃`, `jmSum_central`, `centralProj21_central`, `centralProj21_factored`, `chi3_centralProj21`, `chi111_centralProj21`, `centralProj21_sq`, `centralProj21_annihilates_borromeanV_quadratic`, `centralProj21_borromeanV3_reduction`, `chi1D_borromeanV3`, `chi21R_borromeanV_and_V3`, `borromean_trace_factor_cleared`, `diquarkProj_laws`, `chi21R_diquarkContrast_borromeanV3`, `borromeanSplitNum_q_form`, `chargeQuad_hypercharge_invariant`, `chargeQuad_bulk_cancel_and_em_contrast`, `qCartanQuad_flavour_diagonalization`, `su6_spin_flavour_borromean_contraction`, `ribbon_ratio_and_framing_separation`, `strong_pos_and_quadrupole_neg`, `nucleonSplitScale_of_borromeanDiquarkQuadrupole`, and bundled package `borromean_diquark_quadrupole_split_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/borromean-diquark-quadrupole-split-probe.witness.json` for bean `qou-5p2n`.",
    },
  ],
});
