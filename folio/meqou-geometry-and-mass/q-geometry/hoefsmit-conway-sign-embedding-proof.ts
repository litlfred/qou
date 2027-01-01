import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-conway-sign-embedding",
  renamedFrom: ["prf:hoefsmit-is-surreal-construction"],
  title: "Proof of the injective Hoefsmit--Conway sign-sequence embedding",
  of: "prop:hoefsmit-conway-sign-embedding",
  uses: ["prop:hoefsmit-conway-sign-embedding", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  cites: ["gonshor1986", "conway1976", "hoefsmit1974"],
});
