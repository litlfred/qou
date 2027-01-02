import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hoefsmit-conway-sign-embedding",
  renamedFrom: ["prop:hoefsmit-is-surreal-construction"],
  title: "Injective Gonshor--Conway sign-sequence embedding of two-row Hoefsmit tableaux into $\\mathbb{Q}$",
  lean: { ref: "qou:QOU.AppendixSurreals.hoefsmit_is_surreal_construction_full", validation: "leanok" },
  proofs: ["prf:hoefsmit-conway-sign-embedding"],
  uses: ["meqou-foundations:prop:hoefsmit-seminormal-form"],
  cites: ["gonshor1986", "conway1976", "hoefsmit1974"],
  tags: ["surreal-numbers", "hoefsmit", "hecke-eigenspace", "conway-construction"],
});
