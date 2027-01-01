import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "Lean (bean qou-bxbr): `QOU.MathlibExt.PL.GeomBraid.positive_fullTwist_minimal` (`QOU/BraidsAndKnots/GenBraid/CrossingNumber.lean`) proves the whole statement for polygonal links in $\\mathbb{R}^3$ up to Δ-equivalence: part 1 from `positive_fullTwist_least` and `braidClosureEquiv`, the lower bound of part 2 from `length_le_doublePoints`, the diagram with $c$ crossings from `exists_regular_closureLink`. The bounds for diagrams are `stateBounds`, stated for any family of states that satisfies the skein relation. Axioms: propext, Classical.choice, Quot.sound.",
    },
  ],
  label: "prop:box-braid-irreducibility",
  title:
    "Positive closed braids with a full twist are minimal diagrams; the $T_{3,5}$ box braid",
  tags: [
    "neutrino",
    "stability",
    "box-diagram",
    "groebner-basis",
    "irreducibility",
    "skein-relation",
    "weak-force",
    "photon",
    "virtual-particles",
  ],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.positive_fullTwist_minimal",
    validation: "leanok",
  },
  // rem:electron-immortality dropped from uses[] 2026-11-20 (owner choice, bean qou-tm3c):
  // not cited in the statement or proof. A remark carries no premise; the edge only put this block
  // downstream of a conjecture.
  cites: ["franks1987", "morton1986"],
  uses: [
    "meqou-foundations:prop:positive-full-twist-braid-minimality", "meqou-foundations:def:polygonal-link-type",
    "meqou-foundations:prop:markov-theorem",
    "rem:virtual-particles-exceptional-divisor",
    "ex:photon-wavefront"
  ],
});
