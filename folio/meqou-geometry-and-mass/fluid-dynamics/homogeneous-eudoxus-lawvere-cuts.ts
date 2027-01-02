import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:homogeneous-eudoxus-lawvere-cuts",
  renamedFrom: ["thm:homogeneous-lawvere-eudoxus-surreal-cuts"],
  title: "Division-free homogeneous Lawvere cuts, Eudoxus almost-linear slopes, and Conway-graded separation",
  lean: { ref: "qou:QOU.Core.HomogeneousLawvereEudoxusSurreal.homogeneous_lawvere_eudoxus_surreal_cuts", validation: "leanok" },
  proofs: ["prf:homogeneous-eudoxus-lawvere-cuts"],
  uses: ["prop:stern-brocot-located-cuts"],
  cites: ["lawvere1973", "conway1976", "gonshor1986", "alling1987"],
  tags: ["lawvere-cuts", "eudoxus-reals", "stern-brocot", "commutative-ring", "conway-normal-form"],
});
