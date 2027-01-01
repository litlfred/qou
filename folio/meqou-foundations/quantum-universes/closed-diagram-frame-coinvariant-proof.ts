import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-diagram-frame-coinvariant",
  title: "Proof that closed diagrams are frame-coinvariant",
  uses: ["cor:closed-diagram-frame-coinvariant"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The formal check is `closed_frame_coinvariant`, which rewrites with the naturality square, the hypothesis on $\\delta_{\\mathbf{1}}$ and Mathlib's `leftUnitor_inv_naturality`. It holds in any monoidal category. $\\blacksquare$»" },
  ],
});
