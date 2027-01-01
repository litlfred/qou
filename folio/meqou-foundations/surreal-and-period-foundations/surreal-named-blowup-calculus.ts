import { definition } from "../../schema/builders";

export default definition({
  label: "def:surreal-named-blowup-calculus",
  renamedFrom: ["def:surreal-blowup-calculus"],
  defines: ["surreal-blowup-calculus"],
  title: "Surreal blow-up calculus: named infinite cutoff and standard-part renormalisation",
  lean: {
    ref: "qou:QOU.AppendixSurreals.BlowupCalculus",
    validation: "leanok",
  },
  uses: ["def:surreal-standard-part-functor"],
  cites: ["conway1976", "ehrlich2012"],
  tags: ["surreal-numbers", "renormalisation", "blow-up", "infinite-surreal", "regularisation"],
});
