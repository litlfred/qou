import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:stern-brocot-located-cuts",
  renamedFrom: ["prop:stern-brocot-lawvere-cuts"],
  title: "Stern--Brocot $q$-braid matrices and located continued-fraction Lawvere cuts",
  lean: { ref: "qou:QOU.AppendixSurreals.SternBrocotLawvereCuts.stern_brocot_lawvere_cuts", validation: "leanok" },
  proofs: ["prf:stern-brocot-located-cuts"],
  uses: [],
  cites: ["conway1976", "lawvere1973"],
  tags: ["lawvere-cuts", "continued-fractions", "stern-brocot", "braid-group", "commutative-ring"],
});
