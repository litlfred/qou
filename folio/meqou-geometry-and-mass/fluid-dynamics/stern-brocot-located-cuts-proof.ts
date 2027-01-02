import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stern-brocot-located-cuts",
  renamedFrom: ["prf:stern-brocot-lawvere-cuts"],
  title: "Proof of the Stern--Brocot $q$-braid identities and located Lawvere cut",
  of: "prop:stern-brocot-located-cuts",
  uses: ["prop:stern-brocot-located-cuts"],
  lean: { ref: "qou:QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_every_item" },
});
