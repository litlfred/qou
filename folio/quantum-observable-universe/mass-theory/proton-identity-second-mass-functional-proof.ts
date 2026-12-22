import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-identity-second-mass-functional",
  title: "Proof that the proton identity is a second mass functional",
  of: "prop:proton-identity-second-mass-functional",
  uses: ["prop:proton-identity-second-mass-functional", "conj:proton-borromean-assembly"],
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonSecondFunctional.identity_split" },
});
