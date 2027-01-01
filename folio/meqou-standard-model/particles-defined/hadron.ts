import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQMLjzpHxKbg9Te8oMAgyTyRP, option A): a hadron is a non-split link of its constituents (confinement); the negative crossing-energy condition now defines a crossing-stable hadron. Constituents need not be prime (Borromean strands are unknots). Mesons and nucleons are hadrons; prop:hadron-exists now exhibits a crossing-stable hadron. Lean gap: QOU.Hadron records the constituents (at least two) but not non-splitness." },
    { kind: "status", date: "2026-12-27", body: "Owner card 2026-12-27 14:06Z, option 'Yes, unknot strands, new witness': def:hadron becomes a pure-braid closure, one unknot per strand; prop:hadron-exists switches to the sigma_0^{-2} witness; Lean gets the new field. QOU.Hadron (lean/QOU/Confinement/HadronDisplay.lean) now carries the word (word : BraidWord), its purity (word_pure : word.IsPure, the closure permutation strandEnd fixes every strand position), word_inRange and strands_ge_two; Hadron.constituents is derived as one unknot per strand. hopfLink_isPure and borromeanRings_isPure hold by decide; electronBraidWord_not_isPure shows sigma_0 sigma_1 sigma_0 is excluded. The superseded two-trefoil witness of prop:hadron-exists is in fsh-guts (retired-blocks/knots-particles-confinement). Still not in Lean: non-splitness of the closure in QOU.Hadron itself (prop:hadron-exists proves it for its witness), and the unknottedness of each component, which the narrative argues." },
  ],
  label: "def:hadron",
  defines: ["hadron", "crossing-stable-hadron"],
  title: "Hadron (stable knot composite)",
  tags: ["hadron", "knot", "composite", "stable", "crossing-energy"],
  lean: { ref: "qou:QOU.Hadron",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:exceptional-divisor", "def:crossing-energy"],
  examples: ["rem:hadron-operations", "rem:knot-factorization", "rem:knot-particle-dictionary"],
});
