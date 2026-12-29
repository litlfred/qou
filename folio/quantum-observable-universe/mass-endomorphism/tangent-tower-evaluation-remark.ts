import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:tangent-tower-evaluation",
  label: "rem:tangent-tower-evaluation",
  title: "Two ways to split a volume into levels",
  lean: { ref: "qou:QOU.MassTheory.WindingSectors.figureEight_windingSectors", validation: "leanok" },
  tags: ["hyperbolic-volume", "figure-eight", "dilogarithm", "obstruction"],
  cites: ["thurston1978"],
  uses: ["prop:tangent-tower-evaluation", "prop:twisted-cocycle-lift", "prop:tangent-torsor-lifting", "thm:qu-to-qou"],
});
