import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:symbolic-character-table-pairs",
  proofs: ["prf:symbolic-character-table-pairs"],
  renamedFrom: ["conj:symbolic-character-table-pairs"],
  lean: { ref: "qou:QOU.SchurWeyl.ThreeOneOneTraces.pair_triple_characters", validation: "not_checked" },
  title: "Pair and triple characters of $[3,1,1]$",
  uses: ["prop:symbolic-character-table"],
  tags: ["character", "seminormal", "symbolic", "self-conjugate"],
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Promoted to a proposition (bean qou-skf0, closes the Lean gap of bean qou-d7kc). The new ring-first Lean `QOU.SchurWeyl.ProductTrace` proves that the trace of a product of distinct seminormal generators is the sum over tableaux of the products of the diagonal weights, and `QOU.SchurWeyl.ThreeOneOneTraces.pair_triple_characters` evaluates all eight pair and triple traces of S^[3,1,1] over any commutative ring with seminormal data." },
    { kind: "status", date: "2026-12-18", body: "Split from the former conj:symbolic-character-table (owner card \"Split: promote \u03c31 part, keep pairs\", 2026-12-18). The argument is complete in narrative; it stays a conjecture until Lean proves the three values (bean qou-d7kc)." },
  ],
});
