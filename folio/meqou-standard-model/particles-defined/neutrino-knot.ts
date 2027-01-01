import { definition } from "../../schema/builders";

export default definition({
  label: "def:neutrino-knot",
  defines: ["neutrino-knot"],
  title: "Neutrino",
  tags: ["neutrino", "unknot", "lepton", "fermion", "vacuum-drag"],
  lean: { ref: "qou:QOU.StandardModel.Particles.neutrinoWord",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:torus-knot-generators", "sec:particle-knot-notation", "meqou-annexes:rem:lepton-word-gauge-ledger", "meqou-annexes:prop:neutral-lepton-fixes-charges", "meqou-geometry-and-mass:prop:helicity-conservation", "def:antineutrino-knot", "def:confined-particle", "def:sm-neutrino", "rem:sm-neutrino-scope"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "One sentence added on top, pointing to def:sm-neutrino, by the owner tap \"Yes, prepare the page and a PR\" (2026-12-29 17:17 UTC, card cmsg_01CLiYvjTLE97k3bqmy2GDQMSxo3gFK1tsHqQ7gKW9e978). The word and its framing are unchanged." },
    { kind: "note", date: "2026-12-27", body: "Owner 2026-12-27 12:18Z (\"Count the antineutrino as one strand would fix the parity\") and card tap 12:30Z (\"Yes, both changes\"): the neutrino counts as one strand. The framed unknot of the 2026-12-07 ruling is unchanged; the word in B_2 is a second diagram of it, and the Lean word neutrinoWord is that diagram. The count is QOU.StandardModel.FixedStrandQILP.leptonCount." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"The [antineutrino](#def:antineutrino-knot) is the mirror\" (the definition is the next block)." },
    { kind: "note", date: "2026-12-14", body: "Lean now points at `QOU.StandardModel.Particles.neutrinoWord` (owner card 2026-12-14, verbatim \"StandardModel.Particles only\"). The former target `QOU.Archimedean.Neutrino` and this block's sibling `.lean` are in fsh-guts at `retired-lean/particle-knots/2026-12-14/`." },
    { kind: "note", date: "2026-12-07", body: "Owner ruling 2026-12-07 (card: 'A: unknot, framing \u00b11 (\u03c3\u2081^\u00b11)'): the neutrino is the closure of sigma_1 in B_2 (unknot, Wr = +1, Tw = 0, framing +1), the antineutrino its mirror (framing -1). Matches QOU.StandardModel.ChiralFermionBraidWords; the charge twist Tw = 0 of TwistChargeAnomalyReduction is unchanged." },
  ],
});
