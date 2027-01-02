import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-geometry-and-mass:prop:nuclear-groebner-reduction",
  label: "rem:nucleon-nf-observability",
  uses: ["meqou-geometry-and-mass:def:color-tube-fibers", "def:categorical-neutron", "def:categorical-proton"],
  title:
    "Observability structure of the nucleon normal form",
  tags: [
    "normal-form",
    "observable",
    "virtual",
    "color-tube",
    "hecke-algebra",
    "nucleon",
    "neutron",
    "proton",
    "beta-decay",
    "sign-pattern",
    "computational-witness",
  ],
});
