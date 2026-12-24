import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-ugb-prop7-lean",
  title: "Proposition 7, note (b), formalised",
  interprets: "prf:s-polynomial-decomposition",
  uses: ["prf:s-polynomial-decomposition"],
  lean: { ref: "ugb:UGB.UnitalGroebner.Errata.sum_eq_sPoly_combination", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitnerpawloski2004"],
});
