import { proof } from "../../schema/builders";

export default proof({
  label: "prf:homogeneous-nearly-kahler-six-manifolds",
  of: "prop:homogeneous-nearly-kahler-six-manifolds",
  title: "Proof: The homogeneous nearly Kähler six-manifolds",
  uses: ["prop:homogeneous-nearly-kahler-six-manifolds"],
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.butruilleThm1_fourModels" },
});
