import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-positivity-filter",
  title: "Proof of the Frobenius positivity filter count",
  uses: ["prop:frobenius-positivity-filter", "def:per-nucleon-channel-decomposition", "thm:parity-regime-selection"],
});
