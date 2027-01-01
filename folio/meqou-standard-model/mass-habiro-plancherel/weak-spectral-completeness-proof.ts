import { proof } from "../../schema/builders";

export default proof({
  label: "prf:weak-spectral-completeness",
  title: "Proof of spectral completeness and exhaustion for the EW carrier algebra",
  uses: [
    "prop:weak-spectral-completeness",
    "thm:em-spectral-completeness",
    "meqou-foundations:thm:hoefsmit-ew-cell-content",
  ],
});
