import { remark } from "../../schema/builders";

export default remark({
  label: "rem:eos-borromean-cfl-comparison",
  interprets: "prop:eos-borromean-cfl",
  title: "Mass scales and stiffness ratio at the aether parameter",
  uses: ["prop:eos-borromean-cfl"],
});
