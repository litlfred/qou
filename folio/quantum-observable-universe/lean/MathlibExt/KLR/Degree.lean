/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.AlgebraGrading
import MathlibExt.KLR.Induction

/-!
# The degree of a shuffle, and of diagrams side by side

* `cross c σ v`: the sum of `c (v i) (v j)` over the inversions `(i, j)` of `σ`.
* `isMon_word`: for a reduced word `L` of `σ`, the element `ψ_L e(v)` has degree `-cross c σ v`
  and starts with the word `v ∘ σ⁻¹`.
* `pairVal_mem_homog`: diagrams of degrees `a` and `b`, side by side, have degree `a + b`.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.1, §2.6.
-/

namespace MathlibExt.KLR

open Equiv TensorProduct QOU.Hecke.Inversions

variable {I : Type*} (c : I → I → ℤ)

/-- The sum of `c (v i) (v j)` over the inversions `(i, j)` of `σ`. -/
def cross {N : ℕ} (σ : Perm (Fin N)) (v : Fin N → I) : ℤ :=
  ∑ p ∈ invSet σ, c (v p.1) (v p.2)

/-- A crossing on top of two strands that have not crossed gives one new inversion. -/
theorem invSet_sw_mul {N r : ℕ} (hr : r + 1 < N) {σ : Perm (Fin N)}
    (h : σ⁻¹ ⟨r, Nat.lt_of_succ_lt hr⟩ < σ⁻¹ ⟨r + 1, hr⟩) :
    (σ⁻¹ ⟨r, Nat.lt_of_succ_lt hr⟩, σ⁻¹ ⟨r + 1, hr⟩) ∉ invSet σ ∧
      invSet (sw N r * σ) =
        insert (σ⁻¹ ⟨r, Nat.lt_of_succ_lt hr⟩, σ⁻¹ ⟨r + 1, hr⟩) (invSet σ) := by
  constructor
  · rw [mem_invSet]
    simp only [Perm.inv_def, Equiv.apply_symm_apply, Fin.lt_def]
    omega
  · ext ⟨i, j⟩
    rw [Finset.mem_insert, mem_invSet, mem_invSet, Prod.mk.injEq, Perm.eq_inv_iff_eq,
      Perm.eq_inv_iff_eq, sw_of_lt hr]
    simp only [Perm.mul_apply]
    constructor
    · rintro ⟨h1, h2⟩
      by_cases hij : σ j < σ i
      · exact Or.inr ⟨h1, hij⟩
      · left
        have hne : σ i ≠ σ j := fun h3 => h1.ne (σ.injective h3)
        simp only [swap_apply_def, Fin.ext_iff, Fin.lt_def, ne_eq] at *
        split_ifs at h2 <;> simp_all <;> omega
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · rw [← h1, ← h2, Perm.inv_def, Equiv.symm_apply_apply, Perm.inv_def, Equiv.symm_apply_apply] at h
        refine ⟨h, ?_⟩
        rw [h1, h2, swap_apply_left, swap_apply_right, Fin.lt_def]
        exact Nat.lt_succ_self r
      · refine ⟨h1, ?_⟩
        have h3 : ¬ (σ i = ⟨r + 1, hr⟩ ∧ σ j = ⟨r, Nat.lt_of_succ_lt hr⟩) := fun h3 => by
          rw [← h3.1, ← h3.2, Perm.inv_def, Equiv.symm_apply_apply, Perm.inv_def, Equiv.symm_apply_apply] at h
          exact absurd h1 (not_lt.2 h.le)
        simp only [swap_apply_def, Fin.ext_iff, Fin.lt_def] at *
        split_ifs <;> simp_all <;> omega

theorem cross_one {N : ℕ} (v : Fin N → I) : cross c (1 : Perm (Fin N)) v = 0 := by
  have h : invSet (1 : Perm (Fin N)) = ∅ := Finset.card_eq_zero.1 invCount_one
  rw [cross, h, Finset.sum_empty]

/-- In a reduced word the next crossing is between strands that have not crossed. -/
theorem lt_of_isRed {N r : ℕ} {L : List ℕ} (h : IsRed N (r :: L)) :
    (wordPerm N L)⁻¹ ⟨r, Nat.lt_of_succ_lt (h.1 r (List.mem_cons_self ..))⟩ <
      (wordPerm N L)⁻¹ ⟨r + 1, h.1 r (List.mem_cons_self ..)⟩ := by
  have hr := h.1 r (List.mem_cons_self ..)
  set σ := wordPerm N L with hσ
  by_contra hlt
  have hne : σ⁻¹ ⟨r, Nat.lt_of_succ_lt hr⟩ ≠ σ⁻¹ ⟨r + 1, hr⟩ := fun h3 => by
    simpa [Fin.ext_iff] using σ⁻¹.injective h3
  have hgt := lt_of_le_of_ne (not_lt.1 hlt) hne.symm
  have h1 := invSet_sw_mul hr (σ := sw N r * σ) (by
    rw [mul_inv_rev, Perm.mul_apply, Perm.mul_apply, ← mul_eq_one_iff_eq_inv.1 (sw_mul_self N r),
      sw_of_lt hr, swap_apply_left, swap_apply_right]
    exact hgt)
  have h2 := congrArg Finset.card h1.2
  rw [Finset.card_insert_of_notMem h1.1, ← mul_assoc, sw_mul_self, one_mul] at h2
  change invCount σ = invCount (sw N r * σ) + 1 at h2
  have h3 := h.2
  rw [wordPerm_cons, List.length_cons, ← hσ] at h3
  have h4 := invCount_wordPerm_le h.tail.1
  rw [← hσ] at h4
  omega

/-- **The degree of a permutation diagram**: `ψ_L e(v)`, for a reduced word `L` of `σ`, has degree
`-cross c σ v`. -/
theorem isMon_word {N : ℕ} {A : Type*} [Ring A] {e : (Fin N → I) → A} {y ψ : ℕ → A} {L : List ℕ}
    (hL : IsRed N L) (v : Fin N → I) :
    IsMon c e y ψ (-cross c (wordPerm N L) v) (v ∘ ⇑(wordPerm N L)⁻¹) ((L.map ψ).prod * e v) := by
  induction L with
  | nil =>
    rw [wordPerm_nil, cross_one, neg_zero, List.map_nil, List.prod_nil, one_mul]
    exact IsMon.e v
  | cons r L ih =>
    have hr := hL.1 r (List.mem_cons_self ..)
    have h1 := (ih hL.tail).ψ r hr
    have h2 := invSet_sw_mul hr (lt_of_isRed hL)
    rw [List.map_cons, List.prod_cons, mul_assoc]
    convert h1 using 1
    · rw [cross, wordPerm_cons, h2.2, Finset.sum_insert h2.1, degΨ, dif_pos hr, cross]
      simp only [Function.comp_apply]
      ring
    · rw [swapAt_eq, wordPerm_cons, mul_inv_rev, ← mul_eq_one_iff_eq_inv.1 (sw_mul_self N r)]
      rfl

/-! ## Side by side -/

variable [DecidableEq I]

section Pair

variable {k : Type*} [CommRing k] {m n : ℕ} (Q : I → I → (ℕ × ℕ →₀ k))
variable {S₁ : Finset (Fin m → I)} {S₂ : Finset (Fin n → I)} (S : Finset (Fin (m + n) → I))
variable (h₁ : PermClosed S₁) (h₂ : PermClosed S₂)

theorem pairVal_tmul (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ (a ⊗ₜ b) = Corner.val _ (leftHom (KLRAlgebra.relations Q S) h₁ a *
      rightHom (KLRAlgebra.relations Q S) h₂ b) := by
  rw [pairVal, LinearMap.comp_apply, AlgHom.toLinearMap_apply, pairHom_tmul]

theorem pairVal_ψ_left {r : ℕ} (hr : r + 1 < m) (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ ((KLRAlgebra.ψ Q S₁ r * a) ⊗ₜ b) =
      KLRAlgebra.ψ Q S r * pairVal Q S h₁ h₂ (a ⊗ₜ b) := by
  have h := val_left_word (S₂ := S₂) (KLRAlgebra.relations Q S) h₁ (L := [r]) (by simpa using hr)
    (leftHom (KLRAlgebra.relations Q S) h₁ a * rightHom (KLRAlgebra.relations Q S) h₂ b)
  rw [pairVal_tmul, pairVal_tmul, map_mul (leftHom _ h₁), mul_assoc]
  simpa using h

theorem pairVal_y_left {r : ℕ} (hr : r < m) (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ ((KLRAlgebra.y Q S₁ r * a) ⊗ₜ b) =
      KLRAlgebra.y Q S r * pairVal Q S h₁ h₂ (a ⊗ₜ b) := by
  have h := val_left_poly (S₂ := S₂) (KLRAlgebra.relations Q S) h₁ (MvPolynomial.X ⟨r, hr⟩)
    (leftHom (KLRAlgebra.relations Q S) h₁ a * rightHom (KLRAlgebra.relations Q S) h₂ b)
  rw [pairVal_tmul, pairVal_tmul, map_mul (leftHom _ h₁), mul_assoc]
  simpa [poly_X] using h

theorem pairVal_ψ_right {r : ℕ} (hr : r + 1 < n) (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ (a ⊗ₜ (KLRAlgebra.ψ Q S₂ r * b)) =
      KLRAlgebra.ψ Q S (m + r) * pairVal Q S h₁ h₂ (a ⊗ₜ b) := by
  have h := val_right_word (S₁ := S₁) (KLRAlgebra.relations Q S) h₂ (L := [r]) (by simpa using hr)
    (rightHom (KLRAlgebra.relations Q S) h₂ b * leftHom (KLRAlgebra.relations Q S) h₁ a)
  rw [pairVal_tmul, pairVal_tmul, (left_right_commute _ h₁ h₂ _ _).eq,
    (left_right_commute _ h₁ h₂ _ _).eq, map_mul (rightHom _ h₂), mul_assoc]
  simpa using h

theorem pairVal_y_right {r : ℕ} (hr : r < n) (a : KLRAlgebra Q S₁) (b : KLRAlgebra Q S₂) :
    pairVal Q S h₁ h₂ (a ⊗ₜ (KLRAlgebra.y Q S₂ r * b)) =
      KLRAlgebra.y Q S (m + r) * pairVal Q S h₁ h₂ (a ⊗ₜ b) := by
  have h := val_right_poly (S₁ := S₁) (KLRAlgebra.relations Q S) h₂ (MvPolynomial.X ⟨r, hr⟩)
    (rightHom (KLRAlgebra.relations Q S) h₂ b * leftHom (KLRAlgebra.relations Q S) h₁ a)
  rw [pairVal_tmul, pairVal_tmul, (left_right_commute _ h₁ h₂ _ _).eq,
    (left_right_commute _ h₁ h₂ _ _).eq, map_mul (rightHom _ h₂), mul_assoc]
  simpa [poly_X] using h

theorem pairVal_e_e {u : Fin m → I} (hu : u ∈ S₁) {v : Fin n → I} (hv : v ∈ S₂) :
    pairVal Q S h₁ h₂ (KLRAlgebra.e Q S₁ u ⊗ₜ KLRAlgebra.e Q S₂ v) =
      KLRAlgebra.e Q S (Fin.append u v) := by
  rw [pairVal_tmul]; exact val_e_e _ h₁ h₂ hu hv

theorem pairVal_isMon {a b : ℤ} {u : Fin m → I} {v : Fin n → I} (hu : u ∈ S₁) (hv : v ∈ S₂)
    {x : KLRAlgebra Q S₁} {z : KLRAlgebra Q S₂}
    (hx : IsMon c (KLRAlgebra.e Q S₁) (KLRAlgebra.y Q S₁) (KLRAlgebra.ψ Q S₁) a u x)
    (hz : IsMon c (KLRAlgebra.e Q S₂) (KLRAlgebra.y Q S₂) (KLRAlgebra.ψ Q S₂) b v z) :
    IsMon c (KLRAlgebra.e Q S) (KLRAlgebra.y Q S) (KLRAlgebra.ψ Q S) (a + b) (Fin.append u v)
      (pairVal Q S h₁ h₂ (x ⊗ₜ z)) := by
  have swapAt_mem : ∀ {l : ℕ} {S' : Finset (Fin l → I)} (_ : PermClosed S') {r : ℕ}
      (hr : r + 1 < l) {w : Fin l → I}, swapAt r hr w ∈ S' → w ∈ S' := fun h r hr w hw => by
    rw [← swapAt_swapAt hr w, swapAt_eq]; exact h _ _ hw
  induction hx with
  | e u =>
    rw [zero_add]
    induction hz with
    | e v => rw [pairVal_e_e Q S h₁ h₂ hu hv]; exact IsMon.e _
    | @y r hr d w z hz ih =>
      have h1 := (ih hv).y (m + r) (by omega)
      rw [pairVal_y_right Q S h₁ h₂ hr]
      convert h1 using 2
      rw [degY, degY, dif_pos hr, dif_pos (by omega)]
      rw [show (⟨m + r, by omega⟩ : Fin (m + n)) = Fin.natAdd m ⟨r, hr⟩ from rfl, Fin.append_right]
    | @ψ r hr d w z hz ih =>
      have h1 := (ih (swapAt_mem h₂ hr hv)).ψ (m + r) (by omega)
      rw [pairVal_ψ_right Q S h₁ h₂ hr]
      convert h1 using 1
      · rw [degΨ, degΨ, dif_pos hr, dif_pos (by omega),
          show (⟨m + r, by omega⟩ : Fin (m + n)) = Fin.natAdd m ⟨r, by omega⟩ from rfl,
          show (⟨m + r + 1, by omega⟩ : Fin (m + n)) = Fin.natAdd m ⟨r + 1, hr⟩ from rfl,
          Fin.append_right, Fin.append_right]
      · rw [swapAt_eq, swapAt_eq, sw_right hr]
        funext i
        refine Fin.addCases (fun i => ?_) (fun i => ?_) i <;> simp
  | @y r hr d w x hx ih =>
    have h1 := (ih hu).y r (by omega)
    rw [pairVal_y_left Q S h₁ h₂ hr, add_assoc]
    convert h1 using 2
    rw [degY, degY, dif_pos hr, dif_pos (by omega)]
    rw [show (⟨r, by omega⟩ : Fin (m + n)) = Fin.castAdd n ⟨r, hr⟩ from rfl, Fin.append_left]
  | @ψ r hr d w x hx ih =>
    have h1 := (ih (swapAt_mem h₁ hr hu)).ψ r (by omega)
    rw [pairVal_ψ_left Q S h₁ h₂ hr, add_assoc]
    convert h1 using 1
    · rw [degΨ, degΨ, dif_pos hr, dif_pos (by omega),
        show (⟨r, by omega⟩ : Fin (m + n)) = Fin.castAdd n ⟨r, by omega⟩ from rfl,
        show (⟨r + 1, by omega⟩ : Fin (m + n)) = Fin.castAdd n ⟨r + 1, hr⟩ from rfl,
        Fin.append_left, Fin.append_left]
    · rw [swapAt_eq, swapAt_eq, sw_left hr]
      funext i
      refine Fin.addCases (fun i => ?_) (fun i => ?_) i <;> simp

/-- **Degrees side by side add up.** -/
theorem pairVal_mem_homog {a b : ℤ} {x : KLRAlgebra Q S₁} (hx : x ∈ KLRAlgebra.homog Q S₁ c a)
    {z : KLRAlgebra Q S₂} (hz : z ∈ KLRAlgebra.homog Q S₂ c b) :
    pairVal Q S h₁ h₂ (x ⊗ₜ z) ∈ KLRAlgebra.homog Q S c (a + b) := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨u, hx⟩ := hx
    induction hz using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨v, hz⟩ := hz
      by_cases hu : u ∈ S₁
      · by_cases hv : v ∈ S₂
        · exact (pairVal_isMon c Q S h₁ h₂ hu hv hx hz).mem c
        · rw [← hz.e_mul c (KLRAlgebra.relations Q S₂),
            (KLRAlgebra.relations Q S₂).e_eq_zero v hv, zero_mul, tmul_zero, map_zero]
          exact Submodule.zero_mem _
      · rw [← hx.e_mul c (KLRAlgebra.relations Q S₁),
          (KLRAlgebra.relations Q S₁).e_eq_zero u hu, zero_mul, zero_tmul, map_zero]
        exact Submodule.zero_mem _
    | zero => rw [tmul_zero, map_zero]; exact Submodule.zero_mem _
    | add z z' _ _ h h' => rw [tmul_add, map_add]; exact Submodule.add_mem _ h h'
    | smul t z _ h => rw [tmul_smul, map_smul]; exact Submodule.smul_mem _ _ h
  | zero => rw [zero_tmul, map_zero]; exact Submodule.zero_mem _
  | add z z' _ _ h h' => rw [add_tmul, map_add]; exact Submodule.add_mem _ h h'
  | smul t z _ h => rw [← smul_tmul', map_smul]; exact Submodule.smul_mem _ _ h

end Pair

end MathlibExt.KLR
