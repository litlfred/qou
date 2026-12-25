import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import QOU.Confinement.qbeta_energy_scale
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Closed form of `ε(Δ)·𝔈₀` on the full-twist nucleon word

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/qbeta-counit-closed-form.md

Each nucleon is the 15-crossing element of `H₃(q)` (the ring `H3A R h`, `h = q - q⁻¹`)

  `(σ₀ (σ₁ - h))³ · (σ₀ + d₀₁)(σ₀ + d₀₂)(σ₁ + d₁₂) · (σ₀σ₁)³`:

the Borromean core, the three typed quark-pair crossings (`uu ↦ 0`, `ud ↦ -h/2`,
`dd ↦ -h`), and the gluon taken on all three strand pairs. A gluon pair on strands
`i, j` is the pure-braid generator `A_ij` (a full wrap of the two strands), and
`A₁₂ A₁₃ A₂₃ = σ₀² · σ₁σ₀²σ₁⁻¹ · σ₁² = (σ₀σ₁)³`, the full twist
(`pairGluons_eq_fullTwist`).

* `mul_cross` — right multiplication by a typed crossing `σ_g + d` in `H3A R h` is
  the coordinate map `stepV h (g, d)`;
* `nucleon_v` — the nucleon's coordinates are the 15-fold composite of `stepV`;
* `eps_delta` — the coordinate sum of `Δ = NF(n) - NF(p)` is
  `h(h⁶ + h⁵ - 5h³ - 9h² - 10h - 4)/4`, an identity in `h` over any commutative ring
  with `2` invertible;
* `trace_delta` — the Markov trace `tr_M(Δ)`, quadratic in `z`;
* `eps_in_Q` — with `h = q - q⁻¹`, that is `(q-1)(q+1)P₁₂(q)/(4q⁷)`;
* `qbeta_counit_closed_form` — `ε(Δ)·𝔈₀ = m_e (q+1) P₁₂(q)/(4q⁸)`.

Ring-first: `R` a commutative ring with `2` invertible, `q : Rˣ`, `d = q - 1` a unit.
`m_e` is a ring element; no measured value enters.
-/

namespace QOU.Nuclear.QbetaCounitClosedForm

open QOU.Machinery.H3 QOU.Machinery.H3.H3A QOU.Interactions.QBetaEnergyScale

variable {R : Type*} [CommRing R]

/-- A coordinate vector on the normal-form basis of `H₃(q)`. -/
def v6 (a b c d e f : R) : Fin 6 → R := fun i =>
  if i.val = 0 then a else if i.val = 1 then b else if i.val = 2 then c
  else if i.val = 3 then d else if i.val = 4 then e else f

omit [CommRing R] in
theorem v6_congr {a b c d e f a' b' c' d' e' f' : R} (h1 : a = a') (h2 : b = b')
    (h3 : c = c') (h4 : d = d') (h5 : e = e') (h6 : f = f') :
    v6 a b c d e f = v6 a' b' c' d' e' f' := by
  subst h1 h2 h3 h4 h5 h6; rfl

/-- Right multiplication by one typed crossing `σ_g + d`, on coordinates. -/
def stepV (h : R) (s : Fin 2 × R) (v : Fin 6 → R) : Fin 6 → R :=
  (if s.1 = 0 then mulσ₀ h v else mulσ₁ h v) + s.2 • v

theorem stepV0 (h d a b c e f g : R) :
    stepV h (0, d) (v6 a b c e f g)
      = v6 (b + d * a) (a + h * b + d * b) (e + d * c) (c + h * e + d * e)
          (g + d * f) (f + h * g + d * g) := by
  funext i; fin_cases i <;> simp [stepV, v6, mulσ₀]

theorem stepV1 (h d a b c e f g : R) :
    stepV h (1, d) (v6 a b c e f g)
      = v6 (c + d * a) (f + d * b) (a + h * c + d * c) (g + d * e)
          (b + h * f + d * f) (e + h * g + d * g) := by
  funext i; fin_cases i <;> simp [stepV, v6, mulσ₁]

/-- The coordinate sum `ε` (every basis word `↦ 1`; not a counit). -/
def epsV (v : Fin 6 → R) : R := ∑ i, v i

theorem epsV_v6 (a b c d e f : R) : epsV (v6 a b c d e f) = a + b + c + d + e + f := by
  simp [epsV, Fin.sum_univ_six, v6]

/-! ## The generators of `H3A R h` and the typed crossing -/

variable {h : R}

/-- The generator `σ_g` of `H₃(q)`. -/
def gen (h : R) : Fin 2 → H3A R h
  | 0 => ⟨v6 0 1 0 0 0 0⟩
  | 1 => ⟨v6 0 0 1 0 0 0⟩

theorem mul_gen (x : H3A R h) (g : Fin 2) :
    (x * gen h g).v = if g = 0 then mulσ₀ h x.v else mulσ₁ h x.v := by
  fin_cases g <;> funext i <;> simp only [mul_v, mulNF, gen, v6] <;>
    fin_cases i <;> simp [mulσ₀, mulσ₁]

/-- **A typed crossing acts by `stepV`.** -/
theorem mul_cross (x : H3A R h) (g : Fin 2) (d : R) :
    (x * (gen h g + d • (1 : H3A R h))).v = stepV h (g, d) x.v := by
  funext i
  show mulNF h x.v ((gen h g).v + d • unitNF) i = _
  fin_cases g <;> fin_cases i <;>
    simp [mulNF, gen, v6, unitNF, stepV, mulσ₀, mulσ₁] <;> ring

/-- The typed crossing `σ_g + d` as an element. -/
def cross (h : R) (g : Fin 2) (d : R) : H3A R h := gen h g + d • (1 : H3A R h)

/-- **One nucleon**: Borromean core, typed quark-pair crossings, all-strand gluon. -/
def nucleon (h d₀₁ d₀₂ d₁₂ : R) : H3A R h :=
  1 * cross h 0 0 * cross h 1 (-h) * cross h 0 0 * cross h 1 (-h) * cross h 0 0 * cross h 1 (-h)
    * cross h 0 d₀₁ * cross h 0 d₀₂ * cross h 1 d₁₂
    * cross h 0 0 * cross h 1 0 * cross h 0 0 * cross h 1 0 * cross h 0 0 * cross h 1 0

theorem one_v6 : (1 : H3A R h).v = v6 1 0 0 0 0 0 := by
  funext i; fin_cases i <;> rfl

theorem nucleon_v (d₀₁ d₀₂ d₁₂ : R) :
    (nucleon h d₀₁ d₀₂ d₁₂).v
      = stepV h (1, 0) (stepV h (0, 0) (stepV h (1, 0) (stepV h (0, 0) (stepV h (1, 0)
          (stepV h (0, 0) (stepV h (1, d₁₂) (stepV h (0, d₀₂) (stepV h (0, d₀₁)
          (stepV h (1, -h) (stepV h (0, 0) (stepV h (1, -h) (stepV h (0, 0) (stepV h (1, -h)
          (stepV h (0, 0) (v6 1 0 0 0 0 0))))))))))))))) := by
  simp only [nucleon, cross, mul_cross, one_v6]

/-- **The gluon on all three strand pairs is the full twist**:
`σ₀² · σ₁σ₀²σ₁ = (σ₀σ₁)³` (with `σ₁σ₀²σ₁⁻¹ · σ₁² = σ₁σ₀²σ₁`). -/
theorem pairGluons_eq_fullTwist :
    gen h 0 * gen h 0 * gen h 1 * gen h 0 * gen h 0 * gen h 1
      = gen h 0 * gen h 1 * gen h 0 * gen h 1 * gen h 0 * gen h 1 := by
  have e : ∀ (x : H3A R h) (g : Fin 2), x * gen h g = x * (gen h g + (0 : R) • (1 : H3A R h)) := by
    intro x g; simp
  apply H3A.ext
  rw [← one_mul (gen h 0 * gen h 0 * gen h 1 * gen h 0 * gen h 0 * gen h 1),
    ← one_mul (gen h 0 * gen h 1 * gen h 0 * gen h 1 * gen h 0 * gen h 1)]
  simp only [← mul_assoc, e, mul_cross, one_v6, stepV0, stepV1]
  apply v6_congr <;> ring

/-! ## The difference element: one crossing at a time -/

set_option maxHeartbeats 1000000 in
private theorem core_step0 (h _t : R) :
    stepV h (0, (0)) (v6 (1) (0) (0) (0) (0) (0)) = v6 (0) (1) (0) (0) (0) (0) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem core_step1 (h _t : R) :
    stepV h (1, (-h)) (v6 (0) (1) (0) (0) (0) (0)) = v6 (0) (-h) (0) (0) (1) (0) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem core_step2 (h _t : R) :
    stepV h (0, (0)) (v6 (0) (-h) (0) (0) (1) (0)) = v6 (-h) (-h^2) (0) (0) (0) (1) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem core_step3 (h _t : R) :
    stepV h (1, (-h)) (v6 (-h) (-h^2) (0) (0) (0) (1)) = v6 (h^2) (h^3) (-h) (1) (-h^2) (0) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem core_step4 (h _t : R) :
    stepV h (0, (0)) (v6 (h^2) (h^3) (-h) (1) (-h^2) (0)) = v6 (h^3) (h^4 + h^2) (1) (0) (0) (-h^2) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem core_step5 (h _t : R) :
    stepV h (1, (-h)) (v6 (h^3) (h^4 + h^2) (1) (0) (0) (-h^2)) = v6 (1 - h^4) (-h^5 - h^3) (h^3) (-h^2) (h^4 + h^2) (0) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step6 (h _t : R) :
    stepV h (0, (0)) (v6 (1 - h^4) (-h^5 - h^3) (h^3) (-h^2) (h^4 + h^2) (0)) = v6 (-h^5 - h^3) (-h^6 - 2*h^4 + 1) (-h^2) (0) (0) (h^4 + h^2) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step7 (h t : R) :
    stepV h (0, (-h*t)) (v6 (-h^5 - h^3) (-h^6 - 2*h^4 + 1) (-h^2) (0) (0) (h^4 + h^2)) = v6 (h^6*t - h^6 + h^4*t - 2*h^4 + 1) (h^7*t - h^7 + 2*h^5*t - 3*h^5 - h^3 - h*t + h) (h^3*t) (-h^2) (h^4 + h^2) (-h^5*t + h^5 - h^3*t + h^3) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step8 (h t : R) :
    stepV h (1, (-h*t)) (v6 (h^6*t - h^6 + h^4*t - 2*h^4 + 1) (h^7*t - h^7 + 2*h^5*t - 3*h^5 - h^3 - h*t + h) (h^3*t) (-h^2) (h^4 + h^2) (-h^5*t + h^5 - h^3*t + h^3)) = v6 (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t - h*t) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t + h^4 + h^2*t^2 - h^2*t + h^2) (h^6*t - h^6 - h^4*t^2 + 2*h^4*t - 2*h^4 + 1) (-h^5*t + h^5 + h^3) (h^7*t - h^7 + h^5*t - 2*h^5 - h^3*t - h*t + h) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step9 (h t : R) :
    stepV h (0, (0)) (v6 (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t - h*t) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t + h^4 + h^2*t^2 - h^2*t + h^2) (h^6*t - h^6 - h^4*t^2 + 2*h^4*t - 2*h^4 + 1) (-h^5*t + h^5 + h^3) (h^7*t - h^7 + h^5*t - 2*h^5 - h^3*t - h*t + h) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2)) = v6 (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t + h^4 + h^2*t^2 - h^2*t + h^2) (-h^9*t^2 + h^9*t - 3*h^7*t^2 + 4*h^7*t - h^5*t^2 + 3*h^5*t + h^5 + h^3*t^2 + h^3 - h*t) (-h^5*t + h^5 + h^3) (-h^4*t^2 + 2*h^4*t - h^4 + 1) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step10 (h t : R) :
    stepV h (1, (0)) (v6 (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t + h^4 + h^2*t^2 - h^2*t + h^2) (-h^9*t^2 + h^9*t - 3*h^7*t^2 + 4*h^7*t - h^5*t^2 + 3*h^5*t + h^5 + h^3*t^2 + h^3 - h*t) (-h^5*t + h^5 + h^3) (-h^4*t^2 + 2*h^4*t - h^4 + 1) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h)) = v6 (-h^5*t + h^5 + h^3) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 2*h^6*t + h^6 + h^4*t + 2*h^4 + h^2*t^2 - h^2*t + h^2) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (-h^9*t^2 + h^9*t - 2*h^7*t^2 + 2*h^7*t + h^7 + h^5*t + 2*h^5 + h^3*t^2 - h*t) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step11 (h t : R) :
    stepV h (0, (0)) (v6 (-h^5*t + h^5 + h^3) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 2*h^6*t + h^6 + h^4*t + 2*h^4 + h^2*t^2 - h^2*t + h^2) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (-h^9*t^2 + h^9*t - 2*h^7*t^2 + 2*h^7*t + h^7 + h^5*t + 2*h^5 + h^3*t^2 - h*t) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1)) = v6 (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 3*h^5*t + 2*h^5) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (-h^6*t^2 + h^6*t + h^4 + h^2*t^2 - 2*h^2*t + 2*h^2) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step12 (h t : R) :
    stepV h (1, (0)) (v6 (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + h^4 - h^2) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 3*h^5*t + 2*h^5) (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (-h^6*t^2 + h^6*t + h^4 + h^2*t^2 - 2*h^2*t + 2*h^2) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h)) = v6 (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (h^8*t^2 - h^8*t + 2*h^6*t^2 - 3*h^6*t + h^4*t^2 - 3*h^4*t - h^2*t) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) (h^9*t^2 - h^9*t + 2*h^7*t^2 - 3*h^7*t - 2*h^5*t - h^3*t + h^3 + h) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t^2 - h^4*t + 2*h^4 + h^2*t^2 - 3*h^2*t + 3*h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step13 (h t : R) :
    stepV h (0, (0)) (v6 (h^7*t^2 - h^7*t + h^5*t^2 - h^5*t - h^5 - h^3*t - h^3 - h*t + h) (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (h^8*t^2 - h^8*t + 2*h^6*t^2 - 3*h^6*t + h^4*t^2 - 3*h^4*t - h^2*t) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) (h^9*t^2 - h^9*t + 2*h^7*t^2 - 3*h^7*t - 2*h^5*t - h^3*t + h^3 + h) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t^2 - h^4*t + 2*h^4 + h^2*t^2 - 3*h^2*t + 3*h^2)) = v6 (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (h^9*t^2 - h^9*t + 2*h^7*t^2 - 2*h^7*t - h^7 - 3*h^5 - 2*h^3*t - h*t + 2*h) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) (h^6*t^2 - h^6*t + 2*h^4*t^2 - 4*h^4*t + h^4 - 2*h^2*t + h^2) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t^2 - h^4*t + 2*h^4 + h^2*t^2 - 3*h^2*t + 3*h^2) (h^5*t^2 - 3*h^5*t + 2*h^5 + h^3*t^2 - 4*h^3*t + 4*h^3 + h) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem proton_step14 (h t : R) :
    stepV h (1, (0)) (v6 (h^8*t^2 - h^8*t + h^6*t^2 - h^6*t - h^6 - h^4*t^2 + h^4*t - 2*h^4 - h^2*t + h^2 + 1) (h^9*t^2 - h^9*t + 2*h^7*t^2 - 2*h^7*t - h^7 - 3*h^5 - 2*h^3*t - h*t + 2*h) (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) (h^6*t^2 - h^6*t + 2*h^4*t^2 - 4*h^4*t + h^4 - 2*h^2*t + h^2) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t^2 - h^4*t + 2*h^4 + h^2*t^2 - 3*h^2*t + 3*h^2) (h^5*t^2 - 3*h^5*t + 2*h^5 + h^3*t^2 - 4*h^3*t + 4*h^3 + h)) = v6 (-h^7*t^2 + h^7*t - h^5*t^2 + 2*h^5*t + h^3*t^2 - h^3*t + h^3 - h*t + h) (-h^8*t^2 + h^8*t - 2*h^6*t^2 + 3*h^6*t + h^4*t^2 - h^4*t + 2*h^4 + h^2*t^2 - 3*h^2*t + 3*h^2) (h^6*t - h^6 - h^4 - 2*h^2*t + 2*h^2 + 1) (h^5*t^2 - 3*h^5*t + 2*h^5 + h^3*t^2 - 4*h^3*t + 4*h^3 + h) (h^7*t - h^7 + h^5*t^2 - h^5*t - h^5 + h^3*t^2 - 5*h^3*t + 3*h^3 - h*t + 2*h) (2*h^6*t^2 - 4*h^6*t + 2*h^6 + 3*h^4*t^2 - 8*h^4*t + 5*h^4 - 2*h^2*t + 2*h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step6 (h t : R) :
    stepV h (0, (-h*t)) (v6 (1 - h^4) (-h^5 - h^3) (h^3) (-h^2) (h^4 + h^2) (0)) = v6 (h^5*t - h^5 - h^3 - h*t) (h^6*t - h^6 + h^4*t - 2*h^4 + 1) (-h^4*t - h^2) (h^3*t) (-h^5*t - h^3*t) (h^4 + h^2) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step7 (h t : R) :
    stepV h (0, (-h*t)) (v6 (h^5*t - h^5 - h^3 - h*t) (h^6*t - h^6 + h^4*t - 2*h^4 + 1) (-h^4*t - h^2) (h^3*t) (-h^5*t - h^3*t) (h^4 + h^2)) = v6 (-h^6*t^2 + 2*h^6*t - h^6 + 2*h^4*t - 2*h^4 + h^2*t^2 + 1) (-h^7*t^2 + 2*h^7*t - h^7 - h^5*t^2 + 4*h^5*t - 3*h^5 - h^3 - 2*h*t + h) (h^5*t^2 + 2*h^3*t) (-h^4*t^2 - h^2) (h^6*t^2 + h^4*t^2 + h^4 + h^2) (-2*h^5*t + h^5 - 2*h^3*t + h^3) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step8 (h t : R) :
    stepV h (1, (-h)) (v6 (-h^6*t^2 + 2*h^6*t - h^6 + 2*h^4*t - 2*h^4 + h^2*t^2 + 1) (-h^7*t^2 + 2*h^7*t - h^7 - h^5*t^2 + 4*h^5*t - 3*h^5 - h^3 - 2*h*t + h) (h^5*t^2 + 2*h^3*t) (-h^4*t^2 - h^2) (h^6*t^2 + h^4*t^2 + h^4 + h^2) (-2*h^5*t + h^5 - 2*h^3*t + h^3)) = v6 (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 - h^3*t^2 + 2*h^3*t - h) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + 2*h^2*t) (-h^6*t^2 + 2*h^6*t - h^6 + 2*h^4*t - 2*h^4 + h^2*t^2 + 1) (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (-h^7*t^2 + 2*h^7*t - h^7 - h^5*t^2 + 4*h^5*t - 3*h^5 - h^3 - 2*h*t + h) (-h^4*t^2 - h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step9 (h t : R) :
    stepV h (0, (0)) (v6 (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 - h^3*t^2 + 2*h^3*t - h) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + 2*h^2*t) (-h^6*t^2 + 2*h^6*t - h^6 + 2*h^4*t - 2*h^4 + h^2*t^2 + 1) (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (-h^7*t^2 + 2*h^7*t - h^7 - h^5*t^2 + 4*h^5*t - 3*h^5 - h^3 - 2*h*t + h) (-h^4*t^2 - h^2)) = v6 (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + 2*h^2*t) (h^9*t^2 - 2*h^9*t + h^9 + 3*h^7*t^2 - 6*h^7*t + 4*h^7 + 2*h^5*t^2 - 2*h^5*t + 4*h^5 - h^3*t^2 + 4*h^3*t - h) (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (h^2*t^2 + 1) (-h^4*t^2 - h^2) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step10 (h t : R) :
    stepV h (1, (0)) (v6 (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + 2*h^2*t) (h^9*t^2 - 2*h^9*t + h^9 + 3*h^7*t^2 - 6*h^7*t + 4*h^7 + 2*h^5*t^2 - 2*h^5*t + 4*h^5 - h^3*t^2 + 4*h^3*t - h) (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (h^2*t^2 + 1) (-h^4*t^2 - h^2) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h)) = v6 (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (-h^4*t^2 - h^2) (h^8*t^2 - 2*h^8*t + h^8 + 3*h^6*t^2 - 6*h^6*t + 4*h^6 + h^4*t^2 - 2*h^4*t + 4*h^4 + 2*h^2*t) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (h^9*t^2 - 2*h^9*t + h^9 + 3*h^7*t^2 - 6*h^7*t + 4*h^7 + h^5*t^2 - 2*h^5*t + 4*h^5 - h^3*t^2 + 4*h^3*t - h^3 - h) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step11 (h t : R) :
    stepV h (0, (0)) (v6 (h^5*t^2 - 2*h^5*t + h^5 - 2*h^3*t + 2*h^3) (-h^4*t^2 - h^2) (h^8*t^2 - 2*h^8*t + h^8 + 3*h^6*t^2 - 6*h^6*t + 4*h^6 + h^4*t^2 - 2*h^4*t + 4*h^4 + 2*h^2*t) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (h^9*t^2 - 2*h^9*t + h^9 + 3*h^7*t^2 - 6*h^7*t + 4*h^7 + h^5*t^2 - 2*h^5*t + 4*h^5 - h^3*t^2 + 4*h^3*t - h^3 - h) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1)) = v6 (-h^4*t^2 - h^2) (-2*h^5*t + h^5 - 2*h^3*t + h^3) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + 2*h^4 + h^2) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step12 (h t : R) :
    stepV h (1, (0)) (v6 (-h^4*t^2 - h^2) (-2*h^5*t + h^5 - 2*h^3*t + h^3) (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (h^6*t^2 - 2*h^6*t + h^6 + h^4*t^2 - 2*h^4*t + 2*h^4 + h^2) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t)) = v6 (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - h^4*t^2 - 2*h^4 - 2*h^2*t) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) (-h^9*t^2 + 2*h^9*t - h^9 - 2*h^7*t^2 + 4*h^7*t - 3*h^7 - 2*h^5*t - h^5 + h^3*t^2 - 4*h^3*t + 2*h^3 + h) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step13 (h t : R) :
    stepV h (0, (0)) (v6 (-h^7*t^2 + 2*h^7*t - h^7 - 2*h^5*t^2 + 4*h^5*t - 3*h^5 - 2*h^3 - 2*h*t + h) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - h^4*t^2 - 2*h^4 - 2*h^2*t) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) (-h^9*t^2 + 2*h^9*t - h^9 - 2*h^7*t^2 + 4*h^7*t - 3*h^7 - 2*h^5*t - h^5 + h^3*t^2 - 4*h^3*t + 2*h^3 + h) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + h^2)) = v6 (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (-h^9*t^2 + 2*h^9*t - h^9 - 3*h^7*t^2 + 6*h^7*t - 4*h^7 - 2*h^5*t^2 + 4*h^5*t - 5*h^5 + h^3*t^2 - 2*h^3*t - h^3 - 2*h*t + 2*h) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) (-h^6*t^2 + 2*h^6*t - h^6 - h^4*t^2 + 2*h^4*t - 2*h^4 - 2*h^2*t) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + h^2) (h^5*t^2 - 2*h^5*t + h^5 + h^3*t^2 - 4*h^3*t + 3*h^3 + h) := by
  rw [stepV0]; apply v6_congr <;> ring

set_option maxHeartbeats 1000000 in
private theorem neutron_step14 (h t : R) :
    stepV h (1, (0)) (v6 (-h^8*t^2 + 2*h^8*t - h^8 - 2*h^6*t^2 + 4*h^6*t - 3*h^6 - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (-h^9*t^2 + 2*h^9*t - h^9 - 3*h^7*t^2 + 6*h^7*t - 4*h^7 - 2*h^5*t^2 + 4*h^5*t - 5*h^5 + h^3*t^2 - 2*h^3*t - h^3 - 2*h*t + 2*h) (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) (-h^6*t^2 + 2*h^6*t - h^6 - h^4*t^2 + 2*h^4*t - 2*h^4 - 2*h^2*t) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + h^2) (h^5*t^2 - 2*h^5*t + h^5 + h^3*t^2 - 4*h^3*t + 3*h^3 + h)) = v6 (h^7*t^2 - 2*h^7*t + h^7 + h^5*t^2 - 2*h^5*t + 2*h^5 + 2*h^3*t) (h^8*t^2 - 2*h^8*t + h^8 + 2*h^6*t^2 - 4*h^6*t + 3*h^6 + h^4*t^2 + 2*h^4 + h^2) (-h^6*t^2 + 2*h^6*t - h^6 + 2*h^4*t - 2*h^4 + h^2*t^2 - 2*h^2*t + h^2 + 1) (h^5*t^2 - 2*h^5*t + h^5 + h^3*t^2 - 4*h^3*t + 3*h^3 + h) (-h^7*t^2 + 2*h^7*t - h^7 - h^5*t^2 + 4*h^5*t - 3*h^5 + h^3*t^2 - 2*h^3*t - 2*h*t + 2*h) (-2*h^4*t + h^4 - 2*h^2*t + h^2) := by
  rw [stepV1]; apply v6_congr <;> ring

set_option maxHeartbeats 2000000 in
/-- **`ε(Δ)` in `h`**, for any `t` with `2t = 1`. -/
theorem eps_delta_t (h t : R) (h2 : (2 : R) * t = 1) :
    epsV (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (-h*t)) (stepV h (0, (-h*t)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (v6 1 0 0 0 0 0)))))))))))))))) - epsV (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (-h*t)) (stepV h (0, (-h*t)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (v6 1 0 0 0 0 0))))))))))))))))
      = h * (h ^ 6 + h ^ 5 - 5 * h ^ 3 - 9 * h ^ 2 - 10 * h - 4) * t * t := by
  simp only [core_step0 h t, core_step1 h t, core_step2 h t, core_step3 h t, core_step4 h t, core_step5 h t, proton_step6 h t, proton_step7 h t, proton_step8 h t, proton_step9 h t, proton_step10 h t, proton_step11 h t, proton_step12 h t, proton_step13 h t, proton_step14 h t, neutron_step6 h t, neutron_step7 h t, neutron_step8 h t, neutron_step9 h t, neutron_step10 h t, neutron_step11 h t, neutron_step12 h t, neutron_step13 h t, neutron_step14 h t, epsV_v6]
  linear_combination (h^8*t - h^8 - h^7 - h^6 + h^5 + h^4*t + 5*h^4 + 4*h^3*t + 5*h^3 + 5*h^2*t + 4*h^2 + 2*h*t + h) * h2


theorem trM_v6 (z h a b c d e f : R) :
    trM z h (v6 a b c d e f)
      = a + z * b + z * c + z ^ 2 * d + z ^ 2 * e + (h * z ^ 2 + z) * f := by
  simp [trM, TRM, Fin.sum_univ_six, v6]; ring

set_option maxHeartbeats 2000000 in
/-- **`tr_M(Δ)` in `h` and `z`**, for any `t` with `2t = 1`: quadratic in `z`. -/
theorem trace_delta_t (h t z : R) (h2 : (2 : R) * t = 1) :
    trM z h (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (-h*t)) (stepV h (0, (-h*t)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (v6 1 0 0 0 0 0)))))))))))))))) - trM z h (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (0)) (stepV h (0, (0)) (stepV h (1, (-h*t)) (stepV h (0, (-h*t)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (stepV h (1, (-h)) (stepV h (0, (0)) (v6 1 0 0 0 0 0))))))))))))))))
      = h * (2 * h ^ 4 + h ^ 2 - 2 + (h ^ 5 - 5 * h ^ 3 - 10 * h) * z
          - (h ^ 6 + 9 * h ^ 4 + 14 * h ^ 2 + 2) * z ^ 2) * t * t := by
  simp only [core_step0 h t, core_step1 h t, core_step2 h t, core_step3 h t, core_step4 h t, core_step5 h t, proton_step6 h t, proton_step7 h t, proton_step8 h t, proton_step9 h t, proton_step10 h t, proton_step11 h t, proton_step12 h t, proton_step13 h t, proton_step14 h t, neutron_step6 h t, neutron_step7 h t, neutron_step8 h t, neutron_step9 h t, neutron_step10 h t, neutron_step11 h t, neutron_step12 h t, neutron_step13 h t, neutron_step14 h t, trM_v6]
  linear_combination (h^8*t*z - h^8*z - h^7*t*z^2 + h^7*t + 2*h^7*z^2 - h^7 - h^6*z + 2*h^5*t*z^2 + 7*h^5*z^2 - 2*h^5 + h^4*t*z + 5*h^4*z + 7*h^3*t*z^2 - h^3*t + 5*h^3*z^2 + h^3 + 5*h^2*t*z + 4*h^2*z + h*t*z^2 + h*t + h) * h2

variable [Invertible (2 : R)]

/-- The coordinate sum on `H3A R h`. -/
def eps (x : H3A R h) : R := epsV x.v

/-- **`ε(Δ)` for `Δ = NF(n) - NF(p)`** (neutron `udd`: shifts `-h/2, -h/2, -h`; proton
`uud`: shifts `0, -h/2, -h/2`). -/
theorem eps_delta (h : R) :
    eps (nucleon h (-h * ⅟2) (-h * ⅟2) (-h) - nucleon h 0 (-h * ⅟2) (-h * ⅟2))
      = h * (h ^ 6 + h ^ 5 - 5 * h ^ 3 - 9 * h ^ 2 - 10 * h - 4) * ⅟2 * ⅟2 := by
  have e : ∀ x y : H3A R h, eps (x - y) = epsV x.v - epsV y.v := by
    intro x y; show ∑ i, (x.v - y.v) i = _; simp [epsV, Finset.sum_sub_distrib]
  rw [e, nucleon_v, nucleon_v]
  exact eps_delta_t h ⅟2 (mul_invOf_self 2)


/-- **`tr_M(Δ)`** on `H3A R h`, quadratic in the Markov parameter `z`. -/
theorem trace_delta (h z : R) :
    H3A.trace z (nucleon h (-h * ⅟2) (-h * ⅟2) (-h) - nucleon h 0 (-h * ⅟2) (-h * ⅟2))
      = h * (2 * h ^ 4 + h ^ 2 - 2 + (h ^ 5 - 5 * h ^ 3 - 10 * h) * z
          - (h ^ 6 + 9 * h ^ 4 + 14 * h ^ 2 + 2) * z ^ 2) * ⅟2 * ⅟2 := by
  have e : ∀ x y : H3A R h, H3A.trace z (x - y) = trM z h x.v - trM z h y.v := by
    intro x y; show trM z h (x.v - y.v) = _
    simp [trM, sub_mul, Finset.sum_sub_distrib]
  rw [e, nucleon_v, nucleon_v]
  exact trace_delta_t h ⅟2 z (mul_invOf_self 2)

omit [Invertible (2 : R)] in
/-- `h = Q - Qi` with `Q Qi = 1`: the `h`-polynomial in `Q`. -/
theorem eps_in_Q (Q Qi T : R) (hq : Q * Qi = 1) :
    (Q - Qi) * ((Q - Qi) ^ 6 + (Q - Qi) ^ 5 - 5 * (Q - Qi) ^ 3 - 9 * (Q - Qi) ^ 2
        - 10 * (Q - Qi) - 4) * T * T
      = (Q - 1) * (Q + 1) * (Q^12 + Q^11 - 6*Q^10 - 10*Q^9 + 6*Q^8 + 15*Q^7 - 6*Q^6 - 15*Q^5 + 6*Q^4 + 10*Q^3 - 6*Q^2 - Q + 1) * T * T * Qi ^ 7 := by
  linear_combination (-Q^13*Qi^6*T^2 - Q^12*Qi^6*T^2 - Q^12*Qi^5*T^2 + 7*Q^11*Qi^6*T^2 - Q^11*Qi^5*T^2 - Q^11*Qi^4*T^2 + 11*Q^10*Qi^6*T^2 + 7*Q^10*Qi^5*T^2 - Q^10*Qi^4*T^2 - Q^10*Qi^3*T^2 - 12*Q^9*Qi^6*T^2 + 11*Q^9*Qi^5*T^2 + 7*Q^9*Qi^4*T^2 - Q^9*Qi^3*T^2 - Q^9*Qi^2*T^2 - 25*Q^8*Qi^6*T^2 - 12*Q^8*Qi^5*T^2 + 11*Q^8*Qi^4*T^2 + 7*Q^8*Qi^3*T^2 - Q^8*Qi^2*T^2 - Q^8*Qi*T^2 + 12*Q^7*Qi^6*T^2 - 25*Q^7*Qi^5*T^2 - 12*Q^7*Qi^4*T^2 + 11*Q^7*Qi^3*T^2 + 7*Q^7*Qi^2*T^2 - Q^7*Qi*T^2 - Q^7*T^2 + 30*Q^6*Qi^6*T^2 + 12*Q^6*Qi^5*T^2 - 25*Q^6*Qi^4*T^2 - 12*Q^6*Qi^3*T^2 + 11*Q^6*Qi^2*T^2 + 7*Q^6*Qi*T^2 - Q^6*T^2 - 12*Q^5*Qi^6*T^2 + 30*Q^5*Qi^5*T^2 + 12*Q^5*Qi^4*T^2 - 25*Q^5*Qi^3*T^2 - 12*Q^5*Qi^2*T^2 + 11*Q^5*Qi*T^2 - 25*Q^4*Qi^6*T^2 - 12*Q^4*Qi^5*T^2 + 30*Q^4*Qi^4*T^2 + 12*Q^4*Qi^3*T^2 - 25*Q^4*Qi^2*T^2 + 9*Q^4*Qi*T^2 + 5*Q^4*T^2 + 12*Q^3*Qi^6*T^2 - 25*Q^3*Qi^5*T^2 - 12*Q^3*Qi^4*T^2 + 30*Q^3*Qi^3*T^2 - 23*Q^3*Qi^2*T^2 - 10*Q^3*Qi*T^2 + 9*Q^3*T^2 + 11*Q^2*Qi^6*T^2 + 12*Q^2*Qi^5*T^2 - 25*Q^2*Qi^4*T^2 + 23*Q^2*Qi^3*T^2 + 10*Q^2*Qi^2*T^2 - 23*Q^2*Qi*T^2 + 10*Q^2*T^2 - 7*Q*Qi^6*T^2 + 11*Q*Qi^5*T^2 - 9*Q*Qi^4*T^2 - 10*Q*Qi^3*T^2 + 23*Q*Qi^2*T^2 - 20*Q*Qi*T^2 + 4*Q*T^2 - Qi^6*T^2 + 5*Qi^4*T^2 - 9*Qi^3*T^2 + 10*Qi^2*T^2 - 4*Qi*T^2) * hq

/-- **`prop:qbeta-counit-closed-form`.** On the full-twist nucleon words, with
`h = q - q⁻¹`, `ε(Δ)·𝔈₀ = m_e (q+1) P₁₂(q) / (4 q⁸)` (`𝔈₀ = m_e/(q(q-1))`, `d = q - 1`),
`P₁₂(q) = Q^12 + Q^11 - 6*Q^10 - 10*Q^9 + 6*Q^8 + 15*Q^7 - 6*Q^6 - 15*Q^5 + 6*Q^4 + 10*Q^3 - 6*Q^2 - Q + 1`. -/
theorem qbeta_counit_closed_form (me : R) (q d : Rˣ) (hd : (d : R) = (q : R) - 1) :
    eps (nucleon ((q : R) - ↑q⁻¹) (-((q : R) - ↑q⁻¹) * ⅟2) (-((q : R) - ↑q⁻¹) * ⅟2)
          (-((q : R) - ↑q⁻¹))
        - nucleon ((q : R) - ↑q⁻¹) 0 (-((q : R) - ↑q⁻¹) * ⅟2) (-((q : R) - ↑q⁻¹) * ⅟2))
        * E0 me q d
      = me * ((q : R) + 1) * ((q : R)^12 + (q : R)^11 - 6*(q : R)^10 - 10*(q : R)^9 + 6*(q : R)^8 + 15*(q : R)^7 - 6*(q : R)^6 - 15*(q : R)^5 + 6*(q : R)^4 + 10*(q : R)^3 - 6*(q : R)^2 - (q : R) + 1) * ⅟2 * ⅟2 * (↑q⁻¹ : R) ^ 8 := by
  have hq : (q : R) * (↑q⁻¹ : R) = 1 := Units.mul_inv q
  have hdi : (↑d⁻¹ : R) * (d : R) = 1 := Units.inv_mul d
  rw [eps_delta, eps_in_Q _ _ _ hq, E0_eq, ← hd]
  linear_combination (me * ((q : R) + 1) * ((q : R)^12 + (q : R)^11 - 6*(q : R)^10 - 10*(q : R)^9 + 6*(q : R)^8 + 15*(q : R)^7 - 6*(q : R)^6 - 15*(q : R)^5 + 6*(q : R)^4 + 10*(q : R)^3 - 6*(q : R)^2 - (q : R) + 1) * ⅟2 * ⅟2 * (↑q⁻¹ : R) ^ 8) * hdi

end QOU.Nuclear.QbetaCounitClosedForm
