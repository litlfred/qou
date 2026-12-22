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

* `det_stepG`: the determinant `det (g(β_i − α_j))` is that product.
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

section Det

variable {R : Type*} [CommRing R] (a c : R)

/-- `1` at `0`, `(1 − c²) a^m` at `m ≥ 1`, `0` on negative numbers; `β − α` is the argument. -/
def stepG (α β : ℕ) : R :=
  if β < α then 0 else if β = α then 1 else (1 - c ^ 2) * a ^ (β - α)

/-- The weight of a row with `β − α` new boxes, the next longer row having the coordinate `α'`. -/
def rowW (α α' β : ℕ) : R :=
  if β < α ∨ α' < β then 0 else if β = α then 1
    else if β = α' then - c ^ 2 * a ^ (β - α) else (1 - c ^ 2) * a ^ (β - α)

/-- The product of the row weights; the longest row has no next one. -/
def stripW : {N : ℕ} → (Fin N → ℕ) → (Fin N → ℕ) → R
  | 0, _, _ => 1
  | 1, α, β => stepG a c (α 0) (β 0)
  | _ + 2, α, β => rowW a c (α 0) (α 1) (β 0) * stripW (fun i => α i.succ) (fun i => β i.succ)

theorem det_stepG {N : ℕ} (α β : Fin N → ℕ) (hα : StrictMono α) (hβ : StrictMono β) :
    (Matrix.of fun i j => stepG a c (α j) (β i)).det = stripW a c α β := by
  match N, α, β, hα, hβ with
  | 0, α, β, _, _ => simp [stripW]
  | 1, α, β, _, _ => simp [stripW]
  | N + 2, α, β, hα, hβ =>
    have ih := det_stepG (fun i => α i.succ) (fun i => β i.succ)
      (fun i j h => hα (Fin.succ_lt_succ_iff.2 h)) (fun i j h => hβ (Fin.succ_lt_succ_iff.2 h))
    have h01 : α 0 < α 1 := hα (by simp)
    have h1 : ∀ j : Fin N, α 1 < α j.succ.succ := fun j => hα (by simp [Fin.lt_def])
    rw [stripW, ← ih]
    rcases lt_or_ge (β 0) (α 1) with h | h
    · rw [Matrix.det_succ_row_zero, sum_eq_single 0]
      · have : rowW a c (α 0) (α 1) (β 0) = stepG a c (α 0) (β 0) := by
          unfold rowW stepG
          split_ifs <;> first | rfl | omega
        rw [this, Fin.val_zero, pow_zero, one_mul]
        rfl
      · intro j _ hj
        have : β 0 < α j := h.trans_le (hα.monotone (Fin.one_le_of_ne_zero hj))
        rw [Matrix.of_apply, stepG, if_pos this, mul_zero, zero_mul]
      · simp
    · rw [← Matrix.det_updateCol_add_smul_self _ (show (0 : Fin (N + 2)) ≠ 1 by simp)
        (- a ^ (α 1 - α 0)), Matrix.det_succ_column_zero, sum_eq_single 0]
      · rw [Fin.val_zero, pow_zero, one_mul, Matrix.updateCol_self]
        congr 1
        · simp only [Matrix.of_apply, smul_eq_mul]
          unfold rowW stepG
          have e : a ^ (β 0 - α 0) = a ^ (α 1 - α 0) * a ^ (β 0 - α 1) := by
            rw [← pow_add]; congr 1; omega
          rcases h.eq_or_lt with h2 | h2
          · rw [← h2]
            rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl,
              if_neg (by omega), if_neg (by omega), if_pos rfl]
            ring
          · rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega),
              if_pos (by omega), e]
            ring
      · intro i _ hi
        have hb : α 1 < β i := h.trans_lt (hβ (Fin.pos_iff_ne_zero.2 hi))
        have e : a ^ (β i - α 0) = a ^ (α 1 - α 0) * a ^ (β i - α 1) := by
          rw [← pow_add]; congr 1; omega
        rw [Matrix.updateCol_self]
        simp only [Matrix.of_apply, smul_eq_mul]
        unfold stepG
        rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega), e]
        ring
      · simp

end Det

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

/-- **The coefficient of `x^β` in `(q − q⁻¹) q̃_{k+1} a_α` is a product over the rows.** -/
theorem coeff_ramPoly_mul_alt (hab : a * b = 1) (k : ℕ) (α β : Fin N → ℕ) (hα : StrictMono α)
    (hβ : StrictMono β) (hsum : ∑ j, β j = ∑ j, α j + (k + 1)) :
    MvPolynomial.coeff (Finsupp.equivFunOnFinite.symm β)
      ((MvPolynomial.C a - MvPolynomial.C b) *
        ramPoly (MvPolynomial.C a) (MvPolynomial.C b) (k + 1) MvPolynomial.X *
          alt (MvPolynomial.X : Fin N → MvPolynomial (Fin N) R) α) = stripW a b α β := by
  have hG : ∀ m n, stepG (MvPolynomial.C a) (MvPolynomial.C b) m n =
      (MvPolynomial.C (stepG a b m n) : MvPolynomial (Fin N) R) := fun m n => by
    unfold stepG; split_ifs <;> simp
  rw [mul_ramPoly (by rw [← map_mul, hab, map_one]), alt_X, mul_sum, MvPolynomial.coeff_sum,
    ← det_stepG a b α β hα hβ, Matrix.det_apply']
  refine sum_congr rfl fun σ _ => ?_
  have h1 : ∀ κ : Fin N → ℕ, ((∏ j, stepG (MvPolynomial.C a) (MvPolynomial.C b) 0 (κ j)) *
      ∏ j, (MvPolynomial.X j : MvPolynomial (Fin N) R) ^ κ j) *
        (MvPolynomial.C ((Equiv.Perm.sign σ : ℤ) : R) * ∏ i, MvPolynomial.X i ^ α (σ.symm i)) =
      MvPolynomial.C (((Equiv.Perm.sign σ : ℤ) : R) * ∏ j, stepG a b 0 (κ j)) *
        ∏ i, MvPolynomial.X i ^ (κ i + α (σ.symm i)) := fun κ => by
    simp only [hG, map_mul, map_prod, pow_add, prod_mul_distrib]
    ring
  rw [sum_mul, MvPolynomial.coeff_sum]
  simp only [h1, MvPolynomial.coeff_C_mul, coeff_prod_X_pow]
  have h2 : ∏ i, Matrix.of (fun i j => stepG a b (α j) (β i)) (σ i) i =
      ∏ i, stepG a b (α (σ.symm i)) (β i) := by
    rw [← Equiv.prod_comp σ (fun i => stepG a b (α (σ.symm i)) (β i))]
    simp
  rw [h2]
  by_cases hle : ∀ i, α (σ.symm i) ≤ β i
  · rw [sum_eq_single fun i => β i - α (σ.symm i)]
    · rw [if_pos (funext fun i => by have := hle i; simp only; omega), mul_one]
      congr 1
      refine prod_congr rfl fun i _ => ?_
      have := hle i
      show stepG a b 0 (β i - α (σ.symm i)) = stepG a b (α (σ.symm i)) (β i)
      unfold stepG
      split_ifs <;> first | rfl | omega
    · intro κ _ hκ
      rw [if_neg (fun h => hκ (funext fun i => by have := congrFun h i; simp only at this ⊢; omega)),
        mul_zero]
    · intro h
      refine absurd (mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩) h
      have h3 : ∑ i, (β i - α (σ.symm i)) + ∑ i, α (σ.symm i) = ∑ i, β i := by
        rw [← sum_add_distrib]
        exact sum_congr rfl fun i _ => Nat.sub_add_cancel (hle i)
      rw [Equiv.sum_comp σ.symm α] at h3
      omega
  · push_neg at hle
    obtain ⟨i, hi⟩ := hle
    rw [prod_eq_zero (mem_univ i) (by rw [stepG, if_pos hi]), mul_zero]
    refine sum_eq_zero fun κ _ => ?_
    rw [if_neg (fun h => by have := congrFun h i; simp only at this; omega), mul_zero]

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
        algebraMap K R (seminormalRepOf q qi hqi hq n L.2 y).trace * altOf x L.1 := by
  refine sum_congr rfl fun L _ => ?_
  rw [Matrix.trace, map_sum, sum_mul]
  refine sum_congr rfl fun T _ => ?_
  rw [walkF, pow_zero, one_mul, walkAt_zero, Matrix.diag_apply]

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
    (q - qi) * (seminormalRepOf q qi hqi hq (n + 1 + k) hρ (cycleExt qi n y k)).trace =
      ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
        (seminormalRepOf q qi hqi hq n ν.2 y).trace * mnWeight q qi N ν.1 ρ := by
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
    (q - qi) * (seminormalRepOf q qi hqi hq k hρ (cycleOne q qi k)).trace =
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
