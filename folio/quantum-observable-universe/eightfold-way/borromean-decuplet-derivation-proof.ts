import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-decuplet",
  title: "Proof of the Borromean decuplet as the symmetric Schur--Weyl channel",
  uses: ["prop:borromean-decuplet", "prop:schur-weyl-eightfold"],
});
