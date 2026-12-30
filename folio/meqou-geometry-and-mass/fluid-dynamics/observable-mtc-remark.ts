import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:observable-mtc",
  label: "rem:observable-mtc-remark",
  title: "Semisimplicity, simple objects and modularity at $q = e^{i\\pi/N}$",
  uses: ["def:observable-mtc", "prop:observable-mtc-modular", "prop:truncated-category-every-root"],
  cites: ["moore-seiberg1989"],
});
