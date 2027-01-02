import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:braiding-eigenvalue-extraction",
  label: "rem:sqrt-q-ribbon-structure",
  title: "The element $\\sqrt{q}$ and the ribbon structure",
  tags: [
    "ribbon",
    "twist",
    "sqrt-q",
    "tqft",
    "framed-links",
    "braiding",
    "eigenvalue",
  ],
  uses: [
    "prop:braiding-eigenvalue-extraction",
    "rem:tqft-context",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «conditional on $V\\otimes V=\\mathrm{Sym}^2\\oplus\\mathrm{Alt}^2$ (Lean: `kink_identity`);»" },
  ],
});
