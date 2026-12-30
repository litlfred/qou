import { proof } from "../../schema/builders";

export default proof({
  label: "prf:twisted-deformation-gluing",
  title: "Proof that twisted deformations glue when the layers are contractible",
  lean: { ref: "qou:QOU.LiftingDescent.gluing_every_item" },
  uses: ["prop:twisted-deformation-gluing"],
});
