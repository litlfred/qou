import { proof } from "../../schema/builders";

export default proof({
  label: "prf:super-time-meeting",
  title: "Proof that the generator of a meeting is an anticommutator",
  uses: [
    "prop:super-time-meeting",
    "def:super-time",
  ],
});
