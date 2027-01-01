import { remark } from "../../schema/builders";

export default remark({
  label: "rem:groebner-nf-computation",
  title: "Gröbner--Shirshov normal form computation with quotient ideals",
  tags: [
    "groebner-basis",
    "normal-form",
    "hecke-algebra",
    "quotient-ideal",
    "transfer-matrix",
    "shell-closure",
    "pauli-exclusion",
    "computational-witness",
  ],
  interprets: "meqou-standard-model:prop:shell-closure-normal-form",
  uses: ["meqou-standard-model:prop:beta-decay-transfer-matrix"],
});
