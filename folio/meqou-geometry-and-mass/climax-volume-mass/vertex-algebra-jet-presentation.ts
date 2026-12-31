import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:vertex-algebra-jet-presentation",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraJetPresentationClass",
    validation: "leanok",
  },
  title: "Presentation of the QOU vertex algebra on the jet bundle",
  tracking: ["qou-0krv"],
  uses: [
    "conj:vertex-algebra-presentation",
    "rem:vertex-algebra-jet-relations-catalogue",
    "prop:vertex-algebra-jet-relations",
    "meqou-foundations:def:recursive-brane-tower",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.VertexAlgebraJetPresentationClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `jet_presentation_kernel_trivial`." },
    { kind: "status", date: "2026-12-15", body: "Defined by its presentation; the conjecture is now that the relations hold on the tensor powers and the action is faithful, replacing completeness of the list. Owner card tap 17:27:37Z 2026-12-15, option \"Define by presentation, ask faithfulness\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:vertex-algebra-jet-relations by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-0krv. The proposition keeps the proved parts (idempotence of the descent projection, J-5); the claim that the 24 relations present the jet algebra had no proof and its Lean reference was an Euler-characteristic constant." },
  ],
  cites: ["kassel1995", "jones1987", "yekutieli2010"],
  tags: ["vertex-operator", "jet-prolongation", "brane-tower", "presentation", "conjecture"],
});
