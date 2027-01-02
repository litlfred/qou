import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-pairing-odd-even-staggering-and-bcs-gap-comparison",
  title:
    "85-dps nuclear pairing and BCS gap comparison across AME2020 Ca, Ni, Sn, and Pb isotopic chains",
  interprets: "thm:nuclear-pairing-odd-even-staggering-and-bcs-gap",
  uses: [
    "thm:nuclear-pairing-odd-even-staggering-and-bcs-gap",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "bardeen-cooper-schrieffer1957",
    "bohr-mottelson-pines1958",
    "bohr-mottelson1969",
    "ame2020",
    "huang2021",
  ],
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script:
      "computations/nuclear/nuclear_pairing_odd_even_staggering_and_bcs_gap_probe.py",
    witness: [
      "computations/nuclear/nuclear-pairing-odd-even-staggering-and-bcs-gap-bridge.witness.json",
    ],
  },
  tags: [
    "nuclear-pairing",
    "bcs-gap",
    "ame2020",
    "witness",
    "comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Backed by `computations/nuclear/nuclear-pairing-odd-even-staggering-and-bcs-gap-bridge.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, 105-dps FLINT Arb vs 95-dps mpmath, max diff `0.0`, 85-dps output, AME2020 Ca/Ni/Sn/Pb chains, 7/7 doubly-magic BCS collapse).",
    },
  ],
});
