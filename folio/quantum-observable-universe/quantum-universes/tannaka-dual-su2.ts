import { example } from "../../schema/builders";

export default example({
  interprets: "def:tannaka-dual",
  label: "ex:tannaka-dual-su2",
  lean: { ref: "qou:QOU.BraidKnot.SU2Tannaka.tannaka_dual_every_item" },
  title: "Tannaka dual of $\\mathrm{Rep}(\\mathrm{SU}(2))$",
  uses: ["def:tannaka-dual", "ex:fundamental-object-su2"],
  tags: ["su2", "tannaka-krein", "gauge-group"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxx. Lean: QOU/Transcendental/BraidKnotOctonion/TannakaDualSU2.lean; BraidKnotOctonion/SU2TannakaDual.lean for the algebra; MathlibExt/TannakaFamilies.lean for every monoid and commutative ring; that statement is the last clause of the named theorem. Without the unitarity condition the group is SL_2(C); the page now says so." },
  ],
});
