import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-test-against-the-mirror-image",
  of: "prop:jones-test-against-the-mirror-image",
  title: "Proof: A test that a closed braid is not its mirror image",
  uses: ["prop:jones-test-against-the-mirror-image"],
  cites: ["kauffman1987"],
  lean: { ref: "qou:QOU.LinkCarrier.mirror_ne_of_word" },
});
