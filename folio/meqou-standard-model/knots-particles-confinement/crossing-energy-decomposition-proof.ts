import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crossing-energy-decomposition",
  title: "Proof that the crossing energy decomposes into strong and Coulomb channels",
  uses: ["prop:crossing-energy-decomposition", "def:crossing-energy"],
  lean: { ref: "qou:QOU.Braiding.crossing_energy_decomposition" },
});
