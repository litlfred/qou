import { definition } from "../../schema/builders";

export default definition({
  label: "def:braid-hecke-sign-sequence",
  renamedFrom: ["def:sign-sequence-of-braid"],
  defines: ["sign-sequence-of-braid"],
  title: "Sign-sequence map $B_n \\to \\mathbf{No}$ via Hecke seminormal eigenspaces",
  lean: {
    ref: "qou:QOU.AppendixSurreals.signSequenceOfBraid",
    validation: "not_checked",
  },
  uses: ["prop:hoefsmit-seminormal-form", "def:surreal-birthday-grading"],
  cites: ["gonshor1986", "conway1976"],
  tags: ["surreal-numbers", "braid-group", "hecke-algebra", "sign-sequence", "gonshor", "functor"],
});
