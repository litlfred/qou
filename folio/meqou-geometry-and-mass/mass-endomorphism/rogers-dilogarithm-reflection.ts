import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:rogers-dilogarithm-reflection",
  title:
    "The Rogers dilogarithm on $(0,1)$ satisfies $L(x) + L(1-x) = \\pi^2/6$",
  tags: ["dilogarithm", "rogers", "reflection", "five-two"],
  lean: {
    ref: "qou:FiveTwoRogersReflection.rogersL_reflection",
    validation: "leanok",
  },
  uses: [],
  cites: ["rogers1907", "lewin1981"],
});
