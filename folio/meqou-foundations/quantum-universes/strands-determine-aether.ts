import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strands-determine-aether",
  title: "The strands determine the aether",
  lean: { ref: "qou:QOU.Core.FunctorialModels.strands_determine",
    validation: "leanok",
  },
  uses: ["def:universal-frame", "def:quantum-universe", "prop:haar-integral-facts"],
  cites: ["majid1995", "lyubashenko1995"],
  proofs: ["prf:strands-determine-aether"],
  tags: ["frame", "coend", "time-operator", "haar-integral", "braided"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Item 6 now turns the second factor and needs no condition on pairings (MathlibExt.UniversalFrame.exchange_right). Lean names in the note below: StrandUniverse.toThreeAxiom takes a normalised integral as argument." },
    { kind: "note", date: "2026-12-29", body: "Items 1 to 5 are reconstruction in the style of Majid and Lyubashenko, without duals. Item 6 makes the exchange rule for the integral a theorem. Lean: MathlibExt/UniversalFrame.lean, QOU/Core/UniverseFromStrands.lean; StrandUniverse is def:quantum-universe, and StrandUniverse.toThreeAxiom gives the version with a chosen frame. Standard axioms only." },
  ],
});
