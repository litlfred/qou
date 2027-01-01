import QOU.Transcendental.Observations.CoulombGap

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# CoulombSpectrum: `atom_level`

One archimedean statement of `QOU.Transcendental.Observations.CoulombSpectrum`.

Archimedean step: T3 atom_level
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.CoulombSpectrum

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {ℓ : ℕ} {β κ : ℝ}

/-- The scale `b/(n + ν)` of the state `n`. -/
noncomputable def scale (ℓ : ℕ) (β : ℝ) (n : ℕ) : ℝ := ((ℓ : ℝ) + 1) * β / (n + ((ℓ : ℝ) + 1))

/-- The scales with their defining relation `p_n (n + ν) = b` and `ν > 0`: the input of the ring lemmas
`ladder_pos`, `ladder_le`, `ladder_shift`, `ladder_injective`. -/
def ladder (ℓ : ℕ) (β : ℝ) : PLift (0 < (ℓ : ℝ) + 1 ∧
    ∀ n : ℕ, scale ℓ β n * (n + ((ℓ : ℝ) + 1)) = ((ℓ : ℝ) + 1) * β) :=
  ⟨by positivity, fun _ => div_mul_cancel₀ _ (by positivity)⟩

/-- The level `−(b/(n + ν))²`. -/
noncomputable def level (ℓ : ℕ) (β : ℝ) (n : ℕ) : ℝ := -(scale ℓ β n) ^ 2

/-- The bound state `r^ν e^{−p_n r} lag_n(r)`. -/
noncomputable def state (ℓ : ℕ) {β : ℝ} (hβ : 0 < β) (n : ℕ) : L2 :=
  expL2 (ladder_pos (ladder ℓ β).down.1 hβ (ladder ℓ β).down.2 n) (X ^ (ℓ + 1) * lg ℓ (scale ℓ β n) n)

/-- The weight `|⟨S_n, y⟩|² / ‖S_n‖²` of the bound state `n` in `y`. -/
noncomputable def weight (ℓ : ℕ) {β : ℝ} (hβ : 0 < β) (y : L2) (n : ℕ) : ℝ :=
  ‖⟪state ℓ hβ n, y⟫‖ ^ 2 / ‖state ℓ hβ n‖ ^ 2

variable {x : formSpace ℓ β κ} {μ : Measure ℝ}

/-- **The weight of a level.** -/
theorem atom_level (hκ : κ ≠ 0) (hβ : 0 < β) (h : IsResolution (toL2 ℓ β κ) (β ^ 2 + κ ^ 2) x μ)
    (n : ℕ) : μ.real {level ℓ β n} = weight ℓ hβ (toL2 ℓ β κ x) n := by
  have hp := ladder_pos (ladder ℓ β).down.1 hβ (ladder ℓ β).down.2 n
  have hc : level ℓ β n + (β ^ 2 + κ ^ 2) = β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 := by
    unfold level; ring
  have hs0 := ladder_shift (ladder ℓ β).down.1 hβ (ladder ℓ β).down.2 hκ n
  have hs : β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 ≠ 0 := by rw [← hc]; exact hs0.ne'
  set S := core ℓ β κ hp (lg ℓ (scale ℓ β n) n) with hS
  set s := β ^ 2 + κ ^ 2 - scale ℓ β n ^ 2 with hsd
  have hjS : toL2 ℓ β κ S = state ℓ hβ n := toL2_core hκ hp _
  have he : green (toL2 ℓ β κ) S = s⁻¹ • S := state_eigen hκ hp hs ((ladder ℓ β).down.2 n)
  -- form inner products with `S` are `s` times those in `L²`
  have hin : ∀ w, ⟪S, w⟫ = (s : ℂ) * ⟪state ℓ hβ n, toL2 ℓ β κ w⟫ := by
    intro w
    have h1 := green_inner' (toL2 ℓ β κ) S w
    rw [he, ← Complex.coe_smul, inner_smul_left, Complex.conj_ofReal, hjS] at h1
    rw [← h1, ← mul_assoc, ← Complex.ofReal_mul, mul_inv_cancel₀ hs, Complex.ofReal_one, one_mul]
  have hst : ⟪state ℓ hβ n, state ℓ hβ n⟫ ≠ 0 := by
    intro h0
    have h1 : toL2 ℓ β κ S = 0 := by rw [hjS]; exact inner_self_eq_zero.1 h0
    have h2 := lag_inner (ℓ := ℓ) hp n n
    rw [if_pos rfl, ← toL2_core hκ hp, h1, inner_zero_right] at h2
    exact (radWt_pos (ℓ := ℓ) hp n).ne' (Complex.ofReal_eq_zero.1 h2.symm)
  set a : ℂ := ⟪state ℓ hβ n, toL2 ℓ β κ x⟫ / ⟪state ℓ hβ n, state ℓ hβ n⟫ with ha
  have h1 := h.atom (level ℓ β n) hs0 (a • S) (by rw [hc, map_smul, he, smul_comm]) (by
    intro e' he'
    rw [hc] at he'
    obtain ⟨a', rfl⟩ := eigen_eq_smul hκ hp hs ((ladder ℓ β).down.2 n) he'
    rw [inner_smul_left, hin, map_sub, map_smul, hjS, inner_sub_right, inner_smul_right, ha,
      div_mul_cancel₀ _ hst, sub_self, mul_zero, mul_zero])
  have hn : ‖state ℓ hβ n‖ ≠ 0 := by
    intro h0; exact hst (by rw [norm_eq_zero.1 h0, inner_zero_left])
  have hnn : ‖⟪state ℓ hβ n, state ℓ hβ n⟫‖ = ‖state ℓ hβ n‖ ^ 2 := by
    rw [inner_self_eq_norm_sq_to_K, norm_pow]; simp
  rw [h1, map_smul, hjS, norm_smul, ha, norm_div, hnn, weight]
  field_simp

end QOU.Transcendental.Observations.CoulombSpectrum
