import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Quaternionic matrices and flags",
  label: "chap:quaternionic-matrices",
  sections: [
    section({
      title: "The strict Bruhat normal form",
      label: "sec:strict-bruhat-normal-form",
      blocks: ["strict-bruhat-normal-form", "sp-in-sl"],
    }),
  ],
});
