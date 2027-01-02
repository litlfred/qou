import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-value-of-a-link-at-i",
  of: "prop:jones-value-of-a-link-at-i",
  title: "Proof: The Jones polynomial of a link at $t = i$ is zero or a power of $\\sqrt2$, up to sign",
  uses: ["prop:jones-value-of-a-link-at-i"],
  lean: { ref: "qou:QOU.LinkCarrier.jones_fourth_root_links" },
});
