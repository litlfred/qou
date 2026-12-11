import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cottingham-inelastic-breit-darwin",
  of: "prop:cottingham-inelastic-breit-darwin",
  title:
    "Proof of the natural-unit $(\\hbar c)^3$ magnetic-polarizability Cottingham subtraction, spin-2 Compton cancellation, $\\mathrm{SU}(6)$ Breit--Darwin hyperfine mass-recoil, and relativistic Foldy--Darwin finite-radius dilution",
  uses: [
    "prop:cottingham-inelastic-breit-darwin",
    "def:constituent-magnetic-moment",
  ],
  lean: {
    ref: "qou:QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin.cottingham_inelastic_and_breit_darwin_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean`: Item 1 via `polarizability_dipole4_and_wlcm_dipole3_cleared`; Item 2 via `glr_spin2_wilson_cancellation`; Item 3 via `su6_hyperfine_unlike_pair_cancellation`, `breit_darwin_first_order_hyperfine_recoil`, `breit_em_hyperfine_nucleon_contrast`, and `constituent_kinetic_recoil_cleared`; Item 4 via `foldy_darwin_recoil_identities`.",
    },
  ],
});
