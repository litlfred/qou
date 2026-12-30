import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-dimension-layer-remark",
  title: "Invariants retained at the $q$-dimension layer",
  interprets: "def:q-dimension-layer",
  uses: [
    "def:q-dimension-layer",
    "def:delta-q-decoration",
  ],
});
