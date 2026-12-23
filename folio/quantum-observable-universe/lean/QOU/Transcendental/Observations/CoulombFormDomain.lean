import QOU.Transcendental.Observations.CoulombRadialIntegralReal
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Boundary
import QOU.Transcendental.Observations.MomentDeterminacy
import Mathlib.MeasureTheory.Function.L2Space
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# The Coulomb form domain, and density of the Laguerre functions in it

`ℓ` is the orbital number and `ν = ℓ + 1`. On the half line put `D₀ u = u′ − (ν/r) u`, so that
`D₀* D₀ u = −u″ + ν(ν − 1) u/r²`, and with `b = ν β`

  `(D₀ + β)* (D₀ + β) = −d² + ν(ν − 1)/r² − 2b/r + β²`,

the radial Coulomb operator, shifted by the lowest level `−β² = −b²/ν²`.

`formSpace ℓ β κ` is the closed space of pairs `(x, y)` in `L²(0, ∞)²` with `x = (D₀ + β) u` and
`y = κ u` in the weak sense, tested against the functions `r^ν e^{−qr} Q(r)`. Its norm is the energy
form: `‖(x, y)‖² = ⟨u, (H + c) u⟩` with `c = β² + κ²`.

* `core_mem`: the Laguerre functions `r^ν e^{−pr} P`, `P` a polynomial, are in it, for every `p > 0`;
* `gradient_mem`: so are the functions `r^{ν−1} e^{−pr} P` for `ν ≥ 2`, which start one power lower.
  The gradient of an S state is of this kind, with `ν = 2`;
* `core_inner`: `⟨v, w⟩ = ⟨(H + c) v, w⟩_{L²}` for `v` a Laguerre function and `w` any element;
* `core_dense`: **for each single scale `p > 0`** the Laguerre functions are dense in it, in the
  energy norm. No extra generator is needed for density.

Archimedean step: T3 eq_zero_of_inner
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombFormDomain

open MeasureTheory Set Polynomial Filter InnerProductSpace
open QOU.Observations.CoulombRadialLadder
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- `L²(0, ∞)`. -/
abbrev L2 : Type := Lp ℂ 2 (volume.restrict (Ioi (0 : ℝ)))

/-- `e^{−qr} Q(r)`. -/
noncomputable def expPoly (q : ℝ) (Q : ℝ[X]) (r : ℝ) : ℝ := Real.exp (-(q * r)) * Q.eval r

theorem expPoly_continuous (q : ℝ) (Q : ℝ[X]) : Continuous (expPoly q Q) := by
  unfold expPoly; fun_prop

theorem expPoly_mul (p q : ℝ) (P Q : ℝ[X]) (r : ℝ) :
    expPoly p P r * expPoly q Q r = expPoly (p + q) (P * Q) r := by
  simp only [expPoly, eval_mul]
  rw [show -((p + q) * r) = -(p * r) + -(q * r) by ring, Real.exp_add]; ring

theorem expPoly_integrable {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    Integrable (expPoly q Q) (volume.restrict (Ioi 0)) := by
  have := integrableOn_eval (a := 0) (by norm_num) hq Q
  simpa [expPoly, IntegrableOn] using this

theorem expPoly_memLp {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) :
    MemLp (fun r => (expPoly q Q r : ℂ)) 2 (volume.restrict (Ioi 0)) := by
  refine MemLp.ofReal ((memLp_two_iff_integrable_sq
    (expPoly_continuous q Q).aestronglyMeasurable).2 ?_)
  refine (expPoly_integrable (add_pos hq hq) (Q * Q)).congr (Eventually.of_forall fun r => ?_)
  simp only [pow_two, expPoly_mul]

/-- `e^{−qr} Q(r)` as an element of `L²(0, ∞)`. -/
noncomputable def E {q : ℝ} (hq : 0 < q) (Q : ℝ[X]) : L2 := (expPoly_memLp hq Q).toLp _

theorem E_add {q : ℝ} (hq : 0 < q) (P Q : ℝ[X]) : E hq (P + Q) = E hq P + E hq Q := by
  rw [E, E, E, ← MemLp.toLp_add]
  exact MemLp.toLp_congr _ _ (Eventually.of_forall fun r => by simp [expPoly, mul_add])

theorem E_smul {q : ℝ} (hq : 0 < q) (a : ℝ) (Q : ℝ[X]) : E hq (C a * Q) = (a : ℂ) • E hq Q := by
  rw [E, E, ← MemLp.toLp_const_smul]
  exact MemLp.toLp_congr _ _ (Eventually.of_forall fun r => by simp [expPoly]; ring)

/-- `∫₀^∞ e^{−cr} Q(r) dr`. -/
noncomputable def I {c : ℝ} (hc : 0 < c) : ℝ[X] →+ ℝ := radialReal (a := 0) (by norm_num) hc

theorem I_eq {c : ℝ} (hc : 0 < c) (Q : ℝ[X]) : I hc Q = ∫ r in Ioi 0, expPoly c Q r := by
  simp [I, radialReal, expPoly]

theorem I_boundary {c : ℝ} (hc : 0 < c) : IsBoundaryIntegral c (I hc) := isBoundaryIntegral_real hc

theorem inner_E {p q : ℝ} (hp : 0 < p) (hq : 0 < q) (P Q : ℝ[X]) :
    ⟪E hp P, E hq Q⟫ = (I (add_pos hp hq) (P * Q) : ℂ) := by
  rw [L2.inner_def, I_eq, ← integral_complex_ofReal]
  refine integral_congr_ae ?_
  filter_upwards [(expPoly_memLp hp P).coeFn_toLp, (expPoly_memLp hq Q).coeFn_toLp] with r h1 h2
  rw [E, E, h1, h2, ← expPoly_mul]
  simp [mul_comm]

/-- **Density in `L²`**: an element orthogonal to all `r^k e^{−qr} Q`, `Q` a polynomial, is `0`. -/
theorem eq_zero_of_inner {q : ℝ} (hq : 0 < q) (k : ℕ) {y : L2}
    (h : ∀ Q : ℝ[X], ⟪E hq (X ^ k * Q), y⟫ = 0) : y = 0 := by
  have hy := Lp.memLp y
  have hint : ∀ Q : ℝ[X], Integrable (fun r => (expPoly q Q r : ℂ) * y r)
      (volume.restrict (Ioi 0)) := fun Q => by
    simpa [mul_comm] using MemLp.integrable_mul (expPoly_memLp hq Q) hy
  have hI : ∀ Q : ℝ[X], ∫ r in Ioi 0, (expPoly q (X ^ k * Q) r : ℂ) * y r = 0 := by
    intro Q
    rw [← h Q, L2.inner_def]
    refine integral_congr_ae ?_
    filter_upwards [(expPoly_memLp hq (X ^ k * Q)).coeFn_toLp] with r h1
    rw [E, h1]; simp [mul_comm]
  -- a real part of `y` with all weighted moments zero vanishes
  have key : ∀ L : ℂ →L[ℝ] ℝ, (∀ (a : ℝ) (z : ℂ), L (a * z) = a * L z) →
      (fun r => expPoly q (X ^ k) r * L (y r)) =ᵐ[volume.restrict (Ioi 0)] 0 := by
    intro L hL
    have hLm : AEStronglyMeasurable (fun r => L (y r)) (volume.restrict (Ioi 0)) :=
      L.continuous.comp_aestronglyMeasurable hy.1
    refine MomentDeterminacy.ae_eq_zero_of_moments (δ := q / 2) (half_pos hq)
      ((expPoly_continuous q _).aestronglyMeasurable.mul hLm) ?_ fun n => ?_
    · have h2 : MemLp (fun r => L (y r)) 2 (volume.restrict (Ioi 0)) := L.comp_memLp' hy
      have h1 : MemLp (expPoly (q / 2) (X ^ k)) 2 (volume.restrict (Ioi 0)) := by
        simpa using (expPoly_memLp (half_pos hq) (X ^ k)).re
      refine (h1.integrable_mul h2).congr ?_
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with r hr
      have hr' : (0 : ℝ) < r := hr
      simp only [Pi.mul_apply, expPoly, abs_of_pos hr']
      rw [show -(q / 2 * r) = q / 2 * r + -(q * r) by ring, Real.exp_add]; ring
    · have h3 := congrArg L (hI (X ^ n))
      rw [← L.integral_comp_comm (hint _), map_zero] at h3
      refine Eq.trans ?_ h3
      refine integral_congr_ae (Eventually.of_forall fun r => ?_)
      simp only [hL, expPoly, eval_mul, eval_pow, eval_X]; ring
  have hre := key Complex.reCLM fun a z => by simp
  have him := key Complex.imCLM fun a z => by simp
  rw [Lp.eq_zero_iff_ae_eq_zero]
  filter_upwards [hre, him, ae_restrict_mem measurableSet_Ioi] with r h1 h2 hr
  have hr' : (0 : ℝ) < r := hr
  have hpos : expPoly q (X ^ k) r ≠ 0 := by simp [expPoly, hr'.ne']
  apply Complex.ext
  · exact (mul_eq_zero.1 h1).resolve_left hpos
  · exact (mul_eq_zero.1 h2).resolve_left hpos

/-! ### The form space -/

/-- Pairs in `L²(0, ∞)²`. -/
abbrev Pair : Type := WithLp 2 (L2 × L2)

/-- The first component. -/
noncomputable def fstL : Pair →L[ℂ] L2 :=
  (ContinuousLinearMap.fst ℂ L2 L2).comp
    (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).toContinuousLinearMap

/-- The second component. -/
noncomputable def sndL : Pair →L[ℂ] L2 :=
  (ContinuousLinearMap.snd ℂ L2 L2).comp
    (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).toContinuousLinearMap

theorem fstL_apply (w : Pair) : fstL w = w.fst := rfl

theorem sndL_apply (w : Pair) : sndL w = w.snd := rfl

variable {ℓ : ℕ} {β κ : ℝ}

/-- `(D₀ + β)*` on `r^{ℓ+1} e^{−qr} Q`, read on polynomials. -/
noncomputable def dualPoly (ℓ : ℕ) (β q : ℝ) (Q : ℝ[X]) : ℝ[X] :=
  X ^ ℓ * (-(X * derivative Q) + C (q + β) * (X * Q) - C (2 * ((ℓ : ℝ) + 1)) * Q)

/-- `D₀ + β` on `r^{ℓ+1} e^{−qr} P`, read on polynomials, without the factor `r^{ℓ+1}`. -/
noncomputable def lowPoly (β q : ℝ) (P : ℝ[X]) : ℝ[X] := derivative P + C (β - q) * P

/-- **The form space**: `(x, y)` with `x = (D₀ + β) u`, `y = κ u` in the weak sense. -/
noncomputable def formSpace (ℓ : ℕ) (β κ : ℝ) : Submodule ℂ Pair where
  carrier := {w | ∀ (q : ℝ) (hq : 0 < q) (Q : ℝ[X]),
    (κ : ℂ) * ⟪E hq (X ^ (ℓ + 1) * Q), w.fst⟫ = ⟪E hq (dualPoly ℓ β q Q), w.snd⟫}
  add_mem' h1 h2 q hq Q := by
    simp only [WithLp.add_fst, WithLp.add_snd, inner_add_right, mul_add, h1 q hq Q, h2 q hq Q]
  zero_mem' q hq Q := by simp
  smul_mem' a w h q hq Q := by
    simp only [WithLp.smul_fst, WithLp.smul_snd, inner_smul_right]
    linear_combination a * h q hq Q

theorem isClosed_formSpace : IsClosed (formSpace ℓ β κ : Set Pair) := by
  have : (formSpace ℓ β κ : Set Pair) = ⋂ (q : ℝ) (hq : 0 < q) (Q : ℝ[X]),
      {w | (κ : ℂ) * ⟪E hq (X ^ (ℓ + 1) * Q), w.fst⟫ = ⟪E hq (dualPoly ℓ β q Q), w.snd⟫} := by
    ext w; simp [formSpace]
  rw [this]
  exact isClosed_iInter fun q => isClosed_iInter fun hq => isClosed_iInter fun Q =>
    isClosed_eq (by fun_prop) (by fun_prop)

instance : CompleteSpace (formSpace ℓ β κ) := isClosed_formSpace.completeSpace_coe

/-- The pair of the function `r^{ℓ+1} e^{−pr} P`. -/
noncomputable def corePair (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : Pair :=
  WithLp.toLp 2 (E hp (X ^ (ℓ + 1) * lowPoly β p P), (κ : ℂ) • E hp (X ^ (ℓ + 1) * P))

theorem corePair_fst {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (corePair ℓ β κ hp P).fst = E hp (X ^ (ℓ + 1) * lowPoly β p P) := rfl

theorem corePair_snd {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (corePair ℓ β κ hp P).snd = (κ : ℂ) • E hp (X ^ (ℓ + 1) * P) := rfl

/-- Integration by parts, both functions of the form `e^{−qr}·polynomial`. -/
theorem parts {p q : ℝ} (hp : 0 < p) (hq : 0 < q) (F G A B : ℝ[X])
    (h : F * A - G * B = derivative (F * B) - C (q + p) * (F * B)) (h0 : (F * B).coeff 0 = 0) :
    ⟪E hq F, E hp A⟫ = ⟪E hq G, E hp B⟫ := by
  rw [inner_E, inner_E, ← sub_eq_zero, ← Complex.ofReal_sub, ← map_sub, h,
    (I_boundary (add_pos hq hp)).rule, h0, neg_zero, Complex.ofReal_zero]

theorem corePair_mem {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : corePair ℓ β κ hp P ∈ formSpace ℓ β κ := by
  intro q hq Q
  rw [corePair_fst, corePair_snd, inner_smul_right]
  congr 1
  refine parts hp hq _ _ _ _ ?_ (by simp [pow_succ, mul_assoc, mul_coeff_zero])
  simp only [dualPoly, lowPoly, derivative_mul, derivative_X_pow, C_add, C_sub, C_mul, C_1,
    Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, map_natCast, map_ofNat]
  ring

/-- `r^{ℓ+1} e^{−pr} P` as an element of the form space. -/
noncomputable def core (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : formSpace ℓ β κ :=
  ⟨corePair ℓ β κ hp P, corePair_mem hp P⟩

/-- The pair of the function `r^{ℓ+1} e^{−pr} P` with `ℓ ≥ 1`, one power of `r` lower than the bound
states of orbital number `ℓ + 1`. -/
noncomputable def gradPair (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) : Pair :=
  WithLp.toLp 2 (E hp (X ^ ℓ * (X * lowPoly β p P - P)), (κ : ℂ) • E hp (X ^ (ℓ + 1) * P))

theorem gradPair_fst {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (gradPair ℓ β κ hp P).fst = E hp (X ^ ℓ * (X * lowPoly β p P - P)) := rfl

theorem gradPair_snd {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    (gradPair ℓ β κ hp P).snd = (κ : ℂ) • E hp (X ^ (ℓ + 1) * P) := rfl

/-- **Gradients of S states are in the form space** (`ℓ = 0` here is orbital number `1`): the
functions `r^{ν−1} e^{−pr} P` belong to the form space of `ν = ℓ + 2`. -/
theorem gradient_mem {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    gradPair ℓ β κ hp P ∈ formSpace (ℓ + 1) β κ := by
  intro q hq Q
  rw [gradPair_fst, gradPair_snd, inner_smul_right]
  congr 1
  refine parts hp hq _ _ _ _ ?_ (by simp [pow_succ, mul_assoc, mul_coeff_zero])
  simp only [dualPoly, lowPoly, derivative_mul, derivative_X_pow, C_add, C_sub, C_mul, C_1,
    Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one, map_natCast, map_ofNat]
  ring

/-- `H + c` on `r^{ℓ+1} e^{−pr} P`, `c = β² + κ²`, read on polynomials without the factor `r^ℓ`. -/
noncomputable def hamPoly (ℓ : ℕ) (β κ p : ℝ) (P : ℝ[X]) : ℝ[X] :=
  -(X * derivative (derivative P)) - C (2 * ((ℓ : ℝ) + 1)) * derivative P
    + C (2 * p) * (X * derivative P) + C (2 * ((ℓ : ℝ) + 1) * (p - β)) * P
    + C (β ^ 2 + κ ^ 2 - p ^ 2) * (X * P)

/-- `u` for the element `(x, κ u)`. -/
noncomputable def toL2 (ℓ : ℕ) (β κ : ℝ) : formSpace ℓ β κ →L[ℂ] L2 :=
  (κ⁻¹ : ℂ) • sndL.comp (formSpace ℓ β κ).subtypeL

theorem toL2_apply (w : formSpace ℓ β κ) : toL2 ℓ β κ w = (κ⁻¹ : ℂ) • (w : Pair).snd := by
  rfl

theorem toL2_core (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    toL2 ℓ β κ (core ℓ β κ hp P) = E hp (X ^ (ℓ + 1) * P) := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  rw [toL2_apply]
  show (κ⁻¹ : ℂ) • (corePair ℓ β κ hp P).snd = _
  rw [corePair_snd, smul_smul, inv_mul_cancel₀ hκ', one_smul]

/-- **The weak equation**: `⟨v, w⟩ = ⟨(H + c) v, w⟩_{L²}`. -/
theorem core_inner (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) (w : formSpace ℓ β κ) :
    ⟪core ℓ β κ hp P, w⟫ = ⟪E hp (X ^ ℓ * hamPoly ℓ β κ p P), toL2 ℓ β κ w⟫ := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h := w.2 p hp (lowPoly β p P)
  have e : X ^ ℓ * hamPoly ℓ β κ p P
      = dualPoly ℓ β p (lowPoly β p P) + C (κ ^ 2) * (X ^ (ℓ + 1) * P) := by
    simp only [hamPoly, dualPoly, lowPoly, derivative_add, derivative_mul, derivative_C]
    simp only [C_add, C_sub, C_mul, C_pow, C_1, map_ofNat]
    ring
  rw [Submodule.coe_inner, WithLp.prod_inner_apply, toL2_apply, e, E_add, E_smul]
  show ⟪(corePair ℓ β κ hp P).fst, (w : Pair).fst⟫ + ⟪(corePair ℓ β κ hp P).snd, (w : Pair).snd⟫ = _
  rw [corePair_fst, corePair_snd]
  simp only [inner_add_left, inner_smul_left, inner_smul_right, Complex.conj_ofReal]
  rw [← h]
  push_cast
  field_simp

theorem toL2_injective (hκ : κ ≠ 0) {w : formSpace ℓ β κ} (h : toL2 ℓ β κ w = 0) : w = 0 := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h2 : (w : Pair).snd = 0 := by
    rw [toL2_apply] at h; exact (smul_eq_zero.1 h).resolve_left (inv_ne_zero hκ')
  have h1 : (w : Pair).fst = 0 := eq_zero_of_inner one_pos (ℓ + 1) fun Q => by
    have := w.2 1 one_pos Q
    rw [h2, inner_zero_right] at this
    exact (mul_eq_zero.1 this).resolve_left hκ'
  ext1
  exact WithLp.ofLp_injective 2 (Prod.ext h1 h2)

/-! ### Density -/

/-- With `β = 0`, `κ = p` the operator `H + c` maps polynomials onto polynomials. -/
theorem hamPoly_surjective {p : ℝ} (hp : 0 < p) (Q : ℝ[X]) : ∃ P, hamPoly ℓ 0 p p P = Q := by
  have hadd : ∀ P P' : ℝ[X], hamPoly ℓ 0 p p (P + P') = hamPoly ℓ 0 p p P + hamPoly ℓ 0 p p P' := by
    intro P P'; simp only [hamPoly, derivative_add]; ring
  have hsm : ∀ (a : ℝ) (P : ℝ[X]), hamPoly ℓ 0 p p (C a * P) = C a * hamPoly ℓ 0 p p P := by
    intro a P
    simp only [hamPoly, derivative_mul, derivative_C, zero_mul, zero_add]; ring
  have hmon : ∀ n : ℕ, ∃ P, hamPoly ℓ 0 p p P = X ^ n := by
    intro n
    induction n with
    | zero =>
      refine ⟨C (1 / (2 * ((ℓ : ℝ) + 1) * p)), ?_⟩
      have : (2 * ((ℓ : ℝ) + 1) * p) ≠ 0 := by positivity
      simp only [hamPoly, derivative_C, derivative_zero, sub_zero, pow_zero, mul_zero, neg_zero,
        zero_add, ← C_mul]
      rw [show (0 : ℝ) ^ 2 + p ^ 2 - p ^ 2 = 0 by ring, C_0, zero_mul, add_zero, ← C_1]
      congr 1; field_simp
    | succ n ih =>
      obtain ⟨P, hP⟩ := ih
      have hne : 2 * p * ((n : ℝ) + 1 + ℓ + 1) ≠ 0 := by positivity
      refine ⟨C (1 / (2 * p * ((n : ℝ) + 1 + ℓ + 1)))
        * (X ^ (n + 1) + C (((n : ℝ) + 1) * (n + 2 * ((ℓ : ℝ) + 1))) * P), ?_⟩
      rw [hsm, hadd, hsm, hP]
      have e : hamPoly ℓ 0 p p (X ^ (n + 1))
          = C (2 * p * ((n : ℝ) + 1 + ℓ + 1)) * X ^ (n + 1)
            - C (((n : ℝ) + 1) * (n + 2 * ((ℓ : ℝ) + 1))) * X ^ n := by
        simp only [hamPoly, derivative_X_pow, Nat.add_sub_cancel, derivative_mul, derivative_C]
        rw [show (0 : ℝ) ^ 2 + p ^ 2 - p ^ 2 = 0 by ring]
        rcases n with _ | n
        · simp only [C_mul, C_add, C_1, C_0, Nat.cast_zero, map_natCast, map_ofNat, C_sub]
          push_cast; simp; ring
        · simp only [C_mul, C_add, C_1, C_0, C_sub, Nat.add_sub_cancel, map_natCast, map_ofNat,
            Nat.cast_add, Nat.cast_one]
          ring
      rw [e, sub_add_cancel, ← mul_assoc, ← C_mul, one_div, inv_mul_cancel₀ hne, C_1, one_mul]
  induction Q using Polynomial.induction_on' with
  | add P Q hP hQ =>
    obtain ⟨P', h1⟩ := hP; obtain ⟨Q', h2⟩ := hQ
    exact ⟨P' + Q', by rw [hadd, h1, h2]⟩
  | monomial n a =>
    obtain ⟨P, hP⟩ := hmon n
    exact ⟨C a * P, by rw [hsm, hP, C_mul_X_pow_eq_monomial]⟩

/-- The Laguerre functions of one scale `p`, as a subspace. -/
noncomputable def coreSpan (ℓ : ℕ) (β κ : ℝ) {p : ℝ} (hp : 0 < p) : Submodule ℂ (formSpace ℓ β κ) :=
  Submodule.span ℂ (range fun P => core ℓ β κ hp P)

theorem coreSpan_dense_zero {p : ℝ} (hp : 0 < p) :
    Dense (coreSpan ℓ 0 p hp : Set (formSpace ℓ 0 p)) := by
  rw [Submodule.dense_iff_topologicalClosure_eq_top, Submodule.topologicalClosure_eq_top_iff,
    Submodule.eq_bot_iff]
  intro w hw
  refine toL2_injective hp.ne' (eq_zero_of_inner hp ℓ fun Q => ?_)
  obtain ⟨P, rfl⟩ := hamPoly_surjective (ℓ := ℓ) hp Q
  rw [← core_inner hp.ne' hp]
  exact hw _ (Submodule.subset_span ⟨P, rfl⟩)

/-- Change of the shift `β` and the scale `κ` of the norm. -/
noncomputable def changePair (β κ β' κ' : ℝ) : Pair →L[ℂ] Pair :=
  (WithLp.prodContinuousLinearEquiv 2 ℂ L2 L2).symm.toContinuousLinearMap.comp
    ((fstL + (((β' - β) / κ : ℝ) : ℂ) • sndL).prod
      (((κ' / κ : ℝ) : ℂ) • sndL))

theorem changePair_fst (β κ β' κ' : ℝ) (w : Pair) :
    (changePair β κ β' κ' w).fst = w.fst + (((β' - β) / κ : ℝ) : ℂ) • w.snd := by
  rfl

theorem changePair_snd (β κ β' κ' : ℝ) (w : Pair) :
    (changePair β κ β' κ' w).snd = ((κ' / κ : ℝ) : ℂ) • w.snd := by
  rfl

theorem changePair_mem (hκ : κ ≠ 0) (β' κ' : ℝ) {w : Pair} (hw : w ∈ formSpace ℓ β κ) :
    changePair β κ β' κ' w ∈ formSpace ℓ β' κ' := by
  intro q hq Q
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h := hw q hq Q
  have e : dualPoly ℓ β' q Q = dualPoly ℓ β q Q + C (β' - β) * (X ^ (ℓ + 1) * Q) := by
    simp only [dualPoly, C_add, C_sub]; ring
  rw [changePair_fst, changePair_snd, inner_add_right, inner_smul_right, inner_smul_right, e, E_add,
    E_smul, inner_add_left, inner_smul_left, ← h, Complex.conj_ofReal]
  push_cast
  field_simp

/-- The change of norm, on the form spaces: the same functions `u`. -/
noncomputable def change (hκ : κ ≠ 0) (β' κ' : ℝ) : formSpace ℓ β κ →L[ℂ] formSpace ℓ β' κ' :=
  ((changePair β κ β' κ').comp (formSpace ℓ β κ).subtypeL).codRestrict _
    fun w => changePair_mem hκ β' κ' w.2

theorem change_core (hκ : κ ≠ 0) (β' κ' : ℝ) {p : ℝ} (hp : 0 < p) (P : ℝ[X]) :
    change hκ β' κ' (core ℓ β κ hp P) = core ℓ β' κ' hp P := by
  have hκ' : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  ext1
  refine WithLp.ofLp_injective 2 (Prod.ext ?_ ?_)
  · show (changePair β κ β' κ' (corePair ℓ β κ hp P)).fst = _
    rw [changePair_fst, corePair_fst, corePair_snd, smul_smul]
    show _ = (corePair ℓ β' κ' hp P).fst
    rw [corePair_fst, show (((β' - β) / κ : ℝ) : ℂ) * κ = ((β' - β : ℝ) : ℂ) by push_cast; field_simp, ← E_smul,
      ← E_add]
    congr 1
    simp only [lowPoly, C_sub]; ring
  · show (changePair β κ β' κ' (corePair ℓ β κ hp P)).snd = _
    show _ = (corePair ℓ β' κ' hp P).snd
    rw [changePair_snd, corePair_snd, corePair_snd, smul_smul]
    congr 1; push_cast; field_simp

theorem toL2_change (hκ : κ ≠ 0) {κ' : ℝ} (hκ' : κ' ≠ 0) (β' : ℝ) (w : formSpace ℓ β κ) :
    toL2 ℓ β' κ' (change hκ β' κ' w) = toL2 ℓ β κ w := by
  have h1 : (κ : ℂ) ≠ 0 := by exact_mod_cast hκ
  have h2 : (κ' : ℂ) ≠ 0 := by exact_mod_cast hκ'
  rw [toL2_apply, toL2_apply]
  show (κ'⁻¹ : ℂ) • (changePair β κ β' κ' (w : Pair)).snd = _
  rw [changePair_snd, smul_smul]
  congr 1; push_cast; field_simp

theorem change_change (hκ : κ ≠ 0) {κ' : ℝ} (hκ' : κ' ≠ 0) (β' : ℝ) (w : formSpace ℓ β κ) :
    change hκ' β κ (change hκ β' κ' w) = w := by
  rw [← sub_eq_zero]
  refine toL2_injective hκ ?_
  rw [map_sub, toL2_change hκ' hκ, toL2_change hκ hκ', sub_self]

/-- **Density of the Laguerre functions** of any one scale `p > 0`, in the energy norm. -/
theorem core_dense (hκ : κ ≠ 0) {p : ℝ} (hp : 0 < p) :
    Dense (coreSpan ℓ β κ hp : Set (formSpace ℓ β κ)) := by
  have hs : Function.Surjective (change (ℓ := ℓ) (β := 0) hp.ne' β κ) := fun w =>
    ⟨change hκ 0 p w, change_change hκ hp.ne' 0 w⟩
  have h := hs.denseRange.dense_image (change (ℓ := ℓ) (β := 0) hp.ne' β κ).continuous
    (coreSpan_dense_zero (ℓ := ℓ) hp)
  refine h.mono ?_
  rintro _ ⟨w, hw, rfl⟩
  have : (coreSpan ℓ 0 p hp).map (change (ℓ := ℓ) (β := 0) hp.ne' β κ).toLinearMap
      ≤ coreSpan ℓ β κ hp := by
    rw [coreSpan, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨_, ⟨P, rfl⟩, rfl⟩
    exact Submodule.subset_span ⟨P, (change_core hp.ne' β κ hp P).symm⟩
  exact this ⟨w, hw, rfl⟩

end QOU.Transcendental.Observations.CoulombFormDomain
