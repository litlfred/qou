import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:heisenberg-commutator",
  title: "$q$-deformed Heisenberg commutator from the Reeb fibre",
  tags: ["heisenberg", "uncertainty", "reeb", "commutator"],
  proofs: ["prf:heisenberg-commutator"],
  lean: { ref: "qou:QOU.ArchimedeanUniverse.qHeisenberg_relation",
    validation: "not_checked",
  },
  uses: ["def:aether-parameter", "def:q-deformed-commutator", "def:quantum-planck-constant"],
});
