import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-braid-word-normal-form",
  interprets: "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
  title: "The nuclear braid word and its normal form",
  uses: [
    "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
    "meqou-geometry-and-mass:prop:inductive-gb-reduction",
    "meqou-geometry-and-mass:prop:separated-support-count",
    "def:derived-atom",
  ],
  tags: ["nuclear", "braid-word", "normal-form"],
});
