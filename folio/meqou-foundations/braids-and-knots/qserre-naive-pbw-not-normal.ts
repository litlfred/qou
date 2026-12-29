import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qserre-naive-pbw-not-normal",
  title: "The order $E\\,K\\,F$ is not the normal-form order of the $q$-Serre system",
  interprets: "prop:gs-normal-form-basis",
  lean: { ref: "ugb:UGB.GrobnerShirshov.pbw_monomials_are_not_all_normal_forms" },
  uses: ["prop:gs-normal-form-basis", "rem:enveloping-algebra"],
  tags: ["groebner-shirshov", "pbw", "quantum-group", "enveloping-algebra"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-19",
      body: "Lean: `UGB.GrobnerShirshov.pbw_monomials_are_not_all_normal_forms` (`NormalForms.lean`) exhibits the word $K K^{-1}$ as reducible. The basis in the order $F^{c}E^{a}K^{n}$ is `QOU.GrobnerShirshov.qSerre_pbw_basis`. Bean `qou-5pw4`.",
    },
  ],
});
