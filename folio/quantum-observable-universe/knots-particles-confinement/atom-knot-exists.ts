import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:atom-knot-exists",
  title: "Existence of the atom-knot for any (Z, N)",
  lean: { ref: "qou:QOU.BraidKnot.AtomKnot.exists",
    validation: "not_checked",
  },
  uses: [
    "def:atom-knot",
    "def:borromean-baryon",
    "def:atomic-braid",
  ],
  tags: ["existence", "atom-knot", "borromean"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Lean ref repointed to the declaration that exists, QOU.BraidKnot.AtomKnot.exists (namespace drift). It remains vacuous (see the 2026-11-29 caveat): the statement is not backed by Lean. Open: an owner decision on the statement kind; bean qou-jg3y." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration AtomKnot.exists proves only that the structure AtomKnot has a term with the given $Z$ and $N$, witnessed by empty braid blocks; existence of a closed braid in $H_{3(Z+N)}(q)$ of atom type $(Z,N)$ is not formalised." },
  ],
});
