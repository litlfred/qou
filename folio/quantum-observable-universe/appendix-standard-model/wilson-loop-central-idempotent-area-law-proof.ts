import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wilson-loop-central-idempotent-area-law",
  of: "prop:wilson-loop-central-idempotent-area-law",
  title: "Proof of orthogonal central idempotents give the Wilson-loop area law with no perimeter term",
  lean: { ref: "qou:QOU.StandardModel.ColourWilsonLoopAreaLaw.plaquetteWeight_pow" },
  uses: ["prop:wilson-loop-central-idempotent-area-law"],
});
