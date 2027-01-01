import { proof } from "../../schema/builders";

export default proof({
  label: "prf:heisenberg-commutator",
  title: "Proof of the limits of the q-deformed Heisenberg commutator",
  lean: { ref: "qou:QOU.ArchimedeanUniverse.heisenberg_commutator_relation" },
  uses: [
    "prop:heisenberg-commutator",
    "def:q-deformed-commutator",
    "def:quantum-planck-constant",
  ],
});
