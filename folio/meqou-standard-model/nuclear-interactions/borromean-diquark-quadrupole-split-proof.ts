import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-diquark-quadrupole-split",
  of: "prop:borromean-diquark-quadrupole-split",
  title:
    "Proof of the pre-fibre $H_3(q)$ Borromean diquark polarization split, Jucys--Murphy central $(2,1)$ reduction, trace-free quark charge quadrupole contraction, and $q^{-1/2}$ framing separation",
  uses: [
    "prop:borromean-diquark-quadrupole-split",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:neutron-proton-isospin-two-row-em-bridge",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.BorromeanDiquarkQuadrupoleSplit.borromean_diquark_quadrupole_split_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/Nuclear/BorromeanDiquarkQuadrupoleSplit.lean`: Item 1 via `borromeanV_coords`, `borromeanV2_coords`, `borromeanV3_coords`, `borromeanV3_sub_one_eq`, `jm₂_comm_jm₃`, `jmSum_central`, `centralProj21_central`, `centralProj21_sq`, `centralProj21_annihilates_borromeanV_quadratic`, and `centralProj21_borromeanV3_reduction`; Item 2 via `chi1D_borromeanV3`, `chi21R_borromeanV_and_V3`, `diquarkProj_laws`, and `chi21R_diquarkContrast_borromeanV3`; Item 3 via `chargeQuad_hypercharge_invariant`, `chargeQuad_bulk_cancel_and_em_contrast`, `qCartanQuad_flavour_diagonalization`, and `su6_spin_flavour_borromean_contraction`; Item 4 via `ribbon_ratio_and_framing_separation`.",
    },
  ],
});
