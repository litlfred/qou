import { remark } from "../../schema/builders";

export default remark({
  label: "rem:aether-parameter-interpolation",
  title: "The aether deformation parameter as the interpolation field of the differential",
  interprets: "thm:aether-parameter-exists",
  uses: ["thm:aether-parameter-exists", "def:aether-parameter"],
  tags: ["substrate", "deformation", "archimedean"],
});
