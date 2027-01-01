import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossed-module-inertia-central",
  title: "Proof that the inertia subgroup of a crossed module is central",
  uses: ["prop:crossed-module-inertia-central"],
  lean: { ref: "qou:QOU.LiftingDescent.CrossedModuleSurfaceHolonomy.inertia_central" },
});
