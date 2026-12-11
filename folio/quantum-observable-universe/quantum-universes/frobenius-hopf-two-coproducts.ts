import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frobenius-hopf-two-coproducts",
  title: "One coproduct or two",
  interprets: "def:frobenius-hopf-aether",
  uses: ["def:frobenius-hopf-aether"],
  lean: { ref: "qou:QOU.Core.RadfordAntipode.antipode_eq_integral_formula",
    validation: "not_checked",
  },
  tags: ["frobenius", "hopf-algebra", "antipode", "integral", "aether"],
});
