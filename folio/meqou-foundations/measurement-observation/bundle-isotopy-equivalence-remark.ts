import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bundle-isotopy-equivalence-remark",
  title: "Isotopy invariance of state-bundle initial conditions",
  interprets: "def:bundle-isotopy-equivalence",
  tags: ["definition-commentary"],
  uses: [
    "def:bundle-isotopy-equivalence",
  ],
});
