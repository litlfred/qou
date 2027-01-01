import { proof } from "../../schema/builders";

export default proof({
  label: "prf:topological-mass-proportional",
  title: "Proof that exact splitting forces proportional pieces",
  uses: [
    "prop:topological-mass-proportional",
  ],
});
