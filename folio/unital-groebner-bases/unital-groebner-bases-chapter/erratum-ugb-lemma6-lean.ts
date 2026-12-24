import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-ugb-lemma6-lean",
  title: "Lemma 6, note (c), formalised",
  interprets: "prf:generator-choice",
  uses: ["prf:generator-choice"],
  lean: { ref: "ugb:UGB.UnitalGroebner.Errata.generatorChoice_coeff", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitnerpawloski2004"],
});
