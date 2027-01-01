import { remark } from "../../schema/builders";

export default remark({
  label: "rem:categorical-sha-local-global",
  title: "The monoidal localisation kernel as a local--global invariant",
  interprets: "meqou-foundations:def:categorical-invariant-hom-group",
  tags: [
    "localisation-kernel",
    "local-global",
    "categorical",
  ],
  uses: [
    "meqou-foundations:def:categorical-invariant-hom-group",
  ],
});
