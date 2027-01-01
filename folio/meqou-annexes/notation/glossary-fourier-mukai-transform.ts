import { remark } from "../../schema/builders";

export default remark({
  label: "rem:glossary-fourier-mukai-transform",
  title: "Fourier–Mukai transform",
  tags: ["glossary", "homological-algebra", "derived", "integral-transform"],
  uses: ["rem:glossary-derived-category"],
  defines: ["fourier-mukai-transform"],
  cites: ["orlov1997", "bondal-vandenbergh2003"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Mathlib reference.**\nNone. The derived categories involved are `DerivedCategory`; no pushforward or derived tensor product of sheaves is formalised." },
  ],
});
