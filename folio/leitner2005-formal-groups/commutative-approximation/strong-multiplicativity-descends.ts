import { remark } from "../../schema/builders";

export default remark({
  label: "rem:strong-multiplicativity-descends",
  title: "Remark 6.2.7 (Strong multiplicativity)",
  lean: { ref: "leitner2005:Leitner2005.StrongMult.IsStronglyMultiplicative", validation: "not_checked" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `Leitner2005.StrongMult.IsStronglyMultiplicative μ Δ π` states the identity as an equation of linear maps on a whole algebra, which is stronger than (6.2.7.1), an identity on $X\\times X$ (see the suspected erratum to Remark 3.2.5). Existing declaration, not re-checked." },
  ],
  tags: ["strong-multiplicativity", "comultiplication", "descent"],
  uses: ["lem:commutator-lemma", "prop:dist-presentation"],
  cites: ["leitner2005"],
});
