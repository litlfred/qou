import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cottingham-np-split",
  of: "prop:cottingham-np-split",
  title:
    "Proof of the diquark squared-charge quadrupole $S_3$ cancellation, $\\mathrm{SU}(6)$ spin--flavour polarization contrast, Pell-hyperbola Euclidean Cottingham reduction, and $O(Q^{-11})$ dipole power counting",
  uses: [
    "prop:cottingham-np-split",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "prop:type-b-higgs-pole-split",
    "prop:borromean-diquark-quadrupole-split",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.diquark_quadrupole_and_cottingham_type_b_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean`: Item 1 via `qIsoCleared_full_S3_trace_zero`; Item 2 via `su6_spin_flavor_weighted_contrast` and `su6_unpolarized_flavor_contrast_zero` (with `qIsoCleared_eq_chargeQuad_on_quark_alphabet` bridging to `#13268`); Item 3 via `cottingham_angular_partial_fraction`, `cottingham_pell_hyperbola_identities`, and `ghlr_sub_wlcm_born_cleared_eq_pauli_f2`; Item 4 via `cottingham_uv_power_counting_cleared`.",
    },
  ],
});
