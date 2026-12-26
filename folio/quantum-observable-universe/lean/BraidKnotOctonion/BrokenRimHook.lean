import BraidKnotOctonion.HeckeMurnaghanNakayama
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.Polynomial.Coeff

/-!
# Multiplication of a Schur polynomial by Ram's polynomial

Let `γ₀ ≤ … ≤ γ_{N−1}` be integers, the rows of a diagram from the bottom to the top, and let `δ` be a
second such sequence. `δ/γ` is a *broken rim hook* if `γ_j ≤ δ_j ≤ γ_{j+1} + 1` for all `j`: it
contains no `2 × 2` block. A row `j` with a box is joined to the row `j + 1` if `δ_j = γ_{j+1} + 1`, so the
number `n` of connected components is the number of the rows with a box minus the number `J` of the joined
rows. With `k` boxes, `ℓ` rows with a box and parameters `a, b` the weight is

`wt(δ/γ) = (a − b)^{n − 1} (−b)^J a^{k − ℓ}`.

For components with `r_i` rows and `c_i` columns this is `(a − b)^{n − 1} ∏ (−b)^{r_i − 1} a^{c_i − 1}`,
since `J = ∑ (r_i − 1)` and `k − ℓ = ∑ (c_i − 1)`.

`ramPoly_mul_schur`: over every commutative ring, for all `a, b` and `k ≥ 1`,

`P_k(x; a, b) s_γ(x) = ∑_δ wt(δ/γ) s_δ(x)`, `P_k(x; a, b) = ∑_{|κ| = k} a^{k − ℓ(κ)} (a − b)^{ℓ(κ) − 1} x^κ`,

where `δ/γ` runs over the broken rim hooks with `k` boxes. For `b = 1` this is the theorem of Ram in the
form of Halverson; for `b = a⁻¹` it is the form of `murnaghan_nakayama`. The proof is in the ring of
polynomials in `a, b, x` over the integers, where `a − b` and the Vandermonde product can be cancelled.

-- Ref: [halverson1995] T. Halverson, *A q-rational Murnaghan–Nakayama rule*, J. Combin. Theory Ser. A
-- 71 (1995), 1–18, Theorem 3.3.
-- Ref: [ram1991-frobenius-formula] A. Ram, *A Frobenius formula for the characters of the Hecke
-- algebras*, Invent. Math. 106 (1991).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.BrokenRimHook

open Finset QOU.Mathlib.Bialternant QOU.Mathlib.AlternantWalk QOU.SchurWeyl.HeckeFrobenius

variable {R : Type*} [CommRing R] {N : ℕ}

/-! ## Broken rim hooks -/

/-- `δ/γ` contains no `2 × 2` block. -/
def IsBroken (γ δ : Fin N → ℤ) : Prop :=
  (∀ j, γ j ≤ δ j) ∧ ∀ (j : Fin N) (h : (j : ℕ) + 1 < N), δ j ≤ γ ⟨j + 1, h⟩ + 1

/-- The rows with a box. -/
def rows (γ δ : Fin N → ℤ) : Finset (Fin N) := univ.filter fun j => γ j < δ j

/-- The rows that are joined to the next longer row. -/
def joined (γ δ : Fin N → ℤ) : Finset (Fin N) :=
  univ.filter fun j => ∃ h : (j : ℕ) + 1 < N, δ j = γ ⟨j + 1, h⟩ + 1

/-- The weight of a broken rim hook. -/
def weight (a b : R) (γ δ : Fin N → ℤ) : R :=
  (a - b) ^ ((rows γ δ).card - (joined γ δ).card - 1) * (-b) ^ (joined γ δ).card *
    a ^ ((∑ j, (δ j - γ j)).toNat - (rows γ δ).card)

/-- The increasing sequences `δ` such that `δ/γ` is a broken rim hook with `k` boxes. -/
def hooks (γ : Fin N → ℤ) (k : ℕ) : Finset (Fin N → ℤ) :=
  (Fintype.piFinset fun j => Icc (γ j) (γ j + k)).filter fun δ =>
    (∀ i j, i ≤ j → δ i ≤ δ j) ∧ ((∀ j, γ j ≤ δ j) ∧
      ∀ (j : Fin N) (h : (j : ℕ) + 1 < N), δ j ≤ γ ⟨j + 1, h⟩ + 1) ∧ ∑ j, (δ j - γ j) = k

theorem mem_hooks {γ δ : Fin N → ℤ} {k : ℕ} :
    δ ∈ hooks γ k ↔ Monotone δ ∧ IsBroken γ δ ∧ ∑ j, (δ j - γ j) = k := by
  rw [hooks, mem_filter, and_iff_right_of_imp]
  · exact ⟨fun h => ⟨fun i j => h.1 i j, h.2⟩, fun h => ⟨fun i j => @h.1 i j, h.2⟩⟩
  · rintro ⟨-, ⟨h1, -⟩, h2⟩
    refine Fintype.mem_piFinset.mpr fun j => mem_Icc.mpr ⟨h1 j, ?_⟩
    have := single_le_sum (f := fun j => δ j - γ j) (fun i _ => sub_nonneg.mpr (h1 i)) (mem_univ j)
    (try simp only at this)
    omega

/-! ## The weights of the rows -/

section Rows

variable (a b : R)

/-- The weight of a free step in a row. -/
def freeW (α β : ℕ) : R := if β < α then 0 else if β = α then 1 else (a - b) * a ^ (β - α - 1)

/-- The weight of a row below a row with the coordinate `α'`. -/
def stripRow (α α' β : ℕ) : R :=
  if β < α ∨ α' < β then 0 else if β = α then 1
    else if β = α' then -b * a ^ (β - α - 1) else (a - b) * a ^ (β - α - 1)

/-- The weight of a row; the longest row has no next one. -/
def rowWeight (α : Fin N → ℕ) (j : Fin N) (β : ℕ) : R :=
  if h : (j : ℕ) + 1 < N then stripRow a b (α j) (α ⟨j + 1, h⟩) β else freeW a b (α j) β

theorem stripRow_eq {α α' : ℕ} (h : α < α') (β : ℕ) :
    stripRow a b α α' β = freeW a b α β - a ^ (α' - α) * freeW a b α' β := by
  unfold stripRow freeW
  rcases lt_trichotomy β α' with h2 | rfl | h2
  · rw [if_pos (show β < α' from h2), mul_zero, sub_zero]
    split_ifs <;> first | rfl | omega
  · rw [if_neg (by omega), if_neg (by omega), if_pos rfl, if_neg (by omega), if_neg (by omega),
      if_neg (by omega), if_pos rfl]
    obtain ⟨m, hm⟩ : ∃ m, β - α = m + 1 := ⟨β - α - 1, by omega⟩
    rw [hm, Nat.add_sub_cancel, pow_succ]; ring
  · rw [if_pos (Or.inr h2), if_neg (by omega), if_neg (by omega), if_neg (by omega),
      if_neg (by omega), show β - α - 1 = (α' - α) + (β - α' - 1) by omega, pow_add]
    ring

/-- Alternants of free steps are alternants of strips. -/
theorem sum_freeW_alt (x : Fin N → R) (α : Fin N → ℕ) (hα : StrictMono α) (B : ℕ) :
    ∑ p ∈ Fintype.piFinset fun _ => range (B + 1), (∏ j, freeW a b (α j) (p j)) * alt x p =
      ∑ p ∈ Fintype.piFinset fun _ => range (B + 1), (∏ j, rowWeight a b α j (p j)) * alt x p := by
  let D := (Pi.basisFun R (Fin N)).det
  let e : ℕ → Fin N → R := fun p i => x i ^ p
  have h1 := map_sum_smul D (range (B + 1)) (fun j => freeW a b (α j)) e
  have h2 := map_sum_smul D (range (B + 1)) (rowWeight a b α) e
  have h3 := map_sub_next D (fun j => ∑ p ∈ range (B + 1), freeW a b (α j) p • e p)
    (fun j => if h : (j : ℕ) + 1 < N then a ^ (α ⟨j + 1, h⟩ - α j) else 0)
  simp only [alt_eq_map]
  refine h1.symm.trans (h3.symm.trans (Eq.trans ?_ h2))
  congr 1; funext j
  by_cases h : (j : ℕ) + 1 < N
  · rw [dif_pos h, dif_pos h, smul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun p _ => ?_
    rw [rowWeight, dif_pos h, stripRow_eq a b (hα (show j < ⟨j + 1, h⟩ from Nat.lt_succ_self _)), sub_smul,
      mul_smul]
  · rw [dif_neg h]
    exact sum_congr rfl fun p _ => by rw [rowWeight, dif_neg h]

open Polynomial in
/-- The same, in one degree. -/
theorem sum_freeW_alt_degree (x : Fin N → R) (α : Fin N → ℕ) (hα : StrictMono α) (B m : ℕ) :
    ∑ p ∈ (Fintype.piFinset fun _ => range (B + 1)).filter fun p : Fin N → ℕ => ∑ j, p j = m,
        (∏ j, freeW a b (α j) (p j)) * alt x p =
      ∑ p ∈ (Fintype.piFinset fun _ => range (B + 1)).filter fun p : Fin N → ℕ => ∑ j, p j = m,
        (∏ j, rowWeight a b α j (p j)) * alt x p := by
  have ha : ∀ p : Fin N → ℕ, alt (fun i => (C (x i) * X : R[X])) p = C (alt x p) * X ^ ∑ j, p j := fun p => by
    rw [alt_eq_sum, alt_eq_sum, map_sum, sum_mul]
    refine sum_congr rfl fun σ _ => ?_
    simp only [mul_pow, prod_mul_distrib, prod_pow_eq_pow_sum, map_mul, map_prod, map_pow, map_intCast]
    ring
  have hf : ∀ i j, freeW (C a) (C b) i j = (C (freeW a b i j) : R[X]) := fun i j => by
    unfold freeW; split_ifs <;> simp
  have hr : ∀ j β, rowWeight (C a) (C b) α j β = (C (rowWeight a b α j β) : R[X]) := fun j β => by
    unfold rowWeight stripRow; split_ifs <;> first | exact hf _ _ | simp
  have h := congrArg (fun f : R[X] => f.coeff m) (sum_freeW_alt (C a) (C b) (fun i => C (x i) * X) α hα B)
  simp only [hf, hr, ha, ← map_prod, ← mul_assoc, ← C_mul, finset_sum_coeff, coeff_C_mul_X_pow] at h
  simpa only [sum_filter, eq_comm] using h

theorem sub_mul_ramPoly (k : ℕ) (x : Fin N → R) :
    (a - b) * ramPoly a b (k + 1) x =
      ∑ κ ∈ piAntidiag univ (k + 1), (∏ j, freeW a b 0 (κ j)) * ∏ j, x j ^ κ j := by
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
  have h1 : ∏ j, freeW a b 0 (κ j) = ∏ j ∈ supp κ, (a - b) * a ^ (κ j - 1) := by
    rw [← prod_subset (subset_univ (supp κ))
      (fun j _ hj => by have : κ j = 0 := by simpa [supp] using hj
                        simp [freeW, this])]
    refine prod_congr rfl fun j hj => ?_
    have h0 : κ j ≠ 0 := by simpa [supp] using hj
    rw [freeW, if_neg (by omega), if_neg h0, Nat.sub_zero]
  rw [h1, prod_mul_distrib, prod_const, prod_pow_eq_pow_sum,
    show ∑ j ∈ supp κ, (κ j - 1) = k + 1 - (supp κ).card by omega]
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hpos.ne'
  rw [hm, Nat.succ_sub_one, pow_succ]
  ring

end Rows

/-! ## The weight of a broken rim hook is the product of the weights of the rows -/

/-- The coordinates of the rows, for a lower bound `e` of the row lengths. -/
def coord (e : ℤ) (γ : Fin N → ℤ) (j : Fin N) : ℕ := (γ j - e).toNat + j

variable {e : ℤ} {γ δ : Fin N → ℤ}

theorem coord_eq (he : ∀ j, e ≤ γ j) (j : Fin N) : (coord e γ j : ℤ) = γ j - e + j := by
  have := he j
  rw [coord]; push_cast; omega

theorem coord_strictMono (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) : StrictMono (coord e γ) := fun i j hij => by
  have h1 := coord_eq he i
  have h2 := coord_eq he j
  have h3 := hγ hij.le
  have h4 : (i : ℕ) < j := hij
  omega

theorem joined_subset (hγ : Monotone γ) (δ : Fin N → ℤ) : joined γ δ ⊆ rows γ δ := fun j hj => by
  obtain ⟨-, h, h1⟩ := mem_filter.mp hj
  refine mem_filter.mpr ⟨mem_univ _, ?_⟩
  have := hγ (show j ≤ ⟨j + 1, h⟩ from Nat.le_succ _)
  omega

/-- The longest row with a box is not joined. -/
theorem card_joined_lt (hγ : Monotone γ) (hδ : Monotone δ) (h : (rows γ δ).Nonempty) :
    (joined γ δ).card < (rows γ δ).card := by
  refine card_lt_card ⟨joined_subset hγ δ, fun hsub => ?_⟩
  have h1 := (rows γ δ).max'_mem h
  set m := (rows γ δ).max' h
  obtain ⟨-, h2, h3⟩ := mem_filter.mp (hsub h1)
  have h4 : (⟨m + 1, h2⟩ : Fin N) ∈ rows γ δ := by
    refine mem_filter.mpr ⟨mem_univ _, ?_⟩
    have := hδ (show m ≤ ⟨m + 1, h2⟩ from Nat.le_succ _)
    omega
  have h5 : (⟨m + 1, h2⟩ : Fin N) ≤ m := (rows γ δ).le_max' _ h4
  have h6 : (m : ℕ) + 1 ≤ m := h5
  omega

theorem prod_rowWeight (a b : R) (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) (hδ : Monotone δ)
    (hb : IsBroken γ δ) {k : ℕ} (hk : ∑ j, (δ j - γ j) = (k + 1 : ℕ)) :
    ∏ j, rowWeight a b (coord e γ) j (coord e δ j) = (a - b) * weight a b γ δ := by
  have heδ : ∀ j, e ≤ δ j := fun j => (he j).trans (hb.1 j)
  have hne : (rows γ δ).Nonempty := by
    by_contra h
    have h1 : ∑ j, (δ j - γ j) = 0 := sum_eq_zero fun j _ => by
      have h2 : j ∉ rows γ δ := fun h3 => h ⟨j, h3⟩
      have h3 : ¬ γ j < δ j := fun h4 => h2 (mem_filter.mpr ⟨mem_univ _, h4⟩)
      have := hb.1 j
      omega
    omega
  have hJ := card_joined_lt hγ hδ hne
  have hrow : ∀ j ∈ rows γ δ, rowWeight a b (coord e γ) j (coord e δ j)
      = (if j ∈ joined γ δ then -b else a - b) * a ^ ((δ j - γ j).toNat - 1) := fun j hj => by
    have h1 : γ j < δ j := (mem_filter.mp hj).2
    have c1 := coord_eq he j
    have c2 := coord_eq heδ j
    have c3 : coord e δ j - coord e γ j - 1 = (δ j - γ j).toNat - 1 := by omega
    unfold rowWeight stripRow freeW
    by_cases h : (j : ℕ) + 1 < N
    · have c4 := coord_eq he ⟨j + 1, h⟩
      have h2 := hb.2 j h
      simp only at c4
      push_cast at c4
      rw [dif_pos h, if_neg (by omega), if_neg (by omega), c3]
      by_cases h3 : δ j = γ ⟨j + 1, h⟩ + 1
      · have h4 : j ∈ joined γ δ := mem_filter.mpr ⟨mem_univ _, h, h3⟩
        rw [if_pos (by omega), if_pos h4]
      · rw [if_neg (by omega), if_neg fun h4 => h3 (mem_filter.mp h4).2.2]
    · rw [dif_neg h, if_neg (by omega), if_neg (by omega), c3,
        if_neg fun h4 => h (mem_filter.mp h4).2.1]
  have hrow' : ∀ j ∉ rows γ δ, rowWeight a b (coord e γ) j (coord e δ j) = 1 := fun j hj => by
    have h1 : γ j = δ j := by
      have h2 : ¬ γ j < δ j := fun h4 => hj (mem_filter.mpr ⟨mem_univ _, h4⟩)
      have := hb.1 j
      omega
    have c0 : coord e δ j = coord e γ j := by rw [coord, coord, h1]
    unfold rowWeight stripRow freeW
    rw [c0]
    by_cases h : (j : ℕ) + 1 < N
    · have := coord_strictMono he hγ (show j < ⟨j + 1, h⟩ from Nat.lt_succ_self _)
      rw [dif_pos h, if_neg (by omega), if_pos rfl]
    · rw [dif_neg h, if_neg (by omega), if_pos rfl]
  have hsum : ∑ j ∈ rows γ δ, ((δ j - γ j).toNat - 1) = (∑ j, (δ j - γ j)).toNat - (rows γ δ).card := by
    have h1 : ∑ j, (δ j - γ j) = ∑ j ∈ rows γ δ, (δ j - γ j) :=
      (sum_subset (subset_univ _) fun j _ hj => by
        have h2 : ¬ γ j < δ j := fun h4 => hj (mem_filter.mpr ⟨mem_univ _, h4⟩)
        have := hb.1 j
        omega).symm
    have h2 : ∑ j ∈ rows γ δ, (δ j - γ j)
        = ((∑ j ∈ rows γ δ, ((δ j - γ j).toNat - 1) + (rows γ δ).card : ℕ) : ℤ) := by
      rw [card_eq_sum_ones, ← sum_add_distrib, Nat.cast_sum]
      refine sum_congr rfl fun j hj => ?_
      have := (mem_filter.mp hj).2
      omega
    omega
  have hprod : ∏ j, rowWeight a b (coord e γ) j (coord e δ j)
      = ∏ j ∈ rows γ δ, (if j ∈ joined γ δ then -b else a - b) * a ^ ((δ j - γ j).toNat - 1) := by
    rw [← prod_subset (subset_univ (rows γ δ)) fun j _ hj => hrow' j hj]
    exact prod_congr rfl hrow
  rw [hprod, prod_mul_distrib, prod_pow_eq_pow_sum, hsum, prod_ite, prod_const, prod_const,
    filter_mem_eq_inter, inter_eq_right.mpr (joined_subset hγ δ), filter_notMem_eq_sdiff,
    card_sdiff_of_subset (joined_subset hγ δ), weight]
  obtain ⟨m, hm⟩ : ∃ m, (rows γ δ).card - (joined γ δ).card = m + 1 := ⟨_, (Nat.sub_add_cancel (by omega)).symm⟩
  rw [hm, Nat.add_sub_cancel, pow_succ]; ring

/-- A sequence of coordinates with nonzero weight comes from a broken rim hook. -/
theorem bounds_of_prod_ne_zero (a b : R) {α p : Fin N → ℕ} (h : ∏ j, rowWeight a b α j (p j) ≠ 0) :
    (∀ j, α j ≤ p j) ∧ ∀ (j : Fin N) (h : (j : ℕ) + 1 < N), p j ≤ α ⟨j + 1, h⟩ := by
  have hj : ∀ j, rowWeight a b α j (p j) ≠ 0 := fun j h0 => h (prod_eq_zero (mem_univ j) h0)
  refine ⟨fun j => ?_, fun j h => ?_⟩
  · by_contra hc
    refine hj j ?_
    unfold rowWeight stripRow freeW
    split_ifs <;> first | rfl | omega
  · by_contra hc
    refine hj j ?_
    rw [rowWeight, dif_pos h, stripRow, if_pos (Or.inr (not_le.1 hc))]

/-- The rule for alternants, multiplied by `a − b`. -/
theorem sub_mul_ramPoly_mul_alt (a b : R) (x : Fin N → R) (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) (k : ℕ) :
    (a - b) * ramPoly a b (k + 1) x * alt x (coord e γ)
      = (a - b) * ∑ δ ∈ hooks γ (k + 1), weight a b γ δ * alt x (coord e δ) := by
  set α := coord e γ
  have hα : StrictMono α := coord_strictMono he hγ
  set B := ∑ j, α j + (k + 1)
  have h1 : (a - b) * ramPoly a b (k + 1) x * alt x α
      = ∑ κ ∈ piAntidiag univ (k + 1), (∏ j, freeW a b 0 (κ j)) * alt x (α + κ) := by
    rw [sub_mul_ramPoly, mul_comm, ← alt_mul_sum x (fun κ => ∏ j, freeW a b 0 (κ j))
      (fun κ σ => Equiv.prod_comp σ fun j => freeW a b 0 (κ j))]
  have hbox : ∀ p : Fin N → ℕ, ∑ j, p j = B → p ∈ Fintype.piFinset fun _ : Fin N => range (B + 1) :=
    fun p hp => Fintype.mem_piFinset.2 fun j => mem_range.2 (Nat.lt_succ_of_le
      (hp ▸ single_le_sum (f := p) (fun _ _ => Nat.zero_le _) (mem_univ j)))
  rw [h1]
  refine Eq.trans ?_ ((sum_freeW_alt_degree a b x α hα B B).trans ?_)
  · refine sum_bij_ne_zero (fun κ _ _ => α + κ) ?_ ?_ ?_ ?_
    · intro κ hκ _
      have h4 : ∑ j, (α + κ) j = B := by
        simp only [Pi.add_apply, sum_add_distrib, (mem_piAntidiag.1 hκ).1]; rfl
      exact mem_filter.mpr ⟨hbox _ h4, h4⟩
    · exact fun κ _ _ κ' _ _ h => add_left_cancel h
    · intro p hp hp0
      have hle : α ≤ p := fun j => by
        by_contra hc
        exact hp0 (by rw [prod_eq_zero (mem_univ j) (by rw [freeW, if_pos (not_le.1 hc)]), zero_mul])
      have hap : α + (p - α) = p := funext fun j => Nat.add_sub_cancel' (hle j)
      have hst : ∏ j, freeW a b 0 ((p - α) j) = ∏ j, freeW a b (α j) (p j) :=
        prod_congr rfl fun j _ => by
          have hj : α j ≤ p j := hle j
          change freeW a b 0 (p j - α j) = _
          unfold freeW
          split_ifs <;> first | rfl | omega
      refine ⟨p - α, mem_piAntidiag.2 ⟨?_, fun _ _ => mem_univ _⟩, ?_, hap⟩
      · have h5 : ∑ j, p j = ∑ j, α j + ∑ j, (p - α) j := by
          rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => (congrFun hap j).symm
        have h6 : univ.sum (p - α) = ∑ j, (p - α) j := rfl
        have h7 := (mem_filter.mp hp).2
        omega
      · rw [hst, hap]; exact hp0
    · intro κ _ _
      congr 1
      refine prod_congr rfl fun j _ => ?_
      simp only [Pi.add_apply]
      unfold freeW
      split_ifs <;> first | omega | rfl | simp
  · rw [mul_sum]
    symm
    refine sum_bij_ne_zero (fun δ _ _ => coord e δ) ?_ ?_ ?_ ?_
    · intro δ hδ _
      obtain ⟨-, hb, hk⟩ := mem_hooks.mp hδ
      have h4 : ∑ j, coord e δ j = B := by
        have h5 : ((∑ j, coord e δ j : ℕ) : ℤ) = (B : ℕ) := by
          change _ = ((∑ j, coord e γ j + (k + 1) : ℕ) : ℤ)
          rw [Nat.cast_add, ← hk, Nat.cast_sum, Nat.cast_sum, ← sum_add_distrib]
          refine sum_congr rfl fun j _ => ?_
          rw [coord_eq fun j => (he j).trans (hb.1 j), coord_eq he]; ring
        exact_mod_cast h5
      exact mem_filter.mpr ⟨hbox _ h4, h4⟩
    · intro δ hδ _ δ' hδ' _ h
      funext j
      have h1 := coord_eq (fun j => (he j).trans ((mem_hooks.mp hδ).2.1.1 j)) j
      have h2 := coord_eq (fun j => (he j).trans ((mem_hooks.mp hδ').2.1.1 j)) j
      have h3 : coord e δ j = coord e δ' j := congrFun h j
      omega
    · intro p hp hp0
      obtain ⟨h2, h3⟩ := bounds_of_prod_ne_zero a b (left_ne_zero_of_mul hp0)
      have hc : ∀ j, (α j : ℤ) = γ j - e + j := coord_eq he
      let δ : Fin N → ℤ := fun j => p j + e - j
      have h4 : ∀ j, γ j ≤ δ j := fun j => by
        have := h2 j; have := hc j; change _ ≤ (p j : ℤ) + e - j; omega
      have hstrict : StrictMono p := by
        have hmono : Monotone p := fun i j hij => by
          rcases hij.eq_or_lt with rfl | hlt
          · exact le_rfl
          · have h5 : (i : ℕ) + 1 < N := lt_of_le_of_lt (Nat.succ_le_of_lt hlt) j.2
            exact (h3 i h5).trans ((hα.monotone (show (⟨i + 1, h5⟩ : Fin N) ≤ j from hlt)).trans (h2 j))
        refine hmono.strictMono_of_injective fun i j hij => ?_
        by_contra hne
        exact right_ne_zero_of_mul hp0 (alt_of_tie x p hne hij)
      have h5 : Monotone δ := fun i j hij => by
        rcases hij.eq_or_lt with rfl | hlt
        · exact le_rfl
        have key : ∀ (m : ℕ) (i : Fin N) (h : (i : ℕ) + m < N), p i + m ≤ p ⟨i + m, h⟩ := by
          intro m
          induction m with
          | zero => exact fun i h => le_rfl
          | succ m ih =>
            intro i h
            have h6 := ih i (by omega)
            have h7 := hstrict (show (⟨i + m, by omega⟩ : Fin N) < ⟨i + (m + 1), h⟩ from Nat.lt_succ_self _)
            omega
        have h6 : (i : ℕ) < j := hlt
        have h7 := key (j - i) i (by omega)
        have h8 : (⟨i + (j - i), by omega⟩ : Fin N) = j := Fin.ext (by simp only; omega)
        rw [h8] at h7
        change (p i : ℤ) + e - i ≤ p j + e - j
        omega
      have h6 : coord e δ = p := funext fun j => by
        have h8 := coord_eq (fun j => (he j).trans (h4 j)) j
        have h9 : δ j = (p j : ℤ) + e - j := rfl
        omega
      have hδ : δ ∈ hooks γ (k + 1) := by
        refine mem_hooks.mpr ⟨h5, ⟨h4, fun j h => ?_⟩, ?_⟩
        · have h8 := h3 j h
          have h9 := hc ⟨j + 1, h⟩
          simp only at h9
          push_cast at h9
          change (p j : ℤ) + e - j ≤ _
          omega
        · have h8 := (mem_filter.mp hp).2
          have h9 : ∑ j, (δ j - γ j) = ∑ j, ((p j : ℤ) - α j) := sum_congr rfl fun j _ => by
            rw [hc]; change (p j : ℤ) + e - j - _ = _; ring
          rw [h9, sum_sub_distrib, ← Nat.cast_sum, ← Nat.cast_sum, h8]
          change ((∑ j, α j + (k + 1) : ℕ) : ℤ) - _ = _
          push_cast; ring
      obtain ⟨m1, m2, m3⟩ := mem_hooks.mp hδ
      refine ⟨δ, hδ, ?_, h6⟩
      rw [← mul_assoc, ← prod_rowWeight a b he hγ m1 m2 m3, h6]; exact hp0
    · intro δ hδ _
      obtain ⟨m1, m2, m3⟩ := mem_hooks.mp hδ
      rw [prod_rowWeight a b he hγ m1 m2 m3, mul_assoc]

/-! ## The rule for Schur polynomials -/

theorem map_schur {S : Type*} [CommRing S] (f : R →+* S) : ∀ (N : ℕ) (ν : Fin N → ℕ) (x : Fin N → R),
    schur N ν (fun i => f (x i)) = f (schur N ν x)
  | 0, _, _ => (map_one f).symm
  | N + 1, ν, x => by
    rw [schur, schur, map_sum]
    refine sum_congr rfl fun k _ => ?_
    rw [map_mul, map_pow, ← map_schur f N]; rfl

theorem map_ramPoly {S : Type*} [CommRing S] (f : R →+* S) (a b : R) (k : ℕ) (x : Fin N → R) :
    ramPoly (f a) (f b) k (fun i => f (x i)) = f (ramPoly a b k x) := by
  simp only [ramPoly, map_sum, map_mul, map_pow, map_sub, map_prod]

theorem map_weight {S : Type*} [CommRing S] (f : R →+* S) (a b : R) (γ δ : Fin N → ℤ) :
    weight (f a) (f b) γ δ = f (weight a b γ δ) := by
  simp only [weight, map_mul, map_pow, map_sub, map_neg]

/-- The parts of a partition, for a lower bound `e` of the row lengths. -/
def parts (e : ℤ) (γ : Fin N → ℤ) (j : Fin N) : ℕ := (γ j - e).toNat

theorem parts_monotone (hγ : Monotone γ) : Monotone (parts e γ) := fun i j hij => by
  have := hγ hij
  rw [parts, parts]; omega

theorem alt_coord (hγ : Monotone γ) (x : Fin N → R) :
    alt x (coord e γ) = alt x (stair N) * schur N (parts e γ) x :=
  alt_add_stair N _ (parts_monotone hγ) x

/-- **Theorem 3.3 of Halverson (Ram's theorem), for two parameters.** The product of a Schur polynomial and
Ram's polynomial is the weighted sum over the broken rim hooks. The parts are `γ_j − e` for a lower bound
`e` of `γ`; for a partition take `e = 0`.

Cited result: 1-s2-0-0097316595900136-main#theorem:3.3. -/
theorem ramPoly_mul_schur (a b : R) (x : Fin N → R) (he : ∀ j, e ≤ γ j) (hγ : Monotone γ) (k : ℕ) :
    ramPoly a b (k + 1) x * schur N (parts e γ) x
      = ∑ δ ∈ hooks γ (k + 1), weight a b γ δ * schur N (parts e δ) x := by
  let P := MvPolynomial (Option (Option (Fin N))) ℤ
  let A : P := MvPolynomial.X none
  let B : P := MvPolynomial.X (some none)
  let Y : Fin N → P := fun i => MvPolynomial.X (some (some i))
  have hAB : A - B ≠ 0 := sub_ne_zero.mpr fun h => by
    have := MvPolynomial.X_injective h
    exact Option.some_ne_none _ this.symm
  have hY : alt Y (stair N) ≠ 0 := alt_stair_ne_zero_of_injective fun i j h =>
    Option.some_injective _ (Option.some_injective _ (MvPolynomial.X_injective h))
  have key : ramPoly A B (k + 1) Y * schur N (parts e γ) Y
      = ∑ δ ∈ hooks γ (k + 1), weight A B γ δ * schur N (parts e δ) Y := by
    refine mul_left_cancel₀ (mul_ne_zero hAB hY) ?_
    have h := sub_mul_ramPoly_mul_alt A B Y he hγ k
    rw [alt_coord hγ] at h
    have h2 : ∑ δ ∈ hooks γ (k + 1), weight A B γ δ * alt Y (coord e δ)
        = alt Y (stair N) * ∑ δ ∈ hooks γ (k + 1), weight A B γ δ * schur N (parts e δ) Y := by
      rw [mul_sum]
      refine sum_congr rfl fun δ hδ => ?_
      rw [alt_coord (mem_hooks.mp hδ).1]; ring
    rw [h2] at h
    linear_combination h
  let v : Option (Option (Fin N)) → R := fun o => o.elim a fun o => o.elim b x
  let f : P →+* R := MvPolynomial.eval₂Hom (Int.castRingHom R) v
  have fA : f A = a := MvPolynomial.eval₂Hom_X' _ _ _
  have fB : f B = b := MvPolynomial.eval₂Hom_X' _ _ _
  have fY : (fun i => f (Y i)) = x := funext fun i => MvPolynomial.eval₂Hom_X' _ _ _
  have h := congrArg f key
  rw [map_mul, ← map_ramPoly, ← map_schur, fA, fB, fY, map_sum] at h
  rw [h]
  refine sum_congr rfl fun δ _ => ?_
  rw [map_mul, ← map_schur, ← map_weight, fA, fB, fY]

end QOU.SchurWeyl.BrokenRimHook
