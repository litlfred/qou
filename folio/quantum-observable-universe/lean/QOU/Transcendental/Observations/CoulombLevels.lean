import QOU.Transcendental.Observations.CoulombLaplace
import QOU.Transcendental.Observations.FormResolution
import QOU.Transcendental.Observations.CoulombRadialIntegralReal.Positive
import QOU.Observations.CoulombSturmian

/-!
# The Coulomb levels as eigenvectors of the form

`ν = ℓ + 1`, `b = ν β > 0`, `c = β² + κ²`; `green (toL2 ℓ β κ)` is the weak inverse of `H + c` on the
form space. An eigenvector of it for `(E + c)⁻¹` is a weak solution of `H u = E u` in the form space.

* `no_level`: there is none for `E ≥ 0`;
* `no_level_neg`: there is none for `E = −q²` unless `q (n + ν) = b` for some `n`;
* `state_eigen`, `eigen_eq_smul`: for `q (n + ν) = b` the eigenvectors are the multiples of the
  explicit state `r^ν e^{−qr} lag_n(r)`.

So the polynomials times `r^ν e^{−qr}` are all the square-integrable solutions.

Archimedean step: T3 no_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombLevels

open MeasureTheory Set Polynomial InnerProductSpace
open QOU.Observations.CoulombRadialLadder
open QOU.Transcendental.Observations.CoulombRadialIntegralReal
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The Laguerre polynomial `n` of scale `q`, with `ν = ℓ + 1`. -/
noncomputable abbrev lg (ℓ : ℕ) (q : ℝ) (n : ℕ) : ℝ[X] := lag ((ℓ : ℝ) + 1) q n

/-- `H + c` on a Laguerre function. -/
theorem hamPoly_lag (q : ℝ) (n : ℕ) :
    hamPoly ℓ β κ q (lg ℓ q n) = C (2 * (q * (n + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β)) * lg ℓ q n
      + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X * lg ℓ q n) := by
  have h := lag_ode ((ℓ : ℝ) + 1) q n
  have h2 : (C (2 : ℝ) : ℝ[X]) = 2 := map_ofNat C 2
  simp only [hamPoly, lg, C_mul, C_sub, C_add, h2] at h ⊢
  linear_combination -h

/-- The Laguerre polynomials of one scale span all polynomials. -/
theorem lag_span {q : ℝ} (hq : q ≠ 0) (Q : ℝ[X]) : Q ∈ Submodule.span ℝ (range (lg ℓ q)) := by
  have key : ∀ (n : ℕ) (Q : ℝ[X]), Q.natDegree < n → Q ∈ Submodule.span ℝ (range (lg ℓ q)) := by
    intro n
    induction n with
    | zero => intro Q hQ; exact absurd hQ (Nat.not_lt_zero _)
    | succ n ih =>
      intro Q hQ
      have hc : (lg ℓ q n).coeff n = (-(2 * q)) ^ n := by
        rw [lg, lag_eq_lagA, coeff_lagA, lagACoeff]; simp
      have hc0 : (-(2 * q)) ^ n ≠ 0 := pow_ne_zero _ (neg_ne_zero.2 (mul_ne_zero two_ne_zero hq))
      set a : ℝ := Q.coeff n / (-(2 * q)) ^ n with ha
      have hmem : a • lg ℓ q n ∈ Submodule.span ℝ (range (lg ℓ q)) :=
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨n, rfl⟩)
      have hd : Q - a • lg ℓ q n ∈ Submodule.span ℝ (range (lg ℓ q)) := by
        rcases n with _ | n
        · have : Q - a • lg ℓ q 0 = 0 := by
            have h1 : Q = C (Q.coeff 0) := eq_C_of_natDegree_le_zero (by omega)
            have h2 : lg ℓ q 0 = C ((lg ℓ q 0).coeff 0) :=
              eq_C_of_natDegree_le_zero (natDegree_lag_le _ _ 0)
            rw [h2, hc, smul_C, h1]
            simp [ha]
          rw [this]; exact zero_mem _
        · refine ih _ (Nat.lt_succ_of_le ?_)
          rw [natDegree_le_iff_coeff_eq_zero]
          intro k hk
          rw [coeff_sub, coeff_smul, smul_eq_mul]
          rcases Nat.lt_or_ge (n + 1) k with h | h
          · rw [coeff_eq_zero_of_natDegree_lt (by omega),
              coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (natDegree_lag_le _ _ _) h)]; simp
          · obtain rfl : k = n + 1 := by omega
            rw [hc, ha, div_mul_cancel₀ _ hc0, sub_self]
      have := add_mem hd hmem
      rwa [sub_add_cancel] at this
  exact key _ Q (Nat.lt_succ_self _)

/-- An element orthogonal to all `r^ℓ e^{−qr} lag_n` is zero. -/
theorem eq_zero_of_lag {q : ℝ} (hq : 0 < q) {y : L2}
    (h : ∀ n, ⟪E hq (X ^ ℓ * lg ℓ q n), y⟫ = 0) : y = 0 := by
  refine eq_zero_of_inner hq ℓ fun Q => ?_
  refine Submodule.span_induction (p := fun Q _ => ⟪E hq (X ^ ℓ * Q), y⟫ = 0) ?_ ?_ ?_ ?_
    (lag_span (ℓ := ℓ) hq.ne' Q)
  · rintro _ ⟨n, rfl⟩; exact h n
  · have := E_smul hq 0 (0 : ℝ[X])
    simp only [mul_zero, Complex.ofReal_zero, zero_smul] at this
    simp [this]
  · intro P Q _ _ hP hQ; rw [mul_add, E_add, inner_add_left, hP, hQ, add_zero]
  · intro a P _ hP
    rw [smul_eq_C_mul, show X ^ ℓ * (C a * P) = C a * (X ^ ℓ * P) by ring, E_smul,
      inner_smul_left, hP, mul_zero]

/-- `∫ S_n² / r`. -/
noncomputable def wgt (ℓ : ℕ) {q : ℝ} (hq : 0 < q) (n : ℕ) : ℝ :=
  I (add_pos hq hq) (X ^ (2 * ℓ + 1) * (lg ℓ q n * lg ℓ q n))

theorem isRadial (ℓ : ℕ) {q : ℝ} (hq : 0 < q) :
    IsRadialIntegral (2 * ((ℓ : ℝ) + 1) - 1) (2 * q)
      ((I (add_pos hq hq)).comp (AddMonoidHom.mulLeft (X ^ (2 * ℓ + 1)))) := by
  have h := (isRadialIntegral_real (a := 0) (by norm_num) (add_pos hq hq)).comp_X_pow (2 * ℓ + 1)
  have h' := h.congr (w' := 2 * ((ℓ : ℝ) + 1) - 1) (by push_cast; ring)
  exact (two_mul q).symm ▸ h'

theorem wgt_pos {q : ℝ} (hq : 0 < q) (n : ℕ) : 0 < wgt ℓ hq n := by
  have h := norm_sq (isRadial ℓ hq) n
  rw [← lag_eq_lagA] at h
  have h1 : wgt ℓ hq n = _ := h
  rw [h1]
  refine mul_pos (mul_pos (by exact_mod_cast n.factorial_pos)
    (Finset.prod_pos fun j _ => by positivity)) ?_
  have h2 := (isBoundaryIntegral_real (add_pos hq hq))
  show 0 < I (add_pos hq hq) (X ^ (2 * ℓ + 1) * 1)
  rw [mul_one, I, radialReal_X_pow]
  have := add_pos hq hq
  exact mul_pos (Real.rpow_pos_of_pos (by positivity) _) (Real.Gamma_pos_of_pos (by positivity))

/-- **Coulomb orthogonality** of the states of one scale. -/
theorem lag_inner {q : ℝ} (hq : 0 < q) (m n : ℕ) :
    ⟪E hq (X ^ ℓ * lg ℓ q m), E hq (X ^ (ℓ + 1) * lg ℓ q n)⟫
      = if m = n then (wgt ℓ hq n : ℂ) else 0 := by
  rw [inner_E, show X ^ ℓ * lg ℓ q m * (X ^ (ℓ + 1) * lg ℓ q n)
    = X ^ (2 * ℓ + 1) * (lg ℓ q m * lg ℓ q n) by ring]
  split_ifs with h
  · rw [h]; rfl
  · rcases lt_or_gt_of_ne h with h | h
    · have := orthogonal (isRadial ℓ hq) (lt_of_le_of_lt (natDegree_lag_le ((ℓ : ℝ) + 1) q m) h)
      rw [← lag_eq_lagA, mul_comm (lag _ _ n)] at this
      exact Complex.ofReal_eq_zero.2 this
    · have := orthogonal (isRadial ℓ hq) (lt_of_le_of_lt (natDegree_lag_le ((ℓ : ℝ) + 1) q n) h)
      rw [← lag_eq_lagA] at this
      exact Complex.ofReal_eq_zero.2 this

/-- `⟨v, (1 − s K) w⟩` for a Laguerre function `v`. -/
theorem core_defect (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (n : ℕ) (w : formSpace ℓ β κ) :
    ⟪core ℓ β κ hq (lg ℓ q n), w - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) w⟫
      = ((2 * (q * (n + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β) : ℝ) : ℂ)
        * ⟪E hq (X ^ ℓ * lg ℓ q n), toL2 ℓ β κ w⟫ := by
  rw [inner_sub_right, ← Complex.coe_smul, inner_smul_right, green_inner, core_inner hκ,
    toL2_core hκ, hamPoly_lag,
    show X ^ ℓ * (C (2 * (q * (n + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β)) * lg ℓ q n
        + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X * lg ℓ q n))
      = C (2 * (q * (n + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β)) * (X ^ ℓ * lg ℓ q n)
        + C (β ^ 2 + κ ^ 2 - q ^ 2) * (X ^ (ℓ + 1) * lg ℓ q n) by ring,
    E_add, E_smul, E_smul, inner_add_left, inner_smul_left, inner_smul_left, Complex.conj_ofReal,
    Complex.conj_ofReal]
  ring

/-- An eigenvector for `s⁻¹` solves `(1 − s K) e = 0`. -/
theorem eigen_defect {s : ℝ} (hs : s ≠ 0) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = s⁻¹ • e) : e - s • green (toL2 ℓ β κ) e = 0 := by
  rw [he, smul_smul, mul_inv_cancel₀ hs, one_smul, sub_self]

/-- **No level at energy `Λ ≥ 0`.** -/
theorem no_level (hκ : κ ≠ 0) (hβ : 0 ≤ β) {Λ : ℝ} (hΛ : 0 ≤ Λ) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (Λ + (β ^ 2 + κ ^ 2))⁻¹ • e) : e = 0 := by
  have hs : Λ + (β ^ 2 + κ ^ 2) ≠ 0 := by positivity
  refine toL2_injective hκ (CoulombLaplace.eq_zero_of_laplace (ℓ := ℓ) (b := ((ℓ : ℝ) + 1) * β)
    (by positivity) hΛ fun q hq => ?_)
  have h1 : ⟪core ℓ β κ hq 1, e - (Λ + (β ^ 2 + κ ^ 2)) • green (toL2 ℓ β κ) e⟫ = 0 := by
    rw [eigen_defect hs he, inner_zero_right]
  rw [inner_sub_right, ← Complex.coe_smul, inner_smul_right, green_inner, core_inner hκ,
    toL2_core hκ] at h1
  have e1 : X ^ ℓ * hamPoly ℓ β κ q 1
      = X ^ ℓ * (C (2 * ((ℓ : ℝ) + 1) * q - 2 * (((ℓ : ℝ) + 1) * β)) - C (q ^ 2 + Λ) * X)
        + C (Λ + (β ^ 2 + κ ^ 2)) * (X ^ (ℓ + 1) * 1) := by
    simp only [hamPoly, derivative_one, C_sub, C_add, C_mul, C_pow]
    simp; ring
  rw [e1, E_add, E_smul, inner_add_left, inner_smul_left, Complex.conj_ofReal,
    add_sub_cancel_right] at h1
  exact h1

/-- **No level at `−q²` off the ladder.** -/
theorem no_level_neg (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0)
    (hn : ∀ n : ℕ, q * (n + ((ℓ : ℝ) + 1)) ≠ ((ℓ : ℝ) + 1) * β) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • e) : e = 0 := by
  refine toL2_injective hκ (eq_zero_of_lag (ℓ := ℓ) hq fun n => ?_)
  have h := core_defect hκ hq n e
  rw [eigen_defect hs he, inner_zero_right, eq_comm, mul_eq_zero, Complex.ofReal_eq_zero] at h
  exact h.resolve_left (mul_ne_zero two_ne_zero (sub_ne_zero.2 (hn n)))

/-- **The explicit states are eigenvectors.** -/
theorem state_eigen (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0) {n : ℕ}
    (hn : q * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β) :
    green (toL2 ℓ β κ) (core ℓ β κ hq (lg ℓ q n))
      = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • core ℓ β κ hq (lg ℓ q n) := by
  set S := core ℓ β κ hq (lg ℓ q n)
  have h : S - (β ^ 2 + κ ^ 2 - q ^ 2) • green (toL2 ℓ β κ) S = 0 := by
    refine ext_inner_right ℂ fun w => ?_
    have h1 := core_defect hκ hq n w
    rw [hn, sub_self, mul_zero, Complex.ofReal_zero, zero_mul, inner_sub_right,
      ← Complex.coe_smul, inner_smul_right, green_inner] at h1
    rw [inner_zero_left, inner_sub_left, ← Complex.coe_smul, inner_smul_left, green_inner',
      Complex.conj_ofReal, h1]
  rw [eq_inv_smul_iff₀ hs]
  exact (sub_eq_zero.1 h).symm

/-- **They are the only ones.** -/
theorem eigen_eq_smul (hκ : κ ≠ 0) {q : ℝ} (hq : 0 < q) (hs : β ^ 2 + κ ^ 2 - q ^ 2 ≠ 0) {n : ℕ}
    (hn : q * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β) {e : formSpace ℓ β κ}
    (he : green (toL2 ℓ β κ) e = (β ^ 2 + κ ^ 2 - q ^ 2)⁻¹ • e) :
    ∃ a : ℂ, e = a • core ℓ β κ hq (lg ℓ q n) := by
  have hN : (wgt ℓ hq n : ℂ) ≠ 0 := by exact_mod_cast (wgt_pos hq n).ne'
  refine ⟨⟪E hq (X ^ ℓ * lg ℓ q n), toL2 ℓ β κ e⟫ / wgt ℓ hq n, ?_⟩
  rw [← sub_eq_zero]
  refine toL2_injective hκ (eq_zero_of_lag (ℓ := ℓ) hq fun m => ?_)
  rw [map_sub, map_smul, toL2_core hκ, inner_sub_right, inner_smul_right, lag_inner]
  split_ifs with h
  · rw [h, div_mul_cancel₀ _ hN, sub_self]
  · have h1 := core_defect hκ hq m e
    rw [eigen_defect hs he, inner_zero_right, eq_comm, mul_eq_zero, Complex.ofReal_eq_zero] at h1
    have h2 : 2 * (q * (m + ((ℓ : ℝ) + 1)) - ((ℓ : ℝ) + 1) * β) ≠ 0 := by
      rw [← hn]
      have : (m : ℝ) - n ≠ 0 := sub_ne_zero.2 (by exact_mod_cast h)
      have e2 : 2 * (q * (m + ((ℓ : ℝ) + 1)) - q * (n + ((ℓ : ℝ) + 1))) = 2 * q * (m - n) := by ring
      rw [e2]; exact mul_ne_zero (by positivity) this
    rw [h1.resolve_left h2, mul_zero, sub_zero]

end QOU.Transcendental.Observations.CoulombLevels
