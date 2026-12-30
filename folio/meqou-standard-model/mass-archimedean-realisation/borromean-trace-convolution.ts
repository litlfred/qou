import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-trace-convolution",
  title: "One convolution relates the quaternion and Markov traces of the Borromean braid, and its kernel is infinite",
  lean: { ref: "qou:QOU.MassTheory.BorromeanTraceConvolution.borromean_trace_convolution" },
  proofs: ["prf:borromean-trace-convolution"],
  uses: [
    "prop:crossed-module-euler-characteristic",
    "meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form",
  ],
  tags: ["geom", "h-expansion", "power-series", "borromean"],
});
