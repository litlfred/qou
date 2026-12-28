import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-integer-growth-bounds",
  title: "Proof: growth bounds for the symmetric $q$-integer at real $q$",
  lean: { ref: "qou:QOU.Optimization.QIntGrowth.quantum_integer_growth_bounds" },
  uses: ["prop:quantum-integer-growth-bounds", "def:q-step"],
});
