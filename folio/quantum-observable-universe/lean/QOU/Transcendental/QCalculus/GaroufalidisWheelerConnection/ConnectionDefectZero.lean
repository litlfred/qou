import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsEntireDiv
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaUnique
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.NormELt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorSimple
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EntireCancel
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConnectionDefectOne
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConnectionDefectPole
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ConnectionDefectDiff
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaNegOne

/-!
# `GaroufalidisWheelerConnection`, step 103 of 111: `connectionDefect_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 connectionDefect_zero
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- `connectionDefect` is zero: the connection formula, cleared of denominators. -/
theorem connectionDefect_zero {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ) : connectionDefect (e (τ / 4)) (e z) (e u) = 0 := by
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  have e_two : ∀ τ : ℂ, e (τ / 2) = e (τ / 4) ^ 2 := fun τ =>
    ((addChar_pow eChar (τ / 4) 2).trans (congrArg e (by push_cast; ring))).symm
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have h2 := e_two τ
  set r := e (τ / 4)
  have hq := norm_pow_four_lt hr; have hp := norm_sq_lt hr
  have e1 : ∀ w, e (w + 1) = e w := fun w => by rw [e_add, e_one, mul_one]
  have ew : ∀ w, e (w + τ / 2) = r ^ 2 * e w := fun w => by rw [e_add, h2, mul_comm]
  have hhalf : e (1 / 2) = -1 := e_half
  -- the generic case
  have gen : ∀ z, jacobiTheta (e z)⁻¹ (r ^ 2) ≠ 0 → ∀ u, connectionDefect r (e z) (e u) = 0 := by
    intro z hz
    set c := r ^ 2 * e z ^ 2 with hc
    have hc0 : c ≠ 0 := mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 (e_ne_zero z))
    have ce : ∀ u, r ^ 2 * (e z * e u) ^ 2 = c * e (2 * u) := fun u => by
      rw [show 2 * u = u + u by ring, e_add]; simp only [hc]; ring
    have dF := connectionDefect_diff hr0 hr (differentiable_const z) differentiable_id
    simp only [id] at dF
    have dD : Differentiable ℂ fun u => ellipticFactor (r ^ 4) (c * e (2 * u)) :=
      ellipticFactor_diff hq ((differentiable_e.comp (by fun_prop : Differentiable ℂ fun u : ℂ => 2 * u)).const_mul c)
        (fun u => mul_ne_zero hc0 (e_ne_zero _))
    obtain ⟨H, dH, hH⟩ := exists_entire_div dF dD (fun a ha => by
        obtain ⟨n, hn⟩ := ellipticFactor_zero hr0 hr (mul_ne_zero hc0 (e_ne_zero _)) ha
        rw [← ce] at hn
        exact connectionDefect_pole hr0 hr (e_ne_zero z) n (e_ne_zero a) hn)
      (fun a ha => ellipticFactor_simple hr0 hr hc0 ha)
    have hD1 : ellipticFactor (r ^ 4) (c * e (2 * -z)) ≠ 0 := by
      rw [← ce, ← e_add, add_neg_cancel, show e 0 = 1 by simp [QOU.QCalculus.GaroufalidisWheelerSlash.e], one_pow, mul_one]
      unfold ellipticFactor
      rw [show r ^ 4 * (r ^ 2)⁻¹ = r ^ 2 by
        rw [show (4:ℕ) = 2 + 2 from rfl, pow_add, mul_assoc, mul_inv_cancel₀ (pow_ne_zero 2 hr0), mul_one]]
      exact mul_ne_zero (pochInf_ne_zero hq hp) (pochInf_ne_zero hq hp)
    have H1 : ∀ u, H (u + 1) = H u := by
      refine fun u => sub_eq_zero.1 (entire_cancel dD (F := fun u => H (u + 1) - H u)
        ((dH.continuous.comp (by fun_prop)).sub dH.continuous) hD1 (fun u hu => ?_) u)
      have a := hH u; have b := hH (u + 1)
      rw [e1, show 2 * (u + 1) = 2 * u + 1 + 1 by ring, e1, e1, a] at b
      exact sub_eq_zero.2 (mul_left_cancel₀ hu b).symm
    have H2 : ∀ u, H (u + τ / 2) = -(r ^ 2)⁻¹ * e (-u) * H u := by
      refine fun u => sub_eq_zero.1 (entire_cancel dD (F := fun u => H (u + τ / 2) - -(r ^ 2)⁻¹ * e (-u) * H u)
        ((dH.continuous.comp (by fun_prop)).sub ((continuous_const.mul
          (differentiable_e.continuous.comp continuous_neg)).mul dH.continuous)) hD1 (fun u hu => ?_) u)
      have a := hH u; have b := hH (u + τ / 2)
      have q1 := connectionDefect_quasi hr0 hr (e_ne_zero z) (e_ne_zero u)
      have q2 := ellipticFactor_mul_q (pow_ne_zero 4 hr0) hq (mul_ne_zero hc0 (e_ne_zero (2 * u)))
      rw [ew, show 2 * (u + τ / 2) = 2 * u + τ / 2 + τ / 2 by ring, ew, ew,
        show c * (r ^ 2 * (r ^ 2 * e (2 * u))) = c * e (2 * u) * r ^ 4 by ring] at b
      have y0 := mul_ne_zero hc0 (e_ne_zero (2 * u))
      have hE' : ellipticFactor (r ^ 4) (c * e (2 * u) * r ^ 4) ≠ 0 := fun h => hu (by rw [q2, h, mul_zero])
      have cu := ce u
      have k1 : r ^ 2 * (r ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
      have k2 : e u * e (-u) = 1 := by rw [e_neg', mul_inv_cancel₀ (e_ne_zero u)]
      have w0 : r ^ 2 * e u * (c * e (2 * u)) * ellipticFactor (r ^ 4) (c * e (2 * u) * r ^ 4) ≠ 0 :=
        mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hr0) (e_ne_zero u)) y0) hE'
      refine (mul_eq_zero.1 (?_ : r ^ 2 * e u * (c * e (2 * u)) * ellipticFactor (r ^ 4) (c * e (2 * u) * r ^ 4) *
        (H (u + τ / 2) - -(r ^ 2)⁻¹ * e (-u) * H u) = 0)).resolve_left w0
      rw [b, a, q2] at q1
      rw [← cu] at q1 ⊢
      generalize ellipticFactor (r ^ 4) (r ^ 2 * (e z * e u) ^ 2 * r ^ 4) = E' at *
      linear_combination q1 + (r ^ 2 * (e z * e u) ^ 2 * E' * H u) * (k1 * (e u * e (-u))) +
        (r ^ 2 * (e z * e u) ^ 2 * E' * H u) * k2
    have dθ : Differentiable ℂ fun u => jacobiTheta (e u) (r ^ 2) :=
      theta_diff (pow_ne_zero 2 hr0) hp differentiable_e e_ne_zero
    obtain ⟨C, hC⟩ := theta_unique (h := H) (θ := fun u => jacobiTheta (e u) (r ^ 2)) (c := -(r ^ 2)⁻¹)
      (ω := τ / 2) (neg_ne_zero.2 (inv_ne_zero (pow_ne_zero 2 hr0))) dH dθ H1 (fun u => by simp only [e1]) H2
      (fun u => by
        have h := theta_shift (pow_ne_zero 2 hr0) hp (e_ne_zero u)
        have k1 : r ^ 2 * (r ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero 2 hr0)
        have k2 : e u * e (-u) = 1 := by rw [e_neg', mul_inv_cancel₀ (e_ne_zero u)]
        simp only [ew]; rw [h]
        linear_combination (-jacobiTheta (r ^ 2 * e u) (r ^ 2)) * (k1 * (e u * e (-u))) -
          jacobiTheta (r ^ 2 * e u) (r ^ 2) * k2)
      (v := 1 / 2) (by simp only [hhalf]; exact theta_neg_one (pow_ne_zero 2 hr0) hp)
    have h0 := hH (-z)
    rw [e_neg', connectionDefect_one hr0 hr (e_ne_zero z)] at h0
    have h1 := (mul_eq_zero.1 h0.symm).resolve_left hD1
    rw [hC, e_neg'] at h1
    have hC0 := (mul_eq_zero.1 h1).resolve_right hz
    intro u
    rw [hH u, hC, hC0, zero_mul, mul_zero]
  have dz : Differentiable ℂ fun z => jacobiTheta (e z)⁻¹ (r ^ 2) :=
    theta_diff (pow_ne_zero 2 hr0) hp (fun w => (differentiable_e w).inv (e_ne_zero _)) (fun w => inv_ne_zero (e_ne_zero _))
  exact entire_cancel dz (connectionDefect_diff hr0 hr differentiable_id (differentiable_const u)).continuous
    (v := 1 / 2) (by simp only [hhalf]; rw [show (-1 : ℂ)⁻¹ = -1 by norm_num]; exact theta_neg_one (pow_ne_zero 2 hr0) hp)
    (fun z hz => gen z hz u) z

end QOU.QCalculus.GaroufalidisWheelerConnection
