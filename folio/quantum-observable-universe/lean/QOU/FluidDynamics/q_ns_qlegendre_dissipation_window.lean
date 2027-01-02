import QOU.FluidDynamics.q_ns_qlegendre_link_flux

/-!
# QOU.FluidDynamics.q_ns_qlegendre_dissipation_window — where the q-viscous
dissipation can live (q-NS Part A, qou-q3dc / qou-pa7n)

**Scope.** *Within a QOU.* This file works with the q-Legendre Galerkin modes of the
internal q-NS flow, in the index-free variables of `q_ns_qlegendre_link_flux`:
`P = q² = 1 + δ`, `w = P^m = 1 + u`. It is an estimate on the **dissipation weight**
`ν · λ_m` of each mode, and on the dissipation carried by a set of modes. It is
not a statement about the q-NS dynamics, and it does not prove Part A of
`conj:regularity-breakdown`.

## Why this is the next step after one link

Under the dissipation closure `ε · Ω = 2(1 + ε) · D`
(`enstrophy_grade_one_of_dissipation_closure`, `surreal_enstrophy_finite_modes`),
the enstrophy `Ω` saturates the grade-1 cap (`α = 1`) exactly when the mean
dissipation `D` is **not infinitesimal** (`saturated_implies_infinite`,
`grade_trichotomy`). So a lower bound on the enstrophy is the same question as
a lower bound on the dissipation. This file proves where in the spectrum such
dissipation has to sit.

## Results

* `lamz_eq'`: `λ` in the variables `δ, u`.
* `nu_lamz_le`: for `ν ≤ δ`, `0 < δ ≤ 1` and `u ≥ 0`,
  `ν · λ ≤ 4 u (u + δ) / δ`.
* `nu_lamz_ge`: for `δ ≤ 12 ν` and `u ≥ 0`,
  `u (u + δ) / (12 δ (1 + u)) ≤ ν · λ`.
  The two hypotheses are the ones `nuq_comparable` proves for
  `ν = ν_q = (1 − q⁻¹)/2` and `δ = q² − 1`, when `1 < q² ≤ 2`.
* `dissipation_le_of_shallow`: on a set `S` of modes where
  `4 u (u + δ) ≤ η δ` uniformly, the dissipation `Σ_S ν λ a²` is at most
  `η · Σ_S a²`.
* `dissipation_infinitesimal_of_shallow`: in the surreal reading, if `η` is
  infinitesimal and the energy on `S` is finite, the dissipation on `S` is
  infinitesimal.
* `deep_mode_of_dissipation`: contrapositive. If the dissipation on `S` is not
  infinitesimal and the energy on `S` is finite, then for **every**
  infinitesimal `η` some mode in `S` has `η δ < 4 u (u + δ)`.
* `dissipation_ge_of_deep`: on modes where `c ≤ u(u+δ)/(δ(1+u))`, the
  dissipation is at least `c/12` times the energy there.

## A reading (not a Lean statement)

At a fixed mode `m`, `u ≈ m δ`, so `u(u+δ)/δ ≈ m² δ` is infinitesimal: the
finite modes cannot carry non-infinitesimal dissipation from a finite energy.
A mode carries dissipation of order its energy once `u² ≳ δ`, that is
`m ≳ δ^{-1/2}`. The one-link estimate (`rhoz_not_finite_iff`) says the triad
transfer still dominates the dissipation on the link while `u` is
infinitesimal, that is up to `m ~ 1/δ`. So there is a window
`δ^{-1/2} ≲ m ≲ δ^{-1}` where the link transfer dominates and the dissipation
per unit energy is already not infinitesimal. Saturation (`α = 1`) needs a
non-infinitesimal share of the energy to reach this window or beyond.

## Not established

* That the q-NS flow moves a non-infinitesimal share of its energy into the
  window. That is the lower bound itself, and it needs the dynamics of the
  whole chain of links, not one link. Part A stays open.
* The scales in the reading above are proved as inequalities in
  `q_ns_qlegendre_scales` (`nu_lam_window_bounds`: `n²δ/24 ≤ ν λ_n ≤ 24 n²δ`
  for `nδ ≤ 1/2`; `rho_crossover_bounds`). What stays informal is only the
  word "window" as a summary of those inequalities.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A),
  fluid-dynamics/p2-critical-exponent;
  QOU/FluidDynamics/q_ns_qlegendre_link_flux (one-link transfer against
  dissipation); QOU/FluidDynamics/surreal_enstrophy_finite_modes (dissipation
  closure, grade trichotomy).
-/

namespace QOU.FluidDynamics.QLegendreClassical

open Finset QOU.FluidDynamics

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **`λ` in the variables `δ, u`.** With `P = 1 + δ` and `w = 1 + u`,
    `λ = (1+δ) u (u(1+δ) + δ) · (δ² (1+u))⁻¹`. -/
theorem lamz_eq' {δ u : K} :
    lamz (1 + δ) (1 + u) =
      (1 + δ) * u * (u * (1 + δ) + δ) * Ring.inverse (δ ^ 2 * (1 + u)) := by
  rw [lamz]
  congr 1 <;> ring

/-- **Upper bound on the dissipation weight.** For `0 < ν ≤ δ ≤ 1` and `u ≥ 0`,
    `δ · (ν · λ) ≤ 4 u (u + δ)`. -/
theorem nu_lamz_le {δ u ν : K} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : 0 ≤ u)
    (hνδ : ν ≤ δ) (hδu : IsUnit δ) (hu1 : IsUnit (1 + u)) :
    δ * (ν * lamz (1 + δ) (1 + u)) ≤ 4 * u * (u + δ) := by
  rw [lamz_eq']
  have h1 : (0 : K) < 1 + u := by linarith
  have hd : (0 : K) < δ ^ 2 * (1 + u) := by positivity
  have hdu : IsUnit (δ ^ 2 * (1 + u)) := (hδu.pow 2).mul hu1
  set X : K := (1 + δ) * u * (u * (1 + δ) + δ) * Ring.inverse (δ ^ 2 * (1 + u)) with hX
  have hXe : X * (δ ^ 2 * (1 + u)) = (1 + δ) * u * (u * (1 + δ) + δ) := by
    rw [hX, mul_assoc, Ring.inverse_mul_cancel _ hdu, mul_one]
  have hX0 : 0 ≤ X :=
    mul_nonneg (by positivity) (ring_inverse_pos hd hdu).le
  have hnum : (1 + δ) * u * (u * (1 + δ) + δ) ≤ 4 * u * (u + δ) := by
    have a1 : 0 ≤ u * δ := mul_nonneg hu hδ.le
    have a2 : 0 ≤ u * u := mul_nonneg hu hu
    have a3 : u * δ * δ ≤ u * δ := by nlinarith
    have a4 : u * u * δ ≤ u * u := by nlinarith
    have a5 : u * u * δ * δ ≤ u * u := by nlinarith
    nlinarith
  calc δ * (ν * X) = ν * X * δ := by ring
    _ ≤ δ * X * δ := by
        have := mul_le_mul_of_nonneg_right hνδ hX0
        nlinarith
    _ = X * δ ^ 2 := by ring
    _ ≤ X * (δ ^ 2 * (1 + u)) := by
        have : δ ^ 2 ≤ δ ^ 2 * (1 + u) := by nlinarith [sq_nonneg δ]
        exact mul_le_mul_of_nonneg_left this hX0
    _ = (1 + δ) * u * (u * (1 + δ) + δ) := hXe
    _ ≤ 4 * u * (u + δ) := hnum

/-- **Lower bound on the dissipation weight.** For `0 < δ ≤ 12 ν` and `u ≥ 0`,
    `u (u + δ) ≤ (12 δ (1 + u)) · (ν · λ)`. -/
theorem nu_lamz_ge {δ u ν : K} (hδ : 0 < δ) (hu : 0 ≤ u) (hνδ : δ ≤ 12 * ν)
    (hδu : IsUnit δ) (hu1 : IsUnit (1 + u)) :
    u * (u + δ) ≤ (12 * δ * (1 + u)) * (ν * lamz (1 + δ) (1 + u)) := by
  rw [lamz_eq']
  have h1 : (0 : K) < 1 + u := by linarith
  have hν : 0 < ν := by linarith
  have hdu : IsUnit (δ ^ 2 * (1 + u)) := (hδu.pow 2).mul hu1
  have hcancel : δ ^ 2 * (1 + u) * Ring.inverse (δ ^ 2 * (1 + u)) = 1 :=
    Ring.mul_inverse_cancel _ hdu
  have hfac : δ * ((12 * δ * (1 + u)) * (ν * ((1 + δ) * u * (u * (1 + δ) + δ) *
      Ring.inverse (δ ^ 2 * (1 + u))))) =
      (12 * ν) * (1 + δ) * u * (u * (1 + δ) + δ) := by
    calc δ * ((12 * δ * (1 + u)) * (ν * ((1 + δ) * u * (u * (1 + δ) + δ) *
            Ring.inverse (δ ^ 2 * (1 + u)))))
        = (12 * ν) * (1 + δ) * u * (u * (1 + δ) + δ) *
            (δ ^ 2 * (1 + u) * Ring.inverse (δ ^ 2 * (1 + u))) := by ring
      _ = (12 * ν) * (1 + δ) * u * (u * (1 + δ) + δ) := by rw [hcancel, mul_one]
  have a0 : 0 ≤ u * (u + δ) := by positivity
  have a1 : u * (u + δ) ≤ (1 + δ) * u * (u * (1 + δ) + δ) := by
    have : 0 ≤ u * δ := mul_nonneg hu hδ.le
    nlinarith [mul_nonneg this hδ.le, mul_nonneg (mul_nonneg hu hu) hδ.le,
      mul_nonneg (mul_nonneg (mul_nonneg hu hu) hδ.le) hδ.le]
  have a2 : 0 ≤ (1 + δ) * u * (u * (1 + δ) + δ) := le_trans a0 a1
  have hmul : δ * (u * (u + δ)) ≤ δ * ((12 * δ * (1 + u)) *
      (ν * ((1 + δ) * u * (u * (1 + δ) + δ) * Ring.inverse (δ ^ 2 * (1 + u))))) := by
    rw [hfac]
    calc δ * (u * (u + δ)) = u * (u + δ) * δ := by ring
      _ ≤ (1 + δ) * u * (u * (1 + δ) + δ) * δ := mul_le_mul_of_nonneg_right a1 hδ.le
      _ ≤ (1 + δ) * u * (u * (1 + δ) + δ) * (12 * ν) := mul_le_mul_of_nonneg_left hνδ a2
      _ = 12 * ν * (1 + δ) * u * (u * (1 + δ) + δ) := by ring
  exact le_of_mul_le_mul_left hmul hδ

/-- **Dissipation on shallow modes.** If every mode of `S` has
    `4 u_s (u_s + δ) ≤ η δ`, the dissipation on `S` is at most `η` times the
    energy on `S`. -/
theorem dissipation_le_of_shallow {ι : Type*} (S : Finset ι) {δ ν η : K}
    (u a : ι → K) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hνδ : ν ≤ δ)
    (hδu : IsUnit δ) (hu1 : ∀ s ∈ S, IsUnit (1 + u s))
    (hu : ∀ s ∈ S, 0 ≤ u s) (hη : ∀ s ∈ S, 4 * u s * (u s + δ) ≤ η * δ) :
    ∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2 ≤ η * ∑ s ∈ S, a s ^ 2 := by
  rw [mul_sum]
  refine sum_le_sum fun s hs => ?_
  have h1 := nu_lamz_le hδ hδ1 (hu s hs) hνδ hδu (hu1 s hs)
  have h2 : ν * lamz (1 + δ) (1 + u s) ≤ η := by
    have : δ * (ν * lamz (1 + δ) (1 + u s)) ≤ δ * η := by
      calc δ * (ν * lamz (1 + δ) (1 + u s)) ≤ 4 * u s * (u s + δ) := h1
        _ ≤ η * δ := hη s hs
        _ = δ * η := by ring
    exact le_of_mul_le_mul_left this hδ
  exact mul_le_mul_of_nonneg_right h2 (sq_nonneg _)

/-- **Shallow modes carry infinitesimal dissipation.** If `η` is infinitesimal,
    `4 u_s (u_s + δ) ≤ η δ` on `S`, and the energy on `S` is finite, then the
    dissipation on `S` is infinitesimal. -/
theorem dissipation_infinitesimal_of_shallow {ι : Type*} (S : Finset ι)
    {δ ν η : K} (u a : ι → K) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hν : 0 < ν)
    (hνδ : ν ≤ δ) (hδu : IsUnit δ) (hu1 : ∀ s ∈ S, IsUnit (1 + u s))
    (hu : ∀ s ∈ S, 0 ≤ u s)
    (hη : ∀ s ∈ S, 4 * u s * (u s + δ) ≤ η * δ) (hηi : Infinitesimal η)
    (hE : IsFinite (∑ s ∈ S, a s ^ 2)) :
    Infinitesimal (∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2) := by
  have hle := dissipation_le_of_shallow S u a hδ hδ1 hνδ hδu hu1 hu hη
  have hD0 : 0 ≤ ∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2 := by
    refine sum_nonneg fun s hs => ?_
    have hus := hu s hs
    have h1 : (0 : K) < 1 + u s := by linarith
    have hd : (0 : K) < δ ^ 2 * (1 + u s) := by positivity
    have hL : 0 ≤ lamz (1 + δ) (1 + u s) := by
      rw [lamz_eq']
      exact mul_nonneg (by positivity) (ring_inverse_pos hd ((hδu.pow 2).mul (hu1 s hs))).le
    exact mul_nonneg (mul_nonneg hν.le hL) (sq_nonneg _)
  have hprod : Infinitesimal (η * ∑ s ∈ S, a s ^ 2) := hηi.mul_finite hE
  intro n
  have hn := hprod n
  have hn0 : (0 : K) ≤ n := Nat.cast_nonneg n
  rw [abs_of_nonneg hD0]
  have habs : η * ∑ s ∈ S, a s ^ 2 ≤ |η * ∑ s ∈ S, a s ^ 2| := le_abs_self _
  calc (n : K) * ∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2
      ≤ n * |η * ∑ s ∈ S, a s ^ 2| :=
        mul_le_mul_of_nonneg_left (hle.trans habs) hn0
    _ < 1 := hn

/-- **Non-infinitesimal dissipation needs deep modes.** If the dissipation on
    `S` is not infinitesimal while the energy on `S` is finite, then for every
    infinitesimal `η` some mode of `S` has `η δ < 4 u (u + δ)`. -/
theorem deep_mode_of_dissipation {ι : Type*} (S : Finset ι) {δ ν : K}
    (u a : ι → K) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hν : 0 < ν) (hνδ : ν ≤ δ)
    (hδu : IsUnit δ) (hu1 : ∀ s ∈ S, IsUnit (1 + u s))
    (hu : ∀ s ∈ S, 0 ≤ u s) (hE : IsFinite (∑ s ∈ S, a s ^ 2))
    (hD : ¬ Infinitesimal (∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2))
    {η : K} (hηi : Infinitesimal η) :
    ∃ s ∈ S, η * δ < 4 * u s * (u s + δ) := by
  by_contra h
  push_neg at h
  exact hD (dissipation_infinitesimal_of_shallow S u a hδ hδ1 hν hνδ hδu hu1 hu h hηi hE)

/-- **Dissipation on deep modes.** If every mode of `S` has
    `c · (δ (1 + u_s)) ≤ u_s (u_s + δ)` and `δ ≤ 12 ν`, then `12` times the
    dissipation on `S` is at least `c` times the energy on `S`. -/
theorem dissipation_ge_of_deep {ι : Type*} (S : Finset ι) {δ ν c : K}
    (u a : ι → K) (hδ : 0 < δ) (hνδ : δ ≤ 12 * ν)
    (hδu : IsUnit δ) (hu1 : ∀ s ∈ S, IsUnit (1 + u s))
    (hu : ∀ s ∈ S, 0 ≤ u s)
    (hc : ∀ s ∈ S, c * (δ * (1 + u s)) ≤ u s * (u s + δ)) :
    c * ∑ s ∈ S, a s ^ 2 ≤ 12 * ∑ s ∈ S, ν * lamz (1 + δ) (1 + u s) * a s ^ 2 := by
  rw [mul_sum, mul_sum]
  refine sum_le_sum fun s hs => ?_
  have h1 := nu_lamz_ge hδ (hu s hs) hνδ hδu (hu1 s hs)
  have hus : (0 : K) < 1 + u s := by linarith [hu s hs]
  have hδus : (0 : K) < δ * (1 + u s) := mul_pos hδ hus
  have h2 : c ≤ 12 * (ν * lamz (1 + δ) (1 + u s)) := by
    have hmul : c * (δ * (1 + u s)) ≤ (12 * (ν * lamz (1 + δ) (1 + u s))) * (δ * (1 + u s)) := by
      calc c * (δ * (1 + u s)) ≤ u s * (u s + δ) := hc s hs
        _ ≤ (12 * δ * (1 + u s)) * (ν * lamz (1 + δ) (1 + u s)) := h1
        _ = (12 * (ν * lamz (1 + δ) (1 + u s))) * (δ * (1 + u s)) := by ring
    exact le_of_mul_le_mul_right hmul hδus
  calc c * a s ^ 2 ≤ 12 * (ν * lamz (1 + δ) (1 + u s)) * a s ^ 2 :=
        mul_le_mul_of_nonneg_right h2 (sq_nonneg _)
    _ = 12 * (ν * lamz (1 + δ) (1 + u s) * a s ^ 2) := by ring

end QOU.FluidDynamics.QLegendreClassical
