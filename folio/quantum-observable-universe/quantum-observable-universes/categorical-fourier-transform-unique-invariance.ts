import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-fourier-unique",
  label: "rem:categorical-fourier-unique-invariance",
  title: "Uniqueness and the harmonic decomposition",
  uses: ["conj:categorical-fourier-peter-weyl"],
  tags: ["fourier", "uniqueness", "invariant"],
});
