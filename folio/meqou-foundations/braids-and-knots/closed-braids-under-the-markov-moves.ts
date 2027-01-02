import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-braids-under-the-markov-moves",
  title: "Markov moves do not change the closed braid",
  lean: { ref: "qou:PLDiagram.reidemeisterEquiv_of_markovEquiv" },
  proofs: ["prf:closed-braids-under-the-markov-moves"],
  uses: ["prop:markov-theorem", "thm:markov-moves-trace-identities"],
  cites: ["markov1936", "birman1974", "kassel-turaev2008"],
  tags: ["braid-group", "markov-moves", "reidemeister-moves", "link-diagram"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 6). Lean: reidemeisterEquiv_of_markovEquiv (HeckeTemperleyLieb/LinkDiagramBraidMarkov.lean), with braidGroupClosure_spec and braidClosure_toWord_mk for the words of one braid; the single steps are braidClosure_append_comm, braidClosure_stab, braidClosure_cancel, braidClosure_farComm and braidClosure_braid in LinkDiagramMarkov.lean. There a diagram is a finite list of oriented crossings and of joins with turning numbers, and the plane is not recorded. So the codes include virtual diagrams, and the Lean file does not claim that its moves are all the Reidemeister moves of planar diagrams. A deformation of the plane becomes a change of the list; for conjugation and for distant letters it moves turning numbers, and this is derived from the moves and the rules for joins. Lean counts generators, so its m is n - 1." },
  ],
});
