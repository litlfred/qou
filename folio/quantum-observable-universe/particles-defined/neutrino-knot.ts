import { definition } from "../../schema/builders";

export default definition({
  label: "def:neutrino-knot",
  defines: ["neutrino-knot"],
  title: "Neutrino",
  tags: ["neutrino", "unknot", "lepton", "fermion", "vacuum-drag"],
  lean: { ref: "qou:QOU.StandardModel.Particles.neutrinoWord",
    validation: "not_checked",
  },
  uses: ["prop:torus-knot-generators", "sec:knot-notation-convention", "rem:lepton-word-gauge-ledger", "prop:neutral-lepton-fixes-charges", "conj:helicity-conservation", "def:antineutrino-knot"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The [antineutrino](#def:antineutrino-knot) is the mirror\" (the definition is the next block)." },
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.neutrinoWord` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.Neutrino` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    { kind: "note", date: "2026-12-07", body: "Owner ruling 2026-12-07 (card: 'A: unknot, framing \u00b11 (\u03c3\u2081^\u00b11)'): the neutrino is the closure of sigma_1 in B_2 (unknot, Wr = +1, Tw = 0, framing +1), the antineutrino its mirror (framing -1). Matches QOU.StandardModel.ChiralFermionBraidWords; the charge twist Tw = 0 of TwistChargeAnomalyReduction is unchanged." },
  ],
});
