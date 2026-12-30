import { example } from "../../schema/builders";

export default example({
  interprets: "def:recursive-brane-tower",
  label: "ex:recursive-brane-tower-su2",
  lean: { ref: "qou:QOU.BraidKnot.SU2PeterWeyl.brane_tower_every_item" },
  title: "Brane tower for $\\mathrm{SU}(2)$",
  tags: ["su2", "brane-tower", "tangent-group"],
  uses: ["def:recursive-brane-tower", "ex:jet-prolongation-su2"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxj. Lean: QOU/Transcendental/BraidKnotOctonion/BraneTowerSU2.lean. The levels (BraidKnotOctonion/SL2BraneTower.lean) are over every nonzero commutative ring; the symmetric powers of the spin-one representation (MathlibExt/SL2SymPowerSpinOne.lean) are over every commutative algebra over the rationals, and for the group over the complex numbers. The Haar integral on the unit quaternions gives the independence of the matrix coefficients. The page now names the complexified Lie algebra and the matrix-coefficient map." },
  ],
});
