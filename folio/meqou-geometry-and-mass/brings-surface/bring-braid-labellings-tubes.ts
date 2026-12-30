import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-braid-labellings-tubes",
  title: "Symmetric braid labellings of Bring's surface from ten strands on",
  tags: ["bring-surface", "braid-group", "equivariance", "orbifold", "cabling"],
  lean: {
    ref: "qou:QOU.BringsSurface.BringBraidLabellings.bring_braid_labellings_tubes_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:brings-surface", "meqou-foundations:def:braid-group"],
  proofs: ["prf:bring-braid-labellings-tubes"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BringsSurface.BringBraidLabellings.bring_braid_labellings_tubes_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21205." },
    { kind: "status", date: "2026-12-24", body: "Issue #18617, bean qou-60sp. Lean, QOU/BringsSurface/BringBraidLabellings.lean: part 1 is exists_nontrivial, part 2 is exists_nonabelian (BraidGroup L has L + 1 strands), the independence of the surface group from the map to A5 is ker_eq. General steps: MathlibExt/EquivariantTubeHom.lean (exists_equivariant), QOU/BraidsAndKnots/BraidTubes.lean (cross_up, cross_down, tube_commute, exists_perm, tubes_injective). Signs: phi_pairs, phi_ker. The two loops: phi_k₁, phi_k₂, not_commute." },
  ],
});
