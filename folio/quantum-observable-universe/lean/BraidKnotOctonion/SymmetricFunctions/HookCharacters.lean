import BraidKnotOctonion.SymmetricFunctions.HookHom
import Mathlib.Algebra.Polynomial.Monic

/-!
# The characters of the Hecke algebra at the hooks

Theorem 2.9 of Jing and Liu. The Frobenius formula of Ram holds in the ring of symmetric functions
(`frobenius_sym`). The homomorphism `hookHom` turns it into an identity of polynomials in one variable, whose
coefficients are the characters at the hooks. The sequence `a_i(μ; t)` of the paper has the generating function
`∏_j (1 − t⁻¹ v)(1 + v + ⋯ + v^{μ_j − 1})` (`sum_aCoef`, at `v = t X`; Lemma 2.8 of the paper).

-- Ref: [jing-liu-2021] N. Jing, N. Liu, *On irreducible characters of the Iwahori–Hecke algebra in type A*,
-- arXiv:2104.06067v1.
-/

set_option autoImplicit false

namespace QOU.SymmetricFunctions

open Finset QOU.Mathlib QOU.Mathlib.JacobiTrudi QOU.Mathlib.AlternantDiagram QOU.Mathlib.AlternantWalk
open QOU.Mathlib.Bialternant QOU.Mathlib.RSSYTSchur QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.BrokenRimHook QOU.SchurWeyl.GenericParameter

/-! ## The sequence `a_i(μ; t)` -/

section Coefficients

variable {R : Type*} [CommRing R] (t ti u : R)

/-- `a_i(μ; t) = (1 − t)^{−ℓ(μ)} ∑_τ (1 − t)^{ℓ(μ − τ)} (1 − t⁻¹)^{ℓ(τ)}`, where `τ` runs over the compositions
of `i` with `0 ≤ τ_j ≤ μ_j`, `ti = t⁻¹`, `u = (1 − t)⁻¹`, and `ℓ` counts the nonzero parts. -/
def aCoef {r : ℕ} (mu : Fin r → ℕ) (i : ℕ) : R :=
  u ^ r * ∑ τ ∈ (Fintype.piFinset fun j => range (mu j + 1)).filter fun τ => ∑ j, τ j = i,
    (1 - t) ^ (univ.filter fun j => mu j - τ j ≠ 0).card * (1 - ti) ^ (univ.filter fun j => τ j ≠ 0).card

variable {t ti u}

theorem one_part (hti : t * ti = 1) (hu : (1 - t) * u = 1) (m : ℕ) :
    ∑ τ ∈ range (m + 1 + 1), Polynomial.C (u * ((if m + 1 - τ ≠ 0 then 1 - t else 1) *
        if τ ≠ 0 then 1 - ti else 1) * t ^ τ) * Polynomial.X ^ τ =
      (1 - Polynomial.X) * ∑ i ∈ range (m + 1), (Polynomial.C t * Polynomial.X) ^ i := by
  have h1 : u * (1 - ti) = -ti := by linear_combination (-ti) * hu - u * hti
  have h2 : ∀ n, ∑ τ ∈ range (n + 1), Polynomial.C (u * ((1 - t) *
      if τ ≠ 0 then 1 - ti else 1) * t ^ τ) * Polynomial.X ^ τ =
        (1 - Polynomial.X) * ∑ i ∈ range n, (Polynomial.C t * Polynomial.X) ^ i +
          (Polynomial.C t * Polynomial.X) ^ n := by
    intro n
    induction n with
    | zero => simp [mul_comm u, hu]
    | succ n ih =>
      rw [sum_range_succ, ih, sum_range_succ _ n, if_pos (Nat.succ_ne_zero n)]
      have h3 : u * ((1 - t) * (1 - ti)) * t ^ (n + 1) = t ^ (n + 1) - t ^ n := by
        linear_combination (1 - ti) * t ^ (n + 1) * hu - t ^ n * hti
      rw [h3, map_sub, map_pow, map_pow, mul_pow, mul_pow]
      ring
  rw [sum_range_succ, if_neg (by omega), if_pos (Nat.succ_ne_zero m), one_mul, h1]
  have h4 : ∑ τ ∈ range (m + 1), Polynomial.C (u * ((if m + 1 - τ ≠ 0 then 1 - t else 1) *
      if τ ≠ 0 then 1 - ti else 1) * t ^ τ) * Polynomial.X ^ τ =
        ∑ τ ∈ range (m + 1), Polynomial.C (u * ((1 - t) *
          if τ ≠ 0 then 1 - ti else 1) * t ^ τ) * Polynomial.X ^ τ :=
    sum_congr rfl fun τ hτ => by rw [if_pos (by have := mem_range.1 hτ; omega)]
  have h5 : -ti * t ^ (m + 1) = -t ^ m := by linear_combination (-t ^ m) * hti
  rw [h4, h2, h5, sum_range_succ _ m, map_neg, map_pow, mul_pow]
  ring

/-- **Lemma 2.8**, the generating function, at `v = t X`. -/
theorem sum_aCoef (hti : t * ti = 1) (hu : (1 - t) * u = 1) {r : ℕ} (mu : Fin r → ℕ)
    (hmu : ∀ j, 0 < mu j) :
    ∏ j, ((1 - Polynomial.X) * ∑ i ∈ range (mu j), (Polynomial.C t * Polynomial.X) ^ i) =
      ∑ i ∈ range (∑ j, mu j + 1), Polynomial.C (aCoef t ti u mu i * t ^ i) * Polynomial.X ^ i := by
  have h1 : ∀ j, (1 - Polynomial.X) * ∑ i ∈ range (mu j), (Polynomial.C t * Polynomial.X) ^ i =
      ∑ τ ∈ range (mu j + 1), Polynomial.C (u * ((if mu j - τ ≠ 0 then 1 - t else 1) *
        if τ ≠ 0 then 1 - ti else 1) * t ^ τ) * Polynomial.X ^ τ := fun j => by
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero (hmu j).ne'
    rw [hm]; exact (one_part hti hu m).symm
  simp only [h1]
  rw [prod_univ_sum, ← sum_fiberwise_of_maps_to (g := fun τ => ∑ j, τ j) (t := range (∑ j, mu j + 1))
    fun τ hτ => mem_range.2 (Nat.lt_succ_of_le (sum_le_sum (f := τ) fun j _ =>
      Nat.le_of_lt_succ (mem_range.1 (Fintype.mem_piFinset.1 hτ j))))]
  refine sum_congr rfl fun i _ => ?_
  rw [aCoef, mul_sum, sum_mul, map_sum, sum_mul]
  refine sum_congr rfl fun τ hτ => ?_
  have h2 := (mem_filter.1 hτ).2
  rw [prod_mul_distrib, ← map_prod, prod_pow_eq_pow_sum, h2, prod_mul_distrib, prod_mul_distrib,
    prod_mul_distrib, prod_pow_eq_pow_sum, h2, prod_const, card_univ, Fintype.card_fin,
    prod_ite, prod_ite, prod_const_one, prod_const_one, prod_const, prod_const, mul_one, mul_one]

end Coefficients

/-! ## The characters -/

section Characters

variable {K : Type*} [CommRing K] {q : K} (qi : K) (hqi : q * qi = 1) (hq : GenericUnits q)

theorem ramPoly_scale {A : Type*} [CommRing A] {N : ℕ} (c a b : A) (k : ℕ) (x : Fin N → A) :
    ramPoly (c * a) (c * b) (k + 1) x = c ^ k * ramPoly a b (k + 1) x := by
  rw [ramPoly, ramPoly, mul_sum]
  refine sum_congr rfl fun κ hκ => ?_
  have hk := (mem_piAntidiag.1 hκ).1
  have hpos : 0 < (supp κ).card := by
    by_contra h0
    have h1 : supp κ = ∅ := card_eq_zero.1 (by omega)
    have h2 : ∀ j, κ j = 0 := fun j => by
      by_contra h3
      have : j ∈ supp κ := by simpa [supp] using h3
      rw [h1] at this; simp at this
    rw [sum_eq_zero fun j _ => h2 j] at hk
    omega
  have hle : (supp κ).card ≤ k + 1 := by
    rw [← hk, card_eq_sum_ones]
    refine (sum_le_sum fun j hj => ?_).trans (sum_le_sum_of_subset (subset_univ (supp κ)))
    exact Nat.pos_of_ne_zero (by simpa [supp] using hj)
  rw [← mul_sub, mul_pow, mul_pow]
  have h3 : c ^ k = c ^ (k + 1 - (supp κ).card) * c ^ ((supp κ).card - 1) := by
    rw [← pow_add]; congr 1; omega
  rw [h3]; ring

include hqi in
theorem ev_Q_ram {A : Type*} [CommRing A] [Algebra K A] {N : ℕ} (x : Fin N → A) (m : ℕ) :
    algebraMap K A (q ^ m) * ev x (Q (qi ^ 2) (m + 1)) =
      algebraMap K A (1 - qi ^ 2) * ramPoly (algebraMap K A q) (algebraMap K A qi) (m + 1) x := by
  have h1 : algebraMap K A qi = algebraMap K A q * algebraMap K A (qi ^ 2) := by
    rw [← map_mul]; congr 1; linear_combination (-qi) * hqi
  have h2 := ramPoly_scale (algebraMap K A q) 1 (algebraMap K A (qi ^ 2)) m x
  rw [mul_one, ← h1] at h2
  rw [h2, ev_Q, ← sub_mul_ramPoly, map_sub, map_one, map_pow (algebraMap K A) q m]
  ring

/-- **The Frobenius formula in the ring of symmetric functions.** -/
theorem frobenius_sym (left : ℕ → Bool) (l : List ℕ) (n : ℕ) (hl : size l = n + 1) :
    ∑ L : {ρ : YoungDiagram // ρ.cells.card = n + 1},
      ((1 - qi ^ 2) ^ l.length * character qi hqi hq n L.2 (word q qi left (bits l) n)) • schur K L.1 =
        (l.map fun m => q ^ m • Q (qi ^ 2) (m + 1)).prod := by
  refine ext_ev (n + 1) fun N hN => ?_
  have h1 := frobenius_formula_X qi hqi hq N left (bits l) n
  rw [runProd_blocks _ _ _ l n hl] at h1
  have h2 := congrArg (fun p => MvPolynomial.C ((1 - qi ^ 2) ^ l.length) * p) h1
  simp only [mul_sum] at h2
  rw [map_sum, map_list_prod, List.map_map]
  refine Eq.trans (sum_congr rfl fun L _ => ?_) (h2.trans ?_)
  · have hL : L.1.rowLen N = 0 := rowLen_eq_zero_of_le (rowLen_card L.1)
      (show L.1.cells.card ≤ N by rw [L.2]; exact hN)
    rw [map_smul, ev_schur _ L.1 hL, MvPolynomial.smul_eq_C_mul, map_mul, mul_assoc]
  · clear h1 h2 hl
    induction l with
    | nil => simp
    | cons m l ih =>
      have h3 := ev_Q_ram qi hqi (MvPolynomial.X : Fin N → MvPolynomial (Fin N) K) m
      simp only [MvPolynomial.algebraMap_eq] at h3
      rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, ← ih, List.length_cons, pow_succ,
        map_mul, Function.comp_apply, map_smul, MvPolynomial.smul_eq_C_mul, h3]
      ring

/-- A hook is determined by the number of its boxes and by its first row. -/
theorem hook_colLen (ρ : YoungDiagram) (h : ρ.rowLen 1 ≤ 1) (h0 : ρ ≠ ⊥) :
    0 < ρ.rowLen 0 ∧ 0 < ρ.colLen 0 ∧ ρ.rowLen 0 + (ρ.colLen 0 - 1) = ρ.cells.card := by
  have hc : 0 < ρ.rowLen 0 := by
    by_contra h
    refine h0 (YoungDiagram.ext ?_)
    refine Finset.eq_empty_of_forall_notMem fun c hc => ?_
    obtain ⟨i, j⟩ := c
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hc
    have := ρ.rowLen_anti 0 i (Nat.zero_le _)
    omega
  have hr : 0 < ρ.colLen 0 := YoungDiagram.mem_iff_lt_colLen.1 (YoungDiagram.mem_iff_lt_rowLen.2 hc)
  refine ⟨hc, hr, ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, ρ.colLen 0 = m + 1 := ⟨_, (Nat.sub_add_cancel hr).symm⟩
  rw [QOU.BraidKnot.card_eq_sum_rowLen, hm, sum_range_succ', Nat.add_sub_cancel, add_comm]
  congr 1
  rw [sum_congr rfl fun i hi => show ρ.rowLen (i + 1) = 1 from le_antisymm
    ((ρ.rowLen_anti _ _ (by omega)).trans h) (YoungDiagram.mem_iff_lt_rowLen.1
      (YoungDiagram.mem_iff_lt_colLen.2 (by have := mem_range.1 hi; omega)))]
  simp

theorem hook_ext {ρ ρ' : YoungDiagram} (h : ρ.rowLen 1 ≤ 1) (h' : ρ'.rowLen 1 ≤ 1) (h0 : ρ ≠ ⊥) (h0' : ρ' ≠ ⊥)
    (hc : ρ.cells.card = ρ'.cells.card) (hk : ρ.rowLen 0 = ρ'.rowLen 0) : ρ = ρ' := by
  obtain ⟨a1, a2, a3⟩ := hook_colLen ρ h h0
  obtain ⟨b1, b2, b3⟩ := hook_colLen ρ' h' h0'
  have hcol : ρ.colLen 0 = ρ'.colLen 0 := by omega
  have key : ∀ ν : YoungDiagram, ν.rowLen 1 ≤ 1 → ∀ i, ν.rowLen (i + 1) = if i + 1 < ν.colLen 0 then 1 else 0 := by
    intro ν hν i
    have h1 : i + 1 < ν.colLen 0 ↔ 0 < ν.rowLen (i + 1) := by
      rw [← YoungDiagram.mem_iff_lt_colLen, YoungDiagram.mem_iff_lt_rowLen]
    have h2 := (ν.rowLen_anti 1 (i + 1) (by omega)).trans hν
    split_ifs with h3
    · have := h1.1 h3; omega
    · have := mt h1.2 h3; omega
  refine YoungDiagram.ext (Finset.ext fun c => ?_)
  obtain ⟨i, j⟩ := c
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    YoungDiagram.mem_iff_lt_rowLen]
  cases i with
  | zero => rw [hk]
  | succ i => rw [key ρ h, key ρ' h', hcol]

theorem ne_bot_of_card {ρ : YoungDiagram} {n : ℕ} (h : ρ.cells.card = n + 1) : ρ ≠ ⊥ := by
  rintro rfl
  simp at h

/-- The coefficients of `G` from those of `(X − 1) G`. -/
theorem sum_coeff_of_mul {G P : Polynomial K} {r : ℕ} (h : (Polynomial.X - 1) * G = (-1) ^ r * P) (M : ℕ)
    (hM : G.coeff M = 0) (k : ℕ) (hk : 0 < k) (hkM : k ≤ M) :
    (-1) ^ r * ∑ i ∈ Icc k M, P.coeff i = G.coeff (k - 1) := by
  have hstep : ∀ i, (-1) ^ r * P.coeff (i + 1) = G.coeff i - G.coeff (i + 1) := fun i => by
    have h5 := congrArg (fun p => Polynomial.coeff p (i + 1)) h
    simp only [sub_mul, one_mul, Polynomial.coeff_sub, Polynomial.coeff_X_mul] at h5
    rw [h5, show ((-1 : Polynomial K) ^ r) = Polynomial.C ((-1) ^ r) by simp, Polynomial.coeff_C_mul]
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  have key : ∀ M, k + 1 ≤ M → (-1) ^ r * ∑ i ∈ Icc (k + 1) M, P.coeff i = G.coeff k - G.coeff M := by
    intro M hM
    induction M, hM using Nat.le_induction with
    | base => rw [Icc_self, sum_singleton, hstep]
    | succ M hM ih => rw [sum_Icc_succ_top (by omega), mul_add, ih, hstep]; ring
  rw [Nat.succ_eq_add_one, key M hkM, hM, sub_zero, Nat.add_sub_cancel]

/-- The generators `T_i = q σ_i` satisfy the relation of the paper, `T_i² = (Q − 1) T_i + Q` with `Q = q²`. -/
theorem sq_generator {A : Type*} [Ring A] [Algebra K A] (s : A) (hqi : q * qi = 1)
    (hs : s * s = (q - qi) • s + 1) : (q • s) * (q • s) = (q ^ 2 - 1) • (q • s) + q ^ 2 • (1 : A) := by
  have h : q * q * (q - qi) = (q ^ 2 - 1) * q := by linear_combination (-q) * hqi
  rw [smul_mul_smul_comm, hs, smul_add, smul_smul, smul_smul, h, sq]

/-- **Jing and Liu 2021, Theorem 2.9.** Let `μ = (μ_1, …, μ_r)` be positive integers with the sum `N = n + 1`, and let
`k ≥ 1`. The irreducible character of the Hecke algebra at the hook `(k, 1^{N−k})` is

`χ_μ^{(k, 1^{N−k})}(Q) = (−1)^{N − k + ℓ(μ)} ∑_{i=k}^{N} a_i(μ; Q) Q^i`,

with `a_i(μ; t) = (1 − t)^{−ℓ(μ)} ∑_{τ ⊂ μ, |τ| = i} (1 − t)^{ℓ(μ − τ)} (1 − t⁻¹)^{ℓ(τ)}` (`aCoef`).

The paper takes generators `T_i` with `T_i² = (Q − 1) T_i + Q`. The generators `σ_i` here satisfy
`σ_i² = (q − q⁻¹) σ_i + 1`, so `Q = q²` and `T_i = q σ_i` (`sq_generator`). The product over the blocks `μ` has
`N − ℓ(μ)` generators, which gives the factor `q^{N − ℓ(μ)}` on the left. The hook is given as a diagram `ρ` with `N`
boxes whose second row has at most one box, and `k` is the length of its first row. The ring `K` is commutative, and
`1 − q^m` is a unit for `m ≠ 0`; over a field this says that `q ≠ 0` is not a root of unity.

Cited result: arxiv-2104.06067v1#theorem:2.9 -/
theorem jing_liu_theorem_2_9 (left : ℕ → Bool) {r n : ℕ} (mu : Fin r → ℕ) (hmu : ∀ j, 0 < mu j)
    (hn : ∑ j, mu j = n + 1) (u : K) (hu : (1 - q ^ 2) * u = 1) {ρ : YoungDiagram}
    (hρ : ρ.cells.card = n + 1) (hook : ρ.rowLen 1 ≤ 1) :
    q ^ (n + 1 - r) *
        character qi hqi hq n hρ (word q qi left (bits (List.ofFn fun j => mu j - 1)) n) =
      (-1) ^ (n + 1 - ρ.rowLen 0 + r) *
        ∑ i ∈ Icc (ρ.rowLen 0) (n + 1), aCoef (q ^ 2) (qi ^ 2) u mu i * (q ^ 2) ^ i := by
  set l := List.ofFn fun j => mu j - 1 with hldef
  set w := word q qi left (bits l) n
  have hlen : l.length = r := by simp [hldef]
  have hsz : size l = n + 1 := by
    rw [size, hldef, List.map_ofFn, List.sum_ofFn, ← hn]
    exact sum_congr rfl fun j _ => Nat.sub_add_cancel (hmu j)
  have hr : 0 < r := by
    rcases Nat.eq_zero_or_pos r with h | h
    · subst h; simp at hn
    · exact h
  have hrn : r ≤ n + 1 := by
    rw [← hn]
    calc r = ∑ _j : Fin r, 1 := by simp
      _ ≤ _ := sum_le_sum fun j _ => hmu j
  have hexp : ∑ j, (mu j - 1) = n + 1 - r := by
    have : ∑ j, (mu j - 1) + ∑ _j : Fin r, 1 = ∑ j, mu j := by
      rw [← sum_add_distrib]; exact sum_congr rfl fun j _ => Nat.sub_add_cancel (hmu j)
    rw [hn] at this
    simp only [sum_const, card_univ, Fintype.card_fin, smul_eq_mul, mul_one] at this
    omega
  let χ : {ρ : YoungDiagram // ρ.cells.card = n + 1} → K := fun L => character qi hqi hq n L.2 w
  -- the image of the Frobenius formula
  have h1 := congrArg (hookHom K) (frobenius_sym qi hqi hq left l n hsz)
  rw [map_sum, map_list_prod, List.map_map] at h1
  have hq2 : (q ^ 2) * (qi ^ 2) = 1 := by rw [← mul_pow, hqi, one_pow]
  have hU : (1 - qi ^ 2) * (-(q ^ 2 * u)) = 1 := by linear_combination hu + u * hq2
  -- one factor
  have h2 : ∀ m : ℕ, Polynomial.C (q ^ m) * hookHom K (q ^ m • Q (qi ^ 2) (m + 1)) =
      Polynomial.C (1 - qi ^ 2) * (-1) *
        ((1 - Polynomial.X) * ∑ i ∈ range (m + 1), (Polynomial.C (q ^ 2) * Polynomial.X) ^ i) := fun m => by
    rw [map_smul, hookHom_Q, Polynomial.smul_eq_C_mul,
      Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => Polynomial.X ^ a * Polynomial.C (qi ^ 2) ^ b)]
    have h3 : ∑ i ∈ range (m + 1), (Polynomial.C (q ^ 2) * Polynomial.X) ^ i =
        Polynomial.C (q ^ m) * Polynomial.C (q ^ m) *
          ∑ i ∈ range m.succ, Polynomial.X ^ i * Polynomial.C (qi ^ 2) ^ (m - i) := by
      rw [mul_sum]
      refine sum_congr rfl fun i hi => ?_
      obtain ⟨d, hd⟩ : ∃ d, m = i + d := ⟨m - i, by have := mem_range.1 hi; omega⟩
      have h4 : q ^ m * q ^ m * (qi ^ 2) ^ (m - i) = (q ^ 2) ^ i := by
        have h5 : (q ^ 2) ^ d * (qi ^ 2) ^ d = 1 := by rw [← mul_pow, hq2, one_pow]
        rw [hd, Nat.add_sub_cancel_left]
        calc _ = (q ^ 2) ^ i * ((q ^ 2) ^ d * (qi ^ 2) ^ d) := by ring
          _ = _ := by rw [h5, mul_one]
      rw [mul_pow, ← map_pow, ← h4, map_mul, map_mul, map_pow Polynomial.C (qi ^ 2)]
      ring
    rw [h3]; ring
  -- all factors
  let P : Polynomial K := ∑ i ∈ range (∑ j, mu j + 1),
    Polynomial.C (aCoef (q ^ 2) (qi ^ 2) u mu i * (q ^ 2) ^ i) * Polynomial.X ^ i
  have h3 : Polynomial.C (q ^ (n + 1 - r)) * (l.map (⇑(hookHom K) ∘ fun m => q ^ m • Q (qi ^ 2) (m + 1))).prod =
      Polynomial.C ((1 - qi ^ 2) ^ r) * (-1) ^ r * P := by
    have h4 : P = ∏ j, ((1 - Polynomial.X) *
        ∑ i ∈ range (mu j), (Polynomial.C (q ^ 2) * Polynomial.X) ^ i) := (sum_aCoef hq2 hu mu hmu).symm
    rw [hldef, List.map_ofFn, List.prod_ofFn, ← hexp, ← prod_pow_eq_pow_sum, map_prod, ← prod_mul_distrib, h4,
      map_pow, ← mul_pow]
    have h5 : (Polynomial.C (1 - qi ^ 2) * (-1 : Polynomial K)) ^ r =
        ∏ _j : Fin r, (Polynomial.C (1 - qi ^ 2) * (-1 : Polynomial K)) := by simp
    rw [h5, ← prod_mul_distrib]
    refine prod_congr rfl fun j _ => ?_
    have h6 := h2 (mu j - 1)
    rw [Nat.sub_add_cancel (hmu j)] at h6
    simp only [Function.comp_apply, Nat.sub_add_cancel (hmu j)]
    exact h6
  -- the generating function of the hook characters
  let G : Polynomial K := ∑ L, if L.1.rowLen 1 ≤ 1 then
    Polynomial.C (χ L * (-1) ^ (L.1.colLen 0 - 1)) * Polynomial.X ^ (L.1.rowLen 0 - 1) else 0
  have h4 : (Polynomial.X - 1) * (Polynomial.C (q ^ (n + 1 - r)) * G) = (-1) ^ r * P := by
    have h5 : Polynomial.C ((1 - qi ^ 2) ^ r) * ((Polynomial.X - 1) * (Polynomial.C (q ^ (n + 1 - r)) * G)) =
        Polynomial.C ((1 - qi ^ 2) ^ r) * ((-1) ^ r * P) := by
      rw [← mul_assoc _ ((-1) ^ r) P, ← h3, ← h1, show ∀ a b c d : Polynomial K,
        a * (b * (c * d)) = c * (a * (b * d)) from fun a b c d => by ring]
      refine congrArg (fun p => Polynomial.C (q ^ (n + 1 - r)) * p) ?_
      simp only [G, mul_sum]
      refine sum_congr rfl fun L _ => ?_
      rw [map_smul, hookHom_schur L.1 (ne_bot_of_card L.2), hlen, Polynomial.smul_eq_C_mul, map_mul]
      split_ifs
      · rw [map_mul, map_pow (Polynomial.C) (-1 : K), map_neg, map_one]
        ring
      · ring
    have h6 := congrArg (fun p => Polynomial.C ((-(q ^ 2 * u)) ^ r) * p) h5
    simp only [← mul_assoc, ← map_mul, ← mul_pow] at h6
    rw [mul_comm (-(q ^ 2 * u)) (1 - qi ^ 2), hU, one_pow, map_one, one_mul, one_mul] at h6
    rw [← h6]; ring
  -- coefficients
  have hG : ∀ m, G.coeff m = ∑ L, if L.1.rowLen 1 ≤ 1 ∧ L.1.rowLen 0 - 1 = m then
      χ L * (-1) ^ (L.1.colLen 0 - 1) else 0 := fun m => by
    rw [Polynomial.finset_sum_coeff]
    refine sum_congr rfl fun L _ => ?_
    by_cases h : L.1.rowLen 1 ≤ 1
    · rw [if_pos h, Polynomial.coeff_C_mul_X_pow]
      by_cases h' : L.1.rowLen 0 - 1 = m
      · rw [if_pos h'.symm, if_pos ⟨h, h'⟩]
      · rw [if_neg (Ne.symm h'), if_neg fun e => h' e.2]
    · rw [if_neg h, if_neg fun e => h e.1, Polynomial.coeff_zero]
  obtain ⟨c1, c2, c3⟩ := hook_colLen ρ hook (ne_bot_of_card hρ)
  have hGk : G.coeff (ρ.rowLen 0 - 1) = χ ⟨ρ, hρ⟩ * (-1) ^ (n + 1 - ρ.rowLen 0) := by
    rw [hG, sum_eq_single ⟨ρ, hρ⟩ (fun L _ hL => if_neg fun e => hL ?_) (by simp), if_pos ⟨hook, rfl⟩]
    · have h5 : ρ.colLen 0 - 1 = n + 1 - ρ.rowLen 0 := by omega
      show χ ⟨ρ, hρ⟩ * (-1) ^ (ρ.colLen 0 - 1) = _
      rw [h5]
    · have e2 : L.1.rowLen 0 - 1 = ρ.rowLen 0 - 1 := e.2
      obtain ⟨d1, -, -⟩ := hook_colLen L.1 e.1 (ne_bot_of_card L.2)
      exact Subtype.ext (hook_ext e.1 hook (ne_bot_of_card L.2) (ne_bot_of_card hρ) (L.2.trans hρ.symm)
        (show L.1.rowLen 0 = ρ.rowLen 0 by omega))
  have hGtop : G.coeff (n + 1) = 0 := by
    rw [hG]
    refine sum_eq_zero fun L _ => if_neg fun e => ?_
    obtain ⟨d1, d2, d3⟩ := hook_colLen L.1 e.1 (ne_bot_of_card L.2)
    have := L.2
    have := e.2
    omega
  have hP : ∀ i, i ≤ n + 1 → P.coeff i = aCoef (q ^ 2) (qi ^ 2) u mu i * (q ^ 2) ^ i := fun i hi => by
    rw [Polynomial.finset_sum_coeff]
    simp only [Polynomial.coeff_C_mul_X_pow]
    rw [sum_ite_eq, if_pos (mem_range.2 (by omega))]
  have hk : ρ.rowLen 0 ≤ n + 1 := by omega
  have h5 := sum_coeff_of_mul h4 (n + 1) (by rw [Polynomial.coeff_C_mul, hGtop, mul_zero])
    (ρ.rowLen 0) c1 hk
  rw [sum_congr rfl fun i hi => hP i (mem_Icc.1 hi).2, Polynomial.coeff_C_mul, hGk] at h5
  have h8 : ((-1 : K) ^ (n + 1 - ρ.rowLen 0)) * (-1) ^ (n + 1 - ρ.rowLen 0) = 1 := by
    rw [← mul_pow]; simp
  show q ^ (n + 1 - r) * χ ⟨ρ, hρ⟩ = _
  rw [pow_add, mul_assoc, h5]
  linear_combination (-(q ^ (n + 1 - r) * χ ⟨ρ, hρ⟩)) * h8

end Characters

end QOU.SymmetricFunctions
