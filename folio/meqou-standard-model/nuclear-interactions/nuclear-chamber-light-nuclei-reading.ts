import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nuclear-chamber-light-nuclei-reading",
  interprets: "meqou-geometry-and-mass:prop:nuclear-chamber-groebner-basis",
  title: "Light nuclei in the cluster chamber",
  uses: [
    "meqou-geometry-and-mass:prop:nuclear-chamber-groebner-basis",
    "def:categorical-proton",
    "def:categorical-neutron",
  ],
  tags: ["nuclear-binding", "drip-line", "hoyle-state"],
});
