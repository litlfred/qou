import { remark } from "../../schema/builders";

export default remark({
  label: "rem:erratum-ugb-theorem2-lean",
  title: "Theorem 2, note (c), formalised",
  interprets: "thm:ugb-main",
  uses: ["thm:ugb-main"],
  lean: { ref: "ugb:UGB.UnitalGroebner.Errata.theorem2_literal_reading_not_direct", validation: "leanok" },
  authorNotes: [
    { kind: "status", date: "2026-12-04", body: "Lean-direct exit 0 with `-DautoImplicit=false`; `#print axioms` shows only propext, Classical.choice, Quot.sound." },
  ],
  tags: ["erratum", "lean"],
  cites: ["leitnerpawloski2004"],
});
