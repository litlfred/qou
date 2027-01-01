import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-ring-strand",
  title: "The strand of degree two over the vacuum ring is the aether ring",
  tags: ["vacuum-ring", "aether-ring", "volume-form", "hopf-algebra", "chirality", "classical-limit"],
  proofs: ["prf:vacuum-ring-strand"],
  lean: {
    ref: "qou:BraidKnotOctonion.VacuumRingStrand.vacuum_ring_strand_every_item",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "cor:vacuum-ring", "def:snake-identity"],
  cites: ["bichon2003"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner Carl 2027-01-01: \"and need to work on quadractic extension/aeither\", and the tap \"Lean and a page section\" on the card \"Open a PR for the strand as the quadratic extension?\". lean.ref is one theorem that states every item, over any commutative ring, with no sorry; axioms propext, Classical.choice, Quot.sound. Not in Lean and not claimed in the block: that the Hopf algebra of item 4 becomes the standard one after base change to k_q, and the corresponding descent for the strand of degree three.",
    },
  ],
});
