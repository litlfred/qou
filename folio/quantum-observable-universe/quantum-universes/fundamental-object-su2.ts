import { example } from "../../schema/builders";

export default example({
  interprets: "def:fundamental-object",
  label: "ex:fundamental-object-su2",
  lean: { ref: "qou:QOU.BraidKnot.FundamentalObjectSU2.fundamental_object_every_item" },
  title: "The fundamental object of $\\mathrm{SU}(2)$",
  uses: ["def:fundamental-object", "ex:quantum-universe-su2"],
  cites: ["hilbert1890"],
  tags: ["su2", "fundamental-object", "self-dual", "vacuum-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. The theorem holds in every universe." },
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxg. Lean: BraidKnotOctonion/FundamentalObjectSU2.lean, over every commutative ring; the irreducibility of the symmetric powers is over the complex numbers, for the group SU(2)." },
  ],
});
