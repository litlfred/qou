import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ym-two-strand-quantum-pressure-gap",
  of: "prop:ym-two-strand-quantum-pressure-gap",
  title: "Proof of the commutative-ring quantum-pressure derivation of the two-strand crossing gap",
  lean: {
    ref: "qou:QOU.GaugeGroups.TwoStrandQuantumPressureMassGap.quantum_pressure_determines_skein_and_mass_gap",
  },
  uses: ["prop:ym-two-strand-quantum-pressure-gap"],
});
