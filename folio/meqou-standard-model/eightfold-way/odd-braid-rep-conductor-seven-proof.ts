import { proof } from "../../schema/builders";

export default proof({
  label: "prf:odd-braid-rep-conductor-seven",
  title: "Proof of a non-self-dual three-dimensional braid representation with an odd scalar power having conductor seven",
  uses: ["prop:odd-braid-rep-conductor-seven", "prop:primitive-braid-rep-conductor-seven"],
});
