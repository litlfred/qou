import QOU.PreTranscription.T2TwistScalars
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# Stage `T2`: the `sl₂` Casimir is central, the twist exponent, the order-1 jet `Ω = 4 J₁·J₂`
(candidate, scope (a), nothing wired; no `sorry`, no axioms beyond Mathlib; ring identities only,
no module, no empirical input)

`K = 2ef + 2fe + h²` is the **doubled** quadratic Casimir `2C`, `C = ef + fe + h²/2`.

* `Sl2Rel`, `casimir_commutes_e/f/h` — `K` is central in any ring with `[e,f]=h`, `[h,e]=2e`,
  `[h,f]=−2f`.
* `casimir_diag` — for two commuting copies, the diagonal triple has
  `K(Δ) = K₁ + K₂ + 2Ω`, `Ω = 2 e₁f₂ + 2 f₁e₂ + h₁h₂` (the order-1 jet, `= 4 J₁·J₂`).
* The VALUE `K = a(a+2)` is not computed on a module here: for natural `a` it is the content-sum
  Casimir of `T2SchurWeylK` (Schur–Weyl, `QOU.Core.SchurWeylCasimirContent`).
* `theta_add` — the exponent form `θ_a = u^{a(a+2)}` (`u² = q`): `θ_{a+b} = θ_a θ_b u^{2ab}`, and
  `theta_even`: `θ_{2j} = q^{2j(j+1)}`.
* `top_monodromy` — **Conditional** (`Sl2CasimirTwist`, no instance): the monodromy on the top
  summand `V_{a+b} ⊂ V_a ⊗ V_b` is `u^{2ab} = q^{ab}`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T2Sl2Casimir

/-! ### Abstract: the Casimir is central -/

section Abstract

variable {A : Type*} [Ring A]

/-- Doubled quadratic Casimir `K = 2ef + 2fe + h²`. -/
def K (e f h : A) : A := 2 * (e * f) + 2 * (f * e) + h * h

/-- The `sl₂` relations: `ef − fe = h`, `he − eh = 2e`, `hf − fh = −2f`. -/
structure Sl2Rel (e f h : A) : Prop where
  ef : e * f = f * e + h
  he : h * e = e * h + 2 * e
  hf : h * f = f * h - 2 * f

/-- The three relators, `r₁ = ef − fe − h`, `r₂ = he − eh − 2e`, `r₃ = hf − fh + 2f`, vanish. -/
theorem Sl2Rel.r1 {e f h : A} (r : Sl2Rel e f h) : e * f - f * e - h = 0 := by
  rw [r.ef]; noncomm_ring

theorem Sl2Rel.r2 {e f h : A} (r : Sl2Rel e f h) : h * e - e * h - 2 * e = 0 := by
  rw [r.he]; noncomm_ring

theorem Sl2Rel.r3 {e f h : A} (r : Sl2Rel e f h) : h * f - f * h + 2 * f = 0 := by
  rw [r.hf]; noncomm_ring

/-- `K` commutes with `e`: `[K,e] = −2(e r₁ + r₁ e) + (h r₂ + r₂ h)`, an identity in any ring. -/
theorem casimir_commutes_e {e f h : A} (r : Sl2Rel e f h) : K e f h * e = e * K e f h := by
  have key : K e f h * e - e * K e f h =
      -2 * (e * (e * f - f * e - h) + (e * f - f * e - h) * e)
        + (h * (h * e - e * h - 2 * e) + (h * e - e * h - 2 * e) * h) := by
    unfold K; noncomm_ring
  rw [r.r1, r.r2] at key
  simpa [sub_eq_zero] using key

/-- `K` commutes with `f`. -/
theorem casimir_commutes_f {e f h : A} (r : Sl2Rel e f h) : K e f h * f = f * K e f h := by
  have key : K e f h * f - f * K e f h =
      2 * ((e * f - f * e - h) * f + f * (e * f - f * e - h))
        + (h * (h * f - f * h + 2 * f) + (h * f - f * h + 2 * f) * h) := by
    unfold K; noncomm_ring
  rw [r.r1, r.r3] at key
  simpa [sub_eq_zero] using key

/-- `K` commutes with `h`. -/
theorem casimir_commutes_h {e f h : A} (r : Sl2Rel e f h) : K e f h * h = h * K e f h := by
  have key : K e f h * h - h * K e f h =
      2 * (-(e * (h * f - f * h + 2 * f)) - (h * e - e * h - 2 * e) * f
        - f * (h * e - e * h - 2 * e) - (h * f - f * h + 2 * f) * e) := by
    unfold K; noncomm_ring
  rw [r.r2, r.r3] at key
  simpa [sub_eq_zero] using key

/-! ### Order-1 jet: the coproduct of the Casimir -/

/-- For two **commuting** copies of an `sl₂`-triple, the diagonal triple satisfies
`K(Δ) = K ⊗ 1 + 1 ⊗ K + 2Ω` with `Ω = 2 e₁f₂ + 2 f₁e₂ + h₁h₂`.  (`Ω = 4 J₁·J₂`:
`J_z = h/2`, `J_± = e, f`, so `4 J₁·J₂ = h₁h₂ + 2(e₁f₂ + f₁e₂)`.) -/
theorem casimir_diag {e₁ f₁ h₁ e₂ f₂ h₂ : A}
    (c1 : e₂ * f₁ = f₁ * e₂) (c2 : f₂ * e₁ = e₁ * f₂) (c3 : h₂ * h₁ = h₁ * h₂) :
    K (e₁ + e₂) (f₁ + f₂) (h₁ + h₂) =
      K e₁ f₁ h₁ + K e₂ f₂ h₂ + 2 * (2 * (e₁ * f₂) + 2 * (f₁ * e₂) + h₁ * h₂) := by
  unfold K
  simp only [add_mul, mul_add, c1, c2, c3]
  noncomm_ring

end Abstract

/-! ### The twist exponent `θ_a = u^{a(a+2)}`, `u² = q` -/

section Theta

variable {R : Type*} [CommRing R]

/-- `θ_a = u^{a(a+2)}`, with `u² = q` (so `θ_a = q^{c(a)}`, `c(a) = a(a+2)/2 = 2j(j+1)`, `a = 2j`). -/
def theta (u : R) (a : ℕ) : R := u ^ (a * (a + 2))

/-- Multiplicativity of the exponent form: `θ_{a+b} = θ_a θ_b u^{2ab}`. -/
theorem theta_add (u : R) (a b : ℕ) : theta u (a + b) = theta u a * theta u b * u ^ (2 * (a * b)) := by
  unfold theta
  rw [← pow_add, ← pow_add]; congr 1; ring

/-- For even `a = 2j`: `θ_{2j} = q^{2j(j+1)}`, `q = u²`. -/
theorem theta_even (u q : R) (hq : u ^ 2 = q) (j : ℕ) :
    theta u (2 * j) = q ^ (2 * j * (j + 1)) := by
  unfold theta
  rw [← hq, ← pow_mul]; congr 1; ring

/-- The monodromy exponent: `θ_{a+b} / (θ_a θ_b) = u^{2ab} = q^{ab}`. -/
theorem defect_is_q_pow (u q : R) (hq : u ^ 2 = q) (a b : ℕ) : u ^ (2 * (a * b)) = q ^ (a * b) := by
  rw [← hq, ← pow_mul]

end Theta

/-! ### Conditional: the monodromy on the top summand -/

section TopMonodromy

open CategoryTheory CategoryTheory.Limits MonoidalCategory BraidedCategory
open QOU.PreTranscription.T0FullTwist QOU.PreTranscription.T0TwistJetOrders
open QOU.PreTranscription.T2TwistScalars

universe v w

variable (k : Type*) [CommRing k] {C : Type w} [Category.{v} C] [Preadditive C] [Linear k C]
  [MonoidalCategory C] [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]

/-- **Conditional class (no instance).** The twist acts on the object `V a` (the irreducible of
highest weight `a`) by the scalar `u^{a(a+2)}`.  Nothing here proves it; it is the categorical
statement "θ is the exponential of the Casimir". -/
class Sl2CasimirTwist (T : Twist C) (u : k) (V : ℕ → C) : Prop where
  twist_V : ∀ a, T.θ.hom.app (V a) = theta u a • 𝟙 (V a)

/-- **Top-summand monodromy, conditional on `Sl2CasimirTwist`**: for `ι : V (a+b) ⟶ V a ⊗ V b`,
`ι ≫ M_{V a, V b} = u^{2ab} • ι = q^{ab} • ι`. -/
theorem top_monodromy (T : Twist C) (u : k) (hu : IsUnit u) (V : ℕ → C) [Sl2CasimirTwist k T u V]
    (a b : ℕ) (ι : V (a + b) ⟶ V a ⊗ V b) :
    ι ≫ mono (V a) (V b) = (u ^ (2 * (a * b))) • ι := by
  have hX := Sl2CasimirTwist.twist_V (k := k) (T := T) (u := u) (V := V) a
  have hY := Sl2CasimirTwist.twist_V (k := k) (T := T) (u := u) (V := V) b
  have hZ := Sl2CasimirTwist.twist_V (k := k) (T := T) (u := u) (V := V) (a + b)
  have h := mono_on_summand k T _ _ _ ι hX hY hZ
  have hθ : IsUnit (theta u a * theta u b) := (hu.pow _).mul (hu.pow _)
  obtain ⟨c, hc⟩ := hθ.exists_left_inv
  rw [theta_add, mul_comm (theta u a * theta u b), mul_smul] at h
  have h2 := congrArg (fun f => c • f) h
  simp only [smul_smul] at h2
  rw [hc, one_smul] at h2
  rw [h2]
  congr 1
  calc c * (u ^ (2 * (a * b)) * (theta u a * theta u b))
      = u ^ (2 * (a * b)) * (c * (theta u a * theta u b)) := by ring
    _ = u ^ (2 * (a * b)) := by rw [hc, mul_one]

end TopMonodromy

end QOU.PreTranscription.T2Sl2Casimir
