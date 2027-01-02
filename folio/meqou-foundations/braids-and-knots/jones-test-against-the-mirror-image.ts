import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:jones-test-against-the-mirror-image",
  title: "A test that a closed braid is not its mirror image",
  lean: { ref: "qou:QOU.LinkCarrier.mirror_ne_of_word" },
  proofs: ["prf:jones-test-against-the-mirror-image"],
  uses: ["prop:jones-polynomial-of-a-knot-near-one"],
  cites: ["jones1985"],
  tags: ["jones-polynomial", "mirror-image", "chirality", "closed-braid"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 2). Lean (HeckeTemperleyLieb/JonesClosedBraidDegree.lean): mirror_ne_of_word is the mirror image, ne_unknot_of_word the unknot, jones_lowDegree and jones_highDegree the two bounds. Lean reads the bounds off the spin representation of the crossing, the page off the states of Kauffman." },
  ],
});
