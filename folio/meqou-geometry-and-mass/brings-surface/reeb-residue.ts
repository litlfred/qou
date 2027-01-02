import { definition } from "../../schema/builders";

export default definition({
  label: "def:reeb-residue",
  defines: ["reeb-residue", "thermal-unit", "observer-trace-of-forms"],
  title: "Reeb step on forms, the Reeb residue and observer traces",
  lean: {
    ref: "qou:MathlibExt.ReebResidue.res",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:categorical-reeb-derivation", "def:unit-particle-state"],
  tags: ["residue", "reeb", "topological-charge"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean qou-88vm. Lean: `lean/MathlibExt/ReebResidue.lean` (`reebStep`, `reebDeriv`, `IsThermal`, `res`, `IsObserverTrace`). Owner card 2026-12-27: \"Open it, merge when checks pass\".",
    },
  ],
});
