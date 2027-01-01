import { proof } from "../../schema/builders";

export default proof({
  label: "prf:stern-brocot-located-cuts",
  title: "Proof of the Stern--Brocot $q$-braid identities and located Lawvere cut",
  of: "prop:stern-brocot-located-cuts",
  uses: ["prop:stern-brocot-located-cuts"],
});
