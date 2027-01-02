import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-relation-for-closed-four-braids",
  of: "prop:jones-relation-for-closed-four-braids",
  title: "Proof: A relation between $V(t)$, $V(1/t)$ and the Alexander polynomial for closed four-strand braids",
  uses: ["prop:jones-relation-for-closed-four-braids"],
  lean: { ref: "qou:QOU.LinkCarrier.jones_four_braid" },
});
