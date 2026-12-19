import { remark } from "../../schema/builders";

export default remark({
  label: "rem:frame-vs-framing",
  title: "Frame and framing",
  tags: ["notation", "frame-coaction", "framing", "twist", "vacuum-ring"],
  interprets: "prop:coend-ribbon-functional",
  uses: ["def:quantum-universe", "prop:coend-ribbon-functional", "prop:full-twist-twists", "cor:vacuum-ring", "cor:closed-diagram-frame-coinvariant"],
  cites: ["kassel1995", "turaev1994"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording of the first bullet, whose link pointed forward to the quantum-universe definition (later section): \"The **frame** is the coaction $\\delta_X \\colon X \\to A \\otimes X$ of a [quantum universe](#def:quantum-universe).\"" },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim options: \"Notation remark: frame vs framing (Recommended)\" and \"Cited proposition + update frame/framing remark (Recommended)\". Notation only; the mathematical content is in prop:coend-ribbon-functional and prop:full-twist-twists." },
  ],
});
