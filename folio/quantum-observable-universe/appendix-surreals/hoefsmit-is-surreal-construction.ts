import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "The Lean declaration hoefsmit_is_surreal_construction proves that the sign-sequence map on two-row standard tableaux of size $n$ is injective with sequences of length $n-1$, that the dyadic evaluation sends the one-row tableau to $n-1$ (positive for $n \\geq 2$), and that some length-$(n-1)$ word is missed for $n \\geq 3$. The same module proves the append rule for row-1 and row-2 extensions (hoefsmitSurrealSignSeq_extendRow1, hoefsmitSurrealSignSeq_extendRow2) and injectivity of the dyadic evaluation into $\\mathbb{Q}$ (hoefsmitGonshor_injective). The values are taken in $\\mathbb{Q}$, so the identification with the dyadic surreals $\\mathbf{No}^{\\mathrm{dy}}_{\\leq \\max(n-1,0)}$ and the birthday bound of item 3 rest on Gonshor's sign-sequence theorem and are not formalised." },
  ],
  label: "prop:hoefsmit-is-surreal-construction",
  lean: {
    ref: "qou:QOU.AppendixSurreals.hoefsmit_is_surreal_construction_full",
    validation: "not_checked",
  },
  title:
    "Hoefsmit seminormal form is Conway's $\\{L \\mid R\\}$ construction",
  tags: [
    "surreal-numbers",
    "hoefsmit",
    "hecke-eigenspace",
    "conway-construction",
    "L-R-split",
    "bridge",
  ],
  uses: ["def:sign-sequence-of-braid"],
  cites: ["gonshor1986", "conway1976"],
});
