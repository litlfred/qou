import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-proton-mass-splitting-comparison",
  interprets: "prop:neutron-proton-mass-splitting",
  title: "Comparison of the neutron-proton mass splitting with measurement",
  uses: ["prop:neutron-proton-mass-splitting"],
});
