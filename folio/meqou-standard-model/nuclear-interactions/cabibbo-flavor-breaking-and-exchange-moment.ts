import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cabibbo-flavor-breaking-and-exchange-moment",
  lean: {
    ref: "qou:QOU.StandardModel.CabibboFlavorBreakingAndExchangeMagneticMoment.cabibbo_flavor_breaking_and_exchange_moment_package",
    validation: "leanok",
  },
  title:
    "Pre-fibre $\\mathrm{SU}(3)_F$ Ademollo--Gatto $q$-octet Cayley Cabibbo dressing and Siegert--Miyazawa two-body exchange magnetic-current split",
  uses: [
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:hecke-normal-form",
    "prop:meson-octet-decomposition",
    "def:constituent-magnetic-moment",
    "prop:magnetic-axial-joint-closure",
    "prop:borromean-diquark-quadrupole-split",
  ],
  cites: [
    "ademollo-gatto1964",
    "cabibbo1963",
    "gellmannoakesrenner1968",
    "siegert1937",
    "miyazawa1951",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/cabibbo_flavor_breaking_and_exchange_moment_probe.py",
    witness:
      "computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:cabibbo-flavor-breaking-and-exchange-moment"],
  tags: [
    "cabibbo",
    "ademollo-gatto",
    "su3-flavor",
    "magnetic-moment",
    "siegert-theorem",
    "exchange-current",
    "hecke-algebra",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-08",
      body:
        "Proved at Stage T2 over arbitrary `[CommRing R]` and `[IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`, `outside boundary: 0`) in `QOU/StandardModel/CabibboFlavorBreakingAndExchangeMagneticMoment.lean` (`ademollo_gatto_unitary_sos`, `ademollo_gatto_first_order_vanishes`, `ademollo_gatto_commutator_sum_rule`, `ademollo_gatto_le_one`, `qOctet_and_qInteger_identities`, `flavorContrast_properties`, `cabibbo_su3_cayley_unitarity`, `cabibbo_su3_cayley_ordered_enhancement`, `siegert_charge_vs_magnetic_exchange`, `miyazawa_spinFlavour_expectations`, `miyazawa_expectations_commRing`, `h3_diquark_pole_commutator_traces`, `isoscalar_and_axial_invariant_under_exchange`, `two_body_resolves_both_close_iff`, `miyazawa_depleted_ratio_bounds`, `weakAxialDepletion_consequences`, `cabibboFlavorBreakingAndExchangeMoment_consequences`, `cabibboFlavorBreakingAndExchangeMoment_consistent`, and bundled package `cabibbo_flavor_breaking_and_exchange_moment_package`). Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64) in `computations/probes/cabibbo-flavor-breaking-and-exchange-moment-probe.witness.json` for bean `qou-ac7c`.",
    },
  ],
});
