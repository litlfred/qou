import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:probe-increment",
  label: "rem:observation-physical-roles",
  title: "Physical roles of the components of a probe increment",
  tags: ["observation", "interpretation", "jet", "adjoint"],
  uses: ["def:probe-increment", "rem:observation-photon-probe"],
});
