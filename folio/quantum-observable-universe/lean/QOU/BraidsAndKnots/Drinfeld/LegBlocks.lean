import QOU.BraidsAndKnots.Drinfeld.Reindex
import QOU.BraidsAndKnots.Drinfeld.Casimir

/-!
# Leg blocks, whiskering and `sl₂` block Casimirs for `D_ℏ` (the algebraic part)

The parts of `Drinfeld/Whisker`, `Drinfeld/Transport`, `Drinfeld/Assoc` and `Drinfeld/Natural`
that do not involve the associator, moved out of the transcendental boundary by the per-theorem
strangler (owner 2026-12-04, bean `qou-tnz5`). All of it is finite matrix algebra on
`V^{⊗L}`, `V = ℂ²` (the same carrier as `Drinfeld/Category`):

* whiskering turns flips and block Casimirs into flips and block Casimirs: `kron_flip_one`,
  `one_kron_flip`, `kron_tB_one`, `one_kron_tB`; whiskering a reindexing is a reindexing:
  `kron_reidx_one`, `one_kron_reidx`;
* the leg blocks `blkX, blkY, blkZ` of `(X ⊗ Y) ⊗ Z` and the leg bijection `assocLegs`;
* the `sl₂` block Casimir `tsl S T = E^S F^T + F^S E^T + ½ H^S H^T` (`blk`, `tsl`), which differs
  from the `𝔤𝔩₂` block Casimir by the central scalar `½ |S||T|` (`tB_eq_tsl`), and is
  intertwined by every map that intertwines the block actions (`intertwine_tsl`, `T3_blkX`, …).

What stays behind the boundary is the KZ associator `Φ(ℏ t_{S,T}, ℏ t_{T,U})` on these blocks.
Names are unchanged (namespace `QOU.KZ.Drinfeld`).

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S2)
-/

noncomputable section

namespace QOU.KZ.Drinfeld

open CategoryTheory Finset QOU.KZ.FuchsianFormal QOU.KZ.BlockResidues Obj

/-- `End(V^{⊗L})`, the matrices on `V^{⊗L}`. (Its operator `ℓ^∞` norm is a local instance in
`Drinfeld/Whisker`, where the associator is evaluated.) -/
abbrev EndL (L : Type*) [Fintype L] [DecidableEq L] := Matrix (L → Fin 2) (L → Fin 2) ℂ

section Whisker

universe u

variable {L L' : Type u} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

theorem swap_inl_apply (i j : L) (k : L ⊕ L') :
    Equiv.swap (Sum.inl i : L ⊕ L') (Sum.inl j) k = Sum.map (Equiv.swap i j) id k := by
  rcases k with k | k
  · exact (Sum.inl_injective.swap_apply i j k)
  · rw [Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)]; rfl

theorem swap_inr_apply (i j : L') (k : L ⊕ L') :
    Equiv.swap (Sum.inr i : L ⊕ L') (Sum.inr j) k = Sum.map id (Equiv.swap i j) k := by
  rcases k with k | k
  · rw [Equiv.swap_apply_of_ne_of_ne (by simp) (by simp)]; rfl
  · exact (Sum.inr_injective.swap_apply i j k)

theorem kron_flip_one (i j : L) :
    kron (flipL ℂ 2 i j) (1 : Matrix (L' → Fin 2) (L' → Fin 2) ℂ) =
      flipL ℂ 2 (Sum.inl i : L ⊕ L') (Sum.inl j) := by
  ext y x
  simp only [kron_apply, flipL, permL, Matrix.of_apply, Matrix.one_apply]
  by_cases h1 : (x ∘ Sum.inl) ∘ Equiv.swap i j = y ∘ Sum.inl
  · by_cases h2 : y ∘ Sum.inr = x ∘ Sum.inr
    · rw [if_pos h1, if_pos h2, one_mul, if_pos]
      funext k; rcases k with k | k
      · simpa [swap_inl_apply] using congrFun h1 k
      · simpa [swap_inl_apply] using (congrFun h2 k).symm
    · rw [if_neg h2, mul_zero, if_neg]
      intro h; apply h2; funext k; have := congrFun h (Sum.inr k)
      simpa [swap_inl_apply] using this.symm
  · rw [if_neg h1, zero_mul, if_neg]
    intro h; apply h1; funext k; have := congrFun h (Sum.inl k)
    simpa [swap_inl_apply] using this

theorem one_kron_flip (i j : L') :
    kron (1 : Matrix (L → Fin 2) (L → Fin 2) ℂ) (flipL ℂ 2 i j) =
      flipL ℂ 2 (Sum.inr i : L ⊕ L') (Sum.inr j) := by
  ext y x
  simp only [kron_apply, flipL, permL, Matrix.of_apply, Matrix.one_apply]
  by_cases h1 : (x ∘ Sum.inr) ∘ Equiv.swap i j = y ∘ Sum.inr
  · by_cases h2 : y ∘ Sum.inl = x ∘ Sum.inl
    · rw [if_pos h1, if_pos h2, one_mul, if_pos]
      funext k; rcases k with k | k
      · simpa [swap_inr_apply] using (congrFun h2 k).symm
      · simpa [swap_inr_apply] using congrFun h1 k
    · rw [if_neg h2, zero_mul, if_neg]
      intro h; apply h2; funext k; have := congrFun h (Sum.inl k)
      simpa [swap_inr_apply] using this.symm
  · rw [if_neg h1, mul_zero, if_neg]
    intro h; apply h1; funext k; have := congrFun h (Sum.inr k)
    simpa [swap_inr_apply] using this

theorem kron_add_left {α β α' β' : Type*} (f g : Matrix (α → Fin 2) (β → Fin 2) ℂ)
    (h : Matrix (α' → Fin 2) (β' → Fin 2) ℂ) : kron (f + g) h = kron f h + kron g h := by
  ext y x; simp [kron_apply, add_mul]

theorem kron_add_right {α β α' β' : Type*} (f : Matrix (α → Fin 2) (β → Fin 2) ℂ)
    (g h : Matrix (α' → Fin 2) (β' → Fin 2) ℂ) : kron f (g + h) = kron f g + kron f h := by
  ext y x; simp [kron_apply, mul_add]

theorem kron_smul_left {α β α' β' : Type*} (c : ℂ) (f : Matrix (α → Fin 2) (β → Fin 2) ℂ)
    (h : Matrix (α' → Fin 2) (β' → Fin 2) ℂ) : kron (c • f) h = c • kron f h := by
  ext y x; simp [kron_apply, mul_assoc]

theorem kron_smul_right {α β α' β' : Type*} (c : ℂ) (f : Matrix (α → Fin 2) (β → Fin 2) ℂ)
    (h : Matrix (α' → Fin 2) (β' → Fin 2) ℂ) : kron f (c • h) = c • kron f h := by
  ext y x; simp [kron_apply, mul_left_comm]

theorem kron_tB_one (S T : Finset L) :
    kron (tB ℂ 2 S T) (1 : Matrix (L' → Fin 2) (L' → Fin 2) ℂ) =
      tB ℂ 2 (S.map Function.Embedding.inl) (T.map Function.Embedding.inl) := by
  simp only [tB, kron_sum_left, kron_flip_one, Finset.sum_map]
  rfl

theorem one_kron_tB (S T : Finset L') :
    kron (1 : Matrix (L → Fin 2) (L → Fin 2) ℂ) (tB ℂ 2 S T) =
      tB ℂ 2 (S.map Function.Embedding.inr) (T.map Function.Embedding.inr) := by
  simp only [tB, kron_sum_right, one_kron_flip, Finset.sum_map]
  rfl

end Whisker

section ReidxWhisker

variable {L L' : Type} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']

theorem kron_reidx_one {M : Type*} [Fintype M] [DecidableEq M] (e : L ≃ L') :
    kron (reidx e) (1 : EndL M) = reidx (Equiv.sumCongr e (Equiv.refl M)) := by
  ext y x
  simp only [kron_apply, reidx, Matrix.of_apply, Matrix.one_apply]
  by_cases h1 : x ∘ Sum.inl = (y ∘ Sum.inl) ∘ e
  · by_cases h2 : y ∘ Sum.inr = x ∘ Sum.inr
    · rw [if_pos h1, if_pos h2, one_mul, if_pos]
      funext k; rcases k with k | k
      · exact congrFun h1 k
      · exact (congrFun h2 k).symm
    · rw [if_neg h2, mul_zero, if_neg]
      intro h; apply h2; funext k; exact (congrFun h (Sum.inr k)).symm
  · rw [if_neg h1, zero_mul, if_neg]
    intro h; apply h1; funext k; exact congrFun h (Sum.inl k)

theorem one_kron_reidx {M : Type*} [Fintype M] [DecidableEq M] (e : L ≃ L') :
    kron (1 : EndL M) (reidx e) = reidx (Equiv.sumCongr (Equiv.refl M) e) := by
  ext y x
  simp only [kron_apply, reidx, Matrix.of_apply, Matrix.one_apply]
  by_cases h1 : x ∘ Sum.inr = (y ∘ Sum.inr) ∘ e
  · by_cases h2 : y ∘ Sum.inl = x ∘ Sum.inl
    · rw [if_pos h1, if_pos h2, one_mul, if_pos]
      funext k; rcases k with k | k
      · exact (congrFun h2 k).symm
      · exact congrFun h1 k
    · rw [if_neg h2, zero_mul, if_neg]
      intro h; apply h2; funext k; exact (congrFun h (Sum.inl k)).symm
  · rw [if_neg h1, mul_zero, if_neg]
    intro h; apply h1; funext k; exact congrFun h (Sum.inr k)

end ReidxWhisker

/-- The leg blocks of `(X ⊗ Y) ⊗ Z`. -/
def blkX (X Y Z : Obj) : Finset (Leaves (tensor (tensor X Y) Z)) :=
  (univ : Finset (Leaves X)).map (Function.Embedding.inl.trans Function.Embedding.inl)
def blkY (X Y Z : Obj) : Finset (Leaves (tensor (tensor X Y) Z)) :=
  (univ : Finset (Leaves Y)).map (Function.Embedding.inr.trans Function.Embedding.inl)
def blkZ (X Y Z : Obj) : Finset (Leaves (tensor (tensor X Y) Z)) :=
  (univ : Finset (Leaves Z)).map Function.Embedding.inr

/-- The leg bijection `(X ⊗ Y) ⊗ Z ≃ X ⊗ (Y ⊗ Z)`. -/
def assocLegs (X Y Z : Obj) : Leaves (tensor (tensor X Y) Z) ≃ Leaves (tensor X (tensor Y Z)) :=
  Equiv.sumAssoc _ _ _

section SlCasimir

variable {L : Type*} [Fintype L] [DecidableEq L]

/-- `a` acting diagonally on the legs in `S`. -/
def blk (S : Finset L) (a : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (L → Fin 2) (L → Fin 2) ℂ :=
  ∑ i ∈ S, leafOp i a

/-- The `sl₂` block Casimir. -/
def tsl (S T : Finset L) : Matrix (L → Fin 2) (L → Fin 2) ℂ :=
  blk S eS * blk T fS + blk S fS * blk T eS + (1 / 2 : ℂ) • (blk S hS * blk T hS)

theorem tB_eq_tsl {S T : Finset L} (h : Disjoint S T) :
    tB ℂ 2 S T = tsl S T + ((1 / 2 : ℂ) * (S.card * T.card : ℕ)) • 1 := by
  have hne : ∀ i ∈ S, ∀ j ∈ T, i ≠ j := fun i hi j hj e =>
    Finset.disjoint_left.1 h hi (e ▸ hj)
  rw [tB, Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj =>
    flip_eq_casimir (hne i hi j hj)]
  simp only [Finset.sum_add_distrib]
  rw [tsl, blk, blk, blk, blk, blk, blk, Finset.sum_mul_sum, Finset.sum_mul_sum, Finset.sum_mul_sum,
    Finset.smul_sum]
  simp only [Finset.smul_sum]
  congr 1
  simp only [Finset.sum_const, ← Nat.cast_smul_eq_nsmul ℂ, smul_smul]
  congr 1
  push_cast; ring

section Blk

variable {L' : Type*} [Fintype L'] [DecidableEq L']

theorem blk_inl (S : Finset L) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (S.map (Function.Embedding.inl : L ↪ L ⊕ L')) a = kron (blk S a) (1 : EndL L') := by
  rw [blk, Finset.sum_map, blk, kron_sum_left]
  exact Finset.sum_congr rfl fun i _ => leafOp_inl i a

theorem blk_inr (S : Finset L') (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (S.map (Function.Embedding.inr : L' ↪ L ⊕ L')) a = kron (1 : EndL L) (blk S a) := by
  rw [blk, Finset.sum_map, blk, kron_sum_right]
  exact Finset.sum_congr rfl fun i _ => leafOp_inr i a

theorem blk_univ (a : Matrix (Fin 2) (Fin 2) ℂ) : blk (univ : Finset L) a = diag L a := rfl

end Blk

theorem blk_blkX (X Y Z : Obj) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (blkX X Y Z) a = kron (kron (ρ X a) (1 : EndL (Leaves Y))) (1 : EndL (Leaves Z)) := by
  rw [blkX, ← Finset.map_map, blk_inl, blk_inl, blk_univ, ρ_eq_diag]

theorem blk_blkY (X Y Z : Obj) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (blkY X Y Z) a = kron (kron (1 : EndL (Leaves X)) (ρ Y a)) (1 : EndL (Leaves Z)) := by
  rw [blkY, ← Finset.map_map, blk_inl, blk_inr, blk_univ, ρ_eq_diag]

theorem blk_blkZ (X Y Z : Obj) (a : Matrix (Fin 2) (Fin 2) ℂ) :
    blk (blkZ X Y Z) a = kron (1 : EndL (Leaves (tensor X Y))) (ρ Z a) := by
  rw [blkZ, blk_inr, blk_univ, ρ_eq_diag]

/-- Intertwining the `sl₂` block Casimir. -/
theorem intertwine_tsl {L L' : Type*} [Fintype L] [DecidableEq L] [Fintype L'] [DecidableEq L']
    (M : Matrix (L' → Fin 2) (L → Fin 2) ℂ) {S T : Finset L} {S' T' : Finset L'}
    (hS : ∀ a, a.trace = 0 → M * blk S a = blk S' a * M)
    (hT : ∀ a, a.trace = 0 → M * blk T a = blk T' a * M) :
    M * tsl S T = tsl S' T' * M := by
  have k : ∀ a b, a.trace = 0 → b.trace = 0 →
      M * (blk S a * blk T b) = blk S' a * blk T' b * M := fun a b ha hb => by
    rw [← Matrix.mul_assoc, hS a ha, Matrix.mul_assoc, hT b hb, Matrix.mul_assoc]
  rw [tsl, tsl, Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, k _ _ trace_eS trace_fS,
    k _ _ trace_fS trace_eS, k _ _ trace_hS trace_hS, Matrix.add_mul, Matrix.add_mul,
    Matrix.smul_mul]

section Tensor3

variable {X₁ X₂ X₃ Y₁ Y₂ Y₃ : Obj} (f₁ : X₁ ⟶ Y₁) (f₂ : X₂ ⟶ Y₂) (f₃ : X₃ ⟶ Y₃)

/-- `(f₁ ⊗ f₂) ⊗ f₃` as a matrix. -/
abbrev T3 : Matrix (Idx (tensor (tensor Y₁ Y₂) Y₃)) (Idx (tensor (tensor X₁ X₂) X₃)) ℂ :=
  kron (kron f₁.1 f₂.1) f₃.1

theorem T3_blkX (a : Matrix (Fin 2) (Fin 2) ℂ) (ha : a.trace = 0) :
    T3 f₁ f₂ f₃ * blk (blkX X₁ X₂ X₃) a = blk (blkX Y₁ Y₂ Y₃) a * T3 f₁ f₂ f₃ := by
  rw [blk_blkX, blk_blkX, T3, kron_mul, kron_mul, kron_mul, kron_mul, Matrix.mul_one,
    Matrix.mul_one, Matrix.one_mul, Matrix.one_mul, f₁.2 a ha]

theorem T3_blkY (a : Matrix (Fin 2) (Fin 2) ℂ) (ha : a.trace = 0) :
    T3 f₁ f₂ f₃ * blk (blkY X₁ X₂ X₃) a = blk (blkY Y₁ Y₂ Y₃) a * T3 f₁ f₂ f₃ := by
  rw [blk_blkY, blk_blkY, T3, kron_mul, kron_mul, kron_mul, kron_mul, Matrix.mul_one,
    Matrix.mul_one, Matrix.one_mul, Matrix.one_mul, f₂.2 a ha]

theorem T3_blkZ (a : Matrix (Fin 2) (Fin 2) ℂ) (ha : a.trace = 0) :
    T3 f₁ f₂ f₃ * blk (blkZ X₁ X₂ X₃) a = blk (blkZ Y₁ Y₂ Y₃) a * T3 f₁ f₂ f₃ := by
  rw [blk_blkZ, blk_blkZ, T3, kron_mul, kron_mul, Matrix.mul_one, Matrix.one_mul, f₃.2 a ha]

end Tensor3

end SlCasimir

end QOU.KZ.Drinfeld
