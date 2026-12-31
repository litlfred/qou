import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vertex-algebra-presentation",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraPresentationClass",
    validation: "leanok",
  },
  title: "Presentation of the QOU vertex algebra by Hecke relations",
  tracking: ["qou-d7x7"],
  uses: [
    "rem:vertex-algebra-relations-catalogue",
    "prop:vertex-algebra-relations",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraPresentationClass`, `0` global instances, `fake_retirements = 0`) with proved cubic reduction `hecke_presentation_cubic_reduction`." },
    { kind: "status", date: "2026-12-15", body: "Defined by its presentation; the conjecture is now that the relations hold on the tensor powers and the action is faithful, replacing completeness of the list. Owner card tap 17:27:37Z 2026-12-15, option \"Define by presentation, ask faithfulness\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:vertex-algebra-relations by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-d7x7. The proposition keeps the proved relations QUO-2 and QUO-3a; the claim that the 25 relations present the vertex algebra had no proof and its Lean reference was an unrelated arithmetic identity." },
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  tags: ["vertex-operator", "hecke-algebra", "knot-coordinates", "presentation", "conjecture"],
});
