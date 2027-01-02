import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:dq-module-bun-g",
  label: "rem:dq-module-consequences",
  title: "What the definition changes in the conjecture",
  uses: ["def:dq-module-bun-g", "prop:dq-module-support"],
  cites: ["benzvi-nadler2016-betti", "bogdanova2026-quantum-betti"],
  tags: ["geometric-langlands", "twisted-sheaves", "scope"],
});
