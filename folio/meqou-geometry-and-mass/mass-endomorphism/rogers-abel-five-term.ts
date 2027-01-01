import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:rogers-abel-five-term",
  title: "Abel's five-term relation for the Rogers dilogarithm on $(0,1)$",
  tags: ["dilogarithm", "rogers", "five-term", "abel", "five-two"],
  lean: {
    ref: "qou:FiveTwoAbelFiveTerm.rogersL_fiveTerm",
    validation: "leanok",
  },
  uses: ["lem:rogers-dilogarithm-reflection"],
  cites: ["abel1826", "rogers1907", "lewin1981"],
});
