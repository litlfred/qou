import { remark } from "../../schema/builders";

export default remark({
  label: "rem:u1-phase-tube",
  renamedFrom: ["meqou-standard-model:rem:u1-phase-tube"],
  title: "The single $\\mathrm{U}(1)$ phase tube at $q = 1$",
  tags: ["u1", "phase-tube", "color-tube", "commutative-limit", "interpretation"],
  uses: [
    "meqou-foundations:prop:u1-equivariant-reduction",
  ],
  interprets: "meqou-foundations:prop:u1-equivariant-reduction",
});
