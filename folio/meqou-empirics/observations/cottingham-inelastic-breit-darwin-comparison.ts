import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cottingham-inelastic-breit-darwin-comparison",
  title:
    "Archimedean dipole-cutoff polarizability integrals, zero-fit dispersive subtraction analysis, and sub-$2.5\\;\\mathrm{keV}$ relativistic recoil closure of $\\Delta m_{np}$",
  interprets: "meqou-standard-model:prop:cottingham-inelastic-breit-darwin",
  uses: ["meqou-standard-model:prop:cottingham-inelastic-breit-darwin"],
  cites: [
    "cottingham1963",
    "de-rujula-georgi-glashow1975",
    "walker-loud-carlson-miller-2012",
    "gasser-hoferichter-leutwyler-rusetsky-2020",
    "gasser-leutwyler-rusetsky-2020-epjc",
    "gasser-leutwyler-rusetsky2021-plb",
    "borsanyi-et-al-2015",
    "codata2022",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/cottingham_inelastic_polarizability_probe.py",
    witness: "computations/eightfold_way/cottingham-inelastic-polarizability.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  tags: [
    "cottingham",
    "polarizability",
    "hyperfine",
    "isospin",
    "comparison-boundary",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Owner card 2026-12-11, verbatim \"Extend the Dec 7 rule to all\": the cited Lean is restated symbolic in q (and in the masses); its q0-window, decimal-q0 and measured-mass enclosures are retired to fsh-guts (retired-lean/q0-windows-2026-12-11). The evaluation at q_0 stays in prose (Evaluation at q0), with no Lean." },
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "85-dps proton-anchored zero-fit comparison witness (`computations/eightfold_way/cottingham-inelastic-polarizability.witness.json`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64, `selected = 'none'`) paired with single-theorem Stage-T5 Archimedean companion `QOU/Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal.lean` (`cottingham_inelastic_dipole_integrals_and_sub_kev_enclosure`, `debt: 0`, symbolic identities only since 2026-12-11) for bean `qou-w5m4`; the witness closes `Delta m_np` within `-2.103 keV` (`-0.163%`, `m_n` `-2.24 ppm`) on Pathway B (4-Compton Foldy-Darwin recoil) and `+0.035 keV` / `+0.873 keV` (`+0.0027%` / `+0.0675%`, `m_n` `+0.038` / `+0.929 ppm`) on Pathway A (Reeb / 4-Compton Foldy-Darwin recoil), all strictly `< 2.5 keV`.",
    },
  ],
});
