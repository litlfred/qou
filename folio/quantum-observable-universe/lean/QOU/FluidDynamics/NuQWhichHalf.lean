import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# ν_q: which half is derived, which is a choice (bean `qou-0nqs`)

Memo: `docs/audits/2026-12-07-nu-q-which-half.md`; exact probe
`computations/probes/nu_q_which_half/probe.py` (checks P2–P9). This file proves the
ring-level identities behind those checks. Everything is fraction-free over a commutative
ring: no `1/2`, no `1/m`, no `1/ℏ` is formed. Where the memo divides, a statement here
multiplies through, and a cancellation lemma states the regularity it uses.

Setting. For `Jℏ ∂_t ψ = (−κΔ + V)ψ`, put `m` with `2κm = ℏ²` (the mass the pair defines)
and `D` with `2mD = ℏ` (Nelson's diffusion constant). `c_v` is the coefficient of the Bohm
term in the velocity equation with unit advection, `m·c_v = κ`.

* `cv_eq` (P2): `c_v = 2D²` after multiplying by `2m²`. So `nelson_consistency` is an identity.
* `hbar_mul_D` (P3): `ℏD = κ` after multiplying by `2m`. The ½ is `2mD = ℏ` itself, i.e.
  `D·m/ℏ = ½` in every normalisation.
* `chart_D` (P4, P5): if one Reeb unit lasts `c` fluid time (`ℏ_eff = cℏ_q`) and `2κ = ℏ_q`,
  then `2cℏ_q·D = ℏ_q`; with `c·ℏ_q = 1` (`c = t_P`) this is `2D = ℏ_q`.
* `spinLift_root` (P6): `m₊` with `(1+q²)m₊ = 1` solves the spin-lift quadratic of PR #13051
  §9 on `q⁴g = q²a + b`.
* `spinLift_eq_coin`, `spinLift_hop_share` (P7): the same `m₊` is `q⁻¹/[2]_q` and the left-hop
  share `r/(p+r)` of the rates `(1, q⁻²)`.
* `qhalf_sub_half` (P8): `q(1+q²)(2ℏ_q m₊ − ℏ_q) = −(q−1)²(q+1)`; nonzero for `q > 1`.
* `walker_split` (P9): `2·(master) = (p+r)·Δ + (p−r)·drift`.
-/

namespace QOU.FluidDynamics.NuQWhichHalf

variable {R : Type*} [CommRing R]

/-! ### Nelson: the ½ is fixed -/

/-- P2, fraction-free: `2m²·c_v = 2m²·(2D²)`. -/
theorem cv_eq (κ ℏ m D cv : R) (hm : 2 * κ * m = ℏ ^ 2) (hD : 2 * m * D = ℏ)
    (hcv : m * cv = κ) : 2 * m ^ 2 * cv = 2 * m ^ 2 * (2 * D ^ 2) := by
  linear_combination (2 * m) * hcv + hm - (2 * m * D + ℏ) * hD

/-- P2 with the cancellation stated: if `2m²` is not a zero divisor, `c_v = 2D²`. -/
theorem cv_eq_two_D_sq (κ ℏ m D cv : R) (hm : 2 * κ * m = ℏ ^ 2) (hD : 2 * m * D = ℏ)
    (hcv : m * cv = κ) (hreg : ∀ x : R, 2 * m ^ 2 * x = 0 → x = 0) : cv = 2 * D ^ 2 := by
  have h := cv_eq κ ℏ m D cv hm hD hcv
  exact sub_eq_zero.mp (hreg _ (by rw [mul_sub, h, sub_self]))

/-- P3, fraction-free: `2m·(ℏD) = 2m·κ`. -/
theorem hbar_mul_D (κ ℏ m D : R) (hm : 2 * κ * m = ℏ ^ 2) (hD : 2 * m * D = ℏ) :
    2 * m * (ℏ * D) = 2 * m * κ := by
  linear_combination ℏ * hD - hm

/-! ### The chart -/

/-- P4/P5: with kinetic coefficient `2κ = ℏ_q`, effective Planck constant `c·ℏ_q` (one
Reeb unit lasts `c`), and `(cℏ_q)·D = κ`, one gets `2cℏ_q·D = ℏ_q`. -/
theorem chart_D (hq c κ D : R) (hκ : 2 * κ = hq) (hD : (c * hq) * D = κ) :
    2 * c * hq * D = hq := by
  linear_combination 2 * hD + hκ

/-- P4 (iii): in the chart `c·ℏ_q = 1` (`c = t_P`), `2D = ℏ_q`, i.e. `ν_q = ℏ_q/2`. -/
theorem chart_tP (hq c κ D : R) (hκ : 2 * κ = hq) (hD : (c * hq) * D = κ)
    (htP : c * hq = 1) : 2 * D = hq := by
  linear_combination 2 * hD + hκ - 2 * D * htP

/-- P4 (i): in the chart `c = 1`, `2ℏ_q·D = ℏ_q`; if `ℏ_q` is not a zero divisor, `2D = 1`. -/
theorem chart_one (hq κ D : R) (hκ : 2 * κ = hq) (hD : hq * D = κ)
    (hreg : ∀ x : R, hq * x = 0 → x = 0) : 2 * D = 1 := by
  refine sub_eq_zero.mp (hreg _ ?_)
  linear_combination 2 * hD + hκ

/-- **Nelson's constant in one chart.** If `2`, `m` and `ℏ_q` are not zero divisors, the relations
`2κ = ℏ_q`, `ℏ = cℏ_q`, `2κm = ℏ²` and `2mD = ℏ` give `2cD = 1`. So `2` and `c` are units, and
`D` is half of `ℏ_q` exactly when `cℏ_q = 1`. -/
theorem nelson_constant (hq c κ ℏ m D : R) (h2 : (2 : R) ∈ nonZeroDivisors R)
    (hm0 : m ∈ nonZeroDivisors R) (hq0 : hq ∈ nonZeroDivisors R) (hκ : 2 * κ = hq)
    (hc : ℏ = c * hq) (hm : 2 * κ * m = ℏ ^ 2) (hD : 2 * m * D = ℏ) :
    2 * c * D = 1 ∧ (2 * D = hq ↔ c * hq = 1) := by
  have h1 : ℏ * D = κ := sub_eq_zero.1
    ((mul_left_mem_nonZeroDivisors_eq_zero_iff (mul_mem h2 hm0)).1 (by
      linear_combination hbar_mul_D κ ℏ m D hm hD))
  have h3 : 2 * c * D = 1 := sub_eq_zero.1
    ((mul_left_mem_nonZeroDivisors_eq_zero_iff hq0).1 (by
      linear_combination 2 * h1 + hκ - 2 * D * hc))
  exact ⟨h3, fun h => by linear_combination h3 - c * h,
    fun h => by linear_combination hq * h3 - 2 * D * h⟩

/-! ### The spinor q-half is the Hecke coin, not the ½ of ν -/

/-- P6: `(1+q²)m = 1` and `q⁴g = q²a + b` give a root of the fraction-free spin-lift
quadratic of PR #13051 §9. -/
theorem spinLift_root (q a b g m : R) (hm : (1 + q ^ 2) * m = 1)
    (hg : q ^ 4 * g = q ^ 2 * a + b) :
    a * (1 - q ^ 2) * (1 + q ^ 2) ^ 2 * m ^ 2
      - (1 + q ^ 2) * (a + b + g * q ^ 2 * (1 - q ^ 2)) * m + g * q ^ 2 = 0 := by
  linear_combination
    (a * (1 - q ^ 2) * ((1 + q ^ 2) * m + 1) - (a + b + g * q ^ 2 * (1 - q ^ 2))) * hm + hg

/-- P7: `m₊ = q⁻¹/[2]_q`, fraction-free: `q·[2]_q·m₊ = 1` with `[2]_q = q + q⁻¹`. -/
theorem spinLift_eq_coin (q qi m : R) (hqi : q * qi = 1) (hm : (1 + q ^ 2) * m = 1) :
    q * (q + qi) * m = 1 := by
  linear_combination hm + m * hqi

/-- P7: `m₊` is the left-hop share of the rates `(p, r) = (1, q⁻²)`: `(p + r)·m₊ = r`. -/
theorem spinLift_hop_share (q qi m : R) (hqi : q * qi = 1) (hm : (1 + q ^ 2) * m = 1) :
    (1 + qi ^ 2) * m = qi ^ 2 := by
  linear_combination qi ^ 2 * hm - (1 + q * qi) * m * hqi

/-- P7: the complementary share `1 - m₊ = q²m₊` is the right-hop share `p/(p+r)`. -/
theorem spinLift_minus (q m : R) (hm : (1 + q ^ 2) * m = 1) : 1 - m = q ^ 2 * m := by
  linear_combination -hm

/-- P8: `q(1+q²)(2ℏ_q m₊ − ℏ_q) = −(q−1)²(q+1)`, with `qℏ_q = q − 1`. -/
theorem qhalf_sub_half (q hq m : R) (hh : q * hq = q - 1) (hm : (1 + q ^ 2) * m = 1) :
    q * (1 + q ^ 2) * (2 * hq * m - hq) = -(q - 1) ^ 2 * (q + 1) := by
  linear_combination (2 * q * hq) * hm + (1 - q ^ 2) * hh

/-- P8: over an ordered commutative ring, for `q > 1` the q-half viscosity `ℏ_q m₊` is not `ℏ_q/2`. -/
theorem qhalf_ne_half {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q hq m : K) (hq1 : 1 < q) (hh : q * hq = q - 1) (hm : (1 + q ^ 2) * m = 1) :
    2 * hq * m ≠ hq := by
  intro h
  have e := qhalf_sub_half q hq m hh hm
  have hz : (q - 1) ^ 2 * (q + 1) = 0 := by
    linear_combination e - q * (1 + q ^ 2) * h
  have h1 : 0 < q - 1 := by linarith
  have hpos : 0 < (q - 1) ^ 2 * (q + 1) := mul_pos (pow_pos h1 2) (by linarith)
  exact absurd hz (ne_of_gt hpos)

/-! ### The ½ of the lattice walk is the two-direction average -/

/-- P9: for one walker with right rate `p` and left rate `r`, twice the master equation is
`(p+r)` times the lattice Laplacian plus `(p−r)` times the drift. -/
theorem walker_split (p r ρm ρ0 ρp : R) :
    2 * (p * ρm + r * ρp - (p + r) * ρ0)
      = (p + r) * (ρp - 2 * ρ0 + ρm) + (p - r) * (-(ρp - ρm)) := by
  ring

/-! ### Which chart gives `ℏ_q/2` (memo §7, probe `charts.py`) -/

/-- R3: in the chart of the `q`-connection (each step reaches the next fibre with weight
`a = q⁻¹` and advances the Reeb phase by `c = ℏ_q`, so `2cν = a²`), the viscosity in units
with `c_q = 1/(q−1) = 1`, namely `ν·(q−1)²`, is `ℏ_q/2`. -/
theorem natural_units (q qi hq ν : R) (hqi : q * qi = 1) (hh : q * hq = q - 1)
    (hν : 2 * hq * ν = qi ^ 2) : 2 * (ν * (q - 1) ^ 2) = hq := by
  linear_combination hq * (q * qi + 1) * hqi - 2 * ν * (q * hq + q - 1) * hh + q ^ 2 * hq * hν

/-- R4: in one chart with velocity `1`, length `ℏ_q` and `2ν = ℏ_q`, the Reynolds number
`Re` (with `Re·ν = 1·ℏ_q`) satisfies `ℏ_q·(Re − 2) = 0`, so `Re = 2` when `ℏ_q` is regular. -/
theorem reynolds_single_chart (hq ν Re : R) (hν : 2 * ν = hq) (hRe : Re * ν = 1 * hq) :
    hq * (Re - 2) = 0 := by
  linear_combination 2 * hRe - Re * hν

end QOU.FluidDynamics.NuQWhichHalf

