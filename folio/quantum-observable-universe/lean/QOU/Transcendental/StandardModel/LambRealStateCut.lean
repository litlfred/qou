import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

/-!
# The real-state cut of the Lamb electron factor is the literature cut

In units `m_e = 1` and with `t = w²`, `realStateCut w` is the jump of the electron factor built from
its real intermediate states: an electron with a photon for every `t > 0`, and an electron–positron
pair for `t > 4`. Each channel is the average over the directions of its two-body phase space of a
rational function. `litCut w` is the jump read off the published electron factor.
`realStateCut_eq_litCut` says that they agree for every `w > 0`.

* The numerators `vertexNum`, `spanNum`, `selfNum` are the values of the Dirac traces of the three
  diagrams. They are computed outside this file, by exact computer algebra
  (`computations/probes/lamb_selfenergy_a50_realstate/`); here they are definitions.
* The double pole of the spanning photon is the derivative of the pair average in the squared mass
  of one line, at `1`.
* The photon channel gives the bracket present for all `t`; the pair channel gives the bracket
  present for `t > 4`. Each average is an integral of a rational function of the cosine, whose even
  part integrates to an arctangent.

Archimedean step: T3 realStateCut_eq_litCut

LaTeX label: `conj:lamb-self-energy-real-state`

-- Ref: [eides-grotch-shelyuto2001-light-hydrogenlike] electron factor of order `α(Zα)⁵`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

/-- Trace of the electron line with a vertex correction; `a = p_z`, photon momentum `(l₀, ·, ·, l₃)`,
`P = l₁² + l₂²`. -/
def vertexNum (a l0 l3 P : ℂ) : ℂ :=
  -4 * (a ^ 2 * l0 - a ^ 2 - 2 * a * l0 * l3 + 2 * l0 ^ 2 + 4 * l0 + 2 * P + 2 * l3 ^ 2 - 4)

/-- Trace of the electron line with a photon across both Coulomb vertices. -/
def spanNum (a l0 l3 P : ℂ) : ℂ :=
  4 * (-2 * a * l0 * l3 - 2 * a * l3 + l0 ^ 3 + 3 * l0 ^ 2 + 3 * l0 * P + 3 * l0 * l3 ^ 2
    - 6 * l0 - P - l3 ^ 2 + 4)

/-- Trace of the electron line with a self-energy `A p̸ + B` on the inner line. -/
def selfNum (a A B : ℂ) : ℂ := -2 * (3 * a ^ 2 * A + a ^ 2 * B - 4 * A - 4 * B)

/-- Electron and photon on shell, `w = √t`, `s = 1 + w²`, `c` the cosine of the angle. -/
noncomputable def photonIntegrand (w : ℝ) (c : ℝ) : ℂ :=
  let s : ℂ := 1 + w ^ 2
  let l0 : ℂ := w ^ 2 / (2 * s) * (1 + I * w * c)
  let l3 : ℂ := w ^ 2 / (2 * s) * (I * w + c)
  let P : ℂ := w ^ 4 / (4 * s) * (1 - c ^ 2)
  2 * vertexNum (I * w) l0 l3 P / (-2 * l0) / w ^ 2 + spanNum (I * w) l0 l3 P / (-2 * l0) ^ 2

/-- The electron–photon channel: two-body phase space times the average over directions. -/
noncomputable def photonCut (w : ℝ) : ℂ :=
  (w ^ 2 / (1 + w ^ 2) : ℂ) * ((1 / 2) * ∫ c in (-1 : ℝ)..1, photonIntegrand w c)

/-- Momentum of the pair, one line with squared mass `M`. -/
noncomputable def pairMom (w M : ℝ) : ℝ := √(((1 - M - w ^ 2) / (2 * w)) ^ 2 - M)

/-- Average of the numerator `N` over the directions of a pair, one line with squared mass `M`. -/
noncomputable def pairAverage (N : ℂ → ℂ → ℂ → ℂ → ℂ) (w M : ℝ) : ℂ :=
  let r : ℂ := pairMom w M
  (2 * r / w) * ((1 / 2) * ∫ c in (-1 : ℝ)..1,
    N (I * w) (1 - I * r * c) (-I * ((1 - M - w ^ 2) / (2 * w))) (r ^ 2 * (1 - c ^ 2))
      / (1 + M - 2 * I * r * c))

/-- The electron–positron channel: two vertex diagrams and the spanning photon. -/
noncomputable def pairCut (w : ℝ) : ℂ :=
  2 * pairAverage vertexNum w 1 / w ^ 2 + deriv (pairAverage spanNum w) 1

/-- The electron–photon cut of the self-energy on the inner line. -/
noncomputable def selfCut (w : ℝ) : ℂ :=
  let s : ℂ := 1 + w ^ 2
  let β : ℂ := w ^ 2 / s
  selfNum (I * w) (-β * (s + 1) / (4 * s)) β / w ^ 4

/-- The real-state cut, `t = w²`. -/
noncomputable def realStateCut (w : ℝ) : ℂ :=
  (w ^ 2 / 4) * ((photonCut w + if 2 < w then pairCut w else 0) / 4 + selfCut w)

/-- The coefficient of the arctangent, `c(t) = 1/2 - t/8 + 2/t`. -/
noncomputable def cutCoeff (t : ℝ) : ℝ := 1 / 2 - t / 8 + 2 / t

/-- The cut of the published electron factor at `t = w²`. -/
noncomputable def litCut (w : ℝ) : ℝ :=
  let t := w ^ 2
  t * (1 / 2 - t / (8 * (1 + t)) + 2 / t - cutCoeff t * Real.arctan w / w)
  + if 2 < w then
      t * ((-1 / 2 + 1 / (4 - t) - 3 / (2 * t)) * √((t - 4) / t)
        + cutCoeff t * Real.arctan (√(t - 4) / 2) / w)
    else 0

/-! ### Two elementary facts -/

theorem integral_even_part {f : ℝ → ℂ} (hf : Continuous f) :
    ∫ c in (-1 : ℝ)..1, f c = ∫ c in (-1 : ℝ)..1, (f c + f (-c)) / 2 := by
  have h : ∫ c in (-1 : ℝ)..1, f (-c) = ∫ c in (-1 : ℝ)..1, f c := by
    rw [intervalIntegral.integral_comp_neg]; simp
  have h2 : Continuous fun c : ℝ => f (-c) := hf.comp continuous_neg
  rw [intervalIntegral.integral_div, intervalIntegral.integral_add
    (hf.intervalIntegrable _ _) (h2.intervalIntegrable _ _), h]
  ring

/-- `∫ (α/(1+w²c²)² + β/(1+w²c²) + γ + δ c²) dc` over `[-1,1]`. -/
theorem integral_kernel {w : ℝ} (hw : w ≠ 0) (α β γ δ : ℝ) :
    ∫ c in (-1 : ℝ)..1, (α / (1 + w ^ 2 * c ^ 2) ^ 2 + β / (1 + w ^ 2 * c ^ 2) + γ + δ * c ^ 2)
      = α * (1 / (1 + w ^ 2) + Real.arctan w / w) + 2 * β * (Real.arctan w / w) + 2 * γ
        + 2 * δ / 3 := by
  have hp : ∀ c : ℝ, 1 + w ^ 2 * c ^ 2 ≠ 0 := fun c => by positivity
  have hd : ∀ c ∈ Set.uIcc (-1 : ℝ) 1, HasDerivAt
      (fun c : ℝ => α * (c / (2 * (1 + w ^ 2 * c ^ 2)) + Real.arctan (w * c) / (2 * w))
        + β * (Real.arctan (w * c) / w) + γ * c + δ * (c ^ 3 / 3))
      (α / (1 + w ^ 2 * c ^ 2) ^ 2 + β / (1 + w ^ 2 * c ^ 2) + γ + δ * c ^ 2) c := by
    intro c _
    have hc := hp c
    have e1 : HasDerivAt (fun c : ℝ => 2 * (1 + w ^ 2 * c ^ 2)) (2 * (w ^ 2 * (2 * c))) c := by
      simpa using (((hasDerivAt_pow 2 c).const_mul (w ^ 2)).const_add 1).const_mul 2
    have e2 := (hasDerivAt_id c).div e1 (by simpa using hc)
    have e3 : HasDerivAt (fun c : ℝ => Real.arctan (w * c)) (1 / (1 + (w * c) ^ 2) * w) c := by
      simpa using ((hasDerivAt_id c).const_mul w).arctan
    have e4 : HasDerivAt (fun c : ℝ => c ^ 3 / 3) (c ^ 2) c := by
      have := (hasDerivAt_pow 3 c).div_const 3
      convert this using 1; norm_num
    have e := ((((e2.add (e3.div_const (2 * w))).const_mul α).add
      ((e3.div_const w).const_mul β)).add ((hasDerivAt_id c).const_mul γ)).add (e4.const_mul δ)
    have hc' : 1 + (w * c) ^ 2 ≠ 0 := by rw [mul_pow]; exact hc
    refine HasDerivAt.congr_deriv (f' := _) e ?_
    simp only [id]
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd]
  · have h1 := hp 1
    simp only [mul_neg, mul_one, Real.arctan_neg]
    norm_num
    field_simp
    ring
  · refine Continuous.intervalIntegrable ?_ _ _
    refine ((Continuous.div ?_ ?_ fun c => pow_ne_zero 2 (hp c)).add
      (Continuous.div ?_ ?_ hp)).add ?_ |>.add ?_ <;> fun_prop

/-! ### Electron and photon -/

theorem one_add_mul_I_ne_zero (x : ℝ) : (1 + I * x : ℂ) ≠ 0 := fun h => by
  have := congrArg Complex.re h; simp at this

theorem photonIntegrand_even {w : ℝ} (hw : w ≠ 0) (c : ℝ) :
    (photonIntegrand w c + photonIntegrand w (-c)) / 2
      = (((w ^ 2 + 1) ^ 2 * (w ^ 2 + 4) * 8 / w ^ 4 / (1 + w ^ 2 * c ^ 2) ^ 2
          + -(2 * (w ^ 2 + 1) * (w ^ 2 + 2) * (w ^ 2 + 12) / w ^ 4) / (1 + w ^ 2 * c ^ 2)
          + 2 * (w ^ 4 + 10 * w ^ 2 + 8) / (w ^ 2 * (1 + w ^ 2)) + 0 * c ^ 2 : ℝ) : ℂ) := by
  have h1 := one_add_mul_I_ne_zero (w * c)
  have h2 := one_add_mul_I_ne_zero (-(w * c))
  have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
    have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hw2 : (w : ℂ) ^ 2 = -(I * w) ^ 2 := by rw [mul_pow, I_sq]; ring
  have hw4 : (w : ℂ) ^ 4 = (I * w) ^ 4 := by rw [mul_pow, I_pow_four]; ring
  have ha : I * (w : ℂ) ≠ 0 := mul_ne_zero I_ne_zero (by exact_mod_cast hw)
  push_cast at h1 h2 ⊢
  simp only [photonIntegrand, vertexNum, spanNum, ofReal_neg]
  rw [hw2] at hs
  rw [mul_neg, ← mul_assoc] at h2
  rw [← mul_assoc] at h1
  simp only [hw2, hw4]
  generalize I * (w : ℂ) = a at *
  rw [show (1 + -a ^ 2 * (c : ℂ) ^ 2) = (1 + a * c) * (1 + -(a * c)) by ring]
  simp only [mul_neg (a : ℂ) (c : ℂ)]
  generalize (c : ℂ) = c at *
  field_simp
  ring

theorem photonIntegrand_continuous {w : ℝ} (hw : w ≠ 0) : Continuous (photonIntegrand w) := by
  have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
    have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hd : ∀ c : ℝ, -2 * ((w : ℂ) ^ 2 / (2 * (1 + w ^ 2)) * (1 + I * w * c)) ≠ 0 := fun c => by
    have := one_add_mul_I_ne_zero (w * c)
    push_cast at this
    rw [← mul_assoc] at this
    exact mul_ne_zero (by norm_num) (mul_ne_zero (div_ne_zero (pow_ne_zero 2 hw0)
      (mul_ne_zero two_ne_zero hs)) this)
  unfold photonIntegrand vertexNum spanNum
  refine Continuous.add ((Continuous.div ?_ ?_ hd).div_const _)
    (Continuous.div ?_ ?_ fun c => pow_ne_zero 2 (hd c)) <;> fun_prop

theorem photon_part {w : ℝ} (hw : w ≠ 0) :
    ((w : ℂ) ^ 2 / 4) * (photonCut w / 4 + selfCut w)
      = ((w ^ 2 * (1 / 2 - w ^ 2 / (8 * (1 + w ^ 2)) + 2 / w ^ 2
          - cutCoeff (w ^ 2) * Real.arctan w / w) : ℝ) : ℂ) := by
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hs : (1 + (w : ℂ) ^ 2) ≠ 0 := by
    have : (1 + w ^ 2 : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hI : ((I * w) ^ 2 : ℂ) = -(w : ℂ) ^ 2 := by rw [mul_pow, I_sq]; ring
  rw [photonCut, integral_even_part (photonIntegrand_continuous hw)]
  simp only [photonIntegrand_even hw]
  rw [intervalIntegral.integral_ofReal, integral_kernel hw, selfCut, selfNum, hI, cutCoeff]
  push_cast
  generalize (↑(Real.arctan w) : ℂ) = A
  field_simp
  ring

/-! ### Electron and positron -/

/-- The integrand of `pairAverage`. -/
noncomputable def pairIntegrand (N : ℂ → ℂ → ℂ → ℂ → ℂ) (w M r c : ℝ) : ℂ :=
  N (I * w) (1 - I * r * c) (-I * ((1 - M - w ^ 2) / (2 * w))) ((r : ℂ) ^ 2 * (1 - c ^ 2))
    / (1 + M - 2 * I * r * c)

theorem pair_den_ne_zero {M : ℝ} (hM : 0 < M) (r c : ℝ) : (1 + M - 2 * I * r * c : ℂ) ≠ 0 :=
  fun h => by
    have := congrArg Complex.re h
    simp at this
    linarith

theorem vertexNum_pair {w M r : ℝ} (hw : w ≠ 0)
    (hr : r ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M) (l0 P : ℂ) :
    vertexNum (I * w) l0 (-I * ((1 - M - w ^ 2) / (2 * w))) P
      = -4 * (-(w : ℂ) ^ 2 * l0 + w ^ 2 - (1 - M - w ^ 2) * l0 + 2 * l0 ^ 2 + 4 * l0 + 2 * P
          - 2 * (r ^ 2 + M) - 4) := by
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hr' : (r : ℂ) ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M := by exact_mod_cast hr
  have hk : (w : ℂ) * ((1 - M - w ^ 2) / (2 * w)) = (1 - M - w ^ 2) / 2 := by field_simp
  rw [hr', vertexNum]
  linear_combination (-4 * (w : ℂ) ^ 2 * l0 + 4 * (w : ℂ) ^ 2 - 8 * ((w : ℂ) * ((1 - M - w ^ 2)
    / (2 * w))) * l0 - 8 * (((1 : ℂ) - M - w ^ 2) / (2 * w)) ^ 2) * I_sq + 8 * l0 * hk

theorem spanNum_pair {w M r : ℝ} (hw : w ≠ 0)
    (hr : r ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M) (l0 P : ℂ) :
    spanNum (I * w) l0 (-I * ((1 - M - w ^ 2) / (2 * w))) P
      = 4 * (-(1 - M - (w : ℂ) ^ 2) * (l0 + 1) + l0 ^ 3 + 3 * l0 ^ 2 + 3 * l0 * P
          - 3 * l0 * (r ^ 2 + M) - 6 * l0 - P + r ^ 2 + M + 4) := by
  have hw0 : (w : ℂ) ≠ 0 := by exact_mod_cast hw
  have hr' : (r : ℂ) ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M := by exact_mod_cast hr
  have hk : (w : ℂ) * ((1 - M - w ^ 2) / (2 * w)) = (1 - M - w ^ 2) / 2 := by field_simp
  rw [hr', spanNum]
  linear_combination (8 * ((w : ℂ) * ((1 - M - w ^ 2) / (2 * w))) * (l0 + 1)
    + (12 * l0 - 4) * (((1 : ℂ) - M - w ^ 2) / (2 * w)) ^ 2) * I_sq - 8 * (l0 + 1) * hk

theorem pair_even_combine {N₁ N₂ D₁ D₂ m β g₁ g₂ : ℂ} (h1 : D₁ ≠ 0) (h2 : D₂ ≠ 0) (_hm : m ≠ 0)
    (h : N₁ * D₂ + N₂ * D₁ = 2 * (β * m + (g₁ + g₂) * (D₁ * D₂))) :
    (N₁ / D₁ + N₂ / D₂) / 2
      = 0 / (D₁ * D₂ / m ^ 2) ^ 2 + β / m / (D₁ * D₂ / m ^ 2) + g₁ + g₂ := by
  rw [div_add_div _ _ h1 h2, zero_div, zero_add]
  have : N₁ * D₂ + D₁ * N₂ = 2 * (β * m + (g₁ + g₂) * (D₁ * D₂)) := by rw [← h]; ring
  rw [this]
  field_simp
  ring

theorem pair_even_vertex {w M r : ℝ} (hw : w ≠ 0) (hM : 0 < M)
    (hr : r ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M) (c : ℝ) :
    (pairIntegrand vertexNum w M r c + pairIntegrand vertexNum w M r (-c)) / 2
      = ((0 / (1 + (2 * r / (1 + M)) ^ 2 * c ^ 2) ^ 2
          + (-2 * (M ^ 2 - 6 * M + 2 * w ^ 2 - 3) / (M + 1)) / (1 + (2 * r / (1 + M)) ^ 2 * c ^ 2)
          + (2 * M - 10) + 0 * c ^ 2 : ℝ) : ℂ) := by
  have h1 := pair_den_ne_zero hM r c
  have h2 := pair_den_ne_zero hM r (-c)
  have hM1 : (1 + M : ℂ) ≠ 0 := by
    have : (1 + M : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hr2 : (r : ℂ) ^ 2 = -(I * r) ^ 2 := by rw [mul_pow, I_sq]; ring
  simp only [pairIntegrand, vertexNum_pair hw hr]
  push_cast at h2 ⊢
  have e : (1 + (2 * (r : ℂ) / (1 + M)) ^ 2 * c ^ 2)
      = (1 + M - 2 * I * r * c) * (1 + M - 2 * I * r * -c) / (1 + M) ^ 2 := by
    field_simp; linear_combination (4 * (r : ℂ) ^ 2 * c ^ 2) * I_sq
  rw [e, hr2]
  simp only [mul_assoc (2 : ℂ) I, mul_neg, sub_neg_eq_add] at h1 h2 ⊢
  rw [add_comm (M : ℂ) 1]
  generalize I * (r : ℂ) = b at *
  generalize (c : ℂ) = c at *
  generalize (M : ℂ) = M at *
  refine pair_even_combine h1 h2 hM1 ?_
  ring

theorem pair_even_span {w M r : ℝ} (hw : w ≠ 0) (hM : 0 < M)
    (hr : r ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M) (c : ℝ) :
    (pairIntegrand spanNum w M r c + pairIntegrand spanNum w M r (-c)) / 2
      = ((0 / (1 + (2 * r / (1 + M)) ^ 2 * c ^ 2) ^ 2
          + (-2 * (M ^ 3 - 3 * M ^ 2 + M * w ^ 2 - 5 * M - 3 * w ^ 2 - 1) / (M + 1))
            / (1 + (2 * r / (1 + M)) ^ 2 * c ^ 2)
          + (2 * M ^ 2 - 8 * M - 2 + 2 * w ^ 2) + -8 * r ^ 2 * c ^ 2 : ℝ) : ℂ) := by
  have h1 := pair_den_ne_zero hM r c
  have h2 := pair_den_ne_zero hM r (-c)
  have hM1 : (1 + M : ℂ) ≠ 0 := by
    have : (1 + M : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hr2 : (r : ℂ) ^ 2 = -(I * r) ^ 2 := by rw [mul_pow, I_sq]; ring
  simp only [pairIntegrand, spanNum_pair hw hr]
  push_cast at h2 ⊢
  have e : (1 + (2 * (r : ℂ) / (1 + M)) ^ 2 * c ^ 2)
      = (1 + M - 2 * I * r * c) * (1 + M - 2 * I * r * -c) / (1 + M) ^ 2 := by
    field_simp; linear_combination (4 * (r : ℂ) ^ 2 * c ^ 2) * I_sq
  rw [e, hr2]
  simp only [mul_assoc (2 : ℂ) I, mul_neg, sub_neg_eq_add] at h1 h2 ⊢
  rw [add_comm (M : ℂ) 1]
  generalize I * (r : ℂ) = b at *
  generalize (c : ℂ) = c at *
  generalize (M : ℂ) = M at *
  refine pair_even_combine h1 h2 hM1 ?_
  ring

theorem pairIntegrand_continuous {N : ℂ → ℂ → ℂ → ℂ → ℂ}
    (hN : ∀ a l3 : ℂ, Continuous fun x : ℂ × ℂ => N a x.1 l3 x.2) {M : ℝ} (hM : 0 < M) (w r : ℝ) :
    Continuous (pairIntegrand N w M r) := by
  unfold pairIntegrand
  refine Continuous.div ?_ (by fun_prop) (pair_den_ne_zero hM r)
  exact (hN _ _).comp (f := fun c : ℝ => ((1 - I * r * c : ℂ), (r : ℂ) ^ 2 * (1 - (c : ℂ) ^ 2)))
    (by fun_prop)

/-- The pair average in closed form, from the even part of its integrand. -/
theorem pairAverage_closed {N : ℂ → ℂ → ℂ → ℂ → ℂ}
    (hN : ∀ a l3 : ℂ, Continuous fun x : ℂ × ℂ => N a x.1 l3 x.2) {w M β γ δ : ℝ} (hM : 0 < M)
    (hr : 0 < pairMom w M)
    (he : ∀ c : ℝ, (pairIntegrand N w M (pairMom w M) c + pairIntegrand N w M (pairMom w M) (-c)) / 2
      = ((0 / (1 + (2 * pairMom w M / (1 + M)) ^ 2 * c ^ 2) ^ 2
          + β / (1 + (2 * pairMom w M / (1 + M)) ^ 2 * c ^ 2) + γ + δ * c ^ 2 : ℝ) : ℂ)) :
    pairAverage N w M = ((1 / w * (β * (1 + M) * Real.arctan (2 * pairMom w M / (1 + M))
      + 2 * pairMom w M * (γ + δ / 3)) : ℝ) : ℂ) := by
  have h : pairAverage N w M = (2 * (pairMom w M : ℂ) / w) * ((1 / 2) * ∫ c in (-1 : ℝ)..1,
    pairIntegrand N w M (pairMom w M) c) := rfl
  have hM1 : (1 + M : ℂ) ≠ 0 := by
    have : (1 + M : ℝ) ≠ 0 := by positivity
    exact_mod_cast this
  have hk : 2 * pairMom w M / (1 + M) ≠ 0 := by positivity
  rw [h, integral_even_part (pairIntegrand_continuous hN hM _ _)]
  simp only [he]
  rw [intervalIntegral.integral_ofReal, integral_kernel hk]
  have hr0 : (pairMom w M : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  push_cast
  generalize (↑(Real.arctan (2 * pairMom w M / (1 + M))) : ℂ) = A
  generalize (pairMom w M : ℂ) = r at *
  by_cases hw : (w : ℂ) = 0
  · simp [hw]
  field_simp
  ring

/-- The spanning pair average as a function of the squared mass `M`. -/
noncomputable def spanClosed (w M : ℝ) : ℝ :=
  1 / w * (-2 * (M ^ 3 - 3 * M ^ 2 + M * w ^ 2 - 5 * M - 3 * w ^ 2 - 1)
      * Real.arctan (2 * pairMom w M / (1 + M))
    + 2 * pairMom w M * (2 * M ^ 2 - 8 * M - 2 + 2 * w ^ 2 - 8 * pairMom w M ^ 2 / 3))

theorem pairMom_one {w : ℝ} (hw : 2 < w) :
    pairMom w 1 = √(w ^ 2 - 4) / 2 ∧ 0 < pairMom w 1 ∧ pairMom w 1 ^ 2 = w ^ 2 / 4 - 1 := by
  have h0 : 0 < w ^ 2 - 4 := by nlinarith
  have e : ((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1 = (√(w ^ 2 - 4) / 2) ^ 2 := by
    rw [div_pow _ (2 : ℝ), Real.sq_sqrt h0.le]; field_simp; ring
  have h : pairMom w 1 = √(w ^ 2 - 4) / 2 := by
    rw [pairMom, e, Real.sqrt_sq (by positivity)]
  refine ⟨h, by rw [h]; positivity, ?_⟩
  rw [h, div_pow, Real.sq_sqrt h0.le]; ring

theorem hasDerivAt_pairMom {w : ℝ} (hw : 2 < w) :
    HasDerivAt (pairMom w) (-(1 / (4 * pairMom w 1))) 1 := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hw0 : w ≠ 0 := by linarith
  have e0 : HasDerivAt (fun M : ℝ => (1 - M - w ^ 2) / (2 * w)) (-1 / (2 * w)) 1 := by
    simpa using (((hasDerivAt_id (1 : ℝ)).const_sub 1).sub_const (w ^ 2)).div_const (2 * w)
  have e1 := (e0.pow 2).sub (hasDerivAt_id (1 : ℝ))
  have hne : ((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1 ≠ 0 := fun h => by
    rw [pairMom, h, Real.sqrt_zero] at h1; exact lt_irrefl _ h1
  have e2 := e1.sqrt (by simpa using hne)
  refine HasDerivAt.congr_deriv (f' := _) e2 ?_
  have : √(((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1) = pairMom w 1 := rfl
  simp only [Pi.sub_apply, Pi.pow_apply, id, this]
  have : (2 : ℕ) * ((1 - 1 - w ^ 2) / (2 * w)) ^ (2 - 1) * (-1 / (2 * w)) - 1 = -(1 / 2) := by
    rw [show (1 - 1 - w ^ 2) / (2 * w) = -(w / 2) by field_simp; ring]
    push_cast
    norm_num
    field_simp
    norm_num
  rw [this]
  field_simp
  ring

theorem hasDerivAt_spanClosed {w : ℝ} (hw : 2 < w) :
    HasDerivAt (spanClosed w)
      (1 / w * ((-2 * (3 - 6 + w ^ 2 - 5)) * Real.arctan (pairMom w 1)
        + (-2 * (1 - 3 + w ^ 2 - 5 - 3 * w ^ 2 - 1))
          * (1 / (1 + pairMom w 1 ^ 2) * (-(1 / (4 * pairMom w 1)) - pairMom w 1 / 2))
        - 1 / (2 * pairMom w 1) * (2 - 8 - 2 + 2 * w ^ 2 - 8 * pairMom w 1 ^ 2 / 3)
        + 2 * pairMom w 1 * (4 - 8 + 4 / 3))) 1 := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hr := hasDerivAt_pairMom hw
  have i := hasDerivAt_id (1 : ℝ)
  have eQ : HasDerivAt (fun M : ℝ => -2 * (M ^ 3 - 3 * M ^ 2 + M * w ^ 2 - 5 * M - 3 * w ^ 2 - 1))
      (-2 * (3 - 6 + w ^ 2 - 5)) 1 := by
    have := (((((((hasDerivAt_pow 3 (1 : ℝ)).sub ((hasDerivAt_pow 2 (1 : ℝ)).const_mul 3)).add
      (i.mul_const (w ^ 2))).sub (i.const_mul 5)).sub_const (3 * w ^ 2)).sub_const 1).const_mul (-2))
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    norm_num
  have eP : HasDerivAt (fun M : ℝ => 2 * M ^ 2 - 8 * M - 2 + 2 * w ^ 2 - 8 * pairMom w M ^ 2 / 3)
      (4 - 8 + 4 / 3) 1 := by
    have := ((((((hasDerivAt_pow 2 (1 : ℝ)).const_mul 2).sub (i.const_mul 8)).sub_const 2).add_const
      (2 * w ^ 2)).sub (((hr.pow 2).const_mul 8).div_const 3))
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    norm_num
    field_simp
    norm_num
  have eA : HasDerivAt (fun M : ℝ => Real.arctan (2 * pairMom w M / (1 + M)))
      (1 / (1 + pairMom w 1 ^ 2) * (-(1 / (4 * pairMom w 1)) - pairMom w 1 / 2)) 1 := by
    have := ((hr.const_mul 2).div (i.const_add 1) (by norm_num)).arctan
    refine HasDerivAt.congr_deriv (f' := _) this ?_
    simp only [id, Pi.div_apply]
    rw [show (2 * pairMom w 1 / (1 + 1)) = pairMom w 1 by ring]
    ring
  have := ((eQ.mul eA).add ((hr.const_mul 2).mul eP)).const_mul (1 / w)
  refine HasDerivAt.congr_deriv (f' := _) this ?_
  rw [show (2 * pairMom w 1 / (1 + 1)) = pairMom w 1 by ring]
  field_simp
  ring

theorem vertexNum_continuous (a l3 : ℂ) : Continuous fun x : ℂ × ℂ => vertexNum a x.1 l3 x.2 := by
  unfold vertexNum; fun_prop

theorem spanNum_continuous (a l3 : ℂ) : Continuous fun x : ℂ × ℂ => spanNum a x.1 l3 x.2 := by
  unfold spanNum; fun_prop

theorem pairMom_sq {w M : ℝ} (h : 0 < pairMom w M) :
    pairMom w M ^ 2 = ((1 - M - w ^ 2) / (2 * w)) ^ 2 - M :=
  Real.sq_sqrt (Real.sqrt_pos.1 h).le

theorem pairCut_eq {w : ℝ} (hw : 2 < w) :
    pairCut w = ((2 * (1 / w * ((8 - 2 * w ^ 2) * 2 * Real.arctan (pairMom w 1)
      + 2 * pairMom w 1 * (-8))) / w ^ 2 + deriv (spanClosed w) 1 : ℝ) : ℂ) := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hw0 : w ≠ 0 := by linarith
  have hd := (hasDerivAt_spanClosed hw)
  have hev : pairAverage spanNum w =ᶠ[nhds 1] fun M => ((spanClosed w M : ℝ) : ℂ) := by
    have c1 := (hasDerivAt_pairMom hw).continuousAt.eventually (lt_mem_nhds h1)
    filter_upwards [c1, lt_mem_nhds (zero_lt_one (α := ℝ))] with M hr hM
    rw [pairAverage_closed spanNum_continuous hM hr (pair_even_span hw0 hM (pairMom_sq hr)),
      spanClosed]
    congr 1
    field_simp
    ring
  rw [pairCut, hev.deriv_eq, hd.ofReal_comp.deriv, hd.deriv,
    pairAverage_closed vertexNum_continuous one_pos h1
      (pair_even_vertex hw0 one_pos (pairMom_sq h1)),
    show 2 * pairMom w 1 / (1 + 1) = pairMom w 1 by ring]
  push_cast
  ring

/-! ### The identity -/

/-- **The cut from real states equals the cut of the literature**, at `t = w²` for every `w > 0`. -/
theorem realStateCut_eq_litCut {w : ℝ} (hw : 0 < w) : realStateCut w = (litCut w : ℂ) := by
  have hp := photon_part hw.ne'
  have e : realStateCut w = (w : ℂ) ^ 2 / 4 * (photonCut w / 4 + selfCut w)
      + (w : ℂ) ^ 2 / 16 * (if 2 < w then pairCut w else 0) := by
    rw [realStateCut]; ring
  rw [e, hp, litCut]
  split_ifs with h
  · obtain ⟨h0, h1, h2⟩ := pairMom_one h
    rw [pairCut_eq h, (hasDerivAt_spanClosed h).deriv, ← h0]
    have hs : √((w ^ 2 - 4) / w ^ 2) = 2 * pairMom w 1 / w := by
      rw [Real.sqrt_div' _ (by positivity), Real.sqrt_sq hw.le, h0]; ring
    rw [hs, cutCoeff]
    have h4 : w ^ 2 = 4 * (pairMom w 1 ^ 2 + 1) := by rw [h2]; ring
    have h5 : (4 - w ^ 2) ≠ 0 := by rw [h4]; nlinarith [pow_pos h1 2]
    rw [← sub_eq_zero]
    simp only [← ofReal_ofNat, ← ofReal_pow, ← ofReal_div, ← ofReal_mul, ← ofReal_add,
      ← ofReal_sub]
    rw [ofReal_eq_zero, sub_eq_zero]
    generalize Real.arctan (pairMom w 1) = A
    generalize pairMom w 1 = r at *
    have h6 : 4 - w ^ 2 = -(4 * r ^ 2) := by rw [h4]; ring
    have h7 : 1 + r ^ 2 ≠ 0 := by positivity
    rw [h6]
    simp only [h4]
    field_simp
    ring
  · push_cast; ring

end QOU.StandardModel.LambRealStateCut
