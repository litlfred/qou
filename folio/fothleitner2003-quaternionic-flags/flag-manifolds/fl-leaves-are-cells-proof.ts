import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-are-cells",
  title: "Proof of Theorem 5.7",
  of: "thm:fl-leaves-are-cells",
  sketch: true,
  uses: ["thm:fl-leaves-are-cells", "prop:fl-leaves-in-cells"],
  cites: ["fothleitner2003"],
  authorNotes: [
    { kind: "status", date: "2026-12-19", body: "Erratum E5.3, settled by the author 2026-12-19 (Lean pair FothLeitner2003.LeavesErratum.theorem_5_7_as_printed / theorem_5_7_false): Theorem 5.7 fails for n = 3 (rank 12 of the Bruhat 4-vector on the 4-dimensional cell of (1 2)); scripts in the project files, proof-sketches-2026-12-18/e52-fix-search. Marked as a sketch: the published argument rests on Lemma 5.5, which is false (E5.2, accepted)." },
  ],
});
