import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-archimedean",
  title: "Archimedean realisation of observation",
  tags: ["observation", "archimedean"],
  uses: [
    "def:probe-increment",
    "ex:c-quantum-observable-universe",
  ],
});
