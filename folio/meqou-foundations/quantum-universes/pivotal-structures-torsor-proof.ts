import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pivotal-structures-torsor",
  title: "Proof that pivotal structures form a torsor",
  uses: ["prop:pivotal-structures-torsor", "def:categorical-trace"],
});
