import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-braid-labellings-tubes",
  title: "Proof that Bring's surface has symmetric braid labellings",
  uses: ["prop:bring-braid-labellings-tubes", "prop:artin-faithful-action"],
});
