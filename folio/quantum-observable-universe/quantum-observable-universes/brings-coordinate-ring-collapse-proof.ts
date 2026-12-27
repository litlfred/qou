import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brings-coordinate-ring-collapse",
  of: "prop:brings-coordinate-ring-collapse",
  title: "Proof that the coordinate ring collapses",
  uses: ["prop:brings-coordinate-ring-collapse", "def:brings-coordinate-ring"],
  lean: { ref: "qou:QOU.QuantumPowerSum.oqBring_collapse" },
});
