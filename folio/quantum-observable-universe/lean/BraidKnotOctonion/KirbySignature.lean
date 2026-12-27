import BraidKnotOctonion.KirbyLinkingMatrix
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.LinearAlgebra.Matrix.Nondegenerate

/-!
# Kirby moves on linking matrices: the signature `b₊`, `b₋`

Bean `rtkb` (RT-3), companion of `KirbyLinkingMatrix`. The Reshetikhin–Turaev surgery sum is
normalised by `κ^{-σ(L)}`, `σ = b₊ − b₋` the signature of the linking matrix (Reshetikhin–Turaev
1991, §3; Turaev 1994, II.2). This file tracks `b₊` and `b₋` through the two Kirby moves.

Over a linearly ordered field `K` we take, for a square matrix `A`, the **positive index**
`posIndex A`: the largest dimension of a subspace on which `v ↦ v ⬝ᵥ A v` is positive definite.
This is Sylvester's characterisation of `b₊` (Sylvester 1852; Lam 2005, Ch. II, Thm 4.3); the
negative index is `negIndex A = posIndex (−A)`. No diagonalisation is used.

## What this file proves (no `sorry`, no axiom)

* `posIndex_congr`: `posIndex (Pᵀ A P) = posIndex A` for invertible `P` (Sylvester's law of
  inertia in max–subspace form); `negIndex_congr` likewise.
* `posIndex_handleSlide`, `negIndex_handleSlide`: a `K2` handle slide (`i ≠ j`) keeps `b₊`, `b₋`.
* `posIndex_blowUp`, `negIndex_blowUp`: a `K1` blow-up `A ⊕ (ε)` adds `1` to `b₊` if `0 < ε`
  and to `b₋` if `ε < 0`. So `σ` changes by `±1` exactly as the blow-up sign, which is the change
  the factor `κ^{-σ}` must absorb.

-- Ref: [sylvester1852] J. J. Sylvester, Phil. Mag. 4 (1852) 138–142, https://doi.org/10.1080/14786445208647087
-- Ref: [lam2005] T. Y. Lam, Introduction to Quadratic Forms over Fields, AMS GSM 67, 2005, Ch. II
-- Ref: [reshetikhinturaev1991] N. Reshetikhin, V. Turaev, Invent. Math. 103 (1991) 547–597, https://doi.org/10.1007/BF01239527
-/

set_option linter.unusedSectionVars false

namespace QOU.BraidKnot.Kirby.Signature

open Matrix Module

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The quadratic form of `A`: `v ↦ v ⬝ᵥ (A *ᵥ v)`. -/
def quad (A : Matrix ι ι K) (v : ι → K) : K := v ⬝ᵥ (A *ᵥ v)

/-- `W` is a positive-definite subspace for `A`. -/
def IsPos {κ : Type*} [Fintype κ] (A : Matrix κ κ K) (W : Submodule K (κ → K)) : Prop :=
  ∀ v ∈ W, v ≠ 0 → 0 < quad A v

/-- The **positive index** `b₊`: the largest dimension of a positive-definite subspace. -/
noncomputable def posIndex (A : Matrix ι ι K) : ℕ :=
  sSup {n | ∃ W : Submodule K (ι → K), IsPos A W ∧ finrank K W = n}

/-- The **negative index** `b₋ = posIndex (−A)`. -/
noncomputable def negIndex (A : Matrix ι ι K) : ℕ := posIndex (-A)

omit [DecidableEq ι] in
lemma bdd (A : Matrix ι ι K) :
    BddAbove {n | ∃ W : Submodule K (ι → K), IsPos A W ∧ finrank K W = n} := by
  refine ⟨finrank K (ι → K), ?_⟩
  rintro n ⟨W, -, rfl⟩
  exact Submodule.finrank_le W

lemma le_posIndex {A : Matrix ι ι K} {W : Submodule K (ι → K)} (hW : IsPos A W) :
    finrank K W ≤ posIndex A :=
  le_csSup (bdd A) ⟨W, hW, rfl⟩

lemma posIndex_le {A : Matrix ι ι K} {n : ℕ}
    (h : ∀ W : Submodule K (ι → K), IsPos A W → finrank K W ≤ n) : posIndex A ≤ n :=
  csSup_le ⟨0, ⊥, fun v hv hv0 => absurd ((Submodule.mem_bot K).1 hv) hv0, finrank_bot K _⟩
    (by rintro m ⟨W, hW, rfl⟩; exact h W hW)

lemma quad_congr (A P : Matrix ι ι K) (v : ι → K) :
    quad (Pᵀ * A * P) v = quad A (P *ᵥ v) := by
  unfold quad
  rw [← mulVec_mulVec, ← mulVec_mulVec, dotProduct_mulVec, vecMul_transpose]

/-- One direction of Sylvester's law: congruence cannot lower `b₊`. -/
lemma posIndex_le_congr (A P : Matrix ι ι K) [Invertible P] :
    posIndex (Pᵀ * A * P) ≤ posIndex A := by
  apply posIndex_le
  intro W hW
  let e : (ι → K) ≃ₗ[K] (ι → K) := Matrix.toLinearEquiv' P inferInstance
  have hmap : IsPos A (W.map (e : (ι → K) →ₗ[K] (ι → K))) := by
    rintro u ⟨w, hw, rfl⟩ hu0
    have hw0 : w ≠ 0 := by rintro rfl; exact hu0 (map_zero _)
    have := hW w hw hw0
    rwa [quad_congr] at this
  calc finrank K W = finrank K (W.map (e : (ι → K) →ₗ[K] (ι → K))) :=
        (LinearEquiv.finrank_map_eq e W).symm
    _ ≤ posIndex A := le_posIndex hmap

/-- **Sylvester's law of inertia** (max–subspace form): `b₊` is a congruence invariant. -/
theorem posIndex_congr (A P : Matrix ι ι K) [Invertible P] :
    posIndex (Pᵀ * A * P) = posIndex A := by
  refine le_antisymm (posIndex_le_congr A P) ?_
  have h := posIndex_le_congr (Pᵀ * A * P) (⅟P)
  have : (⅟P)ᵀ * (Pᵀ * A * P) * ⅟P = A := by
    have e : (⅟P)ᵀ * (Pᵀ * A * P) * ⅟P = (P * ⅟P)ᵀ * A * (P * ⅟P) := by
      simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    rw [e, mul_invOf_self, Matrix.transpose_one, Matrix.one_mul, Matrix.mul_one]
  rwa [this] at h

theorem negIndex_congr (A P : Matrix ι ι K) [Invertible P] :
    negIndex (Pᵀ * A * P) = negIndex A := by
  unfold negIndex
  rw [← posIndex_congr (-A) P, Matrix.mul_neg, Matrix.neg_mul]

/-! ### `K2` handle slide -/

open QOU.BraidKnot.Kirby.LinkingMatrix

/-- The real (`K`-valued) linking matrix. -/
def toK (A : Matrix ι ι ℤ) : Matrix ι ι K := A.map (Int.cast : ℤ → K)

lemma toK_handleSlide (A : Matrix ι ι ℤ) (i j : ι) (s : ℤ) :
    toK (K := K) (handleSlide A i j s) =
      ((toK (K := K) (transvection i j s))ᵀ)ᵀ * toK A * (toK (K := K) (transvection i j s))ᵀ := by
  have hm : ∀ M N : Matrix ι ι ℤ, (M * N).map (Int.cast : ℤ → K) =
      M.map (Int.cast : ℤ → K) * N.map (Int.cast : ℤ → K) :=
    fun M N => Matrix.map_mul (f := Int.castRingHom K)
  unfold toK handleSlide
  rw [transpose_transpose, hm, hm, transpose_map]

theorem posIndex_handleSlide (A : Matrix ι ι ℤ) {i j : ι} (hij : i ≠ j) (s : ℤ) :
    posIndex (toK (K := K) (handleSlide A i j s)) = posIndex (toK (K := K) A) := by
  have hdet : ((toK (K := K) (transvection i j s))ᵀ).det = 1 := by
    rw [det_transpose]
    have h1 : ((transvection i j s).map (Int.castRingHom K)).det = 1 := by
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, det_transvection_of_ne _ _ hij, map_one]
    exact h1
  haveI : Invertible ((toK (K := K) (transvection i j s))ᵀ) :=
    Matrix.invertibleOfIsUnitDet _ (by rw [hdet]; exact isUnit_one)
  rw [toK_handleSlide, posIndex_congr]

theorem negIndex_handleSlide (A : Matrix ι ι ℤ) {i j : ι} (hij : i ≠ j) (s : ℤ) :
    negIndex (toK (K := K) (handleSlide A i j s)) = negIndex (toK (K := K) A) := by
  have hdet : ((toK (K := K) (transvection i j s))ᵀ).det = 1 := by
    rw [det_transpose]
    have h1 : ((transvection i j s).map (Int.castRingHom K)).det = 1 := by
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, det_transvection_of_ne _ _ hij, map_one]
    exact h1
  haveI : Invertible ((toK (K := K) (transvection i j s))ᵀ) :=
    Matrix.invertibleOfIsUnitDet _ (by rw [hdet]; exact isUnit_one)
  rw [toK_handleSlide, negIndex_congr]

/-! ### `K1` blow-up -/

section BlowUp

variable (B : Matrix ι ι K) (e : K)

/-- The blown-up matrix `B ⊕ (e)` over `K`. -/
def blowK : Matrix (ι ⊕ Unit) (ι ⊕ Unit) K := fromBlocks B 0 0 (of fun _ _ => e)

lemma quad_blowK (v : ι ⊕ Unit → K) :
    quad (blowK B e) v = quad B (v ∘ Sum.inl) + e * v (Sum.inr ()) ^ 2 := by
  simp [quad, blowK, dotProduct, Fintype.sum_sum_type, mulVec, sq]
  ring

/-- Restriction to the old components. -/
def resL : (ι ⊕ Unit → K) →ₗ[K] (ι → K) := LinearMap.funLeft K K Sum.inl

/-- Extension by zero on the new component. -/
def extL : (ι → K) →ₗ[K] (ι ⊕ Unit → K) where
  toFun u := Sum.elim u 0
  map_add' u w := by ext x; cases x <;> simp
  map_smul' c u := by ext x; cases x <;> simp

/-- The coordinate of the new component. -/
def newL : (ι ⊕ Unit → K) →ₗ[K] K := LinearMap.proj (Sum.inr ())

lemma eq_zero_of_parts {v : ι ⊕ Unit → K} (h1 : v ∘ Sum.inl = 0) (h2 : v (Sum.inr ()) = 0) :
    v = 0 := by
  ext x; rcases x with x | ⟨⟩
  · exact congrFun h1 x
  · exact h2

lemma extL_injective : Function.Injective (extL (K := K) (ι := ι)) := by
  intro u w h
  ext x; exact congrFun h (Sum.inl x)

lemma exists_posIndex (A : Matrix ι ι K) :
    ∃ W : Submodule K (ι → K), IsPos A W ∧ finrank K W = posIndex A :=
  Nat.sSup_mem (s := {n | ∃ W : Submodule K (ι → K), IsPos A W ∧ finrank K W = n})
    ⟨0, ⊥, fun _ hv hv0 => absurd ((Submodule.mem_bot K).1 hv) hv0, finrank_bot K _⟩ (bdd A)

/-- Upper bound: a positive subspace of `B ⊕ (e)` loses at most the new coordinate. -/
lemma finrank_le_of_isPos_blowK {W : Submodule K (ι ⊕ Unit → K)} (hW : IsPos (blowK B e) W) :
    finrank K W ≤ posIndex B + if 0 < e then 1 else 0 := by
  split_ifs with he
  · -- the part of `W` with zero new coordinate embeds positively
    let N := LinearMap.ker (newL (K := K) (ι := ι))
    let W' := W ⊓ N
    let g : W' →ₗ[K] (ι → K) := resL ∘ₗ W'.subtype
    have hg : Function.Injective g := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      have h2 : x.1 (Sum.inr ()) = 0 := (Submodule.mem_inf.1 x.2).2
      exact Subtype.ext (eq_zero_of_parts hx h2)
    have hpos : IsPos B (LinearMap.range g) := by
      rintro u ⟨x, rfl⟩ hu
      have hx0 : x.1 ≠ 0 := by intro h; apply hu; simp [g, resL, h]
      have h2 : x.1 (Sum.inr ()) = 0 := (Submodule.mem_inf.1 x.2).2
      have := hW _ (Submodule.mem_inf.1 x.2).1 hx0
      rw [quad_blowK, h2] at this
      change 0 < quad B (x.1 ∘ Sum.inl)
      simpa using this
    have hk : finrank K W' ≤ posIndex B := by
      rw [← LinearMap.finrank_range_of_inj hg]; exact le_posIndex hpos
    have hsurj : LinearMap.range (newL (K := K) (ι := ι)) = ⊤ := by
      rw [LinearMap.range_eq_top]
      intro t; exact ⟨Pi.single (Sum.inr ()) t, by simp [newL]⟩
    have hN := LinearMap.finrank_range_add_finrank_ker (newL (K := K) (ι := ι))
    rw [hsurj, finrank_top, Module.finrank_self] at hN
    change 1 + finrank K N = finrank K (ι ⊕ Unit → K) at hN
    have hsi := Submodule.finrank_sup_add_finrank_inf_eq W N
    have hle : finrank K ↥(W ⊔ N) ≤ finrank K (ι ⊕ Unit → K) := Submodule.finrank_le _
    change finrank K ↥(W ⊔ N) + finrank K W' = _ at hsi
    omega
  · -- the restriction is injective and positive
    have he' : e ≤ 0 := not_lt.1 he
    let g : W →ₗ[K] (ι → K) := resL ∘ₗ W.subtype
    have hq : ∀ x : W, quad (blowK B e) x.1 ≤ quad B (g x) := by
      intro x
      rw [quad_blowK]
      have : e * x.1 (Sum.inr ()) ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg he' (sq_nonneg _)
      change _ ≤ quad B (x.1 ∘ Sum.inl)
      linarith
    have hg : Function.Injective g := by
      rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro x hx
      by_contra hne
      have hx0 : x.1 ≠ 0 := fun h => hne (Subtype.ext h)
      have := (hW _ x.2 hx0).trans_le (hq x)
      rw [hx] at this
      simp [quad] at this
    have hpos : IsPos B (LinearMap.range g) := by
      rintro u ⟨x, rfl⟩ hu
      have hx0 : x.1 ≠ 0 := by intro h; apply hu; simp [g, resL, h]
      exact (hW _ x.2 hx0).trans_le (hq x)
    rw [← LinearMap.finrank_range_of_inj hg, add_zero]; exact le_posIndex hpos

/-- Lower bound: a positive subspace of `B` extends, and gains the new coordinate if `0 < e`. -/
lemma le_posIndex_blowK : posIndex B + (if 0 < e then 1 else 0) ≤ posIndex (blowK B e) := by
  obtain ⟨W, hW, hWr⟩ := exists_posIndex B
  let W1 := W.map (extL (K := K) (ι := ι))
  have hW1r : finrank K W1 = finrank K W :=
    (Submodule.equivMapOfInjective _ extL_injective W).finrank_eq.symm
  have hq1 : ∀ u, quad (blowK B e) (extL u) = quad B u := by
    intro u; rw [quad_blowK]
    have h1 : (extL (K := K) u) ∘ Sum.inl = u := rfl
    have h2 : (extL (K := K) u) (Sum.inr ()) = 0 := rfl
    rw [h1, h2]; ring
  split_ifs with he
  · let es : ι ⊕ Unit → K := Pi.single (Sum.inr ()) 1
    have hes : es ≠ 0 := by
      intro h; have := congrFun h (Sum.inr ()); simp [es] at this
    have hdisj : W1 ⊓ (K ∙ es) = ⊥ := by
      rw [eq_bot_iff]
      rintro v ⟨⟨u, -, rfl⟩, hv⟩
      obtain ⟨t, ht⟩ := Submodule.mem_span_singleton.1 hv
      have hz : t = 0 := by
        have := congrFun ht (Sum.inr ())
        simp [es, extL] at this
        exact this
      rw [Submodule.mem_bot, ← ht, hz, zero_smul]
    have hpos : IsPos (blowK B e) (W1 ⊔ (K ∙ es)) := by
      intro v hv hv0
      obtain ⟨y, ⟨u, hu, rfl⟩, z, hz, rfl⟩ := Submodule.mem_sup.1 hv
      obtain ⟨t, rfl⟩ := Submodule.mem_span_singleton.1 hz
      have hl : (extL u + t • es) ∘ Sum.inl = u := by
        ext x; simp [extL, es]
      have hr : (extL u + t • es) (Sum.inr ()) = t := by simp [extL, es]
      rw [quad_blowK, hl, hr]
      by_cases hu0 : u = 0
      · subst hu0
        have ht : t ≠ 0 := by rintro rfl; apply hv0; simp
        have : quad B 0 = 0 := by simp [quad]
        rw [this, zero_add]; exact mul_pos he (lt_of_le_of_ne (sq_nonneg t) (Ne.symm (pow_ne_zero 2 ht)))
      · have := hW u hu hu0
        nlinarith [sq_nonneg t]
    have hfin := Submodule.finrank_sup_add_finrank_inf_eq W1 ((K ∙ es))
    rw [hdisj, finrank_bot, add_zero, finrank_span_singleton hes, hW1r, hWr] at hfin
    rw [← hfin]; exact le_posIndex hpos
  · have hpos : IsPos (blowK B e) W1 := by
      rintro v ⟨u, hu, rfl⟩ hv0
      have hu0 : u ≠ 0 := by rintro rfl; exact hv0 (map_zero _)
      rw [hq1]; exact hW u hu hu0
    rw [add_zero, ← hWr, ← hW1r]; exact le_posIndex hpos

theorem posIndex_blowK : posIndex (blowK B e) = posIndex B + if 0 < e then 1 else 0 := by
  refine le_antisymm ?_ (le_posIndex_blowK B e)
  obtain ⟨W, hW, hWr⟩ := exists_posIndex (blowK B e)
  rw [← hWr]; exact finrank_le_of_isPos_blowK B e hW

theorem negIndex_blowK : negIndex (blowK B e) = negIndex B + if e < 0 then 1 else 0 := by
  unfold negIndex
  have : -blowK B e = blowK (-B) (-e) := by
    unfold blowK; rw [fromBlocks_neg]; simp; rfl
  simp only [this, posIndex_blowK, neg_pos]

end BlowUp

lemma toK_blowUp (A : Matrix ι ι ℤ) (ε : ℤ) :
    toK (K := K) (blowUp A ε) = blowK (toK A) (ε : K) := by
  unfold toK blowUp blowK
  ext (i | i) (j | j) <;> simp

/-- **`K1` blow-up on `b₊`**: `A ⊕ (ε)` adds `1` to `b₊` exactly when `0 < ε`. -/
theorem posIndex_blowUp (A : Matrix ι ι ℤ) (ε : ℤ) :
    posIndex (toK (K := K) (blowUp A ε)) = posIndex (toK (K := K) A) + if 0 < ε then 1 else 0 := by
  simp only [toK_blowUp, posIndex_blowK, Int.cast_pos]

/-- **`K1` blow-up on `b₋`**: `A ⊕ (ε)` adds `1` to `b₋` exactly when `ε < 0`. -/
theorem negIndex_blowUp (A : Matrix ι ι ℤ) (ε : ℤ) :
    negIndex (toK (K := K) (blowUp A ε)) = negIndex (toK (K := K) A) + if ε < 0 then 1 else 0 := by
  simp only [toK_blowUp, negIndex_blowK, Int.cast_lt_zero]

end QOU.BraidKnot.Kirby.Signature
