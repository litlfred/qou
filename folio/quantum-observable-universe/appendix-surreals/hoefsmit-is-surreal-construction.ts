import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration hoefsmit_is_surreal_construction proves that the sign-sequence map on two-row standard tableaux of size $n$ is injective with sequences of length $n-1$, sends the one-row tableau to $n-1$ (positive for $n \\geq 2$) and is not surjective for $n \\geq 3$; the birthday bound of item 3 and the landing in the dyadic surreals $\\mathbf{No}^{\\mathrm{dy}}_{\\leq n}$ (the values are taken in $\\mathbb{Q}$) are not formalised." },
  ],
  label: "prop:hoefsmit-is-surreal-construction",
  lean: {
    ref: "qou:QOU.AppendixSurreals.hoefsmit_is_surreal_construction",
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
