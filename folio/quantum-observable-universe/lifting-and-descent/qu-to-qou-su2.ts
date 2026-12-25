import { example } from "../../schema/builders";

export default example({
  interprets: "thm:qu-to-qou",
  label: "ex:qu-to-qou-su2",
  title:
    "Structural properties of a QOU: $\\mathrm{SU}(2)$ verification",
  tags: ["su2", "main-theorem", "qou", "descent"],
  uses: ["thm:qu-to-qou", "rem:qu-to-qou-terminal-fibre", "ex:yekutieli-lifting-su2"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "thm:qu-to-qou split (owner card 2026-12-11, \"Split: prove, cite, remark\"): its former item 5 (terminal fibre data) is now rem:qu-to-qou-terminal-fibre and its items are renumbered, so the paragraph formerly headed \"(5) Terminal fiber data\" now points at the remark and the conclusion counts properties (1)–(4)." },
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): the earlier claim that the jet-tower obstruction satisfies $\\kappa_n \\geq 1$ at every level on $\\mathbb{CP}^1$ was retracted." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see the [proof of QU-to-QOU](#prf:qu-to-qou)." },
  ],
});
