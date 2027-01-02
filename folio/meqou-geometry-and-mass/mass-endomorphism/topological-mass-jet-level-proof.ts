import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-jet-level",
  title: "Proof that the mass splits exactly on a finite jet level",
  uses: [
    "prop:topological-mass-jet-level",
  ],
});
