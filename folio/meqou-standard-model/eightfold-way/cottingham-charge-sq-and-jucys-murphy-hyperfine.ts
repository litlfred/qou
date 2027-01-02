import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:cottingham-charge-sq-and-jucys-murphy-hyperfine",
  lean: {
    ref: "qou:QOU.EightfoldWay.CottinghamChargeSqAndJucysMurphyHyperfine.jucys_murphy_young_content_spectrum_all_irreps",
    validation: "leanok",
  },
  title:
    "Three-quark charge-square polarization, strictly negative Cottingham electromagnetic neutron--proton shift versus chiral strong-isospin opposition, universal braid Jucys--Murphy commutativity $[J_2, J_3] = 0$, and $H_3(R, q)$ Young-content eigenvalues",
  uses: [
    "meqou-foundations:def:aether-parameter",
    "def:labelled-mass-trace",
    "prop:meson-octet-decomposition",
    "prop:baryon-octet-decomposition",
    "prop:nonet-annular-singlet-and-borromean-discharge",
  ],
  cites: ["cottingham1963", "kaplan-manohar1986", "jucys1974", "murphy1992", "kazhdan-lusztig1979", "de-rujula-georgi-glashow1975", "leutwyler1996-ratios"],
  computation: {
    engine: "mpmath",
    script:
      "computations/eightfold_way/sm_wall4_cottingham_jm_hyperfine_probe.py",
    witness:
      "computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:cottingham-charge-sq-and-jucys-murphy-hyperfine"],
  tags: [
    "eightfold-way",
    "nucleon-mass-splitting",
    "cottingham-formula",
    "jucys-murphy",
    "hyperfine-splitting",
    "young-tableaux",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked over `[Monoid M]`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `[Field]`, `0` `Matrix`, `0` `classical`, `0` `ℝ`/`ℂ` imports) in `QOU/EightfoldWay/CottinghamChargeSqAndJucysMurphyHyperfine.lean`: `three_body_charge_polarization_identity`, `proton_neutron_charge_sq_one_body_and_two_body_asymmetry`, `cottingham_em_shift_strictly_negative_on_neutron_minus_proton`, `cottingham_strong_isospin_sign_opposition_and_chiral_crossing`, `cleared_cottingham_kaplan_manohar_ratio_bridge`, `braid_jucys_murphy_commute`, `H3Elem.jucys_murphy_sum_and_product_central`, `h3_irreps_are_unital_algebra_homomorphisms`, `jucys_murphy_young_content_spectrum_all_irreps`, and `heavy_meson_hyperfine_gap_ordering_and_cross_ratio`, with zero-instance premise carriers `CottinghamIntraNucleonScale4BPremise` and `HeavyMesonJucysMurphyHyperfine4CPremise`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `0` fitted parameters) in `computations/eightfold_way/sm-wall4-cottingham-jm-hyperfine.witness.json` (audit: `docs/audits/2026-12-17-sm-wall4-cottingham-jm-hyperfine.md`).",
    },
  ],
});
