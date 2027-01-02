import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:def:vertex-operator",
  label: "rem:vertex-operator-dictionary",
  title: "VOA--QOU dictionary",
  uses: [
    "meqou-foundations:def:reeb-time-loop",
    "meqou-foundations:def:reeb-bundle",
    "meqou-foundations:def:vertex-operator",
    "meqou-foundations:rem:observation-fermion-action",
  ],
  tags: [
    "vertex-operator", "VOA", "dictionary",
    "conformal-weight", "central-charge", "interpretation",
  ],
  cites: ["frenkel2004"],
});
