import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tl-bratteli-walk",
  of: "prop:tl-bratteli-walk",
  title: "Proof of the Bratteli walk proposition",
  uses: ["prop:tl-bratteli-walk"],
  cites: ["mathlib2020"],
  lean: { ref: "qou:QOU.Core.QStepIdentities.BratteliProcess.tl_bratteli_walk_statement" },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): tl_bratteli_walk" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (Mathlib `MeasureTheory.ae_mem_limsup_atTop_iff`) | Lean statement pending. | (`p_down_ge`)" },
  ],
  citedSteps: [{ cite: "mathlib2020" }],
});
