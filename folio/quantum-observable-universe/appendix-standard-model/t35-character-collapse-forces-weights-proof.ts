import { proof } from "../../schema/builders";

export default proof({
  label: "prf:t35-character-collapse-forces-weights",
  of: "prop:t35-character-collapse-forces-weights",
  title: "Proof of on the three-strand Hecke algebra the weighted character sum of the torus word T(3,5) equals q to the 10 minus q to the minus 10 only for the weights 1, 0, minus 1",
  lean: { ref: "qou:QOU.AlphaEM.T35Linchpin.hook_trace_T35" },
  uses: ["prop:t35-character-collapse-forces-weights"],
});
