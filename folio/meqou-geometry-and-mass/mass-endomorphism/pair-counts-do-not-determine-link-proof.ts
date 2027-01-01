import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pair-counts-do-not-determine-link",
  title: "Proof of prop:pair-counts-do-not-determine-link",
  proves: "prop:pair-counts-do-not-determine-link",
  uses: ["prop:pair-counts-do-not-determine-link"],
  tags: ["jones-polynomial", "braid-closure", "link-obstruction"],
});
