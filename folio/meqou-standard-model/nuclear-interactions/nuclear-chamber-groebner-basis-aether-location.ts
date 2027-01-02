import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-chamber-groebner-basis-aether-location",
  interprets: "meqou-geometry-and-mass:prop:nuclear-chamber-groebner-basis",
  title: "Location of the aether binding energies in the physical chamber",
  uses: ["meqou-geometry-and-mass:prop:nuclear-chamber-groebner-basis"],
});
