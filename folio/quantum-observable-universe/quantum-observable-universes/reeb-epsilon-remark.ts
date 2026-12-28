import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reeb-epsilon-remark",
  title: "The Reeb infinitesimal is a scalar",
  interprets: "def:reeb-epsilon",
  tags: ["definition-commentary"],
  uses: [
    "def:reeb-epsilon",
    "prop:reeb-derivation-weights",
  ],
});
