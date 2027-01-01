import { proof } from "../../schema/builders";

export default proof({
  label: "prf:homogeneous-eudoxus-lawvere-cuts",
  renamedFrom: ["prf:homogeneous-lawvere-eudoxus-surreal-cuts"],
  title: "Proof of the homogeneous Lawvere--Eudoxus cut and Conway-graded separation theorem",
  of: "thm:homogeneous-eudoxus-lawvere-cuts",
  uses: ["thm:homogeneous-eudoxus-lawvere-cuts", "prop:stern-brocot-located-cuts"],
});
