import { remark } from "../../schema/builders";

export default remark({
  label: "rem:toffoli-lp-stability-comparison",
  interprets: "prop:toffoli-lp-stability",
  title: "Comparison of Toffoli LP-stability with measurement",
  uses: ["prop:toffoli-lp-stability"],
});
