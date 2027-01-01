import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-labelled-braid-alexander",
  renamedFrom: ["prf:closed-braid-alexander"],
  of: "thm:closed-labelled-braid-alexander",
  title: "Proof of Morton's formula for a closed labelled braid",
  uses: ["thm:closed-labelled-braid-alexander"],
});
