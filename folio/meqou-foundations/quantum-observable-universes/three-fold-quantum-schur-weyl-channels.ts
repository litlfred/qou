import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-fold-quantum-schur-weyl-channels",
  title: "Three-fold quantum Schur--Weyl channel dimensions and rank-$3$ exclusion-channel threshold",
  lean: {
    ref: "qou:QOU.SchurWeyl.QuantumGL.eightfold_channels",
    validation: "leanok",
  },
  uses: ["prop:a2-from-three-strands", "prop:quantum-schur-weyl-duality", "prop:weyl-module-dimension"],
  proofs: ["prf:three-fold-quantum-schur-weyl-channels"],
  cites: ["gunaydin-gursey1973"],
  tags: ["schur-weyl", "quantum-gl", "channel-dimensions", "exclusion-channel"],
});
