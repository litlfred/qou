import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:strands-are-planar",
  title: "Every map between fundamental strands is planar",
  proofs: ["prf:strands-are-planar"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.strands_are_planar",
    validation: "not_checked",
  },
  uses: ["thm:fusion-from-simple-fundamental-object", "def:snake-identity", "prop:quantum-schur-weyl-duality"],
  cites: ["jimbo1986"],
  tags: ["temperley-lieb", "braiding", "fusion", "quantum-group"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Proved over any commutative ring, with no representation theory. Lean: MathlibExt/QuantumSL2/TensorTower.lean (operators, divided powers, highest-weight vectors, bending), StrandPower.lean (tensor powers under a monoidal functor, naturality for a further strand), StrandTower.lean (the link, and the version inside the category). Over a field the fullness of the Temperley-Lieb category in the representations of quantum SL2 is classical.",
    },
  ],
});
