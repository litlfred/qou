import { proof } from "../../schema/builders";

export default proof({
  label: "prf:component-vacuum-sheaf",
  title: "Proof that chirality is chosen once for each connected component",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum.component_vacuum_every_item" },
  uses: ["prop:component-vacuum-sheaf", "prop:causal-chirality-sheaf"],
});
