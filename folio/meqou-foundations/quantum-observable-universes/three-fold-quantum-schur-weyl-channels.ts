import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-fold-quantum-schur-weyl-channels",
  renamedFrom: ["prop:schur-weyl-eightfold"],
  title: "Three-fold quantum Schur--Weyl channel dimensions and the rank-$3$ exclusion-channel threshold",
  lean: {
    ref: "qou:QOU.SchurWeyl.QuantumGL.eightfold_channels",
    validation: "leanok",
  },
  uses: [
    "prop:a2-from-three-strands",
    "prop:quantum-schur-weyl-duality",
    "prop:weyl-module-dimension",
    "thm:jones-markov-trace",
  ],
  proofs: ["prf:three-fold-quantum-schur-weyl-channels"],
  cites: ["gunaydin-gursey1973"],
  tags: ["schur-weyl", "quantum-gl", "channel-dimensions", "exclusion-channel"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/eightfold_way/eightfold_bring_klein_yjunction_l6a4_probe.py",
    witness:
      "computations/eightfold_way/eightfold-bring-klein-yjunction-l6a4.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
