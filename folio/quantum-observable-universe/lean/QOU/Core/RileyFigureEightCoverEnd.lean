import MathlibExt.EndMap
import QOU.Core.RileyFigureEightCover

/-!
# Basis-free `Module.End` transfer of the figure-eight congruence cover

Transfers the congruence cover data of `QOU.Core.RileyFigureEightCover` along any injective
ring homomorphism `ι : Eis →+* K` into `(Module.End K (Fin 2 → K))ˣ` (zero `Matrix`, zero
`Field`, zero `ℝ`, zero baseline edits).
-/

set_option autoImplicit false

namespace QOU.Core.RileyFigureEightCover

open QOU.Core.RileyPairAlgebra Quaternion

section Transfer

variable {K : Type*} [CommRing K] (ι : Eis →+* K)

private theorem entry_zero_end (i j : Fin 2) :
    Module.End.entry (0 : Module.End K (Fin 2 → K)) i j = 0 := rfl

private theorem entry_add_end (M N : Module.End K (Fin 2 → K)) (i j : Fin 2) :
    Module.End.entry (M + N) i j = Module.End.entry M i j + Module.End.entry N i j := rfl

private theorem entry_smul_end (c : K) (M : Module.End K (Fin 2 → K)) (i j : Fin 2) :
    Module.End.entry (c • M) i j = c * Module.End.entry M i j := rfl

private theorem entry_algebraMap_end (c : K) (i j : Fin 2) :
    Module.End.entry (algebraMap K (Module.End K (Fin 2 → K)) c) i j =
      if i = j then c else 0 := by
  simp [Module.End.entry, Algebra.algebraMap_eq_smul_one, Pi.single_apply]

theorem ι_ωE_sq : ι ωE ^ 2 + ι ωE + 1 = 0 := by
  rw [← map_pow, ← map_add, ← map_one ι, ← map_add, ωE_sq, map_zero]

theorem ι_cE_sq : ι cE ^ 2 - ι cE + 1 = 0 := by
  rw [← map_pow, ← map_sub, ← map_one ι, ← map_add, cE_sq, map_zero]

/-- Riley's parabolic nilpotent endomorphisms on `K²`: `n = e₀₁`, `p = (ι cE) e₁₀` (basis-free
via `Module.End.ofEntries`, zero `Matrix` type). -/
def rileyNilN : Module.End K (Fin 2 → K) :=
  Module.End.ofEntries fun i j => if i = 0 ∧ j = 1 then 1 else 0

def rileyNilP : Module.End K (Fin 2 → K) :=
  Module.End.ofEntries fun i j => if i = 1 ∧ j = 0 then ι cE else 0

/-- Riley's endomorphisms form a Riley pair in `Module.End K (Fin 2 → K)`. -/
def pairEnd : RileyPair (Module.End K (Fin 2 → K)) (ι cE) where
  n := rileyNilN
  p := rileyNilP ι
  n_mul_n := Module.End.ext_entry fun i j => by
    rw [Module.End.entry_mul, entry_zero_end]
    fin_cases i <;> fin_cases j <;>
      simp [rileyNilN, Module.End.entry_ofEntries]
  p_mul_p := Module.End.ext_entry fun i j => by
    rw [Module.End.entry_mul, entry_zero_end]
    fin_cases i <;> fin_cases j <;>
      simp [rileyNilP, Module.End.entry_ofEntries]
  anticomm := Module.End.ext_entry fun i j => by
    rw [entry_add_end, Module.End.entry_mul, Module.End.entry_mul, entry_algebraMap_end]
    fin_cases i <;> fin_cases j <;>
      simp [rileyNilN, rileyNilP, Module.End.entry_ofEntries]

/-- The algebra map `ℍ[K, 0, 1, ι c] → Module.End K (Fin 2 → K)` of the Riley pair. -/
noncomputable def ψEnd : ℍ[K, 0, 1, ι cE] →ₐ[K] Module.End K (Fin 2 → K) :=
  ((pairEnd ι).toBasis (mul_one_sub_eq (ι_cE_sq ι))).liftHom

theorem ψEnd_00 (q : ℍ[K,0,1,ι cE]) : Module.End.entry (ψEnd ι q) 0 0 = q.re + q.imI := by
  have hw := ι_ωE_sq ι
  simp only [ψEnd, SplitQuatBasis.liftHom_apply, SplitQuatBasis.lift, RileyPair.toBasis, pairEnd,
    entry_add_end, entry_smul_end, entry_algebraMap_end, Module.End.entry_mul,
    rileyNilN, rileyNilP, Module.End.entry_ofEntries, Fin.sum_univ_two]
  norm_num
  linear_combination (-q.imI) * hw

theorem ψEnd_01 (q : ℍ[K,0,1,ι cE]) : Module.End.entry (ψEnd ι q) 0 1 = q.imJ + q.imK := by
  simp only [ψEnd, SplitQuatBasis.liftHom_apply, SplitQuatBasis.lift, RileyPair.toBasis, pairEnd,
    entry_add_end, entry_smul_end, entry_algebraMap_end, Module.End.entry_mul,
    rileyNilN, rileyNilP, Module.End.entry_ofEntries, Fin.sum_univ_two]
  norm_num

theorem ψEnd_10 (q : ℍ[K,0,1,ι cE]) : Module.End.entry (ψEnd ι q) 1 0 = ι cE * q.imJ := by
  simp only [ψEnd, SplitQuatBasis.liftHom_apply, SplitQuatBasis.lift, RileyPair.toBasis, pairEnd,
    entry_add_end, entry_smul_end, entry_algebraMap_end, Module.End.entry_mul,
    rileyNilN, rileyNilP, Module.End.entry_ofEntries, Fin.sum_univ_two]
  norm_num
  ring

theorem ψEnd_11 (q : ℍ[K,0,1,ι cE]) : Module.End.entry (ψEnd ι q) 1 1 = q.re := by
  simp only [ψEnd, SplitQuatBasis.liftHom_apply, SplitQuatBasis.lift, RileyPair.toBasis, pairEnd,
    entry_add_end, entry_smul_end, entry_algebraMap_end, Module.End.entry_mul,
    rileyNilN, rileyNilP, Module.End.entry_ofEntries, Fin.sum_univ_two]
  norm_num

/-- `SQ → (Module.End K (Fin 2 → K))ˣ`: base change to `K`, then the Riley pair. -/
noncomputable def φEnd : SQ →* (Module.End K (Fin 2 → K))ˣ where
  toFun u :=
    { val := ψEnd ι (mapQ ι cE (u : QE))
      inv := ψEnd ι (mapQ ι cE ((u⁻¹ : SQ) : QE))
      val_inv := by
        rw [← map_mul, ← map_mul, ← Submonoid.coe_mul, mul_inv_cancel,
          OneMemClass.coe_one, map_one, map_one]
      inv_val := by
        rw [← map_mul, ← map_mul, ← Submonoid.coe_mul, inv_mul_cancel,
          OneMemClass.coe_one, map_one, map_one] }
  map_one' := Units.ext (by simp)
  map_mul' a b := Units.ext (by simp)

theorem φEnd_coe (u : SQ) :
    ((φEnd ι u : (Module.End K (Fin 2 → K))ˣ) : Module.End K (Fin 2 → K)) =
      ψEnd ι (mapQ ι cE (u : QE)) := rfl

theorem φEnd_injective (hι : Function.Injective ι) : Function.Injective (φEnd ι) := by
  intro a b h
  have e : ∀ i j,
      Module.End.entry ((φEnd ι a : (Module.End K (Fin 2 → K))ˣ) : Module.End K (Fin 2 → K)) i j =
      Module.End.entry ((φEnd ι b : (Module.End K (Fin 2 → K))ˣ) : Module.End K (Fin 2 → K)) i j :=
    fun i j => by rw [h]
  have e00 := e 0 0; have e01 := e 0 1; have e10 := e 1 0; have e11 := e 1 1
  simp only [φEnd_coe, ψEnd_00, ψEnd_01, ψEnd_10, ψEnd_11, mapQ_re, mapQ_imI, mapQ_imJ, mapQ_imK]
    at e00 e01 e10 e11
  have hu := mul_one_sub_eq (ι_cE_sq ι)
  have hJ : ι (a : QE).imJ = ι (b : QE).imJ := by
    linear_combination (1 - ι cE) * e10 - (ι (a : QE).imJ - ι (b : QE).imJ) * hu
  apply Subtype.ext
  apply QuaternionAlgebra.ext
  · exact hι e11
  · exact hι (by linear_combination e00 - e11)
  · exact hι hJ
  · exact hι (by linear_combination e01 - hJ)

theorem φEnd_neg_one : φEnd ι (-1) = -1 := by
  apply Units.ext
  change ψEnd ι (mapQ ι cE ((-1 : SQ) : QE)) = -1
  rw [unitary.coe_neg, OneMemClass.coe_one]
  simp only [map_neg, map_one]

/-- **The cover data in `(Module.End K (Fin 2 → K))ˣ`**: `Γ₀` of index `4` in `Γ₁`, its sign
twist `Γ₀'` of index `2` in `ΓV`, the same up to `-1`, and `-1 ∉ Γ₀'`. -/
theorem cover_data_end (hι : Function.Injective ι) :
    Γ₀.map (φEnd ι) ≤ Γ₁.map (φEnd ι) ∧ Γ₀'.map (φEnd ι) ≤ ΓV.map (φEnd ι) ∧
    (∀ g ∈ Γ₀'.map (φEnd ι), g ∈ Γ₀.map (φEnd ι) ∨ (-1) * g ∈ Γ₀.map (φEnd ι)) ∧
    (∀ g ∈ Γ₀.map (φEnd ι), g ∈ Γ₀'.map (φEnd ι) ∨ (-1) * g ∈ Γ₀'.map (φEnd ι)) ∧
    (-1 : (Module.End K (Fin 2 → K))ˣ) ∉ Γ₀'.map (φEnd ι) ∧
    (∀ γ ∈ Γ₁.map (φEnd ι), ∃! i, γ * (φEnd ι (g₁ i))⁻¹ ∈ Γ₀.map (φEnd ι)) ∧
    (∀ γ ∈ ΓV.map (φEnd ι), ∃! i, γ * (φEnd ι (g₂ i))⁻¹ ∈ Γ₀'.map (φEnd ι)) := by
  have hφ := φEnd_injective ι hι
  refine ⟨Subgroup.map_mono inf_le_left, Subgroup.map_mono Γ₀'_le_ΓV, ?_, ?_, ?_, ?_, ?_⟩
  · exact SignTwistCosets.map_or_mul (φEnd ι) (φEnd_neg_one ι)
      (fun g h => by simpa [neg_one_mul] using Γ₀'_pm g h)
  · exact SignTwistCosets.map_or_mul (φEnd ι) (φEnd_neg_one ι)
      (fun g h => by simpa [neg_one_mul] using Γ₀_pm' g h)
  · rw [← φEnd_neg_one ι]
    exact SignTwistCosets.not_mem_map hφ neg_one_not_mem_Γ₀'
  · exact SignTwistCosets.existsUnique_map hφ (fun i => (g₁ i : SQ))
      (fun γ hγ => index_four ⟨γ, hγ⟩)
  · exact SignTwistCosets.existsUnique_map hφ (fun i => (g₂ i : SQ))
      (fun γ hγ => index_two ⟨γ, hγ⟩)


/-! ### Entries of the transfer

The four entries of `φEnd ι u` in the standard basis of `K²`. They are what the
`SL(2, ℂ)` reading of the cover (`MappingTorusLetterGroups`) is built from. -/

/-- The `(i, j)` entry of `φEnd ι u`. -/
noncomputable def entryEnd (u : SQ) (i j : Fin 2) : K :=
  Module.End.entry ((φEnd ι u : (Module.End K (Fin 2 → K))ˣ) : Module.End K (Fin 2 → K)) i j

/-- **The determinant of `φEnd ι u` is the reduced norm of `u`, which is `1`.** -/
theorem entryEnd_det (u : SQ) :
    entryEnd ι u 0 0 * entryEnd ι u 1 1 - entryEnd ι u 0 1 * entryEnd ι u 1 0 = 1 := by
  simp only [entryEnd, φEnd_coe, ψEnd_00, ψEnd_01, ψEnd_10, ψEnd_11, mapQ_re, mapQ_imI, mapQ_imJ,
    mapQ_imK]
  have h := congrArg ι (nrd_SQ u)
  rw [nrd_apply] at h
  simp only [map_add, map_mul, map_sub, map_one] at h
  linear_combination h

/-- Entries of a product. -/
theorem entryEnd_mul (a b : SQ) (i j : Fin 2) :
    entryEnd ι (a * b) i j = entryEnd ι a i 0 * entryEnd ι b 0 j + entryEnd ι a i 1 * entryEnd ι b 1 j := by
  simp only [entryEnd, map_mul, Units.val_mul, Module.End.entry_mul, Fin.sum_univ_two]

theorem entryEnd_one (i j : Fin 2) : entryEnd ι 1 i j = if i = j then 1 else 0 := by
  simp [entryEnd, Module.End.entry, Pi.single_apply]

theorem entryEnd_neg_one (i j : Fin 2) : entryEnd ι (-1) i j = -(if i = j then 1 else 0) := by
  simp [entryEnd, φEnd_neg_one, Module.End.entry, Pi.single_apply]

/-- The entries determine the element, when `ι` is injective. -/
theorem entryEnd_injective (hι : Function.Injective ι) {a b : SQ}
    (h : ∀ i j, entryEnd ι a i j = entryEnd ι b i j) : a = b :=
  φEnd_injective ι hι (Units.ext (Module.End.ext_entry h))

/-- **Riley's meridians in coordinates:** `x ↦ [[1, 1], [0, 1]]`, `y ↦ [[1, 0], [ι c, 1]]`. -/
theorem entryEnd_holE :
    (entryEnd ι (holE (PresentedGroup.of 0)) 0 0 = 1 ∧ entryEnd ι (holE (PresentedGroup.of 0)) 0 1 = 1 ∧
      entryEnd ι (holE (PresentedGroup.of 0)) 1 0 = 0 ∧ entryEnd ι (holE (PresentedGroup.of 0)) 1 1 = 1) ∧
    (entryEnd ι (holE (PresentedGroup.of 1)) 0 0 = 1 ∧ entryEnd ι (holE (PresentedGroup.of 1)) 0 1 = 0 ∧
      entryEnd ι (holE (PresentedGroup.of 1)) 1 0 = ι cE ∧ entryEnd ι (holE (PresentedGroup.of 1)) 1 1 = 1) := by
  have hx : ((holE (PresentedGroup.of 0) : SQ) : QE) = ⟨1, 0, 0, 1⟩ := by
    rw [holE, holonomyU_of0]; ext <;> simp [xS, model]
  have hy : ((holE (PresentedGroup.of 1) : SQ) : QE) = ⟨1, 0, 1, -1⟩ := by
    rw [holE, holonomyU_of1]; ext <;> simp [yS, model]
  refine ⟨?_, ?_⟩ <;>
    simp only [entryEnd, φEnd_coe, hx, hy, ψEnd_00, ψEnd_01, ψEnd_10, ψEnd_11, mapQ_re, mapQ_imI,
      mapQ_imJ, mapQ_imK] <;> simp

end Transfer

end QOU.Core.RileyFigureEightCover
