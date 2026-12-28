import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:bond-least-reading",
  title: "Among the cheapest joined words the bond reads least",
  tracking: ["qou-br16"],
  uses: ["thm:joined-nucleons-sixteen", "prop:two-nucleon-readings"],
  tags: ["nucleon-bond", "reading", "joining", "open-problem"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Evidence, bean qou-br16: a complete computer list of the words with 6 + 6 + 4 crossings (1824 words, up to exchanging neighbouring letters that commute), with exact polynomial readings. 192 words have the reading of the bond; every other reading minus it is positive on (1, 3/2) by exact root counting. One class of 8 words reads lower beyond q = 1.555. No Lean and no hand proof of the list.",
    },
  ],
});
