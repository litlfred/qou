import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-08", body: "The statement takes values in $\\mathbb{Q}$, as the Lean declaration hoefsmit_is_surreal_construction_full does. The reading of those values as dyadic surreals of birthday at most $n-1$ rests on Gonshor's sign-sequence theorem and is stated in rem:hoefsmit-is-surreal-construction-context, not in the proposition." },
  ],
  label: "prop:hoefsmit-is-surreal-construction",
  lean: {
    ref: "qou:QOU.AppendixSurreals.hoefsmit_is_surreal_construction_full",
    validation: "leanok",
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
  uses: ["meqou-geometry-and-mass:prop:hoefsmit-conway-sign-embedding", "def:sign-sequence-of-braid"],
  cites: ["gonshor1986", "conway1976"],
});
