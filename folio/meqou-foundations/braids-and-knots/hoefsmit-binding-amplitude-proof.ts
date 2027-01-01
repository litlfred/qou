import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-binding-amplitude",
  title: "Proof of Hoefsmit binding amplitude $b^2 = [3]_q / [2]_q^2$",
  uses: ["prop:hoefsmit-binding-amplitude"],
});
