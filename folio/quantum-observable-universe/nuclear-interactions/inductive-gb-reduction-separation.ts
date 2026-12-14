import { remark } from "../../schema/builders";

export default remark({
  label: "rem:inductive-gb-reduction-separation",
  interprets: "prop:inductive-gb-reduction",
  title: "Separated supports do not split",
  uses: ["prop:inductive-gb-reduction", "prop:nuclear-groebner-reduction"],
  cites: ["humphreys1990"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form"],
});
