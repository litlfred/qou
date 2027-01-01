import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:vacuum-ring-quantum-sl",
  title: "Quantum $SL_n$ and its strand are defined over the vacuum ring",
  tags: ["vacuum-ring", "aether-ring", "volume-form", "hopf-algebra", "chirality"],
  proofs: ["prf:vacuum-ring-quantum-sl"],
  lean: {
    ref: "qou:BraidKnotOctonion.VacuumRingStrand.vacuum_ring_quantum_sl_every_item",
    validation: "leanok",
  },
  uses: ["def:aether-parameter", "prop:vacuum-ring-strand"],
  cites: ["karolinsky-pianzola-stolin2019"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner Carl 2027-01-01: \"formalize all and prove in lean.  how do we use downstream... how simplify our results/explosition/close gaps?\", and the tap \"Lean and a short proposition\" on the card \"Open a PR for quantum SL2 and SL3 over the vacuum ring?\". lean.ref is one theorem that states every item, over any commutative ring with δ² - 4 a unit, with no sorry; axioms propext, Classical.choice, Quot.sound. Only the abstract of karolinsky-pianzola-stolin2019 was read. Not in Lean and not claimed in the block: integrals, and representations other than the strand and two strands, over the vacuum ring.",
    },
  ],
});
