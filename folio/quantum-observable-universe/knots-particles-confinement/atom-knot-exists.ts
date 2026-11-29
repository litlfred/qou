import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:atom-knot-exists",
  title: "Existence of the atom-knot for any (Z, N)",
  lean: { ref: "qou:QOU.BraidsAndKnots.BraidKnot.AtomKnot.exists",
    validation: "not_checked",
  },
  uses: [
    "def:atom-knot",
    "def:borromean-baryon",
    "def:atomic-braid",
  ],
  tags: ["existence", "atom-knot", "borromean"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration AtomKnot.exists proves only that the structure AtomKnot has a term with the given $Z$ and $N$, witnessed by empty braid blocks; existence of a closed braid in $H_{3(Z+N)}(q)$ of atom type $(Z,N)$ is not formalised." },
  ],
});
