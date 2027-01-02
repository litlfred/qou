import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-normal-form-completion",
  title: "Hecke normal form: the n = 4 obstruction and the Bokut–Shiao completion",
  interprets: "def:hecke-normal-form",
  cites: ["bokut2001", "kimlee2018", "bergman1978", "hermann1926", "shirshov1962"],
  uses: ["def:hecke-normal-form", "prop:hecke-groebner-shirshov-basis", "prop:hecke-standard-basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxc. Lean: HeckeTemperleyLieb/HeckeNormalFormCompletion.lean, over every non-zero commutative ring and for every quadratic relation, on top of QOU/GrobnerShirshov/HeckeBasisStatements.lean." },
    {
      kind: "note",
      date: "2026-12-30",
      body: "Vol 1 Option C Anick-Koszul prose integration: added two-regime Gröbner-Shirshov / Anick-Koszul unification (Regime I Priddy quadratic Koszul collapse vs Regime II cubic-braid off-diagonal Anick chains & five spectral effects locking cos^2(theta) = 1/[2]_q^2) and Bring-Hecke Hilbert factorization H_Bring(t) = H_{H_3}(t)/(1 - t)^2 backed by QOU.GrobnerShirshov.AnickKoszulUnification (#21838) and QOU.Core.GenericAetherHilbertSeriesAndBringThetaFactorizationBridge (#21841).",
      see: "docs/audits/2026-12-30-vol1-anick-koszul-and-time-terminology-audit.md",
    },
    { kind: "status", date: "2026-12-25", body: "Split from def:hecke-normal-form (bean cldt, clarity-defn-tight): the non-confluence example, the completion argument and the Bergman/Hermann/Shirshov provenance, unchanged; the definition keeps the completed rule family in summary." },
  ],
  lean: { ref: "qou:QOU.GrobnerShirshov.HeckeNormalFormCompletion.normal_form_completion_every_item" },
});
