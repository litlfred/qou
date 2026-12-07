import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Lean backing gap, bean qou-ja3t: the decidability (computability) of stability is not formalised; in classical Lean a Decidable instance alone would not carry the content. Open: an owner decision to formalise, cite or re-kind." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `StableAtom.decidable` proves only that the structure `StableAtom R` is inhabited, by a witness with feasibility set to false; the decidability of stability at fixed generic $q$ is not formalised." },
  ],
  label: "prop:stable-atom-decidable",
  title: "Stability is decidable for any (Z, N) at fixed q",
  lean: { ref: "qou:QOU.BraidKnot.StableAtom.decidable",
    validation: "not_checked",
  },
  uses: [
    // The predicate whose decidability is claimed; without it the statement
    // has no subject.
    "def:stable-atom",
  ],
  tags: ["decidability", "stability", "ilp", "atom"],
});
