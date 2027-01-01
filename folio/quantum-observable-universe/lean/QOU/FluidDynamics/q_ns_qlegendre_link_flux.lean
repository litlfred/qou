import QOU.FluidDynamics.q_ns_qlegendre_band_edge

/-!
# QOU.FluidDynamics.q_ns_qlegendre_link_flux — transfer against dissipation on one triad link

Bean `qou-q3dc` (progress on `qou-pa7n`, Part A of `conj:regularity-breakdown`, which stays
open). The band edge (`q_ns_qlegendre_band_edge`) locates where the spin-raising coupling
becomes infinitesimal. This file asks the next question: on one triad link, which is larger,
the transfer the coupling can deliver or the viscous loss of the receiving mode?

## The link model

Take the triad of `q_ns_triad_raising_coupling`: velocity mode `βδ`, donor mode `p_{s+1}`,
receiving mode `p_{s+2}`. Finite reach (`coupling_eq_zero_of_lt`) makes the transfer
nearest-neighbour. Let the receiving amplitude be `a`, the donor amplitude `b`, the velocity
amplitude `A`, and the normalised coupling `c` with `c² = Rc q s`. The receiving mode loses
energy to the block flow `u̇ = −νLu` at the rate `2νλ a²`, where `λ = lam q (s+2)` is the
eigenvalue of `L = X₊X₋` (`block_eigenmode_energy_rate`). The energy rate of the receiving mode
on this one link is then

  `r = 2·c·A·b·a − 2·ν·λ·a²`   (`linkRate`).

**This is a model, not q-NS.** The corpus does not define the q-NS nonlinear term on
`O_q(SU(2))` (see `q_ns_block_viscous_dissipation`, "Not established"). The link rate keeps
only the one coupling that is proved, and puts the velocity norm into `A`.

## Results (over a linearly ordered field `K`, possibly a surreal line)

* `linkRate_neg` and `sq_le_of_linkRate_nonneg`: if `r ≥ 0` then `a² ≤ ρ·A²·b²`, with
  `ρ = c²/(νλ)²`. So a receiving mode can gain energy on this link only while its energy is at
  most `ρ` times `A²` times the donor energy.
* `lamz_pow_eq_lam`: in the index-free variable `w = P^m`, `P = q²`,
  `lam q m = lamz P w = P(w−1)(Pw−1)/((P−1)² w)`.
* `rhoz`: the link ratio `ρ = Rcz P z / (ν · lamz P (P z))²` at `z = P^{s+1}`
  (`rhoz_pow_eq`: it is `Rc q s / (ν · lam q (s+2))²`).
* **Two-sided estimate** (`rhoz_bounds`). With `P = 1+δ`, `0 < δ ≤ 1`, `ν > 0`, `u = z − 1 ≥ δ`
  and `W = u(u+2)`:
  `δ²/(254016·(νW)²) ≤ ρ ≤ 36·δ²/(νW)²`.
* `rhoz_bounds_m`: if `δ ≤ m·ν` and `ν ≤ m·δ` for some `m : ℕ`, then
  `1 ≤ 254016·m²·W²·ρ` and `W²·ρ ≤ 36·m²`, so `ρ` is of order `1/W²`.
* `nuq_comparable`: the corpus viscosity `ν_q = (1 − q⁻¹)/2` satisfies `δ ≤ 12·ν_q` and
  `ν_q ≤ δ` for `1 < q`, `q² ≤ 2`, `δ = q² − 1`.
* **Viscous range** (`rhoz_infinitesimal_iff`). If `δ ≤ m·ν` and `ν ≤ m·δ` for some
  `m : ℕ`, then `ρ` is infinitesimal **iff** `u = z − 1` is not finite.
* **Inertial range** (`rhoz_not_finite_iff`). Under the same comparability, `ρ` is not finite
  **iff** `u` is infinitesimal.

## Reading at `δ` infinitesimal

This paragraph is a reading, not a Lean statement. `z = P^{s+1}` and `u = z − 1 ≥ (s+1)δ`;
heuristically `u ≈ e^{δ(s+1)} − 1`, so `u` is infinitesimal when `δ·s` is, and `u` is not finite
when `z` is not. With `ν = ν_q` (comparable to `δ` by `nuq_comparable`):

* modes with `δ·s` infinitesimal form an **inertial range**: the transfer can outrun the loss
  by an infinite factor;
* modes with `z` infinite form a **viscous range**: a gaining receiver holds only an
  infinitesimal multiple of `A²·b²`.

The crossover sits at `δ·s` finite and appreciable, i.e. `s ~ 1/δ`. The coupling band edge sits
at `δ·z` infinite, i.e. `s ~ log(1/δ)/δ`, which is further out. So on this link the viscous
cut-off comes **before** the coupling edge: energy that reaches the edge on this link arrives as
an infinitesimal multiple of `A²·b²`.

**Now proved.** Both scales are proved as inequalities with explicit constants, without
logarithms, in `q_ns_qlegendre_scales`: `rho_crossover_bounds` (`ρ_s` of exact order
`((s+1)δ)^{-2}` while `(s+1)δ ≤ 1/2`), `rho_tail_bound`, and `Rc_le_beyond` / `Rc_ge_before`
(the coupling is of order one exactly while `δ·2^k` is, with `s+1 ≍ k/δ`).

## Not established

* That the link rate is the q-NS energy budget of the receiving mode (the nonlinear term is not
  defined on `O_q(SU(2))` in the corpus); other velocity modes and other blocks.
* Any time integration: the statements are instantaneous rate inequalities.
* Whether `Ω(q) → ∞` as `q → 1⁺`: Part A stays open. The inertial range grows like `1/δ`, which
  is what Part A would need, but the enstrophy carried there is not bounded below here.

Everything is algebraic (ordered field, no limits), so the file stays out of
`QOU/Transcendental/`. No empirical value enters any proof. Sorry-free.

## References
- [leitner2026] fluid-dynamics/regularity-breakdown (Part A); `def:q-navier-stokes`
  (viscous term `ν_q Δ_q v`, `ν_q = (1 − q⁻¹)/2`).
- QOU/FluidDynamics/q_ns_qlegendre_band_edge; q_ns_block_viscous_dissipation;
  q_ns_triad_raising_coupling; surreal_enstrophy_finite_modes.
-/

namespace QOU.FluidDynamics.QLegendreClassical

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics QOU.FluidDynamics.TriadRaising QOU.FluidDynamics.QLegendreNorm

variable {K : Type*} [CommRing K]

/-- The viscous eigenvalue `lam` in the index-free variable `w = P^m`. -/
noncomputable def lamz (P w : K) : K := P * (w - 1) * (P * w - 1) * Ring.inverse ((P - 1) ^ 2 * w)

/-- **`lamz` is `lam` at `w = P^m`.** -/
theorem lamz_pow_eq_lam (q : Kˣ) (hp1 : IsUnit ((q : K) * q - 1)) (m : ℕ) :
    lamz ((q : K) * q) (((q : K) * q) ^ m) =
      lam q m := by
  have hPU : IsUnit ((q : K) * q) := q.isUnit.mul q.isUnit
  have hden : IsUnit (((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ m) :=
    (hp1.pow 2).mul (hPU.pow m)
  rw [lamz, ← pow_succ']
  have hmul : lam q m * (((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ m) =
      (q : K) * q * (((q : K) * q) ^ m - 1) * (((q : K) * q) ^ (m + 1) - 1) := by
    rw [← mul_assoc]; exact lam_mul_eq q m
  calc (q : K) * q * (((q : K) * q) ^ m - 1) * (((q : K) * q) ^ (m + 1) - 1) *
        Ring.inverse (((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ m)
      = (lam q m * (((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ m)) *
          Ring.inverse (((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ m) := by rw [hmul]
    _ = lam q m := by rw [mul_assoc, Ring.mul_inverse_cancel _ hden, mul_one]

/-- The link ratio `ρ = c²/(νλ)²` at `z = P^{s+1}`; the receiver has `w = P·z = P^{s+2}`. -/
noncomputable def rhoz (P ν z : K) : K := Rcz P z * Ring.inverse ((ν * lamz P (P * z)) ^ 2)

/-- **`rhoz` is the link ratio of mode `s`.** -/
theorem rhoz_pow_eq (q : Kˣ) (h1 : IsUnit ((q : K) * q - 1)) (ν : K) (s : ℕ)
    (hden : IsUnit (((q : K) * q * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) *
      (((q : K) * q) ^ 2 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1) ^ 2 *
      (((q : K) * q) ^ 3 * (((q : K) * q) ^ (s + 1)) ^ 2 - 1))) :
    rhoz ((q : K) * q) ν (((q : K) * q) ^ (s + 1)) =
      Rc q s * Ring.inverse ((ν * lam q (s + 2)) ^ 2) := by
  rw [rhoz, Rcz_pow_eq_Rc q h1 s hden, ← lamz_pow_eq_lam q h1 (s + 2), pow_succ _ (s + 1)]
  ring_nf

/-- The energy rate of the receiving mode on one triad link. -/
def linkRate (c A b a ν l : K) : K := 2 * (c * A * b * a) - 2 * (ν * l) * a ^ 2

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **The receiver loses energy once it is large.** If `(νλ)²a² > c²A²b²` and `νλ > 0`, the
link rate is negative. -/
theorem linkRate_neg {c A b a ν l : K} (hl : 0 < ν * l)
    (h : (c * A * b) ^ 2 < (ν * l) ^ 2 * a ^ 2) : linkRate c A b a ν l < 0 := by
  have ha : a ≠ 0 := by
    rintro rfl
    nlinarith [sq_nonneg (c * A * b)]
  have hpos : 0 < ν * l * a ^ 2 := mul_pos hl (pow_pos (abs_pos.mpr ha) 2 |>.trans_eq (sq_abs a))
  have hsq : (c * A * b * a) ^ 2 < (ν * l * a ^ 2) ^ 2 := by
    have e1 : (c * A * b * a) ^ 2 = (c * A * b) ^ 2 * a ^ 2 := by ring
    have e2 : (ν * l * a ^ 2) ^ 2 = (ν * l) ^ 2 * a ^ 2 * a ^ 2 := by ring
    rw [e1, e2]
    exact mul_lt_mul_of_pos_right h (pow_pos (abs_pos.mpr ha) 2 |>.trans_eq (sq_abs a))
  have hlt := abs_lt_of_sq_lt_sq hsq hpos.le
  have := le_abs_self (c * A * b * a)
  unfold linkRate
  linarith

/-- **A gaining receiver is small.** If the link rate is `≥ 0` and `νλ > 0`, then
`(νλ)²·a² ≤ c²·A²·b²`. -/
theorem sq_le_of_linkRate_nonneg {c A b a ν l : K} (hl : 0 < ν * l)
    (h : 0 ≤ linkRate c A b a ν l) : (ν * l) ^ 2 * a ^ 2 ≤ c ^ 2 * (A ^ 2 * b ^ 2) := by
  by_contra hc
  push_neg at hc
  have hc' : (c * A * b) ^ 2 < (ν * l) ^ 2 * a ^ 2 := by
    nlinarith [hc]
  exact absurd h (not_le.mpr (linkRate_neg hl hc'))

/-- The corpus viscosity `ν_q = (1 − q⁻¹)/2` is comparable to `δ = q² − 1` for `1 < q`,
`q² ≤ 2`: `δ ≤ 12·ν_q` and `ν_q ≤ δ`. -/
theorem nuq_comparable {q : K} (hq : 1 < q) (hq2 : q * q ≤ 2) (hqu : IsUnit q)
    (h2u : IsUnit (2 : K)) :
    q * q - 1 ≤ 12 * ((1 - Ring.inverse q) * Ring.inverse 2) ∧
      (1 - Ring.inverse q) * Ring.inverse 2 ≤ q * q - 1 := by
  have hq0 : 0 < q := by linarith
  have hq2' : q ≤ 2 := by nlinarith
  have h2pos : (0 : K) < 2 := by norm_num
  have hq2pos : 0 < 2 * q := by positivity
  have hqinv : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hqu
  have h2inv : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2u
  have hnu : (2 * q) * ((1 - Ring.inverse q) * Ring.inverse 2) = q - 1 := by
    calc (2 * q) * ((1 - Ring.inverse q) * Ring.inverse 2)
        = (q - q * Ring.inverse q) * (2 * Ring.inverse 2) := by ring
      _ = q - 1 := by rw [hqinv, h2inv]; ring
  constructor
  · have hmul : (2 * q) * (q * q - 1) ≤ (2 * q) * (12 * ((1 - Ring.inverse q) * Ring.inverse 2)) := by
      have hrhs : (2 * q) * (12 * ((1 - Ring.inverse q) * Ring.inverse 2)) = 12 * (q - 1) := by
        linear_combination 12 * hnu
      rw [hrhs]; nlinarith
    exact le_of_mul_le_mul_left hmul hq2pos
  · have hmul : (2 * q) * ((1 - Ring.inverse q) * Ring.inverse 2) ≤ (2 * q) * (q * q - 1) := by
      rw [hnu]; nlinarith
    exact le_of_mul_le_mul_left hmul hq2pos

set_option maxHeartbeats 2000000 in
/-- Factor bounds for the estimate of `rhoz`, with `P = 1 + δ`, `z = 1 + u`, `δ ≤ u`. -/
theorem link_factors {δ u : K} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : δ ≤ u) :
    (u ≤ (1 + δ) * (1 + u) - 1 ∧ (1 + δ) * (1 + u) - 1 ≤ 3 * u) ∧
    (u ≤ (1 + δ) ^ 2 * (1 + u) - 1 ∧ (1 + δ) ^ 2 * (1 + u) - 1 ≤ 7 * u) ∧
    (u * (u + 2) ≤ (1 + δ) * (1 + u) ^ 2 - 1 ∧
      (1 + δ) * (1 + u) ^ 2 - 1 ≤ 3 * (u * (u + 2))) ∧
    (u * (u + 2) ≤ (1 + δ) ^ 2 * (1 + u) ^ 2 - 1 ∧
      (1 + δ) ^ 2 * (1 + u) ^ 2 - 1 ≤ 6 * (u * (u + 2))) ∧
    (u * (u + 2) ≤ (1 + δ) ^ 3 * (1 + u) ^ 2 - 1 ∧
      (1 + δ) ^ 3 * (1 + u) ^ 2 - 1 ≤ 12 * (u * (u + 2))) := by
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  have a1 : δ * u ≤ u := mul_le_of_le_one_left hu0.le hδ1
  have a2 : δ * u ^ 2 ≤ u ^ 2 := mul_le_of_le_one_left (sq_nonneg u) hδ1
  have a3 : δ ^ 2 ≤ δ := by nlinarith
  have a4 : δ ^ 3 ≤ δ ^ 2 := by nlinarith
  have b1 : δ ^ 2 * u ≤ δ * u := mul_le_mul_of_nonneg_right a3 hu0.le
  have b2 : δ ^ 2 * u ^ 2 ≤ δ * u ^ 2 := mul_le_mul_of_nonneg_right a3 (sq_nonneg u)
  have b3 : δ ^ 3 * u ≤ δ ^ 2 * u := mul_le_mul_of_nonneg_right a4 hu0.le
  have b4 : δ ^ 3 * u ^ 2 ≤ δ ^ 2 * u ^ 2 := mul_le_mul_of_nonneg_right a4 (sq_nonneg u)
  have c1 : 0 ≤ δ * u := by positivity
  have c2 : 0 ≤ δ * u ^ 2 := by positivity
  have c3 : 0 ≤ δ ^ 2 := by positivity
  have c4 : 0 ≤ δ ^ 3 := by positivity
  have c5 : 0 ≤ δ ^ 2 * u := by positivity
  have c6 : 0 ≤ δ ^ 2 * u ^ 2 := by positivity
  have c7 : 0 ≤ δ ^ 3 * u := by positivity
  have c8 : 0 ≤ δ ^ 3 * u ^ 2 := by positivity
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> ring_nf <;>
    linarith [a1, a2, a3, a4, b1, b2, b3, b4, c1, c2, c3, c4, c5, c6, c7, c8]

/-- Positivity of the factors of `rhoz`. -/
theorem link_pos {δ u : K} (hδ : 0 < δ) (hu : δ ≤ u) :
    0 < (1 + δ) * (1 + u) ^ 2 - 1 ∧ 0 < (1 + δ) ^ 2 * (1 + u) ^ 2 - 1 ∧
      0 < (1 + δ) ^ 3 * (1 + u) ^ 2 - 1 ∧ 0 < (1 + δ) ^ 2 * (1 + u) - 1 ∧
      0 < (1 + δ) * (1 + u) - 1 := by
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  have c1 : 0 ≤ δ * u := by positivity
  have c2 : 0 ≤ δ * u ^ 2 := by positivity
  have c3 : 0 ≤ δ ^ 2 := by positivity
  have c4 : 0 ≤ δ ^ 3 := by positivity
  have c5 : 0 ≤ δ ^ 2 * u := by positivity
  have c6 : 0 ≤ δ ^ 2 * u ^ 2 := by positivity
  have c7 : 0 ≤ δ ^ 3 * u := by positivity
  have c8 : 0 ≤ δ ^ 3 * u ^ 2 := by positivity
  have c9 : 0 ≤ u ^ 2 := by positivity
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring_nf <;> linarith

/-- `rhoz` as one fraction, with `P = 1 + δ`, `z = 1 + u` (`A, …, E` and factors units). -/
theorem rhoz_eq {δ u ν : K}
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    rhoz (1 + δ) ν (1 + u) =
      (δ ^ 2 * ((1 + δ) ^ 2 * (1 + u) ^ 2 * u ^ 2 * ((1 + δ) * (1 + u) - 1) ^ 2)) *
        Ring.inverse (ν ^ 2 * (((1 + δ) * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1) ^ 2 *
          ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) - 1) ^ 2)) := by
  have hd : (1 + δ - 1) = δ := by ring
  have hz1 : (1 + u - 1) = u := by ring
  have hD2 : (1 + δ) * ((1 + δ) * (1 + u)) - 1 = (1 + δ) ^ 2 * (1 + u) - 1 := by ring
  unfold rhoz Rcz lamz
  rw [hd, hz1, hD2]
  generalize (1 + δ) * (1 + u) ^ 2 - 1 = A at hAu ⊢
  generalize (1 + δ) ^ 2 * (1 + u) ^ 2 - 1 = B at hBu ⊢
  generalize (1 + δ) ^ 3 * (1 + u) ^ 2 - 1 = C at hCu ⊢
  generalize (1 + δ) ^ 2 * (1 + u) - 1 = D at hDu ⊢
  generalize (1 + δ) * (1 + u) - 1 = E at hEu ⊢
  generalize 1 + δ = P at hPu ⊢
  generalize 1 + u = z at hzu ⊢
  have hD_Rcz : IsUnit (δ ^ 2 * A * B ^ 2 * C) :=
    (((hδu.pow 2).mul hAu).mul (hBu.pow 2)).mul hCu
  have hD_lam : IsUnit (δ ^ 2 * (P * z)) := (hδu.pow 2).mul (hPu.mul hzu)
  have hN_lam : IsUnit (ν * (P * E * D)) := hνu.mul ((hPu.mul hEu).mul hDu)
  have hlam_inv_u : IsUnit (Ring.inverse (δ ^ 2 * (P * z))) := isUnit_ringInverse.mpr hD_lam
  have hlam_sq_u : IsUnit ((ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2) := by
    have : ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z))) =
        (ν * (P * E * D)) * Ring.inverse (δ ^ 2 * (P * z)) := by ring
    rw [this]; exact (hN_lam.mul hlam_inv_u).pow 2
  have hDen_rhs : IsUnit (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) :=
    (hνu.pow 2).mul ((((hAu.mul (hBu.pow 2)).mul hCu).mul (hDu.pow 2)))
  have hDen_lhs : IsUnit ((δ ^ 2 * A * B ^ 2 * C) *
      (ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2) :=
    hD_Rcz.mul hlam_sq_u
  have hinv_combine : Ring.inverse (δ ^ 2 * A * B ^ 2 * C) *
      Ring.inverse ((ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2) =
      Ring.inverse ((δ ^ 2 * A * B ^ 2 * C) *
        (ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2) := by
    apply hDen_lhs.mul_left_cancel
    rw [Ring.mul_inverse_cancel _ hDen_lhs]
    have e1 := Ring.mul_inverse_cancel _ hD_Rcz
    have e2 := Ring.mul_inverse_cancel _ hlam_sq_u
    calc (δ ^ 2 * A * B ^ 2 * C) * (ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2 *
          (Ring.inverse (δ ^ 2 * A * B ^ 2 * C) *
            Ring.inverse ((ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2))
        = ((δ ^ 2 * A * B ^ 2 * C) * Ring.inverse (δ ^ 2 * A * B ^ 2 * C)) *
            ((ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2 *
              Ring.inverse ((ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2)) := by ring
      _ = 1 := by rw [e1, e2, mul_one]
  rw [mul_assoc, hinv_combine]
  refine ring_inverse_mul_eq hDen_lhs hDen_rhs ?_
  have hcancel : δ ^ 2 * (P * z) * Ring.inverse (δ ^ 2 * (P * z)) = 1 :=
    Ring.mul_inverse_cancel _ hD_lam
  have hcancel2 : (δ ^ 2 * (P * z) * Ring.inverse (δ ^ 2 * (P * z))) ^ 2 = 1 := by
    rw [hcancel, one_pow]
  calc u ^ 2 * P ^ 2 * E ^ 4 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2))
      = u ^ 2 * P ^ 2 * E ^ 4 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) *
          (δ ^ 2 * (P * z) * Ring.inverse (δ ^ 2 * (P * z))) ^ 2 := by
            rw [hcancel2, mul_one]
    _ = δ ^ 2 * (P ^ 2 * z ^ 2 * u ^ 2 * E ^ 2) *
          (δ ^ 2 * A * B ^ 2 * C * (ν * (P * E * D * Ring.inverse (δ ^ 2 * (P * z)))) ^ 2) := by
            ring

/-- **Two-sided estimate of the link ratio**, multiplied out. With `P = 1 + δ`, `0 < δ ≤ 1`,
`ν > 0`, `z = 1 + u`, `u ≥ δ`, `W = u(u+2)`: `δ² ≤ 254016·(νW)²·ρ` and `(νW)²·ρ ≤ 36·δ²`. -/
theorem rhoz_bounds {δ u ν : K} (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : δ ≤ u) (hν : 0 < ν)
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    δ ^ 2 ≤ 254016 * (ν * (u * (u + 2))) ^ 2 * rhoz (1 + δ) ν (1 + u) ∧
      (ν * (u * (u + 2))) ^ 2 * rhoz (1 + δ) ν (1 + u) ≤ 36 * δ ^ 2 := by
  obtain ⟨⟨e1, e2⟩, ⟨d1, d2⟩, ⟨a1, a2⟩, ⟨b1, b2⟩, ⟨c1, c2⟩⟩ := link_factors hδ hδ1 hu
  obtain ⟨hA, hB, hC, hD, hE⟩ := link_pos hδ hu
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  rw [rhoz_eq hδu hνu hPu hzu hAu hBu hCu hDu hEu]
  have hP2l : (1 : K) ≤ (1 + δ) ^ 2 := one_le_pow₀ (by linarith)
  have hP2u : (1 + δ) ^ 2 ≤ 4 := by
    have := pow_le_pow_left₀ (show (0 : K) ≤ 1 + δ by linarith) (show 1 + δ ≤ 2 by linarith) 2
    norm_num at this; linarith
  have hu2 : 0 ≤ u ^ 2 := sq_nonneg u
  have hzl : (u + 2) ^ 2 ≤ 4 * (1 + u) ^ 2 := by nlinarith
  have hzu' : (1 + u) ^ 2 ≤ (u + 2) ^ 2 := by ring_nf; linarith
  set A := (1 + δ) * (1 + u) ^ 2 - 1
  set B := (1 + δ) ^ 2 * (1 + u) ^ 2 - 1
  set C := (1 + δ) ^ 3 * (1 + u) ^ 2 - 1
  set D := (1 + δ) ^ 2 * (1 + u) - 1
  set E := (1 + δ) * (1 + u) - 1
  set W := u * (u + 2) with hWdef
  have hW : 0 < W := by positivity
  have hWsq : W ^ 2 = u ^ 2 * (u + 2) ^ 2 := by rw [hWdef]; ring
  have hDl : W * W ^ 2 * W * u ^ 2 ≤ A * B ^ 2 * C * D ^ 2 :=
    prod4_le hW.le (by positivity) hW.le (by positivity) a1
      (pow_le_pow_left₀ hW.le b1 2) c1 (pow_le_pow_left₀ hu0.le d1 2)
  have hDu' : A * B ^ 2 * C * D ^ 2 ≤ (3 * W) * (6 * W) ^ 2 * (12 * W) * (7 * u) ^ 2 :=
    prod4_le hA.le (by positivity) hC.le (by positivity) a2
      (pow_le_pow_left₀ hB.le b2 2) c2 (pow_le_pow_left₀ hD.le d2 2)
  have hNl : 1 * (u + 2) ^ 2 * u ^ 2 * u ^ 2 ≤
      (1 + δ) ^ 2 * (4 * (1 + u) ^ 2) * u ^ 2 * E ^ 2 :=
    prod4_le zero_le_one (by positivity) (by positivity) (by positivity) hP2l hzl le_rfl
      (pow_le_pow_left₀ hu0.le e1 2)
  have hNu : (1 + δ) ^ 2 * (1 + u) ^ 2 * u ^ 2 * E ^ 2 ≤ 4 * (u + 2) ^ 2 * u ^ 2 * (3 * u) ^ 2 :=
    prod4_le (by positivity) (by positivity) (by positivity) (by positivity) hP2u hzu' le_rfl
      (pow_le_pow_left₀ hE.le e2 2)
  set N := (1 + δ) ^ 2 * (1 + u) ^ 2 * u ^ 2 * E ^ 2
  have hDen0 : 0 < A * B ^ 2 * C * D ^ 2 := by
    have := mul_pos (mul_pos (mul_pos hA (pow_pos hB 2)) hC) (pow_pos hD 2); exact this
  have hY : 0 < ν ^ 2 * (A * B ^ 2 * C * D ^ 2) := mul_pos (pow_pos hν 2) hDen0
  have hYu : IsUnit (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) :=
    (hνu.pow 2).mul ((((hAu.mul (hBu.pow 2)).mul hCu).mul (hDu.pow 2)))
  have hYinv_pos : 0 < Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) :=
    ring_inverse_pos hY hYu
  have hYcancel : ν ^ 2 * (A * B ^ 2 * C * D ^ 2) *
      Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) = 1 :=
    Ring.mul_inverse_cancel _ hYu
  have hδν : 0 ≤ δ ^ 2 * ν ^ 2 := by positivity
  constructor
  · have key : A * B ^ 2 * C * D ^ 2 ≤ 254016 * (N * W ^ 2) := by
      have h1 : (3 * W) * (6 * W) ^ 2 * (12 * W) * (7 * u) ^ 2 = 63504 * (W ^ 4 * u ^ 2) := by
        ring
      have h2 : 63504 * ((1 * (u + 2) ^ 2 * u ^ 2 * u ^ 2) * W ^ 2) =
          63504 * (W ^ 4 * u ^ 2) := by rw [hWsq]; ring
      have h3 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hNl (sq_nonneg W))
        (show (0 : K) ≤ 63504 by norm_num)
      have h4 : 63504 * ((1 + δ) ^ 2 * (4 * (1 + u) ^ 2) * u ^ 2 * E ^ 2 * W ^ 2) =
          254016 * (N * W ^ 2) := by simp only [N]; ring
      linarith
    have hmain : δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) ≤
        254016 * (ν * W) ^ 2 * (δ ^ 2 * N) := by
      calc δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2))
          = (δ ^ 2 * ν ^ 2) * (A * B ^ 2 * C * D ^ 2) := by ring
        _ ≤ (δ ^ 2 * ν ^ 2) * (254016 * (N * W ^ 2)) := mul_le_mul_of_nonneg_left key hδν
        _ = 254016 * (ν * W) ^ 2 * (δ ^ 2 * N) := by ring
    have hmul := mul_le_mul_of_nonneg_right hmain hYinv_pos.le
    calc δ ^ 2 = δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2) *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2))) := by rw [hYcancel, mul_one]
      _ = δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := by ring
      _ ≤ 254016 * (ν * W) ^ 2 * (δ ^ 2 * N) *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := hmul
      _ = 254016 * (ν * W) ^ 2 * (δ ^ 2 * N *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2))) := by ring
  · have key : N * W ^ 2 ≤ 36 * (A * B ^ 2 * C * D ^ 2) := by
      have h1 : 4 * (u + 2) ^ 2 * u ^ 2 * (3 * u) ^ 2 * W ^ 2 =
          36 * (W * W ^ 2 * W * u ^ 2) := by rw [hWsq]; ring
      have h3 := mul_le_mul_of_nonneg_right hNu (sq_nonneg W)
      have h4 := mul_le_mul_of_nonneg_left hDl (show (0 : K) ≤ 36 by norm_num)
      linarith
    have hmain : (ν * W) ^ 2 * (δ ^ 2 * N) ≤ 36 * δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := by
      calc (ν * W) ^ 2 * (δ ^ 2 * N) = (δ ^ 2 * ν ^ 2) * (N * W ^ 2) := by ring
        _ ≤ (δ ^ 2 * ν ^ 2) * (36 * (A * B ^ 2 * C * D ^ 2)) := mul_le_mul_of_nonneg_left key hδν
        _ = 36 * δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := by ring
    have hmul := mul_le_mul_of_nonneg_right hmain hYinv_pos.le
    calc (ν * W) ^ 2 * (δ ^ 2 * N * Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)))
        = (ν * W) ^ 2 * (δ ^ 2 * N) * Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := by ring
      _ ≤ 36 * δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2)) := hmul
      _ = 36 * δ ^ 2 * (ν ^ 2 * (A * B ^ 2 * C * D ^ 2) *
          Ring.inverse (ν ^ 2 * (A * B ^ 2 * C * D ^ 2))) := by ring
      _ = 36 * δ ^ 2 := by rw [hYcancel, mul_one]

/-- The link ratio is positive. -/
theorem rhoz_pos {δ u ν : K} (hδ : 0 < δ) (hu : δ ≤ u) (hν : 0 < ν)
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    0 < rhoz (1 + δ) ν (1 + u) := by
  obtain ⟨hA, hB, hC, hD, hE⟩ := link_pos hδ hu
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  rw [rhoz_eq hδu hνu hPu hzu hAu hBu hCu hDu hEu]
  have hP : (0 : K) < 1 + δ := by linarith
  have hz : (0 : K) < 1 + u := by linarith
  have hDen0 : 0 < ν ^ 2 * (((1 + δ) * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1) ^ 2 *
      ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) - 1) ^ 2) :=
    mul_pos (pow_pos hν 2) (mul_pos (mul_pos (mul_pos hA (pow_pos hB 2)) hC) (pow_pos hD 2))
  have hDenU : IsUnit (ν ^ 2 * (((1 + δ) * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1) ^ 2 *
      ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1) * ((1 + δ) ^ 2 * (1 + u) - 1) ^ 2)) :=
    (hνu.pow 2).mul ((((hAu.mul (hBu.pow 2)).mul hCu).mul (hDu.pow 2)))
  exact mul_pos
    (mul_pos (pow_pos hδ 2) (mul_pos (mul_pos (mul_pos (pow_pos hP 2) (pow_pos hz 2))
      (pow_pos hu0 2)) (pow_pos hE 2)))
    (ring_inverse_pos hDen0 hDenU)

/-- Comparability turns the two-sided estimate into bounds free of `δ, ν`. -/
theorem rhoz_bounds_m {δ u ν : K} (m : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : δ ≤ u)
    (hν : 0 < ν) (hm1 : δ ≤ m * ν) (hm2 : ν ≤ m * δ)
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    1 ≤ 254016 * (m : K) ^ 2 * (u * (u + 2)) ^ 2 * rhoz (1 + δ) ν (1 + u) ∧
      (u * (u + 2)) ^ 2 * rhoz (1 + δ) ν (1 + u) ≤ 36 * (m : K) ^ 2 := by
  obtain ⟨hlo, hup⟩ := rhoz_bounds hδ hδ1 hu hν hδu hνu hPu hzu hAu hBu hCu hDu hEu
  have hρ := rhoz_pos hδ hu hν hδu hνu hPu hzu hAu hBu hCu hDu hEu
  generalize rhoz (1 + δ) ν (1 + u) = ρ at hlo hup hρ ⊢
  generalize u * (u + 2) = W at hlo hup ⊢
  have hδ2 : δ ^ 2 ≤ (m : K) ^ 2 * ν ^ 2 := by
    have := pow_le_pow_left₀ hδ.le hm1 2; rwa [mul_pow] at this
  have hν2 : ν ^ 2 ≤ (m : K) ^ 2 * δ ^ 2 := by
    have := pow_le_pow_left₀ hν.le hm2 2; rwa [mul_pow] at this
  have hm0 : (0 : K) ≤ (m : K) ^ 2 := sq_nonneg _
  have hν0 : 0 < ν ^ 2 := pow_pos hν 2
  constructor
  · have h1 : ν ^ 2 * 1 ≤ ν ^ 2 * (254016 * (m : K) ^ 2 * W ^ 2 * ρ) :=
      calc ν ^ 2 * 1 = ν ^ 2 := mul_one _
        _ ≤ (m : K) ^ 2 * δ ^ 2 := hν2
        _ ≤ (m : K) ^ 2 * (254016 * (ν * W) ^ 2 * ρ) := mul_le_mul_of_nonneg_left hlo hm0
        _ = ν ^ 2 * (254016 * (m : K) ^ 2 * W ^ 2 * ρ) := by ring
    exact le_of_mul_le_mul_left h1 hν0
  · have h1 : ν ^ 2 * (W ^ 2 * ρ) ≤ ν ^ 2 * (36 * (m : K) ^ 2) :=
      calc ν ^ 2 * (W ^ 2 * ρ) = (ν * W) ^ 2 * ρ := by ring
        _ ≤ 36 * δ ^ 2 := hup
        _ ≤ 36 * ((m : K) ^ 2 * ν ^ 2) := mul_le_mul_of_nonneg_left hδ2 (by norm_num)
        _ = ν ^ 2 * (36 * (m : K) ^ 2) := by ring
    exact le_of_mul_le_mul_left h1 hν0

/-- **Viscous range.** If `δ` and `ν` are comparable (`δ ≤ mν`, `ν ≤ mδ`), the link ratio is
infinitesimal if and only if `u = z − 1` is not finite. -/
theorem rhoz_infinitesimal_iff {δ u ν : K} (m : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : δ ≤ u)
    (hν : 0 < ν) (hm1 : δ ≤ m * ν) (hm2 : ν ≤ m * δ)
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    Infinitesimal (rhoz (1 + δ) ν (1 + u)) ↔ ¬ IsFinite u := by
  obtain ⟨hlo, hup⟩ := rhoz_bounds_m m hδ hδ1 hu hν hm1 hm2 hδu hνu hPu hzu hAu hBu hCu hDu hEu
  have hρ := rhoz_pos hδ hu hν hδu hνu hPu hzu hAu hBu hCu hDu hEu
  generalize rhoz (1 + δ) ν (1 + u) = ρ at hlo hup hρ ⊢
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  have hW0 : 0 ≤ u * (u + 2) := by positivity
  constructor
  · rintro hR ⟨n, hn⟩
    rw [abs_of_pos hu0] at hn
    have hW : u * (u + 2) ≤ ((n : K) + 2) ^ 2 := by
      have := mul_le_mul hn.le (show u + 2 ≤ (n : K) + 2 by linarith) (by linarith)
        (Nat.cast_nonneg n)
      nlinarith [this]
    have hW2 : (u * (u + 2)) ^ 2 ≤ ((n : K) + 2) ^ 4 := by
      have := pow_le_pow_left₀ hW0 hW 2; rwa [← pow_mul] at this
    have h3 : 254016 * (m : K) ^ 2 * (u * (u + 2)) ^ 2 * ρ ≤
        254016 * (m : K) ^ 2 * ((n : K) + 2) ^ 4 * ρ :=
      mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hW2 (by positivity)) hρ.le
    have hk := hR (254016 * m ^ 2 * (n + 2) ^ 4)
    rw [abs_of_pos hρ] at hk
    push_cast at hk
    linarith
  · intro hnf n
    rw [abs_of_pos hρ]
    have hk : (36 : K) * (m : K) ^ 2 * n + 1 ≤ u := by
      by_contra hc
      push_neg at hc
      exact hnf ⟨36 * m ^ 2 * n + 1, by rw [abs_of_pos hu0]; push_cast; exact hc⟩
    have hn0 : (0 : K) ≤ n := Nat.cast_nonneg n
    have hm0 : (0 : K) ≤ 36 * (m : K) ^ 2 * n := by positivity
    have hW1 : u ≤ u * (u + 2) := by nlinarith
    generalize u * (u + 2) = W at hW1 hup hlo ⊢
    have hW1' : (1 : K) ≤ W := by linarith
    have hWW : W ≤ W ^ 2 := by nlinarith
    have h2 : (n : K) * (W ^ 2 * ρ) ≤ (n : K) * (36 * (m : K) ^ 2) :=
      mul_le_mul_of_nonneg_left hup hn0
    have h3 : 36 * (m : K) ^ 2 * n < W ^ 2 := by linarith
    have hW2 : 0 < W ^ 2 := by positivity
    by_contra hc
    push_neg at hc
    have : W ^ 2 ≤ W ^ 2 * ((n : K) * ρ) := by
      simpa using mul_le_mul_of_nonneg_left hc hW2.le
    have h4 : W ^ 2 * ((n : K) * ρ) = (n : K) * (W ^ 2 * ρ) := by ring
    linarith

/-- **Inertial range.** Under the same comparability, the link ratio is not finite if and
only if `u = z − 1` is infinitesimal. -/
theorem rhoz_not_finite_iff {δ u ν : K} (m : ℕ) (hδ : 0 < δ) (hδ1 : δ ≤ 1) (hu : δ ≤ u)
    (hν : 0 < ν) (hm1 : δ ≤ m * ν) (hm2 : ν ≤ m * δ)
    (hδu : IsUnit δ) (hνu : IsUnit ν) (hPu : IsUnit (1 + δ)) (hzu : IsUnit (1 + u))
    (hAu : IsUnit ((1 + δ) * (1 + u) ^ 2 - 1))
    (hBu : IsUnit ((1 + δ) ^ 2 * (1 + u) ^ 2 - 1))
    (hCu : IsUnit ((1 + δ) ^ 3 * (1 + u) ^ 2 - 1))
    (hDu : IsUnit ((1 + δ) ^ 2 * (1 + u) - 1))
    (hEu : IsUnit ((1 + δ) * (1 + u) - 1)) :
    ¬ IsFinite (rhoz (1 + δ) ν (1 + u)) ↔ Infinitesimal u := by
  obtain ⟨hlo, hup⟩ := rhoz_bounds_m m hδ hδ1 hu hν hm1 hm2 hδu hνu hPu hzu hAu hBu hCu hDu hEu
  have hρ := rhoz_pos hδ hu hν hδu hνu hPu hzu hAu hBu hCu hDu hEu
  generalize rhoz (1 + δ) ν (1 + u) = ρ at hlo hup hρ ⊢
  have hu0 : 0 < u := lt_of_lt_of_le hδ hu
  constructor
  · intro hnf
    by_contra hni
    unfold Infinitesimal at hni
    push_neg at hni
    obtain ⟨k, hk⟩ := hni
    rw [abs_of_pos hu0] at hk
    apply hnf
    refine ⟨9 * m ^ 2 * k ^ 2 + 1, ?_⟩
    rw [abs_of_pos hρ]
    push_cast
    have hk0 : (0 : K) ≤ k := Nat.cast_nonneg k
    have hkW : 2 ≤ (k : K) * (u * (u + 2)) := by nlinarith
    have h4 : 4 ≤ ((k : K) * (u * (u + 2))) ^ 2 := by nlinarith
    have h2 : (k : K) ^ 2 * ((u * (u + 2)) ^ 2 * ρ) ≤ (k : K) ^ 2 * (36 * (m : K) ^ 2) :=
      mul_le_mul_of_nonneg_left hup (sq_nonneg _)
    have h5 : 4 * ρ ≤ ((k : K) * (u * (u + 2))) ^ 2 * ρ :=
      mul_le_mul_of_nonneg_right h4 hρ.le
    have e : ((k : K) * (u * (u + 2))) ^ 2 * ρ = (k : K) ^ 2 * ((u * (u + 2)) ^ 2 * ρ) := by
      ring
    linarith
  · intro hui ⟨n, hn⟩
    rw [abs_of_pos hρ] at hn
    have hu1 : u < 1 := by
      have := hui 1; rw [abs_of_pos hu0] at this; simpa using this
    have hW2 : (u * (u + 2)) ^ 2 ≤ 9 * u := by
      have h1 : u * (u + 2) ≤ 3 * u := by nlinarith
      have h2 : (u * (u + 2)) ^ 2 ≤ (3 * u) ^ 2 :=
        pow_le_pow_left₀ (by positivity) h1 2
      nlinarith
    have hn0 : (0 : K) ≤ n := by linarith
    have h3 : 254016 * (m : K) ^ 2 * (u * (u + 2)) ^ 2 * ρ ≤
        254016 * (m : K) ^ 2 * (9 * u) * n := by
      have e1 : 254016 * (m : K) ^ 2 * (u * (u + 2)) ^ 2 * ρ ≤
          254016 * (m : K) ^ 2 * (9 * u) * ρ :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hW2 (by positivity)) hρ.le
      have e2 : 254016 * (m : K) ^ 2 * (9 * u) * ρ ≤ 254016 * (m : K) ^ 2 * (9 * u) * n :=
        mul_le_mul_of_nonneg_left hn.le (by positivity)
      linarith
    have hk := hui (254016 * 9 * m ^ 2 * n)
    rw [abs_of_pos hu0] at hk
    push_cast at hk
    have e : 254016 * (m : K) ^ 2 * (9 * u) * n = 254016 * 9 * (m : K) ^ 2 * n * u := by ring
    linarith

end Ordered

end QOU.FluidDynamics.QLegendreClassical
