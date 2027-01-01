import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-ew-cell-content",
  title: "Proof of the Hoefsmit cell content of the far-commuting triple",
  uses: ["thm:hoefsmit-ew-cell-content", "def:braid-group"],
});
