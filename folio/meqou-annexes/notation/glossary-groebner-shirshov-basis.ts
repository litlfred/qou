import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-groebner-shirshov-basis",
  title: "Gröbner–Shirshov basis",
  tags: ["glossary", "algebra"],
  uses: ["meqou-foundations:def:hecke-normal-form"],
  cites: ["shirshov1962", "bokut2005", "bergman1978"],
  defines: ["groebner-shirshov-basis"],
});
