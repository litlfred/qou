import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nine-strand-scale-window",
  interprets: "prop:nine-strand-conditional-discharge",
  title: "Numerical scale window for the nine-strand reduction",
  uses: ["prop:nine-strand-conditional-discharge", "def:aether-parameter"],
  tags: ["nine-strand", "beta-decay", "numerical-evaluation"],
});
