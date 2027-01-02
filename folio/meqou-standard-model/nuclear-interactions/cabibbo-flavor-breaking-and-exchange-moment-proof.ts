import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cabibbo-flavor-breaking-and-exchange-moment",
  of: "prop:cabibbo-flavor-breaking-and-exchange-moment",
  title:
    "Proof of the pre-fibre $\\mathrm{SU}(3)_F$ Ademollo--Gatto $q$-octet Cayley Cabibbo dressing and Siegert--Miyazawa two-body exchange magnetic-current split",
  uses: [
    "prop:cabibbo-flavor-breaking-and-exchange-moment",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:meson-octet-decomposition",
    "def:constituent-magnetic-moment",
    "prop:magnetic-axial-joint-closure",
    "prop:borromean-diquark-quadrupole-split",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment.cabibbo_flavor_breaking_and_exchange_moment_package",
    validation: "leanok",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved item-by-item at Stage T2 over `[CommRing R]` (`0` `sorry`, `0` `Matrix`, `0` radicals, standard axioms only) in `QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean`: Item 1 via `ademollo_gatto_unitary_sos` and `ademollo_gatto_first_order_vanishes`; Item 2 via `qOctet_and_qInteger_identities` and `cabibbo_su3_cayley_unitarity`; Item 3 via `siegert_charge_vs_magnetic_exchange`, `miyazawa_spinFlavour_expectations`, and `miyazawa_expectations_commRing`; Item 4 via `h3_diquark_pole_commutator_traces` and `isoscalar_and_axial_invariant_under_exchange`.",
    },
  ],
});
