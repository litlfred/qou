import { example } from "../../schema/builders";

export default example({
  label: "ex:pairing-repeats",
  title: "Two meetings are not two pairings",
  tags: ["category-theory", "ribbon", "pairing", "dirac", "pre-transcription"],
  lean: { ref: "qou:MathlibExt.CategoricalPairing.repeated_meeting_defect", validation: "not_checked" },
  uses: ["def:categorical-pairing", "prop:hecke-relations-from-braiding"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "Lean proves the relations for σ² and σ⁴ and the last identity from q·q⁻¹ = 1. The two values of the closing (1 to [2], σ to q²) are inputs of the example." },
  ],
});
