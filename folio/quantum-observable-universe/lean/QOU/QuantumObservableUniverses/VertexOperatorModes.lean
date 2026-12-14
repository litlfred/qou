import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.DirectSum.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# Modes of the vertex operator, through the conditional expectation

`def:vertex-operator`, re-typed (owner card 2026-12-10, *"Re-type via E_n (Recommended)"*).
Level `n` of the Hecke tower is an algebra `B = H_n`, level `n + 1` an algebra `A = H_{n+1}`,
with the inclusion `ι : B → A` and the new-strand generator `s = σ_n ∈ A`, which satisfies the
Hecke quadratic `s² = h s + 1` (`h = q − q⁻¹`). The Markov trace is read through a
**conditional expectation** `E : A → B`: an additive, `k`-homogeneous map that is a
`B`-bimodule map,
`E (ι x · a · ι y) = x · E a · y` (the same input as `MathlibExt.Electrical.MarkovKron`).

The `m`-th mode of a state `a ∈ A` is the operator

  `a_m : B → B,  x ↦ E (a · s^m · ι x)`.

The old formula `a_m = tr_M (Ř_(a) z^m)` was a scalar (a trace), not an element of `End V`;
it is the trace of the new mode at the vacuum (`trace_mode_one`).

## Results

* `mode_apply`, `mode_add`: the defining formula; each mode is additive.
* `mode_mul_right`: every mode is a right `B`-module map, `a_m (x y) = a_m (x) · y`. The modes
  are operators on the level-`n` carrier; nothing makes them commute with left multiplication.
* `mode_recurrence`: `a_{m+2} = h • a_{m+1} + a_m`, from the Hecke quadratic (pointwise).
* `mode_eq_comb`: every mode is a `k`-combination of the two channel modes,
  `a_m = F_m • a_1 + G_m • a_0`, with `F`, `G` the balanced sequences of `h`
  (`F₀ = 0, F₁ = 1`, `G₀ = 1, G₁ = 0`, both `X_{m+2} = h X_{m+1} + X_m`).
* `mode_old_state`: for a state `a = ι b` from the level below, `a_m x = b · E (s^m) · x`;
  with the Markov property `E s = z`, `a_1 x = z • (b x)` (`mode_one_old_state`).
* `trace_mode_one`: if `tr_A = tr_B ∘ E`, then `tr_A (a s^m) = tr_B (a_m 1)`.
* `HeckeTower`, `HeckeTower.V`: the graded state space `V = ⊕_{n ≥ 0} V_n` with `V_n = H_n`
  (owner card 2026-12-10, *"Yes, V := ⊕ H_n (Recommended)"*): levels, inclusions `ι`, new-strand
  generators, conditional expectations. `HeckeTower.levelMode` is the mode of a state of
  `V_{n+1}` acting on `V_n`; `HeckeTower.translation` is `T = L_{-1} = ι`.
  `HeckeTower.levelMode_mul_right` and `HeckeTower.levelMode_eq_comb` are the results above on
  every level of the tower.

Modes are indexed by `m : ℕ`. A mode with `m < 0` is not a separate declaration: in the Hecke
algebra `σ_n⁻¹ = σ_n - h`, so every negative power of `σ_n` is a polynomial in `σ_n` and every
negative mode is a combination of `a_1` and `a_0`, as `mode_eq_comb` gives for `m ≥ 0`.

Over a commutative ring `k`; no inverse is used. Nothing here fixes `q`, `h` or `z`.

## What is NOT claimed

* The existence of `E` for the Hecke tower at general rank (it is an input, as in
  `MathlibExt.Electrical.MarkovKron`).
* The `z`-dependence of a Baxterised `Ř(z)`: the mode index `m` is the power of the new-strand
  generator `s`, which is what the contour coefficient of `Ř_(a) z^m` picks out.
-/

namespace QOU.QuantumObservableUniverses.VertexOperatorModes

variable {k A B : Type*} [CommRing k] [Ring A] [Ring B] [Algebra k A] [Algebra k B]

/-- The `m`-th mode of the state `a ∈ A` at level `n`: `x ↦ E (a · s^m · ι x)`. `E` is an
additive map; its `k`-homogeneity is a hypothesis where it is used. -/
def mode (ι : B →ₐ[k] A) (E : A →+ B) (s a : A) (m : ℕ) (x : B) : B :=
  E (a * s ^ m * ι x)

variable (ι : B →ₐ[k] A) (E : A →+ B) (s a : A)

theorem mode_apply (m : ℕ) (x : B) : mode ι E s a m x = E (a * s ^ m * ι x) := rfl

/-- Each mode is additive. -/
theorem mode_add (m : ℕ) (x y : B) : mode ι E s a m (x + y) = mode ι E s a m x + mode ι E s a m y := by
  simp only [mode_apply, map_add, mul_add]

/-- **Each mode is a right `B`-module map** (bimodule property of `E` with left factor `1`). -/
theorem mode_mul_right (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (m : ℕ) (x y : B) : mode ι E s a m (x * y) = mode ι E s a m x * y := by
  have h := hbim 1 y (a * s ^ m * ι x)
  simp only [map_one, one_mul] at h
  have hm : ι (x * y) = ι x * ι y := map_mul ι x y
  rw [mode_apply, mode_apply, hm, ← mul_assoc, h]

/-- **Two-term recurrence of the modes** from the Hecke quadratic `s² = h s + 1`. -/
theorem mode_recurrence (hE : ∀ (c : k) (y : A), E (c • y) = c • E y)
    (h : k) (hs : s ^ 2 = h • s + 1) (m : ℕ) (x : B) :
    mode ι E s a (m + 2) x = h • mode ι E s a (m + 1) x + mode ι E s a m x := by
  have e : a * s ^ (m + 2) * ι x = h • (a * s ^ (m + 1) * ι x) + a * s ^ m * ι x := by
    rw [pow_add, hs, pow_succ]
    simp only [mul_add, add_mul, mul_one, mul_smul_comm, smul_mul_assoc, mul_assoc]
  rw [mode_apply, e, map_add, hE, mode_apply, mode_apply]

/-- Balanced sequences of `h`: `F₀ = 0, F₁ = 1`, `G₀ = 1, G₁ = 0`, `X_{m+2} = h X_{m+1} + X_m`. -/
def balF (h : k) : ℕ → k
  | 0 => 0
  | 1 => 1
  | m + 2 => h * balF h (m + 1) + balF h m

/-- The companion balanced sequence, `G₀ = 1`, `G₁ = 0`. -/
def balG (h : k) : ℕ → k
  | 0 => 1
  | 1 => 0
  | m + 2 => h * balG h (m + 1) + balG h m

/-- **Two channels generate every mode**: `a_m x = F_m • a_1 x + G_m • a_0 x`. -/
theorem mode_eq_comb (hE : ∀ (c : k) (y : A), E (c • y) = c • E y)
    (h : k) (hs : s ^ 2 = h • s + 1) (x : B) :
    ∀ m : ℕ, mode ι E s a m x = balF h m • mode ι E s a 1 x + balG h m • mode ι E s a 0 x
  | 0 => by simp [balF, balG]
  | 1 => by simp [balF, balG]
  | m + 2 => by
    rw [mode_recurrence ι E s a hE h hs m x, mode_eq_comb hE h hs x (m + 1),
      mode_eq_comb hE h hs x m]
    simp only [balF, balG, smul_add, smul_smul, add_smul]
    abel

/-- **States from the level below.** For `a = ι b`, `a_m x = b · E (s^m) · x`. -/
theorem mode_old_state (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (b : B) (m : ℕ) (x : B) : mode ι E s (ι b) m x = b * E (s ^ m) * x := by
  rw [mode_apply, hbim]

/-- With the Markov property `E s = z · 1`, the first mode of an old state is `z • (b x)`:
on states from the level below the mode collapses to a scalar times left multiplication. -/
theorem mode_one_old_state (hbim : ∀ (x y : B) (c : A), E (ι x * c * ι y) = x * E c * y)
    (z : k) (hz : E s = algebraMap k B z) (b x : B) :
    mode ι E s (ι b) 1 x = z • (b * x) := by
  rw [mode_old_state ι E s hbim, pow_one, hz, Algebra.smul_def, ← Algebra.commutes z b,
    mul_assoc]

/-- **The old scalar is the trace of the new mode at the vacuum.** If `tr_A = tr_B ∘ E`, then
`tr_A (a s^m) = tr_B (a_m 1)`. -/
theorem trace_mode_one (trA : A → k) (trB : B → k) (htr : ∀ c, trA c = trB (E c))
    (m : ℕ) : trA (a * s ^ m) = trB (mode ι E s a m 1) := by
  rw [mode_apply, map_one, mul_one, htr]

/-! ## The graded state space `V = ⊕_n H_n` -/

universe w

/-- **The graded state space of the vertex operator algebra**, `V = ⊕_{n ≥ 0} V_n` with
`V_n = H n`, the Hecke tower: each level is a `k`-algebra, `ι n` adds a strand, `s n ∈ H (n + 1)`
is the generator on the new strand with Hecke quadratic `s² = h s + 1` (`h = q − q⁻¹`), and
`E n : H (n + 1) → H n` is the conditional expectation, a `k`-homogeneous `H n`-bimodule map. -/
structure HeckeTower (k : Type*) [CommRing k] where
  /-- Level `n` of the tower, `V_n = H_n`. -/
  H : ℕ → Type w
  /-- Each level is a ring. -/
  [ring : ∀ n, Ring (H n)]
  /-- Each level is a `k`-algebra. -/
  [alg : ∀ n, Algebra k (H n)]
  /-- The inclusion `H_n → H_{n+1}` (add a strand). -/
  ι : ∀ n, H n →ₐ[k] H (n + 1)
  /-- The generator `σ_n` on the new strand. -/
  s : ∀ n, H (n + 1)
  /-- The conditional expectation `E_n : H_{n+1} → H_n`. -/
  E : ∀ n, H (n + 1) →+ H n
  /-- The Hecke parameter `h = q − q⁻¹`. -/
  h : k
  /-- The Hecke quadratic on every level. -/
  hecke : ∀ n, s n ^ 2 = h • s n + 1
  /-- `E_n` is an `H_n`-bimodule map. -/
  bimod : ∀ n (x y : H n) (c : H (n + 1)), E n (ι n x * c * ι n y) = x * E n c * y
  /-- `E_n` is `k`-homogeneous. -/
  homog : ∀ n (c : k) (y : H (n + 1)), E n (c • y) = c • E n y

attribute [instance] HeckeTower.ring HeckeTower.alg

namespace HeckeTower

variable {k : Type*} [CommRing k] (T : HeckeTower.{w} k)

/-- The graded state space `V = ⊕_n V_n`, `V_n = H_n`. -/
abbrev V : Type w := DirectSum ℕ fun n => T.H n

/-- The level `V_n` sits in `V` as its degree-`n` summand (conformal weight `n`). -/
def ofLevel (n : ℕ) : T.H n →+ T.V := DirectSum.of (fun n => T.H n) n

/-- The `m`-th mode of a state `a ∈ V_{n+1}`, an operator on the level `V_n`. -/
def levelMode (n : ℕ) (a : T.H (n + 1)) (m : ℕ) : T.H n → T.H n :=
  mode (T.ι n) (T.E n) (T.s n) a m

/-- The translation operator `T = L_{-1} = ι : V_n → V_{n+1}`. -/
def translation (n : ℕ) : T.H n →ₐ[k] T.H (n + 1) := T.ι n

/-- On every level, each mode is a right `H_n`-module map. -/
theorem levelMode_mul_right (n : ℕ) (a : T.H (n + 1)) (m : ℕ) (x y : T.H n) :
    T.levelMode n a m (x * y) = T.levelMode n a m x * y :=
  mode_mul_right (T.ι n) (T.E n) (T.s n) a (T.bimod n) m x y

/-- On every level, every mode is a combination of the two channel modes `a_1`, `a_0`. -/
theorem levelMode_eq_comb (n : ℕ) (a : T.H (n + 1)) (x : T.H n) (m : ℕ) :
    T.levelMode n a m x =
      balF T.h m • T.levelMode n a 1 x + balG T.h m • T.levelMode n a 0 x :=
  mode_eq_comb (T.ι n) (T.E n) (T.s n) a (T.homog n) T.h (T.hecke n) x m

end HeckeTower

end QOU.QuantumObservableUniverses.VertexOperatorModes
