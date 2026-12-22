import BraidKnotOctonion.HeckeFrobeniusFormula
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# The Murnaghan–Nakayama rule for the characters of the Hecke algebra

Let `y` lie in the Hecke algebra on `m` strands and let `γ_r` be the product of the `r − 1`
generators on `r` further strands. For a diagram `λ` with `m + r` boxes and at most `N` rows,

`(q − q⁻¹) χ^λ(y γ_r) = ∑_{ν ⊢ m} χ^ν(y) ∏_i w_i`.

With `β_i = λ_{N−1−i} + i` and `α_i = ν_{N−1−i} + i` the product is `0` unless
`α_i ≤ β_i ≤ α_{i+1}` for all `i`, that is unless `λ/ν` is a broken border strip, and then `w_i` is

* `1` if `β_i = α_i`: no box in the row;
* `−q^{β_i − α_i − 2}` if `β_i = α_{i+1} > α_i`: the row is joined to the next longer row;
* `(1 − q^{−2}) q^{β_i − α_i}` otherwise: the top row of a component.

So a component with `c` boxes and height `h` has the weight `(q − q⁻¹) (−1)^h q^{c − 1 − 2h}`.

* `sum_stepG_alt`: on alternants, free steps in all rows equal strips. It is a triangular change of
  the arguments of an alternating map.
* `murnaghan_nakayama`: the rule. `murnaghan_nakayama_one`: a cycle on all strands, where it starts.

-- Ref: [halverson_ram_1998] T. Halverson, A. Ram, *Murnaghan–Nakayama rules for characters of
-- Iwahori–Hecke algebras of the complex reflection groups G(r,p,n)*, Canad. J. Math. 50 (1998).
-- Ref: [ram1991-frobenius-formula] A. Ram, *A Frobenius formula for the characters of the Hecke
-- algebras*, Invent. Math. 106 (1991).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeFrobenius

open Finset QOU.Mathlib QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk
open QOU.Mathlib.AlternantDiagram QOU.Mathlib.RSSYTSchur
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter Hecke

section Triangular

variable {R M S : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup S] [Module R S]

/-- Subtracting from each argument a multiple of the next one does not change an alternating map. -/
theorem map_sub_next {N : ℕ} (D : M [⋀^Fin N]→ₗ[R] S) (v : Fin N → M) (c : Fin N → R) :
    D (fun j => if h : (j : ℕ) + 1 < N then v j - c j • v ⟨j + 1, h⟩ else v j) = D v := by
  let w : ℕ → Fin N → M := fun k j =>
    if h : (j : ℕ) + 1 < N ∧ (j : ℕ) < k then v j - c j • v ⟨j + 1, h.1⟩ else v j
  have hw : ∀ k, D (w k) = D v := by
    intro k
    induction k with
    | zero => congr 1; funext j; simp [w]
    | succ k ih =>
      by_cases hk : k + 1 < N
      · have h1 : w (k + 1) = Function.update (w k) ⟨k, by omega⟩
            (w k ⟨k, by omega⟩ - c ⟨k, by omega⟩ • w k ⟨k + 1, hk⟩) := by
          funext j
          rcases eq_or_ne j ⟨k, by omega⟩ with rfl | hj
          · rw [Function.update_self]
            simp only [w]
            rw [dif_pos ⟨hk, Nat.lt_succ_self k⟩, dif_neg (by omega), dif_neg (by omega)]
          · rw [Function.update_of_ne hj]
            have : (j : ℕ) ≠ k := fun h => hj (Fin.ext h)
            simp only [w]
            by_cases hc : (j : ℕ) + 1 < N ∧ (j : ℕ) < k
            · rw [dif_pos hc, dif_pos ⟨hc.1, by omega⟩]
            · rw [dif_neg hc, dif_neg (by omega)]
        rw [h1, D.map_update_sub, D.map_update_smul, Function.update_eq_self,
          D.map_update_self _ (fun h => by simpa using congrArg Fin.val h), smul_zero, sub_zero, ih]
      · rw [← ih]
        congr 1; funext j
        simp only [w]
        have := j.2
        by_cases hc : (j : ℕ) + 1 < N
        · rw [dif_pos ⟨hc, by omega⟩, dif_pos ⟨hc, by omega⟩]
        · rw [dif_neg (fun h => hc h.1), dif_neg (fun h => hc h.1)]
  rw [← hw N]
  congr 1; funext j
  simp only [w]
  by_cases hc : (j : ℕ) + 1 < N
  · rw [dif_pos hc, dif_pos ⟨hc, j.2⟩]
  · rw [dif_neg hc, dif_neg (fun h => hc h.1)]

/-- An alternating map on linear combinations. -/
theorem map_sum_smul {N : ℕ} (D : M [⋀^Fin N]→ₗ[R] S) (A : Finset ℕ) (f : Fin N → ℕ → R)
    (e : ℕ → M) : D (fun j => ∑ p ∈ A, f j p • e p) =
      ∑ p ∈ Fintype.piFinset fun _ => A, (∏ j, f j (p j)) • D fun j => e (p j) := by
  have h := D.toMultilinearMap.map_sum_finset (fun j p => f j p • e p) (fun _ => A)
  refine h.trans (sum_congr rfl fun p _ => ?_)
  exact D.toMultilinearMap.map_smul_univ (fun j => f j (p j)) fun j => e (p j)

/-- The alternant as an alternating map of its columns. -/
theorem alt_eq_map {R : Type*} [CommRing R] {N : ℕ} (x : Fin N → R) (α : Fin N → ℕ) :
    alt x α = (Pi.basisFun R (Fin N)).det fun j i => x i ^ α j := by
  rw [Module.Basis.det_apply]
  rfl

end Triangular

section Weights

variable {R : Type*} [CommRing R] (a c : R)

/-- `1` at `β = α`, `(1 − c²) a^{β − α}` for `β > α`, `0` for `β < α`. -/
def stepG (α β : ℕ) : R :=
  if β < α then 0 else if β = α then 1 else (1 - c ^ 2) * a ^ (β - α)

/-- The weight of a row with `β − α` new boxes, the next longer row having the coordinate `α'`. -/
def rowW (α α' β : ℕ) : R :=
  if β < α ∨ α' < β then 0 else if β = α then 1
    else if β = α' then - c ^ 2 * a ^ (β - α) else (1 - c ^ 2) * a ^ (β - α)

/-- The weight of a row; the longest row has no next one. -/
def rowWt {N : ℕ} (α : Fin N → ℕ) (j : Fin N) (β : ℕ) : R :=
  if h : (j : ℕ) + 1 < N then rowW a c (α j) (α ⟨j + 1, h⟩) β else stepG a c (α j) β

/-- The product of the row weights. -/
def stripW {N : ℕ} (α β : Fin N → ℕ) : R := ∏ j, rowWt a c α j (β j)

theorem rowW_eq {α α' : ℕ} (h : α < α') (β : ℕ) :
    rowW a c α α' β = stepG a c α β - a ^ (α' - α) * stepG a c α' β := by
  unfold rowW stepG
  rcases lt_trichotomy β α' with h2 | rfl | h2
  · rw [if_pos (show β < α' from h2), mul_zero, sub_zero]
    split_ifs <;> first | rfl | omega
  · rw [if_neg (by omega), if_neg (by omega), if_pos rfl, if_neg (by omega), if_neg (by omega),
      if_neg (by omega), if_pos rfl]
    ring
  · rw [if_pos (Or.inr h2), if_neg (by omega), if_neg (by omega), if_neg (by omega),
      if_neg (by omega), show β - α = (α' - α) + (β - α') by omega, pow_add]
    ring

/-- **Alternants of free steps are alternants of strips.** Row by row, the free steps beyond the
next row cancel. -/
theorem sum_stepG_alt {N : ℕ} (x : Fin N → R) (α : Fin N → ℕ) (hα : StrictMono α) (B : ℕ) :
    ∑ p ∈ Fintype.piFinset fun _ => range (B + 1), (∏ j, stepG a c (α j) (p j)) * alt x p =
      ∑ p ∈ Fintype.piFinset fun _ => range (B + 1), stripW a c α p * alt x p := by
  let D := (Pi.basisFun R (Fin N)).det
  let e : ℕ → Fin N → R := fun p i => x i ^ p
  have h1 := map_sum_smul D (range (B + 1)) (fun j => stepG a c (α j)) e
  have h2 := map_sum_smul D (range (B + 1)) (rowWt a c α) e
  have h3 := map_sub_next D (fun j => ∑ p ∈ range (B + 1), stepG a c (α j) p • e p)
    (fun j => if h : (j : ℕ) + 1 < N then a ^ (α ⟨j + 1, h⟩ - α j) else 0)
  simp only [alt_eq_map, stripW]
  refine h1.symm.trans (h3.symm.trans (Eq.trans ?_ h2))
  congr 1; funext j
  by_cases h : (j : ℕ) + 1 < N
  · rw [dif_pos h, dif_pos h, smul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun p _ => ?_
    rw [rowWt, dif_pos h, rowW_eq a c (hα (show j < ⟨j + 1, h⟩ from Nat.lt_succ_self _)), sub_smul,
      mul_smul]
  · rw [dif_neg h]
    exact sum_congr rfl fun p _ => by rw [rowWt, dif_neg h]

end Weights

section Coeff

variable {R : Type*} [CommRing R] {N : ℕ}

/-- The monomial `x^γ`. -/
theorem prod_X_pow (γ : Fin N → ℕ) : ∏ i, (MvPolynomial.X i : MvPolynomial (Fin N) R) ^ γ i =
    MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm γ) 1 := by
  rw [MvPolynomial.monomial_eq, MvPolynomial.C_1, one_mul, Finsupp.prod_fintype _ _ (by simp)]
  rfl

theorem coeff_prod_X_pow (γ β : Fin N → ℕ) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      (∏ i, (MvPolynomial.X i : MvPolynomial (Fin N) R) ^ γ i) = if γ = β then 1 else 0 := by
  rw [prod_X_pow, MvPolynomial.coeff_monomial]
  simp only [EmbeddingLike.apply_eq_iff_eq]

theorem alt_X (α : Fin N → ℕ) : alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α =
    ∑ σ : Equiv.Perm (Fin N), MvPolynomial.C ((Equiv.Perm.sign σ : ℤ) : R) *
      ∏ i, MvPolynomial.X i ^ α (σ.symm i) := by
  rw [alt_eq_sum]
  refine sum_congr rfl fun σ _ => ?_
  rw [map_intCast, ← Equiv.prod_comp σ (fun i => MvPolynomial.X i ^ α (σ.symm i))]
  simp

/-- The coefficients of alternants at strictly increasing exponents. -/
theorem coeff_alt (α β : Fin N → ℕ) (hα : StrictMono α) (hβ : StrictMono β) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) = if α = β then 1 else 0 := by
  rw [alt_X, MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_C_mul, coeff_prod_X_pow]
  have key : ∀ σ : Equiv.Perm (Fin N), (fun i => α (σ.symm i)) = β → α = β ∧ σ = 1 := by
    intro σ h
    have h1 : α = β := by
      refine (StrictMono.range_inj hα hβ).1 ?_
      rw [← h]
      exact (σ.symm.surjective.range_comp α).symm
    refine ⟨h1, Equiv.ext fun i => ?_⟩
    have := congrFun h (σ i)
    rw [h1, Equiv.symm_apply_apply] at this
    exact (hβ.injective this).symm
  rw [sum_eq_single 1]
  · by_cases h : α = β
    · rw [if_pos h, if_pos (by simpa using h)]; simp
    · rw [if_neg h, if_neg (fun h' => h (key 1 h').1), mul_zero]
  · intro σ _ hσ
    rw [if_neg (fun h' => hσ (key σ h').2), mul_zero]
  · simp

variable {a b : R}

theorem mul_ramPoly (hab : a * b = 1) (k : ℕ) (x : Fin N → R) :
    (a - b) * ramPoly a b (k + 1) x =
      ∑ κ ∈ piAntidiag univ (k + 1), (∏ j, stepG a b 0 (κ j)) * ∏ j, x j ^ κ j := by
  rw [ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  have hs : ∑ j ∈ supp κ, (κ j - 1) + (supp κ).card = k + 1 := by
    rw [← (mem_piAntidiag.1 hκ).1, card_eq_sum_ones, ← sum_add_distrib,
      ← sum_subset (subset_univ (supp κ)) (fun j _ hj => by simpa [supp] using hj)]
    refine sum_congr rfl fun j hj => ?_
    have : κ j ≠ 0 := by simpa [supp] using hj
    omega
  have hpos : 0 < (supp κ).card := by
    by_contra h0
    have h1 : supp κ = ∅ := card_eq_zero.1 (by omega)
    rw [h1] at hs
    simp at hs
  have h1 : ∏ j, stepG a b 0 (κ j) = ∏ j ∈ supp κ, (a - b) * a ^ (κ j - 1) := by
    rw [← prod_subset (subset_univ (supp κ))
      (fun j _ hj => by have : κ j = 0 := by simpa [supp] using hj
                        simp [stepG, this])]
    refine prod_congr rfl fun j hj => ?_
    have h0 : κ j ≠ 0 := by simpa [supp] using hj
    obtain ⟨m, hm⟩ : ∃ m, κ j = m + 1 := ⟨κ j - 1, by omega⟩
    rw [stepG, if_neg (by omega), if_neg h0, hm, Nat.sub_zero, Nat.add_sub_cancel, pow_succ]
    linear_combination (-b) * a ^ m * hab
  rw [h1, prod_mul_distrib, prod_const, prod_pow_eq_pow_sum,
    show ∑ j ∈ supp κ, (κ j - 1) = k + 1 - (supp κ).card by omega]
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
  rw [hm, Nat.succ_sub_one, pow_succ]
  ring

/-- The coefficient of `x^β` in an alternant vanishes unless the degrees agree. -/
theorem coeff_alt_of_sum_ne (p β : Fin N → ℕ) (h : ∑ j, p j ≠ ∑ j, β j) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) p) = 0 := by
  rw [alt_X, MvPolynomial.coeff_sum]
  refine sum_eq_zero fun σ _ => ?_
  rw [MvPolynomial.coeff_C_mul, coeff_prod_X_pow, if_neg, mul_zero]
  intro e
  refine h ?_
  first
    | exact ((congrArg (fun f : Fin N → ℕ => ∑ j, f j) e).trans (Equiv.sum_comp _ p)).symm
    | exact (congrArg (fun f : Fin N → ℕ => ∑ j, f j) e).symm.trans (Equiv.sum_comp _ p) |>.symm

/-- The coefficient of `x^β`, `β` strictly increasing, in the alternant of an increasing vector. -/
theorem coeff_alt_of_monotone (p β : Fin N → ℕ) (hp : Monotone p) (hβ : StrictMono β) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      (alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) p) = if p = β then 1 else 0 := by
  by_cases h : Function.Injective p
  · exact coeff_alt p β (hp.strictMono_of_injective h) hβ
  · rw [if_neg (fun e : p = β => h (e.symm ▸ hβ.injective))]
    simp only [Function.Injective, not_forall] at h
    obtain ⟨i, j, h1, h2⟩ := h
    rw [alt_of_tie _ p h2 h1, MvPolynomial.coeff_zero]

/-- A strip with nonzero weight is increasing. -/
theorem monotone_of_stripW_ne_zero (α p : Fin N → ℕ) (hα : StrictMono α) (h : stripW a b α p ≠ 0) :
    Monotone p := by
  have hj : ∀ j, rowWt a b α j (p j) ≠ 0 := fun j h0 => h (prod_eq_zero (mem_univ j) h0)
  have hlow : ∀ j, α j ≤ p j := fun j => by
    by_contra hc
    refine hj j ?_
    unfold rowWt rowW stepG
    split_ifs <;> first | rfl | omega
  have hup : ∀ (j : Fin N) (h : (j : ℕ) + 1 < N), p j ≤ α ⟨j + 1, h⟩ := fun j h => by
    by_contra hc
    refine hj j ?_
    rw [rowWt, dif_pos h, rowW, if_pos (Or.inr (not_le.1 hc))]
  intro i j hij
  rcases hij.eq_or_lt with rfl | hlt
  · exact le_rfl
  · have h1 : (i : ℕ) + 1 < N := lt_of_le_of_lt (Nat.succ_le_of_lt hlt) j.2
    exact (hup i h1).trans ((hα.monotone (show (⟨i + 1, h1⟩ : Fin N) ≤ j from hlt)).trans (hlow j))

/-- **The coefficient of `x^β` in `(q − q⁻¹) q̃_{k+1} a_α` is a product over the rows.** -/
theorem coeff_ramPoly_mul_alt (hab : a * b = 1) (k : ℕ) (α β : Fin N → ℕ) (hα : StrictMono α)
    (hβ : StrictMono β) (hsum : ∑ j, β j = ∑ j, α j + (k + 1)) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      ((MvPolynomial.C a - MvPolynomial.C b) *
        ramPoly (MvPolynomial.C a) (MvPolynomial.C b) (k + 1) MvPolynomial.X *
          alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) = stripW a b α β := by
  set X : Fin N → MvPolynomial (Fin N) R := MvPolynomial.X
  have hG : ∀ m n, stepG (MvPolynomial.C a) (MvPolynomial.C b) m n =
      (MvPolynomial.C (stepG a b m n) : MvPolynomial (Fin N) R) := fun m n => by
    unfold stepG; split_ifs <;> simp
  have hW : ∀ p, stripW (MvPolynomial.C a) (MvPolynomial.C b) α p =
      (MvPolynomial.C (stripW a b α p) : MvPolynomial (Fin N) R) := fun p => by
    unfold stripW rowWt rowW
    rw [map_prod]
    refine prod_congr rfl fun j _ => ?_
    split_ifs <;> first | exact hG _ _ | simp
  set B := ∑ j, β j
  -- free steps, by total degree
  have h1 : (MvPolynomial.C a - MvPolynomial.C b) *
      ramPoly (MvPolynomial.C a) (MvPolynomial.C b) (k + 1) X * alt X α =
      ∑ κ ∈ piAntidiag univ (k + 1), MvPolynomial.C (∏ j, stepG a b 0 (κ j)) * alt X (α + κ) := by
    rw [mul_ramPoly (by rw [← map_mul, hab, map_one]), mul_comm,
      ← alt_mul_sum X (fun κ => ∏ j, stepG (MvPolynomial.C a) (MvPolynomial.C b) 0 (κ j))
        (fun κ σ => Equiv.prod_comp σ fun j => stepG (MvPolynomial.C a) (MvPolynomial.C b) 0 (κ j))]
    exact sum_congr rfl fun κ _ => by simp only [hG, map_prod]
  have h2 := congrArg (MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β))
    (sum_stepG_alt (MvPolynomial.C a) (MvPolynomial.C b) X α hα B)
  simp only [hG, hW, ← map_prod, MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul] at h2
  rw [h1, MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_C_mul]
  have h3 : ∑ p ∈ Fintype.piFinset fun _ : Fin N => range (B + 1),
      stripW a b α p * MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β) (alt X p) =
      stripW a b α β := by
    rw [sum_eq_single β]
    · rw [coeff_alt_of_monotone β β hβ.monotone hβ, if_pos rfl, mul_one]
    · intro p _ hp
      by_cases h0 : stripW a b α p = 0
      · rw [h0, zero_mul]
      · rw [coeff_alt_of_monotone p β (monotone_of_stripW_ne_zero α p hα h0) hβ, if_neg hp, mul_zero]
    · intro h
      refine absurd (Fintype.mem_piFinset.2 fun j => mem_range.2 (Nat.lt_succ_of_le ?_)) h
      exact single_le_sum (f := β) (fun _ _ => Nat.zero_le _) (mem_univ j)
  rw [← h3, ← h2]
  refine sum_bij_ne_zero (fun κ _ _ => α + κ) ?_ ?_ ?_ ?_
  · intro κ hκ _
    refine Fintype.mem_piFinset.2 fun j => mem_range.2 (Nat.lt_succ_of_le ?_)
    have h4 : ∑ j, (α + κ) j = B := by
      simp only [Pi.add_apply, sum_add_distrib, (mem_piAntidiag.1 hκ).1]; exact hsum.symm
    rw [← h4]
    exact single_le_sum (f := α + κ) (fun _ _ => Nat.zero_le _) (mem_univ j)
  · intro κ _ _ κ' _ _ h
    exact add_left_cancel h
  · intro p _ hp
    have hle : α ≤ p := fun j => by
      by_contra hc
      exact hp (by rw [prod_eq_zero (mem_univ j) (by rw [stepG, if_pos (not_le.1 hc)]), zero_mul])
    have hs : ∑ j, p j = B := by
      by_contra hc
      exact hp (by rw [coeff_alt_of_sum_ne p β hc, mul_zero])
    have hap : α + (p - α) = p := funext fun j => Nat.add_sub_cancel' (hle j)
    have hst : ∏ j, stepG a b 0 ((p - α) j) = ∏ j, stepG a b (α j) (p j) :=
      prod_congr rfl fun j _ => by
        have hj : α j ≤ p j := hle j
        show stepG a b 0 (p j - α j) = _
        unfold stepG
        split_ifs <;> first | rfl | omega
    refine ⟨p - α, mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩, ?_, hap⟩
    · have h5 : ∑ j, p j = ∑ j, α j + ∑ j, (p - α) j := by
        rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => (congrFun hap j).symm
      have h6 : univ.sum (p - α) = ∑ j, (p - α) j := rfl
      omega
    · rw [hst, hap]; exact hp
  · intro κ _ _
    congr 1
    refine prod_congr rfl fun j _ => ?_
    simp only [Pi.add_apply]
    unfold stepG
    split_ifs <;> first | omega | rfl | simp

end Coeff

section Rule

variable {K : Type*} [CommRing K] {q : K} (qi : K) (hqi : q * qi = 1) (hq : GenericUnits q)

/-- `y γ_{k+1}`: after `y`, one strand without a generator and then `k` consecutive generators. -/
noncomputable def cycleExt (n : ℕ) (y : Hecke K q qi n) : (k : ℕ) → Hecke K q qi (n + 1 + k)
  | 0 => heckeIncl K q qi n y
  | k + 1 => heckeIncl K q qi (n + 1 + k) (cycleExt n y k) *
      Hecke.σ K q qi (n + 1 + k + 1) (Fin.last (n + 1 + k))

theorem boxSum_cycleExt {R : Type*} [CommRing R] [Algebra K R] {N : ℕ} (x : Fin N → R) (n : ℕ)
    (y : Hecke K q qi n) (k j : ℕ) :
    boxSum qi hqi hq (n + 1 + k) (cycleExt qi n y k) (walkF x q qi j) =
      ramPoly (algebraMap K R q) (algebraMap K R qi) (k + j + 1) x *
        boxSum qi hqi hq n y (walkF x q qi 0) := by
  induction k generalizing j with
  | zero =>
    have h := boxSum_succ qi hqi hq n false y (heckeIncl K q qi n y)
      (Or.inl (by simp [nextGen])) (walkF x q qi j)
    rw [zero_add]
    refine h.trans ?_
    rw [boxSum_congr qi hqi hq n _ (fun ν r _ => boxStep_false qi hqi hq x j ν r), boxSum_smul]
  | succ k ih =>
    have h := boxSum_succ qi hqi hq (n + 1 + k) true (cycleExt qi n y k) (cycleExt qi n y (k + 1))
      (Or.inl (by simp [nextGen, cycleExt])) (walkF x q qi j)
    refine h.trans ?_
    rw [boxSum_congr qi hqi hq _ _ (fun ν r hr => boxStep_true qi hqi hq x j ν r hr), ih]
    congr 2; omega

/-- Alternants at the end give the characters. -/
theorem boxSum_walkF_zero {R : Type*} [CommRing R] [Algebra K R] {N : ℕ} (x : Fin N → R) (n : ℕ)
    (y : Hecke K q qi n) :
    boxSum qi hqi hq n y (walkF x q qi 0) =
      ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
        algebraMap K R (character qi hqi hq n L.2 y) * altOf x L.1 := by
  refine sum_congr rfl fun L _ => ?_
  rw [character_eq_sum, map_sum, sum_mul]
  refine sum_congr rfl fun T _ => ?_
  rw [walkF, pow_zero, one_mul, walkAt_zero]

theorem sum_expo (N : ℕ) (ν : YoungDiagram) (hν : ν.rowLen N = 0) :
    ∑ j, expo N ν j = ν.cells.card + ∑ j : Fin N, (j : ℕ) := by
  have hc : ν.colLen 0 ≤ N := by
    by_contra hc
    have := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 (not_le.1 hc))
    omega
  have h0 : ∀ i, ν.colLen 0 ≤ i → ν.rowLen i = 0 := fun i hi => by
    by_contra h
    have := YoungDiagram.mem_iff_lt_colLen.1
      (YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h) : (i, 0) ∈ ν)
    omega
  simp only [expo_apply, sum_add_distrib]
  congr 1
  rw [QOU.BraidKnot.card_eq_sum_rowLen, Fin.sum_univ_eq_sum_range (fun j => ν.rowLen (N - 1 - j)) N,
    sum_range_reflect (fun i => ν.rowLen i) N]
  exact (sum_subset (range_subset_range.2 hc) (fun i _ hi => h0 i (by simpa using hi))).symm

theorem expo_injective (N : ℕ) {ν ρ : YoungDiagram} (hν : ν.rowLen N = 0) (hρ : ρ.rowLen N = 0)
    (h : expo N ν = expo N ρ) : ν = ρ := by
  have h1 : ∀ i, ν.rowLen i = ρ.rowLen i := fun i => by
    rcases lt_or_ge i N with hi | hi
    · have := congrFun h ⟨N - 1 - i, by omega⟩
      rw [expo_apply, expo_apply] at this
      simp only [show N - 1 - (N - 1 - i) = i by omega] at this
      omega
    · have h2 := ν.rowLen_anti _ _ hi
      have h3 := ρ.rowLen_anti _ _ hi
      omega
  refine YoungDiagram.ext (Finset.ext fun c => ?_)
  obtain ⟨i, j⟩ := c
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    YoungDiagram.mem_iff_lt_rowLen, h1]

/-- The weight of `λ/ν` for diagrams with at most `N` rows. -/
def mnWeight (q qi : K) (N : ℕ) (ν ρ : YoungDiagram) : K :=
  if ν.rowLen N = 0 then stripW q qi (expo N ν) (expo N ρ) else 0

theorem coeff_altOf (N : ℕ) (ν ρ : YoungDiagram) (hρ : ρ.rowLen N = 0) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm (expo N ρ))
      (altOf (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) ν) = if ν = ρ then 1 else 0 := by
  unfold altOf
  split_ifs with h h' h'
  · rw [coeff_alt _ _ (expo_strictMono N ν) (expo_strictMono N ρ), if_pos (by rw [h'])]
  · rw [coeff_alt _ _ (expo_strictMono N ν) (expo_strictMono N ρ),
      if_neg (fun e => h' (expo_injective N h hρ e))]
  · exact absurd (h' ▸ hρ) h
  · simp

/-- **The Murnaghan–Nakayama rule** for the characters of the Hecke algebra: with `y` on `n + 1`
strands and a cycle on `k + 1` further strands,
`(q − q⁻¹) χ^λ(y γ_{k+1}) = ∑_{ν ⊢ n+1} χ^ν(y) · w(λ/ν)`. -/
theorem murnaghan_nakayama (n k : ℕ) (y : Hecke K q qi n) (N : ℕ) (ρ : YoungDiagram)
    (hρ : ρ.cells.card = n + 1 + k + 1) (hN : ρ.rowLen N = 0) :
    (q - qi) * character qi hqi hq (n + 1 + k) hρ (cycleExt qi n y k) =
      ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        character qi hqi hq n ν.2 y * mnWeight q qi N ν.1 ρ := by
  have h := boxSum_cycleExt qi hqi hq (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) n y k 0
  rw [boxSum_walkF_zero, boxSum_walkF_zero, add_zero, mul_sum] at h
  have h1 := congrArg (fun p => MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm (expo N ρ))
    (MvPolynomial.C (q - qi) * p)) h
  simp only [MvPolynomial.algebraMap_eq] at h1
  rw [MvPolynomial.coeff_C_mul, MvPolynomial.coeff_sum] at h1
  simp only [MvPolynomial.coeff_C_mul, coeff_altOf N _ ρ hN] at h1
  rw [sum_eq_single (⟨ρ, hρ⟩ : {ρ : YoungDiagram // ρ.cells.card = n + 1 + k + 1})
    (fun L _ hL => by rw [if_neg (fun e => hL (Subtype.ext e)), mul_zero]) (by simp),
    if_pos rfl, mul_one, MvPolynomial.coeff_sum, mul_sum] at h1
  rw [h1]
  refine sum_congr rfl fun ν _ => ?_
  have e : ∀ (s : K) (p t : MvPolynomial (Fin N) K), MvPolynomial.C (q - qi) *
      (p * (MvPolynomial.C s * t)) =
        MvPolynomial.C s * ((MvPolynomial.C q - MvPolynomial.C qi) * p * t) := fun s p t => by
    rw [map_sub]; ring
  rw [← MvPolynomial.coeff_C_mul, e, MvPolynomial.coeff_C_mul, mnWeight]
  congr 1
  unfold altOf
  split_ifs with hν
  · refine coeff_ramPoly_mul_alt hqi k _ _ (expo_strictMono N _) (expo_strictMono N ρ) ?_
    rw [sum_expo N ρ hN, sum_expo N ν.1 hν, hρ, ν.2]
    omega
  · simp

/-- One cycle on all `k + 1` strands: the start of the recursion. -/
noncomputable def cycleOne (q qi : K) : (k : ℕ) → Hecke K q qi k
  | 0 => 1
  | k + 1 => heckeIncl K q qi k (cycleOne q qi k) * Hecke.σ K q qi (k + 1) (Fin.last k)

theorem word_true (k : ℕ) :
    word q qi (fun _ => false) (fun _ => true) k = cycleOne q qi k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [word, ih]; simp [nextGen, cycleOne]

/-- **The character at a cycle on all strands**: `(q − q⁻¹) χ^λ(γ_{k+1}) = w(λ/∅)`. -/
theorem murnaghan_nakayama_one (k N : ℕ) (ρ : YoungDiagram) (hρ : ρ.cells.card = k + 1)
    (hN : ρ.rowLen N = 0) :
    (q - qi) * character qi hqi hq k hρ (cycleOne q qi k) =
      stripW q qi (stair N) (expo N ρ) := by
  have hrun : ∀ (n j : ℕ), runProd (MvPolynomial.C q) (MvPolynomial.C qi)
      (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) (fun _ => true) n j =
      ramPoly (MvPolynomial.C q) (MvPolynomial.C qi) (n + j + 1) MvPolynomial.X := by
    intro n
    induction n with
    | zero => intro j; rw [runProd, zero_add]
    | succ n ih => intro j; rw [runProd, if_pos rfl, ih]; congr 1; omega
  have h := boxSum_word qi hqi hq (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K)
    (fun _ => false) (fun _ => true) k 0
  rw [word_true, boxSum_walkF_zero, MvPolynomial.algebraMap_eq, hrun, add_zero] at h
  have h1 := congrArg (fun p => MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm (expo N ρ))
    (MvPolynomial.C (q - qi) * p)) h
  simp only at h1
  rw [MvPolynomial.coeff_C_mul, MvPolynomial.coeff_sum] at h1
  simp only [MvPolynomial.coeff_C_mul, coeff_altOf N _ ρ hN] at h1
  rw [sum_eq_single (⟨ρ, hρ⟩ : {ρ : YoungDiagram // ρ.cells.card = k + 1})
    (fun L _ hL => by rw [if_neg (fun e => hL (Subtype.ext e)), mul_zero]) (by simp),
    if_pos rfl, mul_one] at h1
  have hs : StrictMono (stair N) := fun i j h => h
  rw [h1, ← coeff_ramPoly_mul_alt hqi k _ _ hs (expo_strictMono N ρ)
    (by rw [sum_expo N ρ hN, hρ]; simp only [stair]; omega), ← MvPolynomial.coeff_C_mul]
  congr 1
  rw [map_sub]
  ring

end Rule

end QOU.SchurWeyl.HeckeFrobenius
