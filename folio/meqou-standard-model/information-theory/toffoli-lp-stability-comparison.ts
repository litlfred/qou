import { remark } from "../../schema/builders";

export default remark({
  label: "rem:toffoli-lp-stability-comparison",
  interprets: "meqou-geometry-and-mass:prop:toffoli-lp-stability",
  title: "Comparison of Toffoli LP-stability with measurement",
  uses: ["meqou-geometry-and-mass:prop:toffoli-lp-stability"],
});
