import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hashimoto-trace-walk-count",
  title: "Proof that traces of the Hashimoto operator count closed walks",
  uses: ["prop:hashimoto-trace-walk-count"],
});
