import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-fourier-unique",
  label: "rem:categorical-fourier-unique-invariance",
  title: "Uniqueness and the harmonic decomposition",
  uses: ["prop:categorical-fourier-peter-weyl", "prop:fourier-block-traces"],
  tags: ["fourier", "uniqueness", "invariant"],
});
