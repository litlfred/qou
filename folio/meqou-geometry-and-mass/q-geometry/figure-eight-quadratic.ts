import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:figure-eight-quadratic",
  title: "The figure-eight quadratic is the quadratic of the aether ring, reached by $q \\mapsto q^n$",
  tags: ["figure-eight", "aether-ring", "vacuum-ring", "gluing-equations", "kashaev", "five-two"],
  proofs: ["prf:figure-eight-quadratic"],
  lean: {
    ref: "qou:QOU.BraidsAndKnots.StationaryRing.figure_eight_quadratic_every_item",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:def:aether-parameter",
    "prop:figure-eight-kashaev-habiro-reading",
    "cor:figure-eight-bloch-class",
    "thm:coloured-jones-twist-knots",
  ],
  cites: ["kashaev1997"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner Carl 2027-01-01: \"where is 4_! gluing ring natural appear in QOU?\", \"see if connect 4_1 quadractic natually with Aether ring or vacuum ring.   where does it come from...\", and the tap \"Lean and a short proposition\" on the card \"Open a PR for where the figure-eight quadratic comes from?\". lean.ref is one theorem that states every item over any commutative ring, with no sorry; axioms propext, Classical.choice, Quot.sound. Not claimed: that the ring of item 5 is the full gluing ring of a triangulation of the 5_2 complement.",
    },
  ],
});
