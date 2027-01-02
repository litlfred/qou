import { remark } from "../../schema/builders";

export default remark({
  label: "rem:p-bandwidth-nuclear-presentation",
  title: "Bandwidth of the nuclear presentation",
  interprets: "meqou-geometry-and-mass:rem:p-bandwidth-bound",
  tags: ["skein-bandwidth", "transfer-matrix"],
  uses: ["meqou-geometry-and-mass:rem:p-bandwidth-bound", "prop:skein-polynomial-transfer-matrix"],
});
