import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-chamber-groebner-basis-aether-location",
  interprets: "prop:nuclear-chamber-groebner-basis",
  title: "Location of the aether binding energies in the physical chamber",
  uses: ["prop:nuclear-chamber-groebner-basis"],
});
