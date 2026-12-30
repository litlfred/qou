import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-braid-labellings-tubes",
  title: "Proof that Bring's surface has symmetric braid labellings",
  uses: ["prop:bring-braid-labellings-tubes", "meqou-foundations:prop:artin-faithful-action"],
  lean: { ref: "qou:QOU.BringsSurface.BringBraidLabellings.bring_braid_labellings_tubes_every_item" },
});
