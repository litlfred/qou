import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:qu-to-qou",
  label: "rem:qu-to-qou-terminal-fibre",
  title: "Terminal fibre data at the end of descent",
  tags: ["descent", "fibre-functor", "involution", "branch-points"],
  uses: ["thm:qu-to-qou", "prop:fiber-adjoint-involution"],
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Moved from item 5 of thm:qu-to-qou (owner card 2026-12-11, \"Split: prove, cite, remark\": \"move vague item 5 to a remark\"). The former item read: \"*Terminal fiber data.* At each branch point $p$, the QOU reduces to fiber data $(A, \\tau, q(p))$ with the involution $\\sigma \\colon \\mathbb{P}(V) \\hookrightarrow \\mathrm{Ad}(A)$ ([fibre adjoint involution](#prop:fiber-adjoint-involution)).\"" },
  ],
});
