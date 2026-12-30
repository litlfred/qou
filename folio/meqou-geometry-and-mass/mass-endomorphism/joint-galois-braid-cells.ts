import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:joint-galois-braid-cells",
  renamedFrom: ["meqou-standard-model:conj:joint-galois-braid-action", "meqou-standard-model:prop:joint-galois-braid-discharged"],
  title: "The bar involution and the braid action on the cells of the Hecke algebra",
  lean: {
    ref: "qou:QOU.BringsSurface.JointGaloisBraidCells.joint_galois_braid_cells",
    validation: "not_checked",
  },
  uses: ["def:hq-bi-filtration", "prop:explicit-central-idempotent", "meqou-foundations:prop:hecke-semisimple-criterion"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["joint-action", "braid-group", "bar-involution", "bi-filtration", "theorem-level"],
});
