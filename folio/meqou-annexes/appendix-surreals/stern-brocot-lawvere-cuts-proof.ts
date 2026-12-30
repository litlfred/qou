import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stern-brocot-lawvere-cuts",
  of: "prop:stern-brocot-lawvere-cuts",
  title: "Proof of the Stern–Brocot cut proposition",
  uses: ["prop:stern-brocot-lawvere-cuts"],
  lean: { ref: "qou:QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item" },
});
