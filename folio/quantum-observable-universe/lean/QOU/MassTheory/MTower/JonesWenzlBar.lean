import HeckeTemperleyLieb.MarkovTraceOnHecke
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# Every Jones–Wenzl projector is bar-invariant

Front F8d (epic `qou-mfx2`). The paper's bar-covariance argument proves that the Temperley–Lieb
generator `e = q − σ` is bar-invariant (`QOU.MTower.BarCovariance.bar_tl_generator`, PR #10541) and
then argues in prose, by uniqueness, that every Jones–Wenzl projector `P_k` is bar-invariant. This
file proves it.

**Setting.** `R` is a commutative ring with a unit `q`, and `θ : R →+* R` is the bar on scalars,
`θ q = q⁻¹` (so `θ q⁻¹ = q`). `A` is an `R`-algebra (the Hecke or Temperley–Lieb tower) with a ring
endomorphism `β : A →+* A` that is `θ`-semilinear (`β (r • a) = θ r • β a`) and sends each generator
to its inverse, `β σ_i = σ_i − h` with `h = q − q⁻¹`. The Wenzl recursion
`P_{k+1} = P_k − ([k]/[k+1]) P_k e_k P_k`, `e_k = q − σ_k` (generators from `1`; in Lean from `0`)
divides by the balanced integers `[k+1]`. These are **not** units of the ground ring
`ℤ[q^{±1}, (q−1)⁻¹, (q²+1)⁻¹]` (`[3] = 0` at `ℤ/13`, `q = 4`), so the theorem is stated over any `R` in
which they are units: the localisation of the ground ring at all `[k+1]`, or the field `ℚ(q)`. The
units enter as data `u k` with `↑(u k) = [k+1]`.

* `bar_e`: `β e_k = e_k` (the corpus `bar_tl_generator`, restated for `β`).
* `theta_bal`: `θ [n] = [n]` (symmetric `q`-integers are bar-invariant).
* `theta_ratio`: `θ ([k]/[k+1]) = [k]/[k+1]`.
* **`bar_jw`**: `β P_k = P_k` for every `k`.
* `bar_isJonesWenzl`: `β` carries every `QOU.Machinery.JonesWenzlProjector` to one (the defining
  relations `p (q − σ_i) = 0 = (q − σ_i) p` are bar-stable). This is the statement the prose
  uniqueness argument uses; uniqueness itself is not formalised here.

No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.JonesWenzlBar

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- Balanced `q`-integers in `t = [2]`: `[0] = 0`, `[1] = 1`, `[n+2] = t[n+1] − [n]`. -/
def bal (t : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => t * bal t (n + 1) - bal t n

/-- The data of the bar: `θ` on scalars and `β` on the algebra, compatible, with `θ q = q⁻¹`,
`θ q⁻¹ = q` and `β σ_i = σ_i − h`. -/
structure BarData (q qi : R) (σ : ℕ → A) where
  θ : R →+* R
  β : A →+* A
  theta_q : θ q = qi
  theta_qi : θ qi = q
  semilinear : ∀ (r : R) (a : A), β (r • a) = θ r • β a
  beta_sigma : ∀ i, β (σ i) = σ i - (q - qi) • (1 : A)

/-- The Temperley–Lieb generator `e_i = q − σ_i`. -/
def tlGen (q : R) (σ : ℕ → A) (i : ℕ) : A := q • (1 : A) - σ i

variable {q qi : R} {σ : ℕ → A}

theorem beta_one (D : BarData q qi σ) : D.β 1 = 1 := map_one D.β

/-- `β e_i = e_i`. -/
theorem bar_e (D : BarData q qi σ) (i : ℕ) : D.β (tlGen q σ i) = tlGen q σ i := by
  unfold tlGen
  rw [map_sub, D.semilinear, beta_one, D.beta_sigma, D.theta_q]
  module

/-- `θ [2] = [2]`. -/
theorem theta_two (D : BarData q qi σ) : D.θ (q + qi) = q + qi := by
  rw [map_add, D.theta_q, D.theta_qi, add_comm]

/-- Symmetric `q`-integers are bar-invariant: `θ [n] = [n]`. -/
theorem theta_bal (D : BarData q qi σ) (n : ℕ) : D.θ (bal (q + qi) n) = bal (q + qi) n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [bal]
    | 1, _ => simp [bal]
    | n + 2, ih =>
      simp only [bal, map_sub, map_mul, theta_two D, ih (n + 1) (by omega), ih n (by omega)]

/-- The Wenzl coefficient `c_k = [k]/[k+1]`, with `u k` the unit `[k+1]`. -/
def coeff (u : ℕ → Rˣ) (k : ℕ) : R := bal (q + qi) k * ((u k)⁻¹ : Rˣ)

/-- `θ c_k = c_k`. -/
theorem theta_ratio (D : BarData q qi σ) (u : ℕ → Rˣ)
    (hu : ∀ k, (u k : R) = bal (q + qi) (k + 1)) (k : ℕ) :
    D.θ (coeff (q := q) (qi := qi) u k) = coeff (q := q) (qi := qi) u k := by
  unfold coeff
  rw [map_mul, theta_bal D]
  congr 1
  -- θ maps the unit `[k+1]` to itself, hence its inverse too
  have hfix : Units.map (D.θ : R →* R) (u k) = u k := by
    ext; simp [hu, theta_bal D]
  have := congrArg (fun v : Rˣ => ((v⁻¹ : Rˣ) : R)) hfix
  simpa [Units.coe_map_inv] using this

/-- The Jones–Wenzl projectors by the Wenzl recursion. With the generators indexed from `0`
(`σ 0` the first crossing), `P_{k+1} = P_k − ([k]/[k+1]) P_k e_{k−1} P_k`; the `k = 0` step has
coefficient `[0] = 0`, so `P₁ = P₀ = 1`, `P₂ = 1 − ([1]/[2]) e₀`, and so on. -/
def jw (u : ℕ → Rˣ) : ℕ → A
  | 0 => 1
  | k + 1 => jw u k - coeff (q := q) (qi := qi) u k • (jw u k * tlGen q σ (k - 1) * jw u k)

/-- **Every Jones–Wenzl projector is bar-invariant:** `β P_k = P_k`. -/
theorem bar_jw (D : BarData q qi σ) (u : ℕ → Rˣ)
    (hu : ∀ k, (u k : R) = bal (q + qi) (k + 1)) (k : ℕ) :
    D.β (jw (q := q) (qi := qi) (σ := σ) u k) = jw (q := q) (qi := qi) (σ := σ) u k := by
  induction k with
  | zero => simp [jw]
  | succ k ih =>
    simp only [jw]
    rw [map_sub, D.semilinear, map_mul, map_mul, ih, bar_e D, theta_ratio D u hu]

/-- `β` carries every Jones–Wenzl projector (in the corpus's defining sense) to one. -/
theorem bar_isJonesWenzl (D : BarData q qi σ) (hinj : Function.Injective D.β) (n : ℕ) (p : A)
    (hp : QOU.Machinery.JonesWenzlProjector R A q σ n p) :
    QOU.Machinery.JonesWenzlProjector R A q σ n (D.β p) := by
  have he : ∀ i, D.β (q • (1 : A) - σ i) = q • (1 : A) - σ i := fun i => bar_e D i
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [← map_mul, hp.idempotent]
  · intro h0
    apply hp.ne_zero
    exact hinj (by rw [h0, map_zero])
  · intro i hi
    rw [← he i, ← map_mul, hp.kill_right i hi, map_zero]
  · intro i hi
    rw [← he i, ← map_mul, hp.kill_left i hi, map_zero]

end QOU.MTower.JonesWenzlBar
