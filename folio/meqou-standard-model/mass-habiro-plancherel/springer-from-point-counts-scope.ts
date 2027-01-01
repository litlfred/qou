import { remark } from "../../schema/builders";

export default remark({
  label: "rem:springer-from-point-counts-scope",
  title: "What Springer's theorem from point counts does not say",
  interprets: "meqou-foundations:thm:gln-springer-point-count-correspondence",
  uses: ["meqou-foundations:thm:gln-springer-point-count-correspondence", "meqou-foundations:prop:nilpotent-fixed-flag-point-count"],
  cites: ["borho-macpherson1983"],
  tags: ["springer-correspondence", "springer-fibre", "prior-art"],
});
