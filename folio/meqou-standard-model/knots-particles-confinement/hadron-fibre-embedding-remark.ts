import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hadron-fibre-embedding-remark",
  title: "Embedding of hadrons in the geometric fibre",
  interprets: "def:hadron-fibre-embedding",
  tags: ["hadron", "fibre"],
  uses: [
    "def:hadron-fibre-embedding",
  ],
});
