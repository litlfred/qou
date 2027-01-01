import { remark } from "../../schema/builders";

export default remark({
  label: "rem:springer-fibre-convention-scope",
  title: "Prior art: Springer's correspondence and the convention behind the sign of $\\Delta_\\lambda$",
  interprets: "meqou-foundations:prop:partition-a-function-euler-characteristic",
  uses: ["meqou-foundations:prop:nilpotent-fixed-flag-point-count"],
  cites: ["shoji2019"],
  tags: ["springer-correspondence", "springer-fibre", "a-function", "sign-convention", "prior-art"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-23",
      body: "Relocated from block prose (Milnor Voice A; Lean talk out of prose): prop:delta-lambda-dt-index-unification is proved in Lean without citing Shoji 2019.",
    },
  ],
});
