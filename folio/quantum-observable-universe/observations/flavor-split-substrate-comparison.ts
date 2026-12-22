import { remark } from "../../schema/builders";

export default remark({
  label: "rem:flavor-split-aether-comparison",
  interprets: "prop:flavor-split-aether",
  title: "Comparison of the flavor-split identity with the measured nucleon splitting",
  uses: ["prop:flavor-split-aether", "rem:flavor-split-aether-codata-comparison"],
});
