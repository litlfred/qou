import { remark } from "../../schema/builders";

export default remark({
  label: "rem:dressed-particle-properties",
  title: "Composition of dressings",
  interprets: "def:dressed-particle",
  uses: ["def:dressed-particle"],
  tags: [
    "dressing",
    "composition",
    "confinement-category",
  ],
});
