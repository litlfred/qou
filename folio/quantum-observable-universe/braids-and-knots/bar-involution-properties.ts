import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bar-involution-properties",
  interprets: "def:bar-involution",
  title:
    "Bar-involution: the $P_{\\mathrm{avg}}$ / $P_{\\mathrm{skew}}$ canonical projections and the QOU bar-type classification",
  uses: [
    "def:bar-involution",
    "prop:c5-involution-leibniz-decomposition",
    "def:categorical-q-reeb-flow",
    "conj:chirality-residue-mass-term",
  ],
  tags: [
    "lean-infrastructure",
    "bar-invariance",
    "categorical-action",
    "notation",
    "classification",
  ],
});
