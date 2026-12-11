import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cottingham-np-split-comparison",
  title:
    "Relativistic elastic Born Cottingham self-energy, chiral magnetic-polarizability subtraction, and two-scale reconciliation with the Type-B strong nucleon split",
  interprets: "prop:cottingham-np-split",
  uses: [
    "prop:cottingham-np-split",
    "prop:type-b-higgs-pole-split",
    "prop:borromean-diquark-quadrupole-split",
    "rem:neutron-proton-cottingham-kms-comparison",
  ],
  cites: [
    "cottingham1963",
    "gasser-leutwyler1975",
    "walker-loud-carlson-miller2012",
    "walker-loud-carlson-miller-2012",
    "gasser-hoferichter-leutwyler-rusetsky-2020",
    "walker-loud-2019",
    "borsanyi-et-al-2015",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/cottingham_and_type_b_np_split_probe.py",
    witness: "computations/eightfold_way/cottingham-type-b-np-split.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "cottingham",
    "isospin",
    "diquark",
    "quadrupole",
    "type-b-hecke",
    "beta-decay",
    "comparison-boundary",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored zero-fit comparison witness (`computations/eightfold_way/cottingham-type-b-np-split.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, 2D `(Q, x)` vs 1D `(I_0, I_2)` discrepancy `5.11e-88 << 1e-80`, static dipole discrepancy `2.45e-14 MeV << 1e-10 MeV`) paired with Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamElasticBornReal.lean` (`cottingham_born_exact_asymptotics_and_bracket`) and conditional hypothesis `CottinghamTypeBNucleonSplitClass` (`conj:cottingham-np-split`) for bean `qou-w4m3` (`RT-04`, `RT-05`).",
    },
  ],
});
