import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:tangent-tower-evaluation",
  label: "rem:tangent-tower-evaluation",
  title: "Two ways to split a volume into levels",
  lean: { ref: "qou:QOU.MassTheory.WindingSectors.figureEight_windingSectors", validation: "leanok" },
  tags: ["hyperbolic-volume", "figure-eight", "dilogarithm", "obstruction"],
  cites: ["thurston1978"],
  uses: ["prop:tangent-tower-evaluation", "meqou-foundations:prop:twisted-cocycle-lift", "meqou-foundations:prop:tangent-torsor-lifting", "meqou-foundations:thm:qu-to-qou"],
});
