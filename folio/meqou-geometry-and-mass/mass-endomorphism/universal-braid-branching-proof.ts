import { proof } from "../../schema/builders";

export default proof({
  label: "prf:universal-braid-branching",
  title: "Proof of Universal braid character formula via Young's lattice branching",
  uses: ["prop:universal-braid-branching", "meqou-foundations:prop:hoefsmit-seminormal-form"],
});
