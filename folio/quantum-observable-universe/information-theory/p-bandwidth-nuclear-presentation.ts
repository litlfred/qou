import { remark } from "../../schema/builders";

export default remark({
  label: "rem:p-bandwidth-nuclear-presentation",
  title: "The bandwidth conjecture for the nuclear presentation",
  interprets: "conj:p-bandwidth-bound",
  tags: ["skein-bandwidth", "transfer-matrix"],
  uses: ["conj:p-bandwidth-bound", "prop:skein-polynomial-transfer-matrix"],
});
