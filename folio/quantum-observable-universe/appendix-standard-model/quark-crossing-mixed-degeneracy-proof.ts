import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-crossing-mixed-degeneracy",
  of: "prop:quark-crossing-mixed-degeneracy",
  title: "Proof of mixed eigenvalues of a product of two Hecke crossings coincide exactly for equal strand parameters, and then both are minus one",
  lean: { ref: "qou:QOU.StandardModel.JointVolumeCartanF8Bridge.quark_crossing_eigenvalue_diff" },
  uses: ["prop:quark-crossing-mixed-degeneracy"],
});
