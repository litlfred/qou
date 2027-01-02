import { proof } from "../../schema/builders";

export default proof({
  label: "prf:four-homogeneous-nearly-kahler-models",
  of: "prop:four-homogeneous-nearly-kahler-models",
  title: "Proof: The four homogeneous nearly Kähler models",
  uses: ["prop:four-homogeneous-nearly-kahler-models"],
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.butruilleThm1_iff" },
});
