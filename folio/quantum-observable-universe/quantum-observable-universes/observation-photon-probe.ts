import { remark } from "../../schema/builders";

export default remark({
  label: "rem:observation-photon-probe",
  title: "The probe space $W_1$",
  tags: ["observation", "photon"],
  interprets: "def:probe-increment",
  uses: ["def:probe-increment", "def:photon"],
});
