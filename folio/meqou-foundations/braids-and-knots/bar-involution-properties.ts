import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-properties",
  interprets: "def:bar-involution",
  title:
    "Bar-involution: the $P_{\\mathrm{avg}}$ / $P_{\\mathrm{skew}}$ canonical projections and the QOU bar-type classification",
  uses: [
    "def:bar-involution",
    "def:categorical-q-reeb-flow",
  ],
  tags: [
    "lean-infrastructure",
    "bar-invariance",
    "categorical-action",
    "notation",
    "classification",
  ],
});
