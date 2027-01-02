import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-is-closed-trace",
  title: "Proof that the mass on an inner endomorphism algebra is the closed trace",
  uses: ["thm:mass-is-closed-trace"],
});
