import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binary-icosahedral-sl2-f5",
  title: "The binary icosahedral group is $\\mathrm{SL}(2, \\mathbb{F}_5)$",
  lean: { ref: "qou:BinaryIcosahedral.twoI_golden5",
    validation: "not_checked",
  },
  cites: ["conway-smith2003"],
  proofs: ["prf:binary-icosahedral-sl2-f5"],
  tags: ["binary-icosahedral-group", "quaternions", "special-linear-group", "icosahedral", "finite-field"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New block for a MathlibExt Lean module with no block (bean qou-9ckr, epic qou-qm2d). Module: lean/MathlibExt/BinaryIcosahedralSL.lean (with lean/MathlibExt/BinaryIcosahedral.lean), no sorry and no axiom. Part 1 is twoI_golden5 (from Golden.twoI_le_normOne, card_twoI and card_sum_sq); part 2 is the MulEquiv def twoIEquivSL, built from twoIEquiv (2I does not depend on the ring), twoI_golden5 and normOneEquiv (norm one quaternions are SL(2), via quatEndHom_bijective and det_quatEndHom)." },
  ],
});
