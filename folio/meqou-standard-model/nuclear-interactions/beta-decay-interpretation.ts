import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:beta-decay-transfer-matrix",
  label: "rem:beta-decay-interpretation",
  title: "Beta decay universality, tritium example, and double beta decay",
  tags: [
    "beta-decay",
    "universality",
    "tritium",
    "double-beta",
    "transfer-matrix",
    "worked-example",
  ],
  uses: ["def:Q-value-transition"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-7 integration of PR #21962 (QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge; " +
        "witness direct-urca-ns-cooling-and-sn1987a.witness.json): exact 1/9 (npe) and 0.147689 " +
        "(npe-mu) Direct-URCA thresholds, EOS cooling bifurcation (1.2 M_sun blocked, 1.4 M_sun " +
        "Cas A grazing onset, 2.0 M_sun wide-open fast T^6 cooling), SN 1987A E_bind = " +
        "(2.68-2.70)e53 erg, and 4.38 us neutrino TOF dispersion (344,863x below 5.8 eV limit).",
    },
  ],
});
