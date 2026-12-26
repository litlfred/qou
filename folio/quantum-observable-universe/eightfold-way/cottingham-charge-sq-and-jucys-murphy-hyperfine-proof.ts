import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cottingham-charge-sq-and-jucys-murphy-hyperfine",
  of: "thm:cottingham-charge-sq-and-jucys-murphy-hyperfine",
  title:
    "Polynomial charge-polarization expansion, monoid braid-word associativity, six-basis $H_3(R, q)$ centralizer verification, and ordered-ring Laurent inequalities",
  uses: [
    "thm:cottingham-charge-sq-and-jucys-murphy-hyperfine",
    "prop:nonet-annular-singlet-and-borromean-discharge",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.CottinghamChargeSqAndJucysMurphyHyperfine.heavy_meson_hyperfine_gap_ordering_and_cross_ratio",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-17",
      body: "Machine-checked clause-by-clause in `QOU/EightfoldWay/CottinghamChargeSqAndJucysMurphyHyperfine.lean`: Clause 1 via `three_body_charge_polarization_identity`, `proton_neutron_charge_sq_one_body_and_two_body_asymmetry`, and `cottingham_em_shift_strictly_negative_on_neutron_minus_proton`; Clause 2 via `cottingham_strong_isospin_sign_opposition_and_chiral_crossing` and `cleared_cottingham_kaplan_manohar_ratio_bridge`; Clause 3 via `braid_jucys_murphy_commute`, `H3Elem.jucys_murphy_sum_and_product_central`, and `jucys_murphy_young_content_spectrum_all_irreps`; Clause 4 via `heavy_meson_hyperfine_gap_ordering_and_cross_ratio`.",
    },
  ],
});
