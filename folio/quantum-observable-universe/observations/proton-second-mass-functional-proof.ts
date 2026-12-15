import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-second-mass-functional",
  title: "Proof that the proton identity is a second mass functional",
  uses: ["prop:proton-second-mass-functional"],
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonSecondFunctional.identity_split" },
});
