import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quaternion-right-complex-structure-breaks-to-su2-u1",
  title: "Fixing a complex structure on the right of the quaternions keeps all left multiplications but only complex right multiplications, and the left factor moves the chirality label",
  lean: { ref: "qou:QOU.StandardModel.QuaternionSidedSymmetry.rightMul_complexLinear_iff" },
  uses: ["lem:bring-cone-reeb-quaternionic-twist", "prop:quaternion-conjugation-orientation"],
  cites: ["chamseddine-connes-1997"],
  tags: ["quaternion", "complex-structure", "su2-times-u1", "chirality"],
  proofs: ["prf:quaternion-right-complex-structure-breaks-to-su2-u1"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers QuaternionSidedSymmetry. Any commutative ring; 2 cancellable where stated. . Sorry-free, no measured value." },
  ],
});
