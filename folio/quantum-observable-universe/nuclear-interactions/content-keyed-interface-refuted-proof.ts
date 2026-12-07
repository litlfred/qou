import { proof } from "../../schema/builders";

export default proof({
  label: "prf:content-keyed-interface-refuted",
  title: "Proof that a content-keyed interface cannot separate the two pn channels",
  uses: ["prop:content-keyed-interface-refuted", "prop:isospin-singlet-binds-more"],
});
