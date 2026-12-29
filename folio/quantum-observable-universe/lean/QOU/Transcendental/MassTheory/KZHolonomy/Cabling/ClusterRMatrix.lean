import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCSq
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ShiftCHalf
import BraidKnotOctonion.ModuleResidues

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The crossing of two clusters is the flip times the R-matrix

Let `s = e^{πiκ}`, so `q = s² = e^{2πiκ}`, and let `q` be not a root of unity. `M = (V₁ ⊕ V₀)^{⊗(k+1)}` is a module of
`U_q(𝔰𝔩₂)`. The crossing of two clusters of `k+1` strands acts as the flip of the clusters times the R-matrix of `M`.

-- Ref: [kassel1995] Ch. VIII.2, XIX.

Archimedean step: T3 `map_blockCrossing`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open General QOU.MathlibExt.Braid QOU.Mass.KohnoAssemblyGL QOU.IwahoriHecke.TensorEmbedGL QOU.Mass.KohnoAssembly
open QOU.SchurWeyl QOU.SchurWeyl.SiteEmbedding QOU.HeckeTemperleyLieb.CableBraid QOU.HeckeTemperleyLieb.BraidedStrandAction
open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
open QOU.SchurWeyl.SymPowerModel QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg

variable {m k : ℕ} {κ : ℂ}

/-- **The crossing of two clusters is the flip times the R-matrix of `M`.** -/
theorem map_blockCrossing (hκ : GenericParameter.NotRootOfUnity (qC κ))
    {ρ : BraidGroup (len m k) →* (Module.End ℂ (Tensor ℂ 3 (len m k + 1)))ˣ}
    (hρ : ∀ i, (ρ (σ i) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) = gBraid (d := 2) (shiftC (⅟2 : ℂ) κ) (qC κ) (qC κ)⁻¹ i)
    {N : ℕ} (hN1 : 1 ≤ N) (hN : ∀ r ≤ len m k, (powWt (ghostWt (sC_mul κ)) r).Nil N) (j : Fin m) :
    (ρ (blockCrossing k j) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) =
      (permE ℂ 3 (outerPerm (k := k) (adjSwap j)) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) * clusterR (sC_mul κ) N (castSucc_ne_succ j) := by
  let θ : BraidGroup (len m k) →* Module.End ℂ (Tensor ℂ 3 (len m k + 1)) := (Units.coeHom _).comp ρ
  have hθ : IsRAction (ghostWt (sC_mul κ)) N θ := fun i hi => by
    change (ρ (gen (len m k) i) : Module.End ℂ (Tensor ℂ 3 (len m k + 1))) = _
    rw [gen, dif_pos hi, hρ, braidPerm_σ, shiftC_half, ← sC_sq, ← inv_pow]
    exact gBraid_eq (sC_mul κ) hN1 ⟨i, hi⟩ rfl rfl _
  have hf : IsUnit (qfactOf (sC κ ^ 2) ((sC κ)⁻¹ ^ 2) (2 * N)) := by
    rw [inv_pow, sC_sq]
    exact isUnit_qfactOf (mul_inv_cancel₀ (qC_ne_zero κ)) (fun n hn => isUnit_iff_ne_zero.2 (sub_ne_zero.2 (hκ n hn))) _
  refine (map_cableC (ghostWt (sC_mul κ)) N hN hf hθ ((k + 1) * j) k k (blockCrossing_lt j)).trans ?_
  refine congrArg₂ (· * ·) (congrArg _ (braidPerm_blockCrossing j)) ?_
  refine blockR_congr _ N _ ((isSplit_blockSites m k).disj (castSucc_ne_succ j)) (fun x => ?_) fun x => ?_
  · simp [blk, blockSites, finProdFinEquiv, add_comm]
  · simp [blk, blockSites, finProdFinEquiv]; ring

end KZHolonomy.Cabling
