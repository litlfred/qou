import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-foundations:prop:meson-em-sinh-closed-form",
  label: "rem:meson-em-sinh-ratio-reading",
  title: "The meson mass ratio and its electromagnetic factor",
  tags: ["meson","alpha-em","empirical-comparison","interpretation"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): is framework-derived and Lean-proved;" },
    {
      kind: "refined-framing",
      date: "2026-11-15",
      body:
        "Moved out of the statement of `prop:meson-em-sinh-closed-form` on owner ruling (2026-11-15): physical and empirical readings are kept out of proposition statements and recorded as interpreting remarks. The text is unchanged.",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([fine-structure data](#sec:fine-structure-data))" },
  ],
  computation: {
    engine: "mpmath",
    script: "computations/meson_em_sinh_closed_form.py",
    witness: "computations/meson-em-sinh-closed-form.witness.json",
    status: "experimental",
  },
});
