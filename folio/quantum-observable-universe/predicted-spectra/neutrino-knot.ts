import { definition } from "../../schema/builders";

export default definition({
  label: "def:neutrino-knot",
  defines: ["neutrino-knot"],
  title: "Neutrino",
  tags: ["neutrino", "unknot", "lepton", "fermion", "vacuum-drag"],
  lean: { ref: "qou:QOU.Archimedean.Neutrino",
    validation: "not_checked",
  },
  uses: ["prop:torus-knot-generators", "sec:knot-notation-convention", "rem:lepton-word-gauge-ledger", "prop:neutral-lepton-fixes-charges", "conj:helicity-conservation", "def:antineutrino-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Owner ruling 2026-12-07 (card: 'A: unknot, framing \u00b11 (\u03c3\u2081^\u00b11)'): the neutrino is the closure of sigma_1 in B_2 (unknot, Wr = +1, Tw = 0, framing +1), the antineutrino its mirror (framing -1). Matches QOU.StandardModel.ChiralFermionBraidWords; the charge twist Tw = 0 of TwistChargeAnomalyReduction is unchanged." },
  ],
});
