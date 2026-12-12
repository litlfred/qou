import QOU.PreTranscription.T2TwistScalars
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.NoncommRing

/-!
# Stage `T3`: the `sl₂` Casimir, the twist exponent, and the order-1 jet `Ω = 4 J₁·J₂`
(candidate, scope (a), nothing wired; no `sorry`, no axioms beyond Mathlib; integer / ring
identities only, no empirical input)

Everything is over a commutative ring `R`; the highest weight `a` is an *element of `R`* (for
`a ∈ ℕ` this is the weight of the irreducible `V_a`, spin `j = a/2`).  `K = 2ef + 2fe + h²` is the
**doubled** quadratic Casimir `2C`, `C = ef + fe + h²/2`.

* `Sl2Rel`, `casimir_commutes_e/f/h` — `K` is central in any ring with `[e,f]=h`, `[h,e]=2e`,
  `[h,f]=−2f`.
* `Verma` — the explicit module `ℕ → R` (coefficients on `v₀, v₁, …`), the Verma module of highest
  weight `a`; it satisfies the relations (`verma_rel_*`), and `verma_casimir`:
  **`K = a(a+2)` on the whole module**, i.e. `C = a(a+2)/2 = 2j(j+1) = (λ, λ+2ρ)` for `λ = a ω`.
  (The irreducible `V_a`, `a ∈ ℕ`, is a quotient, so the same scalar.)
* `casimir_add_defect` — in rank `r`, `c(λ+μ) = c(λ) + c(μ) + 2(λ,μ)`, `c(λ) = (λ,λ+2ρ)`.
* `casimir_diag` — for two commuting copies, the diagonal triple has
  `K(Δ) = K ⊗ 1 + 1 ⊗ K + 2Ω`, `Ω = 2 e⊗f + 2 f⊗e + h⊗h` (the order-1 jet, `= 4 J₁·J₂`).
* `omega_highest` — `Ω (v ⊗ w) = a b (v ⊗ w)` on highest-weight vectors, and
  `top_casimir`: `K_Δ = (a+b)(a+b+2)` there, consistent with `T0TwistJetOrders.sl2_defect_top`.
* `theta_add` — the exponent form `θ_a = u^{a(a+2)}` (`u² = q`): `θ_{a+b} = θ_a θ_b u^{2ab}`, and
  `theta_even`: `θ_{2j} = q^{2j(j+1)}`.
* `top_monodromy` — **Conditional** (`Sl2CasimirTwist`, no instance): the monodromy on the top
  summand `V_{a+b} ⊂ V_a ⊗ V_b` is `u^{2ab} = q^{ab}`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.T3Sl2Casimir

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

/-! ### The Verma module of highest weight `a ∈ R` -/

section Verma

variable {R : Type*} [CommRing R] (a : R)

/-- `e v_k = k (a − k + 1) v_{k−1}` on coefficient functions: `(E w)_k = (k+1)(a−k) w_{k+1}`. -/
def E : (ℕ → R) →ₗ[R] (ℕ → R) where
  toFun w k := ((k : R) + 1) * (a - k) * w (k + 1)
  map_add' w w' := by ext k; simp [mul_add]
  map_smul' c w := by ext k; simp; ring

/-- `f v_k = v_{k+1}`: `(F w)_0 = 0`, `(F w)_{k+1} = w_k`. -/
def F : (ℕ → R) →ₗ[R] (ℕ → R) where
  toFun w k := match k with | 0 => 0 | j + 1 => w j
  map_add' w w' := by ext k; cases k <;> simp
  map_smul' c w := by ext k; cases k <;> simp

/-- `h v_k = (a − 2k) v_k`. -/
def H : (ℕ → R) →ₗ[R] (ℕ → R) where
  toFun w k := (a - 2 * k) * w k
  map_add' w w' := by ext k; simp [mul_add]
  map_smul' c w := by ext k; simp; ring

theorem verma_rel : Sl2Rel (E a) (F (R := R)) (H a) where
  ef := by
    ext w k
    cases k <;> simp [E, F, H, Module.End.mul_apply] <;> ring
  he := by
    ext w k
    simp [E, H, Module.End.mul_apply]; ring
  hf := by
    ext w k
    cases k <;> simp [F, H, Module.End.mul_apply] <;> ring

/-- **The Casimir is the scalar `a(a+2)`** on the Verma module (`C = a(a+2)/2 = 2j(j+1)`,
`j = a/2`; `(λ, λ+2ρ)` for `λ = a ω`). -/
theorem verma_casimir : K (E a) (F (R := R)) (H a) = (a * (a + 2)) • (1 : Module.End R (ℕ → R)) := by
  ext w k
  cases k <;> simp [K, E, F, H, Module.End.mul_apply] <;> ring

/-- The highest-weight vector `v₀`. -/
def v0 : ℕ → R := Pi.single 0 1

theorem E_v0 : E a (v0 (R := R)) = 0 := by
  ext k; simp [E, v0, Pi.single_apply]

theorem H_v0 : H a (v0 (R := R)) = a • v0 := by
  ext k; cases k <;> simp [H, v0, Pi.single_apply]

end Verma

/-! ### Rank `r`: the quadratic defect `c(λ+μ) = c(λ) + c(μ) + 2(λ,μ)` -/

section Rank

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- Casimir value `c(λ) = (λ, λ + 2ρ)` for a bilinear form `B` and Weyl vector `ρ`. -/
def casimirValue (B : M →ₗ[R] M →ₗ[R] R) (ρ : M) (l : M) : R := B l (l + 2 • ρ)

theorem casimir_add_defect (B : M →ₗ[R] M →ₗ[R] R) (ρ : M) (hsymm : ∀ x y, B x y = B y x)
    (l m : M) :
    casimirValue B ρ (l + m) = casimirValue B ρ l + casimirValue B ρ m + 2 * B l m := by
  unfold casimirValue
  simp only [map_add, LinearMap.add_apply, map_nsmul, LinearMap.smul_apply, hsymm m l]
  rw [two_mul]; abel

/-- `sl₂` instance: with `λ = aω`, `ρ = ω`, `2(ω,ω) = 1` the doubled Casimir value is `a(a+2)` and the
defect is `2ab` (this is `T0TwistJetOrders.sl2_defect_top`). -/
theorem sl2_doubled_defect (a b : R) :
    (a + b) * (a + b + 2) = a * (a + 2) + b * (b + 2) + 2 * (a * b) := by ring

end Rank

/-! ### Highest-weight vectors in a tensor product -/

section Tensor

open TensorProduct

variable {R : Type*} [CommRing R] {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N]
  [Module R N]

/-- `Ω = 2 e⊗f + 2 f⊗e + h⊗h` acting on `M ⊗ N`. -/
noncomputable def Omega (e f h : Module.End R M) (e' f' h' : Module.End R N) :
    Module.End R (M ⊗[R] N) :=
  2 • TensorProduct.map e f' + 2 • TensorProduct.map f e' + TensorProduct.map h h'

/-- On a tensor of highest-weight vectors `(e v = 0, e' w = 0, h v = a v, h' w = b w)`,
`Ω (v ⊗ w) = a b (v ⊗ w)`: the order-1 jet of the twist on the top component is `a b = 4 j₁ j₂`. -/
theorem omega_highest (e f h : Module.End R M) (e' f' h' : Module.End R N) (v : M) (w : N)
    (a b : R) (hev : e v = 0) (hew : e' w = 0) (hhv : h v = a • v) (hhw : h' w = b • w) :
    Omega e f h e' f' h' (v ⊗ₜ w) = (a * b) • (v ⊗ₜ w) := by
  simp [Omega, hev, hew, hhv, hhw, smul_tmul', tmul_smul, mul_smul]
  rw [smul_comm]

end Tensor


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

end QOU.PreTranscription.T3Sl2Casimir
