import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nonet-annular-singlet-and-borromean-discharge",
  of: "prop:nonet-annular-singlet-and-borromean-discharge",
  title:
    "Polynomial ring identities on $3 \\times 3$ cup-cap operators, radical-free $(8, 1)$ characteristic-polynomial factorization, dual-jet ring arithmetic, and $S^{(2,1)}$ Jucys--Murphy expansion",
  uses: [
    "prop:nonet-annular-singlet-and-borromean-discharge",
    "prop:meson-octet-decomposition",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.NonetAnnularSingletAndBorromeanDischarge.nonet_annular_singlet_and_borromean_discharge_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked item-by-item at Stage T2 over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean`: Item 1 via `annular_flavour_singlet_projector_and_octet_annihilation`; Item 2 via `annular_blob_nonet_dichotomy_breaks_mixing_unconstrained`; Item 3 via `dualJet_multiplicative_propagator_scale_eq_mP` and `s21_central_ribbon_twist_and_half_sq` (together with `borromeanDiquarkQuadrupoleSplit_of_jetBridge`); Item 4 via `annular_meridian_quadrupole_dressing_dichotomy`, bundled in `nonet_annular_singlet_and_borromean_discharge_package`.",
    },
  ],
});
