import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-jucys-murphy-central-spectrum",
  title: "Proof of prop:hecke-jucys-murphy-central-spectrum",
  proves: "prop:hecke-jucys-murphy-central-spectrum",
  uses: ["prop:hecke-jucys-murphy-central-spectrum", "prop:hoefsmit-seminormal-form"],
  tags: ["jucys-murphy", "central-element", "hecke-algebra", "wedderburn-block", "cell-content"],
});
