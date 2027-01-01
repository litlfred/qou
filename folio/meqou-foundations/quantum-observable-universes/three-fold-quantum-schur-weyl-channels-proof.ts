import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-fold-quantum-schur-weyl-channels",
  renamedFrom: ["prf:schur-weyl-eightfold"],
  of: "prop:three-fold-quantum-schur-weyl-channels",
  title: "Proof of the three-fold quantum Schur--Weyl channel dimensions and rank-$3$ threshold",
  uses: [
    "prop:three-fold-quantum-schur-weyl-channels",
    "prop:quantum-schur-weyl-duality",
    "prop:weyl-module-dimension",
    "prop:a2-from-three-strands",
  ],
  lean: { ref: "qou:QOU.SchurWeyl.QuantumGL.eightfold_channels" },
});
