import { proof } from "../../schema/builders";

export default proof({
  label: "prf:borromean-trace-convolution",
  of: "prop:borromean-trace-convolution",
  title: "Proof: One convolution relates the quaternion and Markov traces of the Borromean braid, and its kernel is infinite",
  uses: ["prop:borromean-trace-convolution"],
  lean: { ref: "qou:QOU.MassTheory.BorromeanTraceConvolution.borromean_trace_convolution" },
});
