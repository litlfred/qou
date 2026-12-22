/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.QuantumGLCommutantEnd

/-!
# `dim HW_μ = f^μ`: the equality half of G3.4c

Bean `qou-gl343`. `finrank_hwSpace_le_numSYT` gives `dim HW_μ ≤ f^μ` for every dominant `μ`.
This file proves equality, over a linearly ordered field at `q` not a root of unity.

The argument is a squeeze. `range_rhoGL_eq_commutant` (G3.4) and `finrank_range_jimbo` give
`Σ_λ (f^λ)² = dim ρ(H) = dim B' ≤ Σ_μ (dim HW_μ)²`, where `λ` runs over partitions of `m+1`
with at most `d` rows. `hstar_occWeights` gives the reverse inequality. Each term is bounded
termwise, and the map `μ ↦ λ(μ)` from dominant occurring weights to such partitions is injective,
so equality of the sums forces equality of every term.

* `sum_sq_finrank_hwSpace_eq`: `Σ_μ (dim HW_μ)² = Σ_λ (f^λ)²`.
* `finrank_hwSpace_eq_numSYT`: `dim HW_μ = f^μ` for every dominant `μ` of total weight `m+1`.

The isomorphism `HW_λ ≅ S_λ` of `H`-modules is not proved here.

## Base ring (§7c)

A linearly ordered field `L` (strict ordered ring), inherited from `range_rhoGL_eq_commutant`,
whose complete-reducibility step uses an anisotropic dot product. The any-field case is #7874.
-/

namespace QOU.SchurWeyl.QuantumGL

open QOU.SchurWeyl.JimboGL QOU.SchurWeyl.QuantumGLRing QOU.Mathlib _root_.LagrangeCoeffSum _root_.VandermondeUpdateRatio _root_.PermInversion YoungDiagram

variable {L : Type*} [Field L] [LinearOrder L] [IsStrictOrderedRing L] {d : ℕ} [NeZero d]

/-! ### The commutant on operators: F2, F3 and G3.4 over the ordered field -/

omit [NeZero d] in
/-- **The dot-product complement is a complement** (anisotropy over an ordered field). -/
theorem _root_.QOU.SchurWeyl.QuantumGLRing.isCompl_dotPerp {ι : Type*} [Fintype ι]
    (W : Submodule L (ι → L)) : IsCompl W (QuantumGLRing.dotPerp W) := by
  set B : LinearMap.BilinForm L (ι → L) := dotProductBilin L L
  have hrefl : B.IsRefl :=
    fun (x y : ι → L) (h : B x y = 0) => by
      change x ⬝ᵥ y = 0 at h
      change y ⬝ᵥ x = 0
      rw [dotProduct_comm]; exact h
  have heq : QuantumGLRing.dotPerp W = B.orthogonal W := by
    ext v
    simp only [LinearMap.BilinForm.mem_orthogonal_iff, LinearMap.BilinForm.IsOrtho]
    exact Iff.rfl
  rw [heq, LinearMap.BilinForm.isCompl_orthogonal_iff_disjoint hrefl, ← heq,
    Submodule.disjoint_def]
  intro x hx hx'
  exact dotProduct_self_eq_zero.mp (hx' x hx)

omit [LinearOrder L] [IsStrictOrderedRing L] [NeZero d] in
/-- `q − q⁻¹ ≠ 0` when `q` is not a root of unity. -/
theorem sub_inv_ne_zero_of_notRootOfUnity {q : L} (hq : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) : q - q⁻¹ ≠ 0 := by
  intro h
  have h1 : q = q⁻¹ := sub_eq_zero.mp h
  apply hq2 2 two_pos
  rw [sq]
  nth_rewrite 2 [h1]
  exact mul_inv_cancel₀ hq

omit [LinearOrder L] [IsStrictOrderedRing L] [NeZero d] in
/-- The Jimbo action preserves each highest-weight space: the coordinate form of
`apply_mem_hwSpaceOf` for `rhoGL`. -/
theorem endOf_jimbo_mem_hwSpace (q : L) (hq : q ≠ 0) (m : ℕ) (x : Hecke L q q⁻¹ m)
    {μ : Fin d → ℕ} {v : (Fin (m + 1) → Fin d) → L} (hv : v ∈ hwSpace q m μ) :
    QuantumGLRing.endOf L d (m + 1) (jimbo d q hq m x) v ∈ hwSpace q m μ := by
  rw [← hwSpaceOf_inv_eq] at hv ⊢
  have h := QuantumGLRing.apply_mem_hwSpaceOf
    (QuantumGLRing.rhoGL_mem_commutant q q⁻¹ (mul_inv_cancel₀ hq) m x) hv
  rwa [rhoGL_inv_eq] at h

omit [NeZero d] in
/-- **F2: the highest-weight vectors generate `V`.** -/
theorem _root_.QOU.SchurWeyl.QuantumGLRing.genClosure_hw_eq_top (q : L) (m : ℕ) :
    QuantumGLRing.genClosure (QuantumGLRing.uqGens q q⁻¹ m) (QuantumGLRing.hwAll (d := d) q q⁻¹ m)
      = ⊤ := by
  set C := QuantumGLRing.genClosure (QuantumGLRing.uqGens q q⁻¹ m)
    (QuantumGLRing.hwAll (d := d) q q⁻¹ m)
  have hC : QuantumGLRing.Invariant (QuantumGLRing.uqGens q q⁻¹ m) C :=
    QuantumGLRing.invariant_genClosure _ _
  have hP : QuantumGLRing.Invariant (QuantumGLRing.uqGens q q⁻¹ m) (QuantumGLRing.dotPerp C) :=
    QuantumGLRing.invariant_dotPerp (QuantumGLRing.adjClosed_uqGens q q⁻¹ m) hC
  have hbot : QuantumGLRing.dotPerp C = ⊥ := by
    by_contra hne
    obtain ⟨μ, v, hvP, hv0, hvμ⟩ := QuantumGLRing.exists_ne_zero_mem_hwSpaceOf q q⁻¹ m hP hne
    have hvC : v ∈ C := QuantumGLRing.le_genClosure _ _ (Submodule.mem_iSup_of_mem μ hvμ)
    exact hv0 ((Submodule.disjoint_def.mp (QuantumGLRing.isCompl_dotPerp C).disjoint) v hvC hvP)
  have := (QuantumGLRing.isCompl_dotPerp C).sup_eq_top
  rwa [hbot, sup_bot_eq] at this

omit [NeZero d] in
theorem _root_.QOU.SchurWeyl.QuantumGLRing.resHW_injective (q : L) (m : ℕ) :
    Function.Injective (QuantumGLRing.resHW (d := d) q q⁻¹ m) := by
  intro Y Y' hY
  have hall := QuantumGLRing.apply_eq_zero_of_genClosure (sub_mem Y.2 Y'.2)
    (QuantumGLRing.apply_hwAll_eq_zero hY)
  rw [QuantumGLRing.genClosure_hw_eq_top] at hall
  exact Subtype.ext (LinearMap.ext fun v => sub_eq_zero.mp (hall v Submodule.mem_top))

omit [NeZero d] in
/-- **F3: `dim B' ≤ Σ_μ (dim HW_μ)²`.** -/
theorem _root_.QOU.SchurWeyl.QuantumGLRing.finrank_commutant_le (q : L) (m : ℕ) :
    Module.finrank L (QuantumGLRing.commutant (QuantumGLRing.uqGens (d := d) q q⁻¹ m))
      ≤ ∑ μ ∈ occWeights d m, Module.finrank L (hwSpaceOf q q⁻¹ m μ) ^ 2 := by
  have h := LinearMap.finrank_le_finrank_of_injective
    (QuantumGLRing.resHW_injective (d := d) q m)
  rw [Module.finrank_pi_fintype] at h
  refine h.trans (le_of_eq ?_)
  rw [← Finset.sum_coe_sort (occWeights d m)]
  refine Finset.sum_congr rfl fun μ _ => ?_
  rw [Module.finrank_linearMap, sq]

omit [LinearOrder L] [IsStrictOrderedRing L] [NeZero d] in
theorem _root_.QOU.SchurWeyl.QuantumGLRing.range_rhoGL_eq_map (q : L) (hq : q ≠ 0) (m : ℕ) :
    LinearMap.range (rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m).toLinearMap
      = (LinearMap.range (jimbo d q hq m).toLinearMap).map
          (endOf L d (m + 1)).toLinearEquiv.toLinearMap := by
  ext Y
  simp only [LinearMap.mem_range, Submodule.mem_map, AlgHom.toLinearMap_apply,
    LinearEquiv.coe_coe, AlgEquiv.toLinearEquiv_apply]
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨_, ⟨x, rfl⟩, (rhoGL_inv_eq q hq m x).symm⟩
  · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
    exact ⟨x, rhoGL_inv_eq q hq m x⟩

/-- **G3.4 on operators**: over a linearly ordered field and for `q` not a root of unity, the image
of `H_{m+1}(q)` under the `gl_d` Jimbo action is exactly the commutant of `E_i`, `F_i`, the Cartan
elements and the weight projectors. -/
theorem _root_.QOU.SchurWeyl.QuantumGLRing.range_rhoGL_eq_commutant (q : L) (hq : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    LinearMap.range (rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m).toLinearMap
      = QuantumGLRing.commutant (QuantumGLRing.uqGens q q⁻¹ m) := by
  have hle : LinearMap.range (rhoGL (d := d) q q⁻¹ (mul_inv_cancel₀ hq) m).toLinearMap
      ≤ QuantumGLRing.commutant (QuantumGLRing.uqGens q q⁻¹ m) := by
    rintro _ ⟨x, rfl⟩
    exact QuantumGLRing.rhoGL_mem_commutant q q⁻¹ _ m x
  refine Submodule.eq_of_le_of_finrank_le hle ?_
  rw [QuantumGLRing.range_rhoGL_eq_map q hq, LinearEquiv.finrank_map_eq,
    finrank_range_jimbo q hq hq2 m]
  exact (QuantumGLRing.finrank_commutant_le q m).trans
    (hstar_occWeights (d := d) q hq (sub_inv_ne_zero_of_notRootOfUnity hq hq2) hq2 m)

/-- **`Σ_μ (dim HW_μ)² = Σ_{λ ⊢ m+1, ℓ(λ) ≤ d} (f^λ)²`.** -/
theorem sum_sq_finrank_hwSpace_eq (q : L) (hq : q ≠ 0)
    (hgen : GenericParameter.NotRootOfUnity q) (m : ℕ) :
    ∑ μ ∈ occWeights d m, Module.finrank L (hwSpaceOf q q⁻¹ m μ) ^ 2
      = ∑ lam : RowCapIdx d m,
          Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2 := by
  have hq2 := sub_inv_ne_zero_of_notRootOfUnity hq hgen
  refine le_antisymm (hstar_occWeights q hq hq2 hgen m) ?_
  rw [← finrank_range_jimbo q hq hgen m, ← LinearEquiv.finrank_map_eq
    (endOf L d (m + 1)).toLinearEquiv, ← QuantumGLRing.range_rhoGL_eq_map q hq m,
    QuantumGLRing.range_rhoGL_eq_commutant q hq hgen m]
  exact QuantumGLRing.finrank_commutant_le q m

omit [LinearOrder L] [IsStrictOrderedRing L] [NeZero d] in
/-- A highest-weight space of a non-occurring weight is zero. -/
theorem hwSpace_eq_bot_of_not_mem (q : L) (m : ℕ) {μ : Fin d → ℕ} (hμ : μ ∉ occWeights d m) :
    hwSpaceOf q q⁻¹ m μ = ⊥ := by
  rw [Submodule.eq_bot_iff]
  rintro v ⟨hv, -⟩
  funext a
  have ha : content a ≠ μ := fun h => hμ (h ▸ Finset.mem_image_of_mem _ (Finset.mem_univ a))
  rw [← hv, weightEnd_apply, if_neg ha]
  rfl

/-- **`dim HW_μ = f^μ`** for every dominant weight `μ` of total weight `m + 1`. -/
theorem finrank_hwSpace_eq_numSYT (q : L) (hq : q ≠ 0)
    (hgen : GenericParameter.NotRootOfUnity q) (m : ℕ) (μ₀ : Fin d → ℕ) (hμ₀ : IsDom μ₀)
    (hs₀ : ∑ y, μ₀ y = m + 1) :
    Module.finrank L (hwSpaceOf q q⁻¹ m μ₀) = numStandardYoungTableaux (rowDiagram μ₀ hμ₀) := by
  classical
  have hq2 := sub_inv_ne_zero_of_notRootOfUnity hq hgen
  set S := occWeights d m
  set S' := insert μ₀ S
  let P : (Fin d → ℕ) → Prop := fun μ => IsDom μ ∧ ∑ y, μ y = m + 1
  let a : (Fin d → ℕ) → ℕ := fun μ => Module.finrank L (hwSpaceOf q q⁻¹ m μ) ^ 2
  let b : (Fin d → ℕ) → ℕ := fun μ =>
    if h : P μ then numStandardYoungTableaux (rowDiagram μ h.1) ^ 2 else 0
  -- termwise bound
  have hab : ∀ μ, a μ ≤ b μ := by
    intro μ
    by_cases h : P μ
    · simp only [a, b, dif_pos h]
      exact Nat.pow_le_pow_left (finrank_hwSpace_le_numSYT q hq hq2 hgen m μ h.1) 2
    · simp only [b, dif_neg h]
      have : hwSpaceOf q q⁻¹ m μ = ⊥ := by
        by_contra hne
        apply h
        refine ⟨isDom_of_ne_bot q hq hq2 hgen m μ hne, ?_⟩
        by_contra hs
        exact hne (hwSpace_eq_bot_of_sum_ne q m μ hs)
      simp [a, this]
  -- the extra point contributes nothing to `a`
  have haS : ∑ μ ∈ S', a μ = ∑ μ ∈ S, a μ := by
    show ∑ μ ∈ insert μ₀ S, a μ = _
    by_cases h : μ₀ ∈ S
    · rw [Finset.insert_eq_of_mem h]
    · rw [Finset.sum_insert h]
      simp [a, hwSpace_eq_bot_of_not_mem q m h]
  -- `Σ_{S'} b ≤ Σ_λ (f^λ)²` by injectivity of `μ ↦ λ(μ)`
  have hbS : ∑ μ ∈ S', b μ ≤ ∑ lam : RowCapIdx d m,
      Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2 := by
    rw [← Finset.sum_filter_add_sum_filter_not S' P]
    have hzero : ∑ μ ∈ S'.filter (fun μ => ¬ P μ), b μ = 0 :=
      Finset.sum_eq_zero fun μ hμ => by simp only [b, dif_neg (Finset.mem_filter.mp hμ).2]
    rw [hzero, add_zero]
    set T := S'.filter P
    let φ : T → RowCapIdx d m := fun μ =>
      toRowCap m μ.1 (Finset.mem_filter.mp μ.2).2.1 (Finset.mem_filter.mp μ.2).2.2
    have hφ : Function.Injective φ := by
      intro μ ν h
      have := congrArg (fun l : RowCapIdx d m => partitionShape l.1) h
      simp only [φ, partitionShape_toRowCap] at this
      exact Subtype.ext (rowDiagram_injective _ _ this)
    rw [← Finset.sum_attach T]
    have hg : ∀ μ ∈ T.attach,
        b μ.1 = Fintype.card (StandardYoungTableau (partitionShape (φ μ).1)) ^ 2 := by
      intro μ _
      simp only [b, φ, dif_pos (Finset.mem_filter.mp μ.2).2, partitionShape_toRowCap,
        ← Nat.card_eq_fintype_card, QOU.Mathlib.numStandardYoungTableaux_eq_natCard]
    rw [Finset.sum_congr rfl hg,
      ← Finset.sum_image (f := fun lam : RowCapIdx d m =>
        Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2)
        (fun x _ y _ h => hφ h)]
    exact Finset.sum_le_sum_of_subset (Finset.subset_univ _)
  -- the squeeze
  have hsum : ∑ μ ∈ S', a μ = ∑ μ ∈ S', b μ := by
    refine le_antisymm (Finset.sum_le_sum fun μ _ => hab μ) ?_
    rw [haS]
    exact hbS.trans (sum_sq_finrank_hwSpace_eq q hq hgen m).ge
  have h0 := (Finset.sum_eq_sum_iff_of_le fun μ _ => hab μ).mp hsum μ₀ (Finset.mem_insert_self _ _)
  simp only [a, b, dif_pos (show P μ₀ from ⟨hμ₀, hs₀⟩)] at h0
  exact Nat.pow_left_injective two_ne_zero h0

end QOU.SchurWeyl.QuantumGL
