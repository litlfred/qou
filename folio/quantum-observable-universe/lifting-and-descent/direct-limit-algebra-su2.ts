import { example } from "../../schema/builders";

export default example({
  interprets: "def:direct-limit-algebra",
  label: "ex:direct-limit-algebra-su2",
  lean: { ref: "qou:QOU.BraidKnot.SL2DirectLimit.direct_limit_algebra_every_item" },
  title: "Direct limit algebra for $\\mathrm{SU}(2)$",
  tags: ["su2", "direct-limit", "differential-operators"],
  uses: ["def:direct-limit-algebra", "ex:recursive-brane-tower-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxx. Lean: BraidKnotOctonion/SL2DirectLimitAlgebra.lean, with MathlibExt/SplitTowerEndomorphisms.lean for every tower with split transition maps and MathlibExt/InvariantOperatorsEnveloping.lean for the enveloping algebra." },
  ],
});
