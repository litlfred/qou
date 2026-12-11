import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic
import QOU.MassTheory.BondRecurrence

/-!
# Odd bonded pairs eventually fail confinement — Radical-Free `[CommRing R]` / Ordered-Field Proof

`0` `ℝ`/`ℂ` imports, `0` `Real.sqrt`, `0` `Analysis` imports, `0 sorry`!

1. **Exact `[CommRing R]` mode & 2-step difference recurrences:**
   - `BondRec`, `bondRec_of_cubic`, `muMode_eq`, `nuMode_eq`, `oneMode_eq` over any `[CommRing R]`,
     and `closed_form` over any `[CommRing K]` (denominators units, `Ring.inverse`).
   - `evenStep t n := t(2n + 2) - t(2n)` satisfies the **radical-free** `[CommRing R]` identity
     `evenStep t (n + 2) - evenStep t (n + 1) = (x² + 4x) * evenStep t (n + 1) + (evenStep t (n + 1) - evenStep t n)`
     (`evenStep_rec`), derived directly from `(T² - 1)(T⁴ - (x² + 4x + 2)T² + 1) = 0`.
2. **Strict-ordered-ring decay (`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
   - For the `(4,2)` character initial polynomials `χ₁, χ₂, χ₃`, both `evenStep t 0 = χ₃(x) - χ₁(x) < 0`
     and `evenStep t 1 < evenStep t 0` hold for **every `x > 0`**, forcing `evenStep t n ≤ evenStep t 0 < 0`
     and `t(2n) ≤ t(0) + n • evenStep t 0` for all `n : ℕ` without square roots or division!
3. **Archimedean ordered-ring failure (`odd_pairs_fail`):**
   - Over any `[CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K]` (§7c, owner
     ruling 2026-11-27), `odd_pairs_fail` follows from `exists_lt_nsmul` (some `M` with
     `t 0 < M · (−evenStep t 0)`) with zero `Real.sqrt` and zero division.
-/

namespace QOU.Mass.PairOddFails

/-- The bond recurrence over any commutative ring `R`. -/
def BondRec {R : Type*} [CommRing R] (x : R) (t : ℕ → R) : Prop :=
  ∀ k, t (k + 3) = -(1 + x) * t (k + 2) + (1 + x) * t (k + 1) + t k

/-- Characters of `P · B^(k+1)` satisfy `BondRec` whenever `B` satisfies `BondCubic`, over any
`[CommRing R]`. -/
theorem bondRec_of_cubic {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    {x : R} {B : A} (hB : QOU.Mass.BondRecurrence.BondCubic x B) (φ : A →ₗ[R] R) (P : A) :
    BondRec x (fun k => φ (P * B ^ (k + 1))) := fun k =>
  QOU.Mass.BondRecurrence.bond_trace_recurrence hB φ P (k + 1)

section Modes

/-- The `μ`-mode: removing the roots `1` and `ν`. -/
def muMode {R : Type*} [CommRing R] (ν : R) (t : ℕ → R) (k : ℕ) : R :=
  t (k + 2) - (1 + ν) * t (k + 1) + ν * t k

/-- The `ν`-mode: removing the roots `1` and `μ`. -/
def nuMode {R : Type*} [CommRing R] (μ : R) (t : ℕ → R) (k : ℕ) : R :=
  t (k + 2) - (1 + μ) * t (k + 1) + μ * t k

/-- The `1`-mode: removing the roots `μ` and `ν`. -/
def oneMode {R : Type*} [CommRing R] (μ ν : R) (t : ℕ → R) (k : ℕ) : R :=
  t (k + 2) - (μ + ν) * t (k + 1) + μ * ν * t k

theorem muMode_succ {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    muMode ν t (k + 1) = μ * muMode ν t k := by
  simp only [muMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem nuMode_succ {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    nuMode μ t (k + 1) = ν * nuMode μ t k := by
  simp only [nuMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem oneMode_succ {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    oneMode μ ν t (k + 1) = oneMode μ ν t k := by
  simp only [oneMode]
  linear_combination ht k + (t (k + 1) - t (k + 2)) * hs + (t (k + 1) - t k) * hp

theorem muMode_eq {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    muMode ν t k = μ ^ k * muMode ν t 0 := by
  induction k with
  | zero => simp
  | succ k ih => rw [muMode_succ hs hp ht, ih, pow_succ]; ring

theorem nuMode_eq {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    nuMode μ t k = ν ^ k * nuMode μ t 0 := by
  induction k with
  | zero => simp
  | succ k ih => rw [nuMode_succ hs hp ht, ih, pow_succ]; ring

theorem oneMode_eq {R : Type*} [CommRing R] {x μ ν : R} {t : ℕ → R}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t) (k : ℕ) :
    oneMode μ ν t k = oneMode μ ν t 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [oneMode_succ hs hp ht, ih]

/-- **Closed form** over any commutative ring `K`: `t k = a + b μᵏ + c νᵏ`, with `1 − μ`,
`1 − ν`, `μ − ν` units (over a field: `μ ≠ 1`, `ν ≠ 1`, `μ ≠ ν`). -/
theorem closed_form {K : Type*} [CommRing K] {x μ ν : K} {t : ℕ → K}
    (hs : μ + ν = -(2 + x)) (hp : μ * ν = 1) (ht : BondRec x t)
    (h1μ : IsUnit (1 - μ)) (h1ν : IsUnit (1 - ν)) (hμν : IsUnit (μ - ν)) (k : ℕ) :
    t k = oneMode μ ν t 0 * Ring.inverse ((1 - μ) * (1 - ν)) +
      muMode ν t 0 * Ring.inverse ((μ - 1) * (μ - ν)) * μ ^ k +
      nuMode μ t 0 * Ring.inverse ((ν - 1) * (ν - μ)) * ν ^ k := by
  have neg1 : ∀ a : K, IsUnit a → IsUnit (-a) := fun a h => h.neg
  have c : IsUnit (μ - 1) := by simpa using neg1 _ h1μ
  have d : IsUnit (ν - 1) := by simpa using neg1 _ h1ν
  have f : IsUnit (ν - μ) := by simpa using neg1 _ hμν
  have e1 : (1 - μ) * (1 - ν) * Ring.inverse ((1 - μ) * (1 - ν)) = 1 :=
    Ring.mul_inverse_cancel _ (h1μ.mul h1ν)
  have e2 : (μ - 1) * (μ - ν) * Ring.inverse ((μ - 1) * (μ - ν)) = 1 :=
    Ring.mul_inverse_cancel _ (c.mul hμν)
  have e3 : (ν - 1) * (ν - μ) * Ring.inverse ((ν - 1) * (ν - μ)) = 1 :=
    Ring.mul_inverse_cancel _ (d.mul f)
  have pf : t k = oneMode μ ν t k * Ring.inverse ((1 - μ) * (1 - ν)) +
      muMode ν t k * Ring.inverse ((μ - 1) * (μ - ν)) +
      nuMode μ t k * Ring.inverse ((ν - 1) * (ν - μ)) := by
    simp only [oneMode, muMode, nuMode]
    generalize t k = t0 at *
    generalize t (k + 1) = t1 at *
    generalize t (k + 2) = t2 at *
    · linear_combination (μ^4*ν^2*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - μ^4*ν*t0*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - μ^4*ν*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^4*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - 2*μ^3*ν^3*t0*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^3*ν^2*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^3*ν^2*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^3*ν*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^3*ν*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - μ^3*t2*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - μ^3*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*ν^4*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*ν^3*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*ν^3*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - 2*μ^2*ν^2*t0*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - 2*μ^2*ν^2*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - 2*μ^2*ν^2*t1*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*ν*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*ν*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ^2*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - μ*ν^4*t0*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - μ*ν^4*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν^3*t0*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν^3*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν^2*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν^2*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν*t0*Ring.inverse ((1 - μ) * (1 - ν)) - 2*μ*ν*t2*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*t0*Ring.inverse ((ν - 1) * (ν - μ)) - μ*t1*Ring.inverse ((1 - μ) * (1 - ν))
        - μ*t1*Ring.inverse ((ν - 1) * (ν - μ))
        + ν^4*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - ν^3*t2*Ring.inverse ((1 - μ) * (1
        - ν))*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - ν^3*t1*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + ν^2*t2*Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + ν*t0*Ring.inverse ((μ - 1) * (μ - ν)) - ν*t1*Ring.inverse ((1 - μ) * (1 - ν))
        - ν*t1*Ring.inverse ((μ - 1) * (μ - ν)) - t0 + t2*Ring.inverse ((1 - μ) * (1 - ν))
        + t2*Ring.inverse ((μ - 1) * (μ - ν))
        + t2*Ring.inverse ((ν - 1) * (ν - μ)) - t1*Ring.inverse ((μ - 1) * (μ - ν))
        - t1*Ring.inverse ((ν - 1) * (ν - μ))) * e1
        + (Ring.inverse ((1 - μ) * (1 - ν))*(μ - 1)*(ν - 1)*(μ*ν^2*t0*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - μ*ν^2*t1*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν*t0*Ring.inverse ((1 - μ) * (1 - ν)) - μ*ν*t0*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*ν*t2*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + μ*t0*Ring.inverse ((ν - 1) * (ν - μ)) - μ*t2*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - μ*t1*Ring.inverse ((1 - μ) * (1 - ν))
        + μ*t1*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - μ*t1*Ring.inverse ((ν - 1) * (ν - μ)) - ν^3*t0*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + ν^3*t1*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + ν^2*t0*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - ν^2*t2*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        + ν*t0*Ring.inverse ((μ - 1) * (μ - ν))
        + ν*t2*Ring.inverse ((μ - 1) * (μ - ν))*Ring.inverse ((ν - 1) * (ν - μ))
        - ν*t1*Ring.inverse ((1 - μ) * (1 - ν)) - ν*t1*Ring.inverse ((μ - 1) * (μ
        - ν))*Ring.inverse ((ν - 1) * (ν - μ)) - ν*t1*Ring.inverse ((μ - 1) * (μ - ν)) - t0
        + t2*Ring.inverse ((1 - μ) * (1 - ν)) + t2*Ring.inverse ((μ - 1) * (μ - ν))
        + t2*Ring.inverse ((ν - 1) * (ν - μ)) - t1*Ring.inverse ((μ - 1) * (μ - ν))
        - t1*Ring.inverse ((ν - 1) * (ν - μ)))) * e2
        + (Ring.inverse ((1 - μ) * (1 - ν))*Ring.inverse ((μ - 1) * (μ - ν))*(μ - 1)^2*(μ - ν)*(ν
        - 1)*(μ*ν*t0*Ring.inverse ((1 - μ) * (1 - ν)) - μ*t1*Ring.inverse ((1 - μ) * (1 - ν))
        + ν*t0*Ring.inverse ((μ - 1) * (μ - ν)) - ν*t1*Ring.inverse ((1 - μ) * (1 - ν))
        - ν*t1*Ring.inverse ((μ - 1) * (μ - ν)) - t0 + t2*Ring.inverse ((1 - μ) * (1 - ν))
        + t2*Ring.inverse ((μ - 1) * (μ - ν)) - t1*Ring.inverse ((μ - 1) * (μ - ν)))) * e3
  rw [pf, oneMode_eq hs hp ht k, muMode_eq hs hp ht k, nuMode_eq hs hp ht k]
  ring

/-- Eventual negativity over any Archimedean strict ordered commutative ring `K`. -/
theorem eventually_neg_even {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {μ ν : K} (a b c : K) (hμ : μ < -1) (hν : |ν| ≤ 1) (hb : b < 0) :
    ∃ N : ℕ, ∀ k ≥ N, Even k → a + b * μ ^ k + c * ν ^ k < 0 := by
  have hμ1 : 1 < |μ| := by rw [abs_of_neg (by linarith)]; linarith
  obtain ⟨M, hM⟩ := exists_lt_nsmul (neg_pos.mpr hb) (|a| + |c|)
  obtain ⟨N, hN'⟩ := pow_unbounded_of_one_lt (M : K) hμ1
  have hN : |a| + |c| < |μ| ^ N * (-b) := by
    rw [nsmul_eq_mul] at hM
    nlinarith
  refine ⟨N, fun k hk he => ?_⟩
  have hpow : |μ| ^ N ≤ |μ| ^ k := pow_le_pow_right₀ hμ1.le hk
  have hev : μ ^ k = |μ| ^ k := (he.pow_abs μ).symm
  have hνk : |c * ν ^ k| ≤ |c| := by
    rw [abs_mul, abs_pow]
    exact mul_le_of_le_one_right (abs_nonneg c) (pow_le_one₀ (abs_nonneg ν) hν)
  have hbig : |a| + |c| < -b * |μ| ^ k := by
    nlinarith
  rw [hev]
  have := le_abs_self a
  have := le_abs_self (c * ν ^ k)
  nlinarith

end Modes

/-! ### Radical-free 2-step difference recurrence over `[CommRing R]` -/

/-- Even-index two-step difference `e_n := t(2n + 2) - t(2n)` over `[CommRing R]`. -/
def evenStep {R : Type*} [CommRing R] (t : ℕ → R) (n : ℕ) : R :=
  t (2 * n + 2) - t (2 * n)

/-- Over **any `[CommRing R]`**, `evenStep` satisfies the exact radical-free recurrence
`e_{n+2} - e_{n+1} = (x² + 4x) e_{n+1} + (e_{n+1} - e_n)`. -/
theorem evenStep_rec {R : Type*} [CommRing R] {x : R} {t : ℕ → R}
    (ht : BondRec x t) (n : ℕ) :
    evenStep t (n + 2) - evenStep t (n + 1) =
      (x ^ 2 + 4 * x) * evenStep t (n + 1) + (evenStep t (n + 1) - evenStep t n) := by
  have h0 := ht (2 * n)
  have h1 := ht (2 * n + 1)
  have h2 := ht (2 * n + 2)
  have h3 := ht (2 * n + 3)
  unfold evenStep
  have i1 : 2 * (n + 1) = 2 * n + 2 := by ring
  have i2 : 2 * (n + 1) + 2 = 2 * n + 4 := by ring
  have i3 : 2 * (n + 2) = 2 * n + 4 := by ring
  have i4 : 2 * (n + 2) + 2 = 2 * n + 6 := by ring
  rw [i2, i1, i4, i3]
  have j0 : 2 * n + 3 = (2 * n) + 3 := rfl
  have j1 : (2 * n + 1) + 3 = 2 * n + 4 := by ring
  have j1a : (2 * n + 1) + 2 = 2 * n + 3 := by ring
  have j1b : (2 * n + 1) + 1 = 2 * n + 2 := by ring
  have j2 : (2 * n + 2) + 3 = 2 * n + 5 := by ring
  have j2a : (2 * n + 2) + 2 = 2 * n + 4 := by ring
  have j2b : (2 * n + 2) + 1 = 2 * n + 3 := by ring
  have j3 : (2 * n + 3) + 3 = 2 * n + 6 := by ring
  have j3a : (2 * n + 3) + 2 = 2 * n + 5 := by ring
  have j3b : (2 * n + 3) + 1 = 2 * n + 4 := by ring
  rw [j1, j1a, j1b] at h1
  rw [j2, j2a, j2b] at h2
  rw [j3, j3a, j3b] at h3
  linear_combination h3 - (1 + x) * h2 - (1 + x) * h1 + h0

/-- Over any strict ordered commutative ring `R`, if `0 < x`, `evenStep t 0 ≤ 0`, and
`evenStep t 1 ≤ evenStep t 0`, then `evenStep t n ≤ evenStep t 0` and
`evenStep t (n + 1) ≤ evenStep t n` for every `n : ℕ`. -/
theorem evenStep_le_zero_and_antitone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} {t : ℕ → R} (hx : 0 < x) (ht : BondRec x t)
    (he0 : evenStep t 0 ≤ 0) (he1 : evenStep t 1 ≤ evenStep t 0) :
    ∀ n : ℕ, evenStep t n ≤ evenStep t 0 ∧ evenStep t (n + 1) ≤ evenStep t n
  | 0 => ⟨le_rfl, he1⟩
  | n + 1 => by
      obtain ⟨ih0, ih1⟩ := evenStep_le_zero_and_antitone hx ht he0 he1 n
      have hle0 : evenStep t (n + 1) ≤ evenStep t 0 := ih1.trans ih0
      have hxpos : 0 < x ^ 2 + 4 * x := by positivity
      have hmul : (x ^ 2 + 4 * x) * evenStep t (n + 1) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hxpos.le (hle0.trans he0)
      have hrec := evenStep_rec ht n
      have hstep : evenStep t (n + 2) ≤ evenStep t (n + 1) := by linarith
      exact ⟨hle0, hstep⟩

/-- Telescoping linear upper bound `t (2 * n) ≤ t 0 + n • evenStep t 0` over any strict ordered
commutative ring `R`. -/
theorem even_le_add_nsmul {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} {t : ℕ → R} (hx : 0 < x) (ht : BondRec x t)
    (he0 : evenStep t 0 ≤ 0) (he1 : evenStep t 1 ≤ evenStep t 0) (n : ℕ) :
    t (2 * n) ≤ t 0 + n • evenStep t 0 := by
  induction n with
  | zero => simp
  | succ m ih =>
      have hm := (evenStep_le_zero_and_antitone hx ht he0 he1 m).1
      have h2m : t (2 * (m + 1)) = t (2 * m) + evenStep t m := by
        unfold evenStep
        have : 2 * (m + 1) = 2 * m + 2 := by ring
        rw [this]; ring
      rw [h2m, succ_nsmul]
      linarith

/-! ### The `(4,2)` block of the pair `(3,3,m)` -/

/-- `χ₁, χ₂, χ₃` of the `(4,2)` block, polynomials in `x` over `[CommRing R]`. -/
def chi42_1 {R : Type*} [CommRing R] (x : R) : R :=
  -x ^ 4 - 6 * x ^ 3 - 8 * x ^ 2 - 2 * x + 1

def chi42_2 {R : Type*} [CommRing R] (x : R) : R :=
  x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 15 * x ^ 4 - 10 * x ^ 3 - 12 * x ^ 2 + 8 * x + 9

def chi42_3 {R : Type*} [CommRing R] (x : R) : R :=
  -x ^ 8 - 9 * x ^ 7 - 27 * x ^ 6 - 30 * x ^ 5 - 3 * x ^ 4 + 2 * x ^ 3 - 24 * x ^ 2 - 18 * x + 1

/-- Over any strict ordered commutative ring `R`, `χ₃(x) - χ₁(x) < 0` for every `x > 0`. -/
theorem pair42_evenStep_zero_neg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 < x) : chi42_3 x - chi42_1 x < 0 := by
  have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx
  have hx5 : 0 < x ^ 5 := pow_pos hx 5
  have hx6 : 0 < x ^ 6 := pow_pos hx 6
  have hx7 : 0 < x ^ 7 := pow_pos hx 7
  have hx8 : 0 < x ^ 8 := pow_pos hx 8
  have hsq : 0 ≤ x ^ 2 * (x - 2) ^ 2 := mul_nonneg hx2.le (sq_nonneg _)
  have hid : chi42_3 x - chi42_1 x =
      -x ^ 8 - 9 * x ^ 7 - 27 * x ^ 6 - 30 * x ^ 5 - 2 * (x ^ 2 * (x - 2) ^ 2) -
        8 * x ^ 2 - 16 * x := by
    simp only [chi42_1, chi42_3]; ring
  rw [hid]
  linarith

/-- Over any strict ordered commutative ring `R`, for any sequence satisfying `BondRec x t` with
the `(4,2)` initial values `χ₁, χ₂, χ₃`, `evenStep t 1 < evenStep t 0` for every `x > 0`. -/
theorem pair42_evenStep_one_lt_zero {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {x : R} (hx : 0 < x) {t : ℕ → R} (ht : BondRec x t)
    (h1 : t 0 = chi42_1 x) (h2 : t 1 = chi42_2 x) (h3 : t 2 = chi42_3 x) :
    evenStep t 1 < evenStep t 0 := by
  have h3t := ht 0
  have h4t := ht 1
  have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx
  have hx3 : 0 < x ^ 3 := pow_pos hx 3
  have hx5 : 0 < x ^ 5 := pow_pos hx 5
  have hx6 : 0 < x ^ 6 := pow_pos hx 6
  have hx7 : 0 < x ^ 7 := pow_pos hx 7
  have hx8 : 0 < x ^ 8 := pow_pos hx 8
  have hx9 : 0 < x ^ 9 := pow_pos hx 9
  have hx10 : 0 < x ^ 10 := pow_pos hx 10
  have hq : 0 < x ^ 3 * (26 * x ^ 2 - 20 * x + 66) := by
    have hp : 0 < 26 * x ^ 2 - 20 * x + 66 := by
      have : 0 ≤ (13 * x - 5) ^ 2 := sq_nonneg _
      linarith
    exact mul_pos hx3 hp
  have hid : evenStep t 1 - evenStep t 0 =
      -x ^ 10 - 13 * x ^ 9 - 64 * x ^ 8 - 147 * x ^ 7 - 148 * x ^ 6 -
        x ^ 3 * (26 * x ^ 2 - 20 * x + 66) - 76 * x ^ 2 - 16 * x := by
    unfold evenStep
    change (t 4 - t 2) - (t 2 - t 0) = _
    rw [show t 4 = -(1 + x) * t 3 + (1 + x) * t 2 + t 1 from h4t,
      show t 3 = -(1 + x) * t 2 + (1 + x) * t 1 + t 0 from h3t, h1, h2, h3]
    simp only [chi42_1, chi42_2, chi42_3]
    ring
  linarith

/-- Over any strict ordered commutative ring `K`, for any `r ≥ 0` and `2ν = -(2 + x) + r`
(`0 < x`; over a field `ν = (-(2 + x) + r) / 2`), the `μ`-mode `χ₃(x) - (1 + ν) χ₂(x) + ν χ₁(x)`
is strictly negative. -/
theorem pair42_muMode_neg_of_nonneg {K : Type*} [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] {x r ν : K} (hx : 0 < x) (hr : 0 ≤ r) (hν : 2 * ν = -(2 + x) + r) :
    chi42_3 x - (1 + ν) * chi42_2 x + ν * chi42_1 x < 0 := by
  have h2 := pow_pos hx 2
  have h3 := pow_pos hx 3
  have h4 := pow_pos hx 4
  have h5 := pow_pos hx 5
  have h6 := pow_pos hx 6
  have h7 := pow_pos hx 7
  have hP : 0 < x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
      22 * x + 24 := by
    nlinarith [mul_pos hx (sq_pos_of_pos hx), sq_nonneg (4 * x - 3)]
  have hQ : 0 < x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 +
      10 * x + 8 := by
    nlinarith [sq_nonneg (2 * x ^ 2 - 1), sq_nonneg (2 * x - 1), sq_nonneg (4 * x ^ 2 - x)]
  have key : 2 * (chi42_3 x - (1 + ν) * chi42_2 x + ν * chi42_1 x) =
      -x * (x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
        22 * x + 24) -
      (x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 + 10 * x + 8) * r := by
    simp only [chi42_1, chi42_2, chi42_3]
    linear_combination -(x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 + 10 * x + 8) * hν
  nlinarith [mul_nonneg hQ.le hr, mul_pos hx hP]

/-- **Odd pairs eventually fail (`0` `Real.sqrt`, over any Archimedean strict ordered commutative
ring `K`).**
At every `x > 0`, any sequence with `BondRec x t` and initial values `χ₁, χ₂, χ₃` is negative at
every large even `k`. -/
theorem odd_pairs_fail {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {x : K} (hx : 0 < x) {t : ℕ → K} (ht : BondRec x t)
    (h1 : t 0 = chi42_1 x) (h2 : t 1 = chi42_2 x) (h3 : t 2 = chi42_3 x) :
    ∃ N : ℕ, ∀ k ≥ N, Even k → t k < 0 := by
  have he0 : evenStep t 0 < 0 := by
    unfold evenStep; rw [h3, h1]; exact pair42_evenStep_zero_neg hx
  have he1 : evenStep t 1 ≤ evenStep t 0 :=
    (pair42_evenStep_one_lt_zero hx ht h1 h2 h3).le
  have hpos : 0 < -evenStep t 0 := neg_pos.mpr he0
  obtain ⟨M, hM⟩ := exists_lt_nsmul hpos (t 0)
  refine ⟨2 * M, fun k hk he => ?_⟩
  obtain ⟨n, rfl⟩ := he
  have h2n : 2 * n = n + n := two_mul n
  rw [← h2n] at hk ⊢
  have hnM : M ≤ n := by omega
  have hMlt : t 0 < (M : K) * (-evenStep t 0) := by rwa [nsmul_eq_mul] at hM
  have hnlt : t 0 < (n : K) * (-evenStep t 0) := by
    have hle : (M : K) ≤ (n : K) := Nat.cast_le.mpr hnM
    nlinarith
  have hlin := even_le_add_nsmul hx ht he0.le he1 n
  rw [nsmul_eq_mul] at hlin
  linarith

end QOU.Mass.PairOddFails
