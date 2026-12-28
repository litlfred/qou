import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-braid-not-predetermined",
  title: "The braid is not predetermined: flow versus observation",
  tags: [
    "observation",
    "braid",
    "reeb-flow",
    "initial-conditions",
    "open-map",
    "computable-sections",
  ],
  uses: [
    "def:probe-increment",
    "def:bundle-initial-conditions",
  ],
});
