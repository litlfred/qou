import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-skew-howe-mutual-commutants",
  of: "prop:quantum-skew-howe-mutual-commutants",
  title: "Proof: Quantum skew Howe duality: two quantum groups that are each other's commutants",
  uses: ["prop:quantum-skew-howe-mutual-commutants"],
  cites: ["du1995weyl"],
  lean: { ref: "qou:QOU.SkewHowe.theorem_4_2_2" },
});
