import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-braid-word-normal-form",
  interprets: "prop:nuclear-groebner-reduction",
  title: "The nuclear braid word and its normal form",
  uses: [
    "prop:nuclear-groebner-reduction",
    "prop:inductive-gb-reduction",
    "prop:separated-support-count",
    "def:derived-atom",
  ],
  tags: ["nuclear", "braid-word", "normal-form"],
});
