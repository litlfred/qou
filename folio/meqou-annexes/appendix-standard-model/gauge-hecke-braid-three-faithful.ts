import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:gauge-hecke-braid-three-faithful",
  title: "The Hecke representation of $B_3$ is faithful at generic $q$",
  proofs: ["prf:gauge-hecke-braid-three-faithful"],
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.GaugeHeckeBraidThree.heckeBraidThree_injective",
  },
  uses: [
    "meqou-foundations:prop:hecke-braid-three-faithful",
    "conj:gauge-hecke-realization",
    "meqou-foundations:rem:hecke-algebra-from-braiding",
  ],
  cites: ["kassel2008", "birman1974"],
  tags: ["appendix", "standard-model", "hecke-algebra", "braid-group", "burau", "faithfulness"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved (braid pullback series, brief B, owner \"do all\" / \"not just T1\" 2026-12-15, thread \"Derive conjectures from braid relations\"). Lean: HeckeTemperleyLieb/GaugeHeckeBraidThreeFaithful.lean, with the [2,1] block as endomorphisms in HeckeTemperleyLieb/BurauTwoBlockEnd.lean and the coordinate step at q = i in the thin file BurauTwoBlockMatrixBridge.lean (owner card 17:58:14Z 2026-12-15, \"Open it, rework Matrix first\"); sorry-free, axioms propext/Classical.choice/Quot.sound, over the ring ℤ[q, q⁻¹] with no field and no value of q. It reuses kernelIsDeltaFour (QOU.Mass.BorromeanWordForcing, ker(B₃ → SL(2, ℤ)) = ⟨Δ⁴⟩). This is the case n = 3 of conj:gauge-hecke-realization, read through the canonical quotient." },
    { kind: "note", date: "2026-12-25", body: "On main the coordinate step is the basis-free kernel module BurauTwoBlockKernelEnd.lean (ker_burauNegEnd_eq_delta_four); the thin Matrix file BurauTwoBlockMatrixBridge.lean is no longer used, and this block cites main's GaugeHeckeBraidThreeFaithful." },
  ],
});
