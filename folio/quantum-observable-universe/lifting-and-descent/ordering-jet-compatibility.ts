import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `degLex_wellFounded` proves that the degree-lexicographic order on words in $n$ letters is well-founded (item 3); the extension along the jet prolongation (item 1), compatibility with multiplication (item 2), and the filtered ordering on the direct limit (item 4) are not formalised by it." },
  ],
  label: "prop:ordering-jet-compatibility",
  lean: { ref: "qou:QOU.Torsion.degLex_wellFounded" },
  title:
    "The admissible ordering extends through the jet tower",
  tags: [
    "ordering",
    "jet-tower",
    "direct-limit",
    "admissible-system",
    "groebner",
    "time",
  ],
  uses: [
    "def:direct-limit-algebra",
    "def:jet-stratified-reduction",
  ],
});
