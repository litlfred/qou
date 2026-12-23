import { prose } from "../../schema/builders";

export default prose({
  label: "ugb-hadic-intro",
  title: "Overview",
  uses: [
    "def:ugb-hadic-setting",
    "lem:ugb-adic-topological-basis",
    "thm:ugb-hadic-groebner",
    "thm:buchberger",
  ],
  cites: ["hellstrom2007diamond"],
});
