import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:drinfeld-kohno-enveloping-algebra",
  title: "The enveloping algebra of the Drinfeld-Kohno Lie algebra has the universal property of its relations",
  lean: { ref: "qou:QOU.QFTMath.InfPureBraid.enveloping_universal" },
  uses: ["prop:kz-flat-every-n"],
  cites: ["kohno1987"],
  tags: ["drinfeld-kohno", "lie-algebra", "enveloping-algebra", "pure-braid"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner card choice 2026-11-28 21:43Z, *\"Everything, plus Baxterised R(u)\"* (thread \"Relate transfer matrices to Lie algebra and photon\"; review doc https://claude.ai/artifact/Uq287qia8aKztLdtfhaWsj). Lean (proved earlier, not previously in the paper): `QOU.QFTMath.InfPureBraid.UT`, `ut_isInfPureBraid`, `lift`, `lift_unique`, and the transposition representation (sorry-free, any commutative ring). Kohno's theorem identifying U(t_n) with the associated graded of the group ring of the pure braid group is cited, not proved.",
    },
  ],
});
