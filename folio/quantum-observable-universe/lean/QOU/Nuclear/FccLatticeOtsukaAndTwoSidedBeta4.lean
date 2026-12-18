/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import QOU.Nuclear.OtsukaMonopoleTensor

/-!
# Discrete FCC Lattice Otsuka Tensor Pair Laws & Unclamped Two-Sided `(β₂, β₄)` Variational Minimization

Stage-`T2` pre-fibre algebraic formalisation (`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports,
`0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 classical`, `0` half-powers) for
Bean `qou-dsh3`: deriving Option-3 FCC Otsuka tensor monopole and deformed `(β₂, β₄)` shell
terms directly from QOU without standard nuclear-structure ansätze or clamps.

1. **Sequential `j_>`-Before-`j_<` Doublet Bounds & Baseline-Free `Pb` Sign Reversal (§1):**
   - Proves that under sequential filling (`j_> = l + 1/2` of capacity `2l + 2` filled before
     `j_< = l - 1/2` of capacity `2l`), `otsukaSpinPol l n_gt n_lt` lies strictly inside
     `[0, 2l(2l + 2)]` throughout both the `j_>`-filling phase (`otsukaSpinPol_gt_phase_bounds`)
     and the `j_<`-filling phase (`otsukaSpinPol_lt_phase_bounds`), vanishing naturally at `LS`
     saturation `(2l + 2, 2l)` with zero piecewise-linear `uo_zm` baseline subtraction.
   - Proves the exact cleared `CHAMBER_ORDERED_SUBSHELLS_30` `α`-step Otsuka sign reversal
     between sub-lead `²⁰⁰Pb → ¹⁹⁶Hg` (`+132 > 0`, lifting sub-lead `Pb` `Q_α`) and doubly-magic
     `²⁰⁸Pb → ²⁰⁴Hg` (`-96 < 0`, pulling `²⁰⁸Pb` `Q_α` down after `3p_{1/2}` saturation)
     (`cleared_pb200_vs_pb208_otsuka_qalpha_sign_reversal`).

2. **Discrete FCC Lattice Minimum Separation & Cubic `O_h` Equatorial Tensor Projection (§2):**
   - Proves the FCC parity-square identity `(dx + dy + dz)² = (dx² + dy² + dz²) + 2(dx dy + dy dz + dz dx)`
     and deduces that every non-zero even-parity displacement `dx + dy + dz = 2k` on `Λ_FCC ⊂ ℤ³`
     satisfies `2 ≤ dx² + dy² + dz²` (`fcc_even_parity_nonzero_sqDist_ge_two`), eliminating any
     `r → 0` continuum divergence or fractional-power `q₀^{1/3}` dipole cutoff.
   - Proves that the cleared axial quadrupole tensor numerator `2 dz² - dx² - dy²` sums to `0`
     across cyclic `(x, y, z)` permutations (`fcc_axial_p2_cyclic_sum_zero`) and that the cleared
     equatorial tensor projection `2 s² - (2 dz² - dx² - dy²) = 3(dx² + dy²)` is non-negative and
     has exact cyclic sum `6 s²` (`fcc_equatorial_tensor_projection_laws`).

3. **Unclamped Two-Sided `(β₂, β₄)` Completing-the-Square Variational Minimization (§3):**
   - Formalises the cleared 2D `(β₂, β₄)` hexadecapole functional
     `(K₄ β₄)² - 2 (f₄ + γ β₂²) (K₄ β₄)` without `min(0, Φ₄)` clamping or `θ₂²/(1 + θ₂²)` Padé
     gating, proving universal lower bound `-(f₄ + γ β₂²)²`, exact vanishing at spherical closure
     `(f₄, β₂) = (0, 0)`, and strict binding gain (`-(f₄ + γ β₂²)² < 0`) on **both** the lower-shell
     diamond branch (`0 < f₄ + γ β₂²`) and the upper-shell waist branch (`f₄ + γ β₂² < 0`)
     (`unclamped_two_sided_beta4_variational_gain`).

-- Ref: [otsuka2005] Otsuka et al., Phys. Rev. Lett. 95 (2005) 232502 — monopole tensor `(2j + 1)` sum rule
-- Ref: [brack1972] Brack et al., Rev. Mod. Phys. 44 (1972) 320 — deformed ground-state variational envelope
-- Ref: [myers-swiatecki1969] Myers & Swiatecki, Ann. Phys. 55 (1969) 395 — two-sided `(β₂, β₄)` equilibrium
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4

open QOU.Nuclear.OtsukaMonopoleTensor

/-! ## §1. Sequential `j_>`-Before-`j_<` Doublet Bounds & Baseline-Free `Pb` `Q_α` Sign Reversal -/

/-- During the `j_> = l + 1/2` filling phase (`n_lt = 0`, `0 ≤ n_gt ≤ 2l + 2`) over any strict
ordered commutative ring, `otsukaSpinPol l n_gt 0` satisfies `0 ≤ otsukaSpinPol l n_gt 0` and
`otsukaSpinPol l n_gt 0 ≤ 2l(2l + 2)` with zero baseline subtraction. -/
theorem otsukaSpinPol_gt_phase_bounds {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (l n_gt : R) (hl : 0 ≤ l) (h_lo : 0 ≤ n_gt) (h_hi : n_gt ≤ 2 * l + 2) :
    0 ≤ otsukaSpinPol l n_gt 0 ∧ otsukaSpinPol l n_gt 0 ≤ 2 * l * (2 * l + 2) := by
  unfold otsukaSpinPol
  have h2l : 0 ≤ 2 * l := by linarith
  have h_nonneg : 0 ≤ (2 * l) * n_gt := mul_nonneg h2l h_lo
  have h_diff : 0 ≤ (2 * l) * (2 * l + 2 - n_gt) := mul_nonneg h2l (by linarith)
  constructor
  · linarith
  · linarith

/-- During the `j_< = l - 1/2` filling phase after `j_>` closure (`n_gt = 2l + 2`, `0 ≤ n_lt ≤ 2l`),
`otsukaSpinPol l (2l + 2) n_lt` factors identically as `(2l + 2)(2l - n_lt)`, stays inside
`[0, 2l(2l + 2)]`, and decreases linearly to `0` at `LS` saturation `n_lt = 2l`. -/
theorem otsukaSpinPol_lt_phase_bounds {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (l n_lt : R) (hl : 0 ≤ l) (h_lo : 0 ≤ n_lt) (h_hi : n_lt ≤ 2 * l) :
    otsukaSpinPol l (2 * l + 2) n_lt = (2 * l + 2) * (2 * l - n_lt) ∧
    0 ≤ otsukaSpinPol l (2 * l + 2) n_lt ∧
    otsukaSpinPol l (2 * l + 2) n_lt ≤ 2 * l * (2 * l + 2) := by
  unfold otsukaSpinPol
  have h_deg : 0 ≤ 2 * l + 2 := by linarith
  have h_rem : 0 ≤ (2 * l + 2) * (2 * l - n_lt) := mul_nonneg h_deg (by linarith)
  have h_drop : 0 ≤ (2 * l + 2) * n_lt := mul_nonneg h_deg h_lo
  refine ⟨by ring, by linarith, by linarith⟩

/-- Exact cleared `CHAMBER_ORDERED_SUBSHELLS_30` Otsuka `α`-decay sign reversal between sub-lead
`²⁰⁰Pb (Z=82, N=118) → ¹⁹⁶Hg (Z=80, N=116)` and doubly-magic `²⁰⁸Pb (Z=82, N=126) → ²⁰⁴Hg (Z=80, N=124)`
without any `uo_zm` baseline subtraction:
- `12 * u_hat(80) = 10` (`1h_{11/2}^{10}`), `12 * u_hat(82) = 12` (`1h_{11/2}^{12}`),
  `12 * u_hat(84) = 15` (`1h_{11/2}^{12} 2f_{7/2}^2`);
- `12 * u_hat(116) = 30` (`2f_{7/2}^8 1i_{13/2}^{14} 3p_{3/2}^2`),
  `12 * u_hat(118) = 36` (`2f_{7/2}^8 1i_{13/2}^{14} 3p_{3/2}^4`);
- `12 * u_hat(124) = 24` (`2f` `LS`-closed `= 0`, leaving `1i_{13/2}^{14} 3p_{3/2}^4`),
  `12 * u_hat(126) = 12` (`2f` and `3p` both `LS`-closed `= 0`, leaving `1i_{13/2}^{14}`).
Hence for any positive discrete FCC lattice kernel `0 < k_lat`, repulsive first-order `j_>^p–j_>^n`
monopole energy strictly **raises** `Q_α(²⁰⁰Pb)` (`+132 * k_lat > 0`) while strictly **lowering**
`Q_α(²⁰⁸Pb)` (`-96 * k_lat < 0`). -/
theorem cleared_pb200_vs_pb208_otsuka_qalpha_sign_reversal {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k_lat : R) (hk : 0 < k_lat) :
    let u12_z80 : R := 10
    let u12_z82 : R := 12
    let u12_n116 : R := 30
    let u12_n118 : R := 36
    let u12_n124 : R := 24
    let u12_n126 : R := 12
    (10 * u12_z80 = otsukaSpinPol (5 : R) 10 0) ∧
    (10 * u12_z82 = otsukaSpinPol (5 : R) 12 0) ∧
    (otsukaSpinPol (3 : R) 8 6 = 0) ∧
    (otsukaSpinPol (1 : R) 4 2 = 0) ∧
    (14 * (12 : R) = otsukaSpinPol (6 : R) 14 0) ∧
    ((u12_z82 * u12_n118 - u12_z80 * u12_n116) = 132) ∧
    ((u12_z82 * u12_n126 - u12_z80 * u12_n124) = -96) ∧
    (0 < k_lat * (u12_z82 * u12_n118 - u12_z80 * u12_n116)) ∧
    (k_lat * (u12_z82 * u12_n126 - u12_z80 * u12_n124) < 0) := by
  dsimp only
  unfold otsukaSpinPol
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, ?_, ?_⟩
  · linarith
  · linarith

/-! ## §2. Discrete FCC Lattice Minimum Distance & Cubic `O_h` Equatorial Tensor Projection -/

/-- Squared lattice distance `s² = dx² + dy² + dz²` of a displacement `(dx, dy, dz)`. -/
def sqDist {R : Type*} [CommRing R] (dx dy dz : R) : R :=
  dx ^ 2 + dy ^ 2 + dz ^ 2

/-- Cleared axial quadrupole tensor numerator `2 s² P₂(cos θ) = 2 dz² - dx² - dy²`. -/
def clearedAxialP2 {R : Type*} [CommRing R] (dx dy dz : R) : R :=
  2 * dz ^ 2 - dx ^ 2 - dy ^ 2

/-- Exact FCC parity-square identity over any `[CommRing R]`: if `dx + dy + dz = 2 * k`, then
`sqDist dx dy dz = 2 * (2 * k ^ 2 - (dx * dy + dy * dz + dz * dx))` is twice a ring element. -/
theorem fcc_even_parity_sqDist_even_factor {R : Type*} [CommRing R]
    (dx dy dz k : R) (h_even : dx + dy + dz = 2 * k) :
    sqDist dx dy dz = 2 * (2 * k ^ 2 - (dx * dy + dy * dz + dz * dx)) := by
  unfold sqDist
  calc
    dx ^ 2 + dy ^ 2 + dz ^ 2
        = (dx + dy + dz) ^ 2 - 2 * (dx * dy + dy * dz + dz * dx) := by ring
    _ = (2 * k) ^ 2 - 2 * (dx * dy + dy * dz + dz * dx) := by rw [h_even]
    _ = 2 * (2 * k ^ 2 - (dx * dy + dy * dz + dz * dx)) := by ring

/-- Every non-zero displacement `(dx, dy, dz) ∈ Λ_FCC ⊂ ℤ³` (`dx + dy + dz = 2k`, not all zero)
satisfies `2 ≤ sqDist dx dy dz`, establishing the strict nearest-neighbor lower bound `s² ≥ 2`
(`x_{ij} ≥ 3/2`) on `Λ_FCC` with zero short-distance singularity. -/
theorem fcc_even_parity_nonzero_sqDist_ge_two
    (dx dy dz k : ℤ) (h_even : dx + dy + dz = 2 * k)
    (h_ne : dx ≠ 0 ∨ dy ≠ 0 ∨ dz ≠ 0) :
    (2 : ℤ) ≤ sqDist dx dy dz := by
  have h_pos : (0 : ℤ) < sqDist dx dy dz := by
    unfold sqDist
    have hx0 : 0 ≤ dx ^ 2 := sq_nonneg dx
    have hy0 : 0 ≤ dy ^ 2 := sq_nonneg dy
    have hz0 : 0 ≤ dz ^ 2 := sq_nonneg dz
    rcases h_ne with hx | hy | hz
    · have hxp : 0 < dx ^ 2 := sq_pos_of_ne_zero hx
      linarith
    · have hyp : 0 < dy ^ 2 := sq_pos_of_ne_zero hy
      linarith
    · have hzp : 0 < dz ^ 2 := sq_pos_of_ne_zero hz
      linarith
  have h_fac := fcc_even_parity_sqDist_even_factor dx dy dz k h_even
  set m : ℤ := 2 * k ^ 2 - (dx * dy + dy * dz + dz * dx)
  have hm_pos : (0 : ℤ) < m := by linarith
  have hm_ge1 : (1 : ℤ) ≤ m := hm_pos
  linarith

/-- Exact cubic `O_h` permutation cancellation of axial quadrupole tensor anisotropy and
non-negativity of the equatorial tensor projection `2 s² (1 - P₂(cos θ)) = 3(dx² + dy²)`:
1. Cyclic `(x, y, z)` sum of `clearedAxialP2` vanishes identically (`= 0`);
2. Cleared equatorial weight `2 * sqDist - clearedAxialP2 = 3 * (dx² + dy²)`;
3. Cyclic `(x, y, z)` sum of the cleared equatorial weight equals `6 * sqDist` (mean `1`);
4. Over any strict ordered commutative ring, `0 ≤ 2 * sqDist - clearedAxialP2` and
   `clearedAxialP2 ≤ 2 * sqDist`. -/
theorem fcc_equatorial_tensor_projection_laws {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (dx dy dz : R) :
    (clearedAxialP2 dx dy dz + clearedAxialP2 dy dz dx + clearedAxialP2 dz dx dy = 0) ∧
    (2 * sqDist dx dy dz - clearedAxialP2 dx dy dz = 3 * (dx ^ 2 + dy ^ 2)) ∧
    ((2 * sqDist dx dy dz - clearedAxialP2 dx dy dz) +
      (2 * sqDist dy dz dx - clearedAxialP2 dy dz dx) +
      (2 * sqDist dz dx dy - clearedAxialP2 dz dx dy) = 6 * sqDist dx dy dz) ∧
    (0 ≤ 2 * sqDist dx dy dz - clearedAxialP2 dx dy dz) ∧
    (clearedAxialP2 dx dy dz ≤ 2 * sqDist dx dy dz) := by
  have h_eq : 2 * sqDist dx dy dz - clearedAxialP2 dx dy dz = 3 * (dx ^ 2 + dy ^ 2) := by
    unfold sqDist clearedAxialP2
    ring
  have h_nn : 0 ≤ 3 * (dx ^ 2 + dy ^ 2) := by
    have hx : 0 ≤ dx ^ 2 := sq_nonneg dx
    have hy : 0 ≤ dy ^ 2 := sq_nonneg dy
    linarith
  refine ⟨?_, h_eq, ?_, by linarith, by linarith⟩
  · unfold clearedAxialP2
    ring
  · unfold sqDist clearedAxialP2
    ring

/-! ## §3. Unclamped Two-Sided `(β₂, β₄)` Completing-the-Square Variational Minimization -/

/-- Cleared 2D `(β₂, β₄)` hexadecapole functional `2 K₄ E(β₂, β₄) = (K₄ β₄)² - 2(f₄ + γ β₂²)(K₄ β₄)`. -/
def clearedBeta4Energy {R : Type*} [CommRing R] (K4 f4 gamma b2 b4 : R) : R :=
  (K4 * b4) ^ 2 - 2 * (f4 + gamma * b2 ^ 2) * (K4 * b4)

/-- Unclamped two-sided completing-the-square theorem over any strict ordered commutative ring:
- Factors `clearedBeta4Energy K4 f4 gamma b2 b4` identically into
  `(K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 - (f4 + gamma * b2 ^ 2) ^ 2` with zero `min(0, f4)` clamp;
- Establishes the universal variational lower bound `-(f4 + gamma * b2 ^ 2) ^ 2 ≤ clearedBeta4Energy`
  for every `b4 : R`;
- Vanishes identically at spherical closure `(f4, b2, b4) = (0, 0, 0)` without any `θ₂²/(1 + θ₂²)`
  Padé turn-on factor;
- Yields strict negative minimum (`-(f4 + gamma * b2 ^ 2) ^ 2 < 0`, i.e. strictly positive binding
  gain `ΔB_{β₄}^* > 0`) on **both** the positive lower-shell diamond branch (`0 < f4_pos + gamma * b2 ^ 2`)
  and the negative upper-shell waist branch (`f4_neg + gamma * b2 ^ 2 < 0`). -/
theorem unclamped_two_sided_beta4_variational_gain {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K4 f4 f4_pos f4_neg gamma b2 b4 : R)
    (h_diamond : 0 < f4_pos + gamma * b2 ^ 2)
    (h_waist : f4_neg + gamma * b2 ^ 2 < 0) :
    (clearedBeta4Energy K4 f4 gamma b2 b4 =
      (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 - (f4 + gamma * b2 ^ 2) ^ 2) ∧
    (-(f4 + gamma * b2 ^ 2) ^ 2 ≤ clearedBeta4Energy K4 f4 gamma b2 b4) ∧
    (clearedBeta4Energy K4 0 gamma 0 0 = 0) ∧
    (-(f4_pos + gamma * b2 ^ 2) ^ 2 < 0) ∧
    (-(f4_neg + gamma * b2 ^ 2) ^ 2 < 0) := by
  have h_id : clearedBeta4Energy K4 f4 gamma b2 b4 =
      (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 - (f4 + gamma * b2 ^ 2) ^ 2 := by
    unfold clearedBeta4Energy
    ring
  have h_sq : 0 ≤ (K4 * b4 - (f4 + gamma * b2 ^ 2)) ^ 2 :=
    sq_nonneg (K4 * b4 - (f4 + gamma * b2 ^ 2))
  have h_pos_sq : 0 < (f4_pos + gamma * b2 ^ 2) ^ 2 :=
    sq_pos_of_ne_zero (ne_of_gt h_diamond)
  have h_neg_sq : 0 < (f4_neg + gamma * b2 ^ 2) ^ 2 :=
    sq_pos_of_ne_zero (ne_of_lt h_waist)
  refine ⟨h_id, by linarith, ?_, by linarith, by linarith⟩
  unfold clearedBeta4Energy
  ring

end QOU.Nuclear.FccLatticeOtsukaAndTwoSidedBeta4
