import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:symbolic-character-table-pairs",
  proofs: ["prf:symbolic-character-table-pairs-sketch"],
  tracking: ["qou-d7kc"],
  title: "Pair and triple characters of $[3,1,1]$",
  uses: ["prop:symbolic-character-table"],
  tags: ["character", "seminormal", "symbolic", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Split from the former conj:symbolic-character-table (owner card \"Split: promote \u03c31 part, keep pairs\", 2026-12-18). The argument is complete in narrative; it stays a conjecture until Lean proves the three values (bean qou-d7kc)." },
  ],
});
