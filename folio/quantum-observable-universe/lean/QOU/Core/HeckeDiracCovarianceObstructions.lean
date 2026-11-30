import QOU.Core.BoostCovarianceRigidity
import QOU.Core.ReebWorldlineSignature
import Mathlib.Algebra.Module.LinearMap.End

/-!
# Four choice-free facts about boost covariance of a traced Dirac square (bean `qou-2k68`)

`QOU.Core.BoostCovarianceRigidity` states the covariance criterion for the traced square
`A Ω_R² + B Ω_R Ω_H + C Ω_H²` of a two-rate Dirac operator `Ω_H ∇ + Ω_R ι_ξ∇`: it is a multiple
`k (c² Ω_R² - Ω_H²)` of the cone form iff `B = 0` and `A = -c² C`. The conjecture
`conj:braid-boost-inertial-equivalence` asks for a Dirac datum attached to each braid class with
that property at `c = c_q = 1/(q - 1)` for every `q > 1`. This file proves four consequences that
hold whatever datum is chosen. None of them constructs a datum.

* **F1, the categorical Dirac operator is null.** `def:categorical-dirac-operator` has weights
  `(Ω_R, Ω_H) = (ℏ_q, q⁻¹)` with `ℏ_q = 1 - q⁻¹`, and `c_q = q⁻¹ / ℏ_q` is their ratio. So the
  Dirac weights lie on the cone. If the traced square is covariant, then
  `τ(𝒟²) = 0` (`tracedSq_dirac_weights_eq_zero`), and with the Reeb weight scaled by a clock rate
  `ω` the traced square is `k q⁻² (ω² - 1)` (`tracedSq_clock_eq`): no linear term, and it vanishes
  at `ω = ±1`.
* **F2, a horizontal part that vanishes forces the Reeb part to vanish.** If `C = 0` (for
  example `∇ = 0`, as for `∇ = ad_X` at `X = 1`, i.e. the trivial braid in the `substrateDirac`
  pattern), covariance forces `A = 0` (`reeb_eq_zero_of_horizontal_eq_zero`,
  `not_covariant_of_nabla_eq_zero`).
* **F3, a single coupling cannot produce the `q`-dependence.** If the three traces are
  `s² A₀, s² B₀, s² C₀` with `A₀, B₀, C₀` independent of `q` and all `q`-dependence in a non-zero
  coupling `s` (the KZ form `β Σ w_ab (s_ab - c)` of Bridge A with a `q`-independent trace and
  fixed shift `c`), covariance at two cone speeds with `c₁² ≠ c₂²` forces `A₀ = C₀ = 0`
  (`homogeneous_covariant_two_speeds_trivial`).
* **F5, the evaluation trace has no horizontal part.** Any Leibniz map kills `1`, so under the
  evaluation trace `τ f = φ (f 1)` (the trace of the holonomy mass) every horizontal part has
  `C = 0`, and covariance forces `A = 0` (`reeb_eval_eq_zero_of_leibniz`). For the Stokes square
  `ι² = L_b` this is `φ b = 0` (`stokes_eval_trace_eq_zero_of_covariant`): with `b = ρ(β)`, every
  braid with `tr_M(β) ≠ 0` is excluded, for every horizontal part.
  More: the cone coefficient is `k = -C = 0`, so the covariant form vanishes identically for every
  Reeb part (`covariant_eval_leibniz_degenerate`). A non-degenerate covariant datum needs a trace
  that is not an evaluation trace.
* **F4, einbein elimination fixes only `m √k`.** If the traced square is `k` times the cone form,
  einbein elimination (`ReebWorldlineSignature.einbein_stationary_value`) gives the worldline
  Lagrangian `-(m t) r` with `k = t²` and cone form `r²`, so the einbein mass `m` and the form's
  coefficient enter only through `m t` (`einbein_value_of_scaled_cone`,
  `einbein_value_rescale`). Step (2) of the conjecture, "the coefficient is `𝔪(β)`", therefore
  needs a normalisation of `m` before it has content.
-/

namespace QOU.Core.HeckeDiracCovariance

open QOU.Core.BoostCovarianceRigidity

section Field

variable {K : Type*} [Field K]

/-- The covariance predicate of `BoostCovarianceRigidity`, named. -/
def IsCovariant (A B C c : K) : Prop :=
  ∃ k : K, ∀ ΩR ΩH : K, tracedSq A B C ΩR ΩH = k * (c ^ 2 * ΩR ^ 2 - ΩH ^ 2)

/-- `c_q = q⁻¹ / ℏ_q` with `ℏ_q = 1 - q⁻¹` is `1 / (q - 1)`. -/
theorem lightconeSpeed_eq_qinv_div_hbar {q qinv : K} (hq : q * qinv = 1) (h1 : q - 1 ≠ 0) :
    qinv / (1 - qinv) = 1 / (q - 1) := by
  have hq0 : q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have hqi : qinv = q⁻¹ := eq_inv_of_mul_eq_one_right hq
  subst hqi
  have h2 : 1 - q⁻¹ ≠ 0 := by
    intro h
    apply h1
    have : q⁻¹ = 1 := by linear_combination -h
    rw [inv_eq_one] at this
    rw [this]; ring
  field_simp

/-- **F1.** If the traced square is covariant at `c = q⁻¹/ℏ_q`, it vanishes at the categorical
Dirac weights `(Ω_R, Ω_H) = (ℏ_q, q⁻¹)`: `τ(𝒟²) = 0`. -/
theorem tracedSq_dirac_weights_eq_zero {A B C qinv : K} (hh : 1 - qinv ≠ 0)
    (hcov : IsCovariant A B C (qinv / (1 - qinv))) :
    tracedSq A B C (1 - qinv) qinv = 0 := by
  obtain ⟨k, hk⟩ := hcov
  rw [hk]
  field_simp
  ring

/-- **F1, clock form.** Scaling the Reeb weight by a clock rate `ω`, a covariant traced square is
`k q⁻² (ω² - 1)`: no linear term in `ω`, vanishing at the unit rate. -/
theorem tracedSq_clock_eq {A B C qinv k : K} (hh : 1 - qinv ≠ 0)
    (hk : ∀ ΩR ΩH : K, tracedSq A B C ΩR ΩH = k * ((qinv / (1 - qinv)) ^ 2 * ΩR ^ 2 - ΩH ^ 2))
    (ω : K) :
    tracedSq A B C ((1 - qinv) * ω) qinv = k * qinv ^ 2 * ω ^ 2 - k * qinv ^ 2 := by
  rw [hk]
  field_simp

/-- **F2.** Covariance with a vanishing horizontal trace `C = 0` forces `A = 0`. -/
theorem reeb_eq_zero_of_horizontal_eq_zero {A B c : K} (hcov : IsCovariant A B 0 c) : A = 0 := by
  obtain ⟨-, hA⟩ := (covariant_iff' A B 0 c).mp hcov
  rw [hA]; ring

/-- **F2, operator form.** For a linear trace `τ` on the endomorphisms of a module, a Dirac datum
with `∇ = 0` and `τ(ι∘ι) ≠ 0` is covariant at no cone speed. This covers `∇ = ad_X` at `X = 1`. -/
theorem not_covariant_of_nabla_eq_zero {V : Type*} [AddCommGroup V] [Module K V]
    (τ : Module.End K V →ₗ[K] K) (ι : Module.End K V) (hA : τ (ι * ι) ≠ 0) (c : K) :
    ¬ IsCovariant (τ (ι * ι)) (τ ((0 : Module.End K V) * ι + ι * 0))
        (τ ((0 : Module.End K V) * 0)) c := by
  intro h
  simp only [zero_mul, mul_zero, add_zero, map_zero] at h
  exact hA (reeb_eq_zero_of_horizontal_eq_zero h)

/-- **F3.** If all `q`-dependence of the traces sits in a non-zero coupling `s` entering as `s²`,
covariance at two cone speeds with `c₁² ≠ c₂²` forces `A₀ = C₀ = 0`. -/
theorem homogeneous_covariant_two_speeds_trivial {A₀ B₀ C₀ s₁ s₂ c₁ c₂ : K}
    (hs₁ : s₁ ≠ 0) (hs₂ : s₂ ≠ 0) (hc : c₁ ^ 2 ≠ c₂ ^ 2)
    (h₁ : IsCovariant (s₁ ^ 2 * A₀) (s₁ ^ 2 * B₀) (s₁ ^ 2 * C₀) c₁)
    (h₂ : IsCovariant (s₂ ^ 2 * A₀) (s₂ ^ 2 * B₀) (s₂ ^ 2 * C₀) c₂) :
    A₀ = 0 ∧ C₀ = 0 := by
  obtain ⟨-, hA₁⟩ := (covariant_iff' _ _ _ c₁).mp h₁
  obtain ⟨-, hA₂⟩ := (covariant_iff' _ _ _ c₂).mp h₂
  have e₁ : A₀ = -(c₁ ^ 2) * C₀ := by
    have : s₁ ^ 2 * (A₀ + c₁ ^ 2 * C₀) = 0 := by linear_combination hA₁
    have := (mul_eq_zero.mp this).resolve_left (pow_ne_zero 2 hs₁)
    linear_combination this
  have e₂ : A₀ = -(c₂ ^ 2) * C₀ := by
    have : s₂ ^ 2 * (A₀ + c₂ ^ 2 * C₀) = 0 := by linear_combination hA₂
    have := (mul_eq_zero.mp this).resolve_left (pow_ne_zero 2 hs₂)
    linear_combination this
  have hC : (c₁ ^ 2 - c₂ ^ 2) * C₀ = 0 := by linear_combination e₁ - e₂
  have hC0 : C₀ = 0 := (mul_eq_zero.mp hC).resolve_left (sub_ne_zero.mpr hc)
  exact ⟨by rw [e₁, hC0]; ring, hC0⟩

/-- **F4, rescaling.** `(m, t)` and `(m λ, t / λ)` give the same worldline Lagrangian, so only the
product of the einbein mass and `√k` is fixed by the Lagrangian. -/
theorem einbein_value_rescale (m t r l : K) (hl : l ≠ 0) :
    -(m * t) * r = -((m * l) * (t / l)) * r := by
  field_simp

/-- **F5, Leibniz kills the horizontal evaluation trace.** A Leibniz map `D` on an algebra `A`
(`D (a b) = D a · b + a · D b`, `A` not assumed commutative, so this covers `H_n(q)`) kills `1`:
`D 1 = D (1 · 1) = 2 D 1`. -/
theorem leibniz_map_one {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (D : A →ₗ[R] A)
    (hD : ∀ a b : A, D (a * b) = D a * b + a * D b) : D 1 = 0 := by
  have h := hD 1 1
  simp only [mul_one, one_mul] at h
  have h2 : D 1 + D 1 = D 1 + 0 := by rw [add_zero]; exact h.symm
  exact add_left_cancel h2

/-- **F5.** Under an evaluation trace `τ f = φ (f 1)` (the trace of `def:mass-identity`, the
`evalTraceLin` of `ChenMultiplicativeIntegralBridge`), every Leibniz horizontal part has
`C = φ (D (D 1)) = 0`. So a covariant datum has `A = φ (ι (ι 1)) = 0`. -/
theorem reeb_eval_eq_zero_of_leibniz {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (D ι : A →ₗ[R] A) (hD : ∀ a b : A, D (a * b) = D a * b + a * D b) (c : R)
    (hcov : IsCovariant (φ (ι (ι 1))) (φ (D (ι 1)) + φ (ι (D 1))) (φ (D (D 1))) c) :
    φ (ι (ι 1)) = 0 := by
  simp only [leibniz_map_one D hD, map_zero] at hcov
  exact reeb_eq_zero_of_horizontal_eq_zero hcov

/-- **F5, Stokes form.** If the Reeb square is left multiplication by `b` (the Stokes-descent
square of route 3, `b = ρ(β)`), covariance under the evaluation trace forces `φ b = 0`, i.e.
`tr_M(β) = 0`, whatever Leibniz horizontal part is used. -/
theorem stokes_eval_trace_eq_zero_of_covariant {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (D ι : A →ₗ[R] A) (hD : ∀ a b : A, D (a * b) = D a * b + a * D b)
    (b : A) (hι : ∀ a : A, ι (ι a) = b * a) (c : R)
    (hcov : IsCovariant (φ (ι (ι 1))) (φ (D (ι 1)) + φ (ι (D 1))) (φ (D (D 1))) c) :
    φ b = 0 := by
  have := reeb_eval_eq_zero_of_leibniz φ D ι hD c hcov
  rwa [hι, mul_one] at this

/-- **F5, degeneracy.** Under the evaluation trace with a Leibniz horizontal part, the only
covariant form is zero: `C = 0` forces the cone coefficient `k = -C = 0`, so `A = B = C = 0` and
the traced square vanishes identically, for every Reeb part. A non-degenerate covariant datum
therefore needs a trace that is not an evaluation trace. -/
theorem covariant_eval_leibniz_degenerate {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (φ : A →ₗ[R] R) (D ι : A →ₗ[R] A) (hD : ∀ a b : A, D (a * b) = D a * b + a * D b) (c k : R)
    (hk : ∀ ΩR ΩH : R, tracedSq (φ (ι (ι 1))) (φ (D (ι 1)) + φ (ι (D 1))) (φ (D (D 1))) ΩR ΩH =
      k * (c ^ 2 * ΩR ^ 2 - ΩH ^ 2)) :
    k = 0 ∧ ∀ ΩR ΩH : R,
      tracedSq (φ (ι (ι 1))) (φ (D (ι 1)) + φ (ι (D 1))) (φ (D (D 1))) ΩR ΩH = 0 := by
  obtain ⟨-, hC, -⟩ := (covariant_iff _ _ _ k c).mp hk
  simp only [leibniz_map_one D hD, map_zero] at hC
  have hk0 : k = 0 := by linear_combination hC
  exact ⟨hk0, fun ΩR ΩH => by rw [hk, hk0, zero_mul]⟩

/-- The inner derivation `ad_X = L_X - R_X` on an algebra `A`, as an `R`-linear endomorphism. -/
def adLin {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (X : A) : A →ₗ[R] A where
  toFun a := X * a - a * X
  map_add' a b := by simp only [mul_add, add_mul]; exact add_sub_add_comm _ _ _ _
  map_smul' r a := by simp only [mul_smul_comm, smul_mul_assoc, RingHom.id_apply, smul_sub]

/-- **F6.** A central `X` has `ad_X = 0`. Every element generated by `ρ(β)` alone is a scalar at the
trivial braid `ρ(β) = 1`, so this is the case there. -/
theorem adLin_eq_zero_of_central {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (X : A)
    (hX : ∀ a : A, X * a = a * X) : (adLin (R := R) X) = 0 := by
  ext a
  show X * a - a * X = 0
  rw [hX a, sub_self]

/-- **F6.** For any trace `τ` on `End_R(A)` (regular, Casimir, evaluation, ...), a horizontal part
`ad_X` with `X` central makes the cross and horizontal traces vanish, so covariance forces the Reeb
trace `τ(ι ∘ ι)` to vanish. -/
theorem reeb_trace_eq_zero_of_central_ad {R A : Type*} [Field R] [Ring A] [Algebra R A]
    (τ : (A →ₗ[R] A) →ₗ[R] R) (X : A) (hX : ∀ a : A, X * a = a * X) (ι : A →ₗ[R] A) (c : R)
    (hcov : IsCovariant (τ (ι ∘ₗ ι)) (τ (adLin X ∘ₗ ι + ι ∘ₗ adLin X))
      (τ (adLin X ∘ₗ adLin X)) c) :
    τ (ι ∘ₗ ι) = 0 := by
  rw [adLin_eq_zero_of_central X hX] at hcov
  simp only [LinearMap.zero_comp, LinearMap.comp_zero, add_zero, map_zero] at hcov
  exact reeb_eq_zero_of_horizontal_eq_zero hcov

end Field

section Ordered

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **F4.** With the traced square `Q = k P`, `k = t²`, cone form `P = r²`, `t, r, m > 0`, the
einbein Lagrangian's stationary value is `-(m t) r`. -/
theorem einbein_value_of_scaled_cone {t r m : K} (ht : 0 < t) (hr : 0 < r) (hm : 0 < m) :
    -((t * t) * (r * r)) / (2 * ((t * r) / m)) - ((t * r) / m) * m ^ 2 / 2 = -(m * t) * r := by
  have h := (QOU.Core.ReebWorldlineSignature.einbein_stationary_value
    (Q := (t * r) * (t * r)) (mul_pos ht hr) hm rfl).2
  rw [show (t * t) * (r * r) = (t * r) * (t * r) by ring, h]
  ring

end Ordered

end QOU.Core.HeckeDiracCovariance
