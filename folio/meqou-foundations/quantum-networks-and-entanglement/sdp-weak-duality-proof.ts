import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sdp-weak-duality",
  renamedFrom: ["meqou-annexes:prf:sdp-weak-duality"],
  title: "Proof: weak duality and the zero-slack optimality certificate for a semidefinite program over an ordered ring",
  uses: ["prop:sdp-weak-duality"],
  lean: { ref: "qou:MathlibExt.OrderedRing.PositiveForms.sdp_weak_duality" },
});
