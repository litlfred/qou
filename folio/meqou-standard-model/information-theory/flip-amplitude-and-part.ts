import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flip-amplitude-and-part",
  title: "What the target flip takes from both controls, and why the braid is not a Toffoli gate",
  tags: ["toffoli", "transfer-matrix", "hecke-algebra", "strand-types", "proton-number"],
  lean: { ref: "qou:QOU.InformationTheory.FlipAndPart.flip_amplitude_and_part" },
  uses: ["prop:toffoli-transfer-matrix", "def:categorical-proton", "def:categorical-neutron"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Module QOU.InformationTheory.ToffoliFlipAndPart, over commutative rings, sorry-free. Item 1: flip_expansion, and flip_and_part for both directions and all three targets. Item 2: flip_cleared, flip_ne_zero, flip_first_order. Item 3: braid_at_one, sigma_at_one. Item 4: Braided.conserves, not_braided_of_changes_number, toffoli_not_braided, not_gate_not_braided; sigma_quadratic is the quadratic relation of the crossing on two strands. flip_amplitude_and_part collects the four items.",
    },
  ],
});
