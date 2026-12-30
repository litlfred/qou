import { remark } from "../../schema/builders";

export default remark({
  label: "rem:transparency-does-not-give-restriction",
  title: "Transparency does not supply restriction",
  interprets: "prop:vacuum-restriction-braided",
  uses: ["prop:vacuum-restriction-braided", "meqou-annexes:rem:glossary-symmetric-monoidal-category"],
  cites: ["mueger2012-modular-categories", "cartier-foata1969", "diekert1990"],
  tags: ["muger-centre", "transparency", "restriction", "no-go", "trace-monoid"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «(Lean: `MathlibExt.MugerCentre.comm_of_restriction`).» | «(Lean: `MathlibExt.MugerCentre.Example.no_restriction_V`).» | «(Lean: `MathlibExt.MugerCentre.TraceMonoid.erase`).»" },
  ],
});
