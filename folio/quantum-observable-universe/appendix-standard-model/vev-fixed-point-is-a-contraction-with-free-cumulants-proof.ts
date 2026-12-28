import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vev-fixed-point-is-a-contraction-with-free-cumulants",
  of: "prop:vev-fixed-point-is-a-contraction-with-free-cumulants",
  title: "Proof of the electroweak fixed point map is a contraction on an interval with a unique fixed point, and its fixed point equation is an R transform with free cumulants H and minus c H",
  lean: { ref: "qou:QOU.StandardModel.VevFreeLawStructure.hecke_canonical_cumulants" },
  uses: ["prop:vev-fixed-point-is-a-contraction-with-free-cumulants"],
});
