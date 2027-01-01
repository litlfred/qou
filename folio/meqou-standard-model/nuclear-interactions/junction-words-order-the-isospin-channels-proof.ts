import { proof } from "../../schema/builders";

export default proof({
  label: "prf:junction-words-order-the-isospin-channels",
  of: "prop:junction-words-order-the-isospin-channels",
  title: "Proof: Words at the junction of two nucleons order the isospin channels at q = 1",
  uses: ["prop:junction-words-order-the-isospin-channels"],
  lean: { ref: "qou:QOU.Nuclear.JunctionIsospinSign.jword_rT_le" },
});
