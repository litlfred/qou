import { remark } from "../../schema/builders";

export default remark({
  label: "rem:springer-from-point-counts-scope",
  title: "What Springer's theorem from point counts does not say",
  interprets: "thm:springer-from-point-counts",
  uses: ["thm:springer-from-point-counts", "prop:nilpotent-fixed-flag-count"],
  cites: ["borho-macpherson1983"],
  tags: ["springer-correspondence", "springer-fibre", "prior-art"],
});
