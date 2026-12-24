import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nonet-annular-singlet-and-borromean-discharge",
  lean: {
    ref: "qou:QOU.EightfoldWay.NonetAnnularSingletAndBorromeanDischarge.nonet_annular_singlet_and_borromean_discharge_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre annular-blob $\\mathrm{U}(1)_A$ meson-nonet dichotomy, first-order multiplicative Borromean propagator scale reduction, $S^{(2,1)}$ central ribbon twist, and annular meridian quadrupole holonomy",
  uses: [
    "prop:meson-octet-decomposition",
    "prop:borromean-decuplet",
    "prop:baryon-octet-decomposition",
  ],
  cites: [
    "martin-saleur1994",
    "temperley-lieb1971",
    "gellmann1962",
    "okubo1962",
    "jimbo1986",
    "cottingham1963",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/eightfold_nonet_annular_and_cottingham_np_probe.py",
    witness:
      "computations/probes/eightfold-nonet-annular-and-cottingham-np-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:nonet-annular-singlet-and-borromean-discharge"],
  tags: [
    "eightfold-way",
    "meson-nonet",
    "annular-temperley-lieb",
    "ozi-rule",
    "nucleon-mass-splitting",
    "jucys-murphy",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `Module`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports, `0` global instances on physical-bridge classes) in `QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean`: `annular_flavour_singlet_projector_and_octet_annihilation`, `annular_blob_flavour_rank_three_trace`, `annular_blob_nonet_dichotomy_breaks_mixing_unconstrained` (breaking `QOU.Eightfold.NonetMixingUnconstrained.mixing_unconstrained`), `dualJet_multiplicative_propagator_scale_eq_mP`, `s21_central_ribbon_twist_and_half_sq`, `BorromeanMultiplicativeJetBridgeClass` + `borromeanDiquarkQuadrupoleSplit_of_jetBridge` + `borromeanMultiplicativeJetBridgeClass_consistent` (reducing the external `Λ = m_p` scale premise of `BorromeanDiquarkQuadrupoleSplitClass`), `annular_meridian_quadrupole_dressing_dichotomy`, and bundled package `nonet_annular_singlet_and_borromean_discharge_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/eightfold-nonet-annular-and-cottingham-np-probe.witness.json`.",
    },
  ],
});
