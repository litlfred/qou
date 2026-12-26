import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tower-pair-equality-fixed-level",
  title: "Proof of Pair-contribution equality at a fixed jet level",
  uses: ["lem:tower-pair-equality-fixed-level"],
});
