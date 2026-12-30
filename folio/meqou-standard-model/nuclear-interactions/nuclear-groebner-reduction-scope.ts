import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-groebner-reduction-scope",
  interprets: "prop:nuclear-groebner-reduction",
  title: "Scope of the nuclear normal form",
  uses: ["prop:nuclear-groebner-reduction", "meqou-foundations:def:hecke-normal-form"],
  tags: ["groebner-shirshov", "hecke-algebra", "normal-form", "ground-ring"],
});
