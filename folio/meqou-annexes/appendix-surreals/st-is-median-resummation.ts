import { remark } from "../../schema/builders";

export default remark({
  label: "rem:st-is-median-resummation",
  title:
    "The standard-part map acts as Écalle median resummation on transseries values",
  interprets: "def:ecalle-borel-resummation",
  tags: [
    "archimedean-bridge",
    "surreal-numbers",
    "standard-part",
    "median-resummation",
    "resurgence",
    "transseries",
    "archimedean",
  ],
  uses: [
    "meqou-foundations:def:surreal-standard-part-functor",
    "def:ecalle-borel-resummation",
    "prop:kashaev-standard-part",
  ],
  cites: [
    "berarducci-mantova2019","crew2023", "ecalle1981", "berarducci-mantova2018", "arxiv-2302.08363v2", "mcspirit-rolen2025"],
});
