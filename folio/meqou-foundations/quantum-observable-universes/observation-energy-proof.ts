import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observation-energy",
  title: "Proof of Observation increases quantum energy and deforms the action",
  of: "prop:observation-energy",
  uses: [
    "prop:observation-energy",
    "def:probe-increment",
    "def:quantum-planck-constant",
    "def:categorical-action",
  ],
});
