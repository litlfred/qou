import QOU.Observations.QCltMarkovSecondMoment
import Mathlib.Tactic.Module
import Mathlib.Tactic.NoncommRing

/-!
# The fourth moment of the centred generator sum under any Markov trace

Bean `qou-e1uf`, step 2 of the classical CLT for `tr_M` (owner pick 2026-11-27, cumulant
route; Lean-first per the owner's standing rule).

For a Markov trace `T : MarkovTower δ ε` on the Temperley–Lieb tower, with
`X_i = e_i − ε`, `S_n = Σ_{i<n} X_i`, `v = δε − ε²`, `c = δ − 2ε`, `κ = ε⁴ − ε²`:

* `X_sq`: `X_i² = c·X_i + v`.
* `tau_XXXX`: `τ(X⁴) = v(c² + v)`.
* `tau_YXYX`: for two adjacent generators, `τ(X_f X_e X_f X_e) = κ`.
* `tau_AXAX_succ`: with `A = ι(S_{m+1})` and `X` the new top generator,
  `τ(AXAX) = m v² + κ`. The two cross terms vanish identically (no use of `τ(S) = 0`):
  everything two levels down commutes with the top generator.
* `tau_S_four_step`: `τ(S_{n+1}⁴) = τ(S_n⁴) + 4n v² + 2τ(AXAX) + v(c² + v)`.
* `tau_S_four`: **`τ(S_{n+1}⁴) = 3v²(n+1)² + (D − 3v²)(n+1) + (2v² − 2κ)`**, for every `n`,
  with `D = v c² − v² + 2κ`.
* `fourth_cumulant`: `τ(S⁴) − 3τ(S²)²` is affine in `n`, so the excess kurtosis is `O(1/n)`.

At `ε = δ⁻¹` (the spin-chain trace) `2v² − 2κ = 2v` and `D − 3v² = δ² − 9 + 14ε² − 6ε⁴`,
the closed form found exactly in
`computations/probes/qclt_tl_fourth_moment_closed_form_probe.py`.
So `τ(S⁴)/τ(S²)² = 3 + O(1/n)`: the classical Gaussian value, at every `q`.

Nothing here is analytic and no empirical value enters.
-/

namespace QOU.Observations.QCltMarkovFourthMoment

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

theorem X_eq {n : ℕ} (i : Fin n) :
    X (δ := δ) ε i = gen i - ε • (1 : TLFin K δ n) := by
  rw [X, Algebra.algebraMap_eq_smul_one]

theorem incl_X {n : ℕ} (i : Fin n) :
    incl δ n (X (δ := δ) ε i) = X ε (Fin.castSucc i) := by
  rw [X_eq, X_eq, map_sub, map_smul, map_one, gen, gen, incl_e]

theorem S_zero : S (δ := δ) ε 0 = 0 := by simp [S]

theorem S_succ (n : ℕ) :
    S (δ := δ) ε (n + 1) = incl δ n (S ε n) + X ε (Fin.last n) := by
  rw [S, Fin.sum_univ_castSucc, S, map_sum]
  simp only [incl_X]

theorem tau_X {n : ℕ} (i : Fin n) : T.τ n (X (δ := δ) ε i) = 0 := by
  rw [X_eq, map_sub, map_smul, tau_e, tau_one, smul_eq_mul, mul_one, sub_self]

theorem tau_S (n : ℕ) : T.τ n (S (δ := δ) ε n) = 0 := by
  simp only [S, map_sum, tau_X T, Finset.sum_const_zero]

/-- Cyclicity for a word of four factors. -/
theorem tau_cyc {N : ℕ} (x y z w : TLFin K δ N) :
    T.τ N (x * y * z * w) = T.τ N (y * z * w * x) := by
  rw [show x * y * z * w = x * (y * z * w) by simp only [mul_assoc], T.tr_comm]

theorem X_sq {n : ℕ} (i : Fin n) :
    X (δ := δ) ε i * X ε i =
      (δ - 2 * ε) • X ε i + (δ * ε - ε ^ 2) • (1 : TLFin K δ n) := by
  rw [X_eq]
  have h := e_sq' (K := K) (δ := δ) i
  simp only [gen] at *
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, h]
  module

theorem tau_incl_mul_X (n : ℕ) (y : TLFin K δ n) :
    T.τ (n + 1) (incl δ n y * X ε (Fin.last n)) = 0 := by
  rw [X_eq, mul_sub, map_sub, mul_smul_comm, mul_one, map_smul, T.tr_incl, gen, T.tr_markov,
    smul_eq_mul, sub_self]

theorem tau_incl_mul_XX (n : ℕ) (y : TLFin K δ n) :
    T.τ (n + 1) (incl δ n y * (X ε (Fin.last n) * X ε (Fin.last n))) =
      (δ * ε - ε ^ 2) * T.τ n y := by
  simp only [X_sq, mul_add, mul_smul_comm, mul_one, map_add, map_smul, tau_incl_mul_X T,
    T.tr_incl, smul_eq_mul]
  ring

theorem tau_incl_mul_XXX (n : ℕ) (y : TLFin K δ n) :
    T.τ (n + 1) (incl δ n y * (X ε (Fin.last n) * X ε (Fin.last n) * X ε (Fin.last n))) =
      (δ - 2 * ε) * (δ * ε - ε ^ 2) * T.τ n y := by
  simp only [X_sq, add_mul, smul_mul_assoc, one_mul, mul_add, mul_smul_comm, mul_one, map_add,
    map_smul, tau_incl_mul_X T, T.tr_incl, smul_eq_mul]
  ring

theorem tau_XXXX {n : ℕ} (i : Fin n) :
    T.τ n (X (δ := δ) ε i * X ε i * X ε i * X ε i) =
      (δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2)) := by
  simp only [X_sq, add_mul, smul_mul_assoc, one_mul, map_add, map_smul, tau_X T, tau_one T,
    smul_eq_mul]
  ring

/-- **Two adjacent centred generators:** `τ(X_f X_e X_f X_e) = ε⁴ − ε²`. -/
theorem tau_YXYX (m : ℕ) :
    T.τ (m + 2) (X (δ := δ) ε (Fin.castSucc (Fin.last m)) * X ε (Fin.last (m + 1)) *
      X ε (Fin.castSucc (Fin.last m)) * X ε (Fin.last (m + 1))) = ε ^ 4 - ε ^ 2 := by
  have hne : (Fin.castSucc (Fin.last m)) ≠ Fin.last (m + 1) := (Fin.castSucc_lt_last _).ne
  rw [X_eq, X_eq]
  have hfe := tau_e_mul_e T _ _ hne
  have hef := tau_e_mul_e T _ _ hne.symm
  have he := tau_e T (δ := δ) (Fin.last (m + 1))
  have hf := tau_e T (δ := δ) (Fin.castSucc (Fin.last m))
  have hee := e_sq' (K := K) (δ := δ) (Fin.last (m + 1))
  have hff := e_sq' (K := K) (δ := δ) (Fin.castSucc (Fin.last m))
  have hefe := last_adj (K := K) δ m
  have hfef : e K δ adjFin (Fin.castSucc (Fin.last m)) * e K δ adjFin (Fin.last (m + 1)) *
      e K δ adjFin (Fin.castSucc (Fin.last m)) = e K δ adjFin (Fin.castSucc (Fin.last m)) :=
    e_adjacent_fin (Or.inl (by simp))
  simp only [gen] at *
  have hefe2 : e K δ adjFin (Fin.last (m + 1)) * (e K δ adjFin (Fin.castSucc (Fin.last m)) *
      e K δ adjFin (Fin.last (m + 1))) = e K δ adjFin (Fin.last (m + 1)) := by
    rw [← mul_assoc, hefe]
  have hfef2 : e K δ adjFin (Fin.castSucc (Fin.last m)) * (e K δ adjFin (Fin.last (m + 1)) *
      e K δ adjFin (Fin.castSucc (Fin.last m))) = e K δ adjFin (Fin.castSucc (Fin.last m)) := by
    rw [← mul_assoc, hfef]
  simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, mul_assoc,
    hee, hff, hefe2, hfef2, smul_sub, smul_smul, map_sub, map_smul, he, hf, hfe, hef, tau_one T, smul_eq_mul]
  ring

/-- The alternating word at level `1`: `S_0 = 0`. -/
theorem tau_AXAX_zero :
    T.τ 1 (incl δ 0 (S ε 0) * X ε (Fin.last 0) * incl δ 0 (S ε 0) * X ε (Fin.last 0)) = 0 := by
  simp [S_zero]

/-- **The alternating word.** With `A = ι(S_{m+1})` and `X` the top centred generator,
`τ(AXAX) = m v² + (ε⁴ − ε²)`. -/
theorem tau_AXAX_succ (m : ℕ) :
    T.τ (m + 2) (incl δ (m + 1) (S ε (m + 1)) * X ε (Fin.last (m + 1)) *
      incl δ (m + 1) (S ε (m + 1)) * X ε (Fin.last (m + 1))) =
      m * (δ * ε - ε ^ 2) ^ 2 + (ε ^ 4 - ε ^ 2) := by
  have hc : Commute (incl δ (m + 1) (incl δ m (S (δ := δ) ε m))) (X ε (Fin.last (m + 1))) := by
    rw [X_eq]
    exact (incl_incl_commute δ m _).sub_right ((Commute.one_right _).smul_right ε)
  have hAY : T.τ (m + 2) (incl δ (m + 1) (incl δ m (S (δ := δ) ε m)) *
      X ε (Fin.castSucc (Fin.last m))) = 0 := by
    rw [← incl_X, ← map_mul, T.tr_incl, tau_incl_mul_X]
  have hAXY : T.τ (m + 2) (incl δ (m + 1) (incl δ m (S (δ := δ) ε m)) *
      X ε (Fin.last (m + 1)) * X ε (Fin.castSucc (Fin.last m))) = 0 := by
    rw [T.tr_comm, ← mul_assoc, ← incl_X, ← map_mul, tau_incl_mul_X]
  rw [S_succ, map_add, incl_X]
  set A := incl δ (m + 1) (incl δ m (S (δ := δ) ε m)) with hA
  set Y := X (δ := δ) ε (Fin.castSucc (Fin.last m))
  set Z := X (δ := δ) ε (Fin.last (m + 1))
  have hexp : (A + Y) * Z * (A + Y) * Z =
      A * Z * A * Z + A * Z * Y * Z + Y * Z * A * Z + Y * Z * Y * Z := by noncomm_ring
  have h1 : T.τ (m + 2) (A * Z * A * Z) = m * (δ * ε - ε ^ 2) ^ 2 := by
    have : A * Z * A * Z = A * A * (Z * Z) := by
      rw [mul_assoc A Z A, ← hc.eq]; noncomm_ring
    rw [this, show A * A = incl δ (m + 1) (incl δ m (S ε m * S ε m)) by rw [map_mul, map_mul],
      tau_incl_mul_XX, T.tr_incl, tau_S_sq]
    ring
  have h2 : T.τ (m + 2) (A * Z * Y * Z) = 0 := by
    rw [← tau_cyc T Z A Z Y, ← hc.eq, mul_assoc A Z Z, X_sq]
    simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_add, map_smul,
      hAY, smul_zero, add_zero]
    rw [show T.τ (m + 1 + 1) (A * X ε (Fin.last (m + 1)) * Y) = 0 from hAXY, smul_zero]
  have h3 : T.τ (m + 2) (Y * Z * A * Z) = 0 := by
    rw [tau_cyc T Y Z A Z, tau_cyc T Z A Z Y]; exact h2
  rw [hexp, map_add, map_add, map_add, h1, h2, h3, tau_YXYX]
  ring

/-- **The fourth-moment recursion.** -/
theorem tau_S_four_step (n : ℕ) :
    T.τ (n + 1) (S (δ := δ) ε (n + 1) * S ε (n + 1) * S ε (n + 1) * S ε (n + 1)) =
      T.τ n (S ε n * S ε n * S ε n * S ε n) + 4 * n * (δ * ε - ε ^ 2) ^ 2 +
      2 * T.τ (n + 1) (incl δ n (S ε n) * X ε (Fin.last n) * incl δ n (S ε n) *
        X ε (Fin.last n)) +
      (δ * ε - ε ^ 2) * ((δ - 2 * ε) ^ 2 + (δ * ε - ε ^ 2)) := by
  rw [S_succ]
  set A := incl δ n (S (δ := δ) ε n) with hA
  set Z := X (δ := δ) ε (Fin.last n)
  have hexp : (A + Z) * (A + Z) * (A + Z) * (A + Z) =
      A * A * A * A + (A * A * A * Z + A * A * Z * A + A * Z * A * A + Z * A * A * A) +
      (A * A * Z * Z + A * Z * Z * A + Z * Z * A * A + Z * A * A * Z) +
      (A * Z * A * Z + Z * A * Z * A) +
      (A * Z * Z * Z + Z * A * Z * Z + Z * Z * A * Z + Z * Z * Z * A) + Z * Z * Z * Z := by
    noncomm_ring
  have h0 : T.τ (n + 1) (A * A * A * A) = T.τ n (S ε n * S ε n * S ε n * S ε n) := by
    rw [hA, ← map_mul, ← map_mul, ← map_mul, T.tr_incl]
  have h1 : T.τ (n + 1) (A * A * A * Z) = 0 := by
    rw [hA, ← map_mul, ← map_mul, tau_incl_mul_X]
  have h2 : T.τ (n + 1) (A * A * Z * Z) = n * (δ * ε - ε ^ 2) ^ 2 := by
    rw [mul_assoc (A * A), hA, ← map_mul, tau_incl_mul_XX, tau_S_sq]; ring
  have h3 : T.τ (n + 1) (A * Z * Z * Z) = 0 := by
    rw [show A * Z * Z * Z = A * (Z * Z * Z) by simp only [mul_assoc], tau_incl_mul_XXX,
      tau_S, mul_zero]
  have c1 := tau_cyc T A A A Z
  have c2 := tau_cyc T A A Z A
  have c3 := tau_cyc T A Z A A
  have d1 := tau_cyc T A A Z Z
  have d2 := tau_cyc T A Z Z A
  have d3 := tau_cyc T Z Z A A
  have a1 := tau_cyc T A Z A Z
  have t1 := tau_cyc T A Z Z Z
  have t2 := tau_cyc T Z Z Z A
  have t3 := tau_cyc T Z Z A Z
  have h4 := tau_XXXX T (δ := δ) (ε := ε) (Fin.last n)
  rw [hexp]
  simp only [map_add]
  rw [← t3, ← t2, ← t1, h3, ← a1, ← d3, ← d2, ← d1, h2, ← c3, ← c2, ← c1, h1, h0, h4]
  ring

/-- **Exact fourth moment of the centred generator sum** under any Markov trace:
`τ(S_{n+1}⁴) = 3v²(n+1)² + (D − 3v²)(n+1) + (2v² − 2κ)`, with `v = δε − ε²`, `c = δ − 2ε`,
`κ = ε⁴ − ε²`, `D = v c² − v² + 2κ`. -/
theorem tau_S_four (n : ℕ) :
    T.τ (n + 1) (S (δ := δ) ε (n + 1) * S ε (n + 1) * S ε (n + 1) * S ε (n + 1)) =
      3 * (δ * ε - ε ^ 2) ^ 2 * ((n : K) + 1) ^ 2 +
      ((δ * ε - ε ^ 2) * (δ - 2 * ε) ^ 2 - (δ * ε - ε ^ 2) ^ 2 + 2 * (ε ^ 4 - ε ^ 2) -
        3 * (δ * ε - ε ^ 2) ^ 2) * ((n : K) + 1) +
      (2 * (δ * ε - ε ^ 2) ^ 2 - 2 * (ε ^ 4 - ε ^ 2)) := by
  induction n with
  | zero =>
    rw [tau_S_four_step, S_zero]
    simp only [mul_zero, map_zero, zero_mul, Nat.cast_zero]
    ring
  | succ n ih =>
    have h2 : T.τ (n + 1 + 1) (incl δ (n + 1) (S ε (n + 1)) * X ε (Fin.last (n + 1)) *
        incl δ (n + 1) (S ε (n + 1)) * X ε (Fin.last (n + 1))) =
        n * (δ * ε - ε ^ 2) ^ 2 + (ε ^ 4 - ε ^ 2) := tau_AXAX_succ T n
    rw [tau_S_four_step, ih, h2]
    push_cast
    ring

/-- **The fourth cumulant is extensive.** `τ(S⁴) − 3τ(S²)²` is affine in the number of
generators: `(D − 3v²)(n+1) + (2v² − 2κ)`. The `n²` terms cancel exactly, so the normalised
excess kurtosis `κ₄/τ(S²)²` is `(D − 3v²)/(v²(n+1)) + O(1/(n+1)²)`: the `1/A` law, derived. -/
theorem fourth_cumulant (n : ℕ) :
    T.τ (n + 1) (S (δ := δ) ε (n + 1) * S ε (n + 1) * S ε (n + 1) * S ε (n + 1)) -
      3 * T.τ (n + 1) (S ε (n + 1) * S ε (n + 1)) ^ 2 =
      ((δ * ε - ε ^ 2) * (δ - 2 * ε) ^ 2 - (δ * ε - ε ^ 2) ^ 2 + 2 * (ε ^ 4 - ε ^ 2) -
        3 * (δ * ε - ε ^ 2) ^ 2) * ((n : K) + 1) +
      (2 * (δ * ε - ε ^ 2) ^ 2 - 2 * (ε ^ 4 - ε ^ 2)) := by
  rw [tau_S_four, tau_S_sq]
  push_cast
  ring

/-- At the spin-chain value `δε = 1` the constant term is `2v`. -/
theorem const_of_spin_chain (hε : δ * ε = 1) :
    2 * (δ * ε - ε ^ 2) ^ 2 - 2 * (ε ^ 4 - ε ^ 2) = 2 * (δ * ε - ε ^ 2) := by
  linear_combination (2 * (δ * ε - ε ^ 2) - 2 * ε ^ 2) * hε

end QOU.Observations.QCltMarkovFourthMoment
