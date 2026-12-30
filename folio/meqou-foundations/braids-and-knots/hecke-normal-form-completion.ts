import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-normal-form-completion",
  title: "Hecke normal form: the n = 4 obstruction and the Bokut–Shiao completion",
  interprets: "def:hecke-normal-form",
  lean: { ref: "qou:QOU.GrobnerShirshov.HeckeNormalFormCompletion.normal_form_completion_every_item" },
  cites: ["bokut2001", "kimlee2018", "bergman1978", "hermann1926", "shirshov1962"],
  uses: ["def:hecke-normal-form", "prop:hecke-groebner-shirshov-basis", "prop:hecke-standard-basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxc. Lean: HeckeTemperleyLieb/HeckeNormalFormCompletion.lean, over every non-zero commutative ring and for every quadratic relation, on top of QOU/GrobnerShirshov/HeckeBasisStatements.lean." },
    { kind: "status", date: "2026-12-25", body: "Split from def:hecke-normal-form (bean cldt, clarity-defn-tight): the non-confluence example, the completion argument and the Bergman/Hermann/Shirshov provenance, unchanged; the definition keeps the completed rule family in summary." },
  ],
});
