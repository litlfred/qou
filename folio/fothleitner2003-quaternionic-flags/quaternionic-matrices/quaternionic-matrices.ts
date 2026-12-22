import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quaternionic matrices and flags",
  label: "chap:quaternionic-matrices",
  sections: [
    section({
      title: "The strict Bruhat normal form",
      label: "sec:strict-bruhat-normal-form",
      blocks: ["fl-matrix-subgroups", "strict-bruhat-normal-form", "fl-bruhat-decomposition"],
    }),
    section({
      title: "The symplectic group and the flag manifold",
      label: "sec:fl-symplectic-group-and-flag",
      blocks: ["sp-in-sl", "fl-spheroid-and-flag", "fl-example-hp1-cells"],
    }),
  ],
});
