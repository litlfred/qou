import QOU.Transcendental.MassTheory.MTower.SuqHaarReal.ColourWeightHasSum

/-!
# M_tower front F10 — Archimedean Jackson Moments & Symmetric `q`-Difference (`ℝ`): the archimedean step

The real-exponent lemma `rpow_inj`-style injectivity formerly in `QOU.Core.SuqHaarReal` was not algebraic (it
rests on `Real.rpow_le_rpow_left_iff`); it is back here, with the rest of the real-power content.

The real place enters through `jackson_moment_hasSum` (kept with it, because their statements or proofs are analytic or use it: `IsWoronowiczHaarSpectral`, `haar_moment`, `towerSum`, `summable_log_geom`, `towerSum_symm_qdiff`, `verma_qdim_hasSum`, `haar_vs_dilation_summand`, `colour_weight_hasSum`). Every declaration whose statement and proof are algebraic lives in Core.

`bar_selects_rho`, `stabilisation_forces_framing` and `bar_prefactor_iff` are in `QOU.MassTheory.MTower.SuqHaar`, stated
for any injective exponential; the real case is `bar_selects_rho (E := fun x : ℝ => q ^ x)
(fun _ _ h => rpow_inj_of_one_lt hq h)`.

The earlier steps of this file are a chain of modules under `SuqHaarReal/`, one
archimedean step each (issue #12834).

Archimedean step: T3 towerSum_symm_qdiff
-/

set_option autoImplicit false
namespace QOU.MTowerF10

/-- The real-power instance of `bar_selects_rho`. -/
example {q l : ℝ} (hq : 1 < q) : q ^ (-(l + 1)) = q ^ (l + 1) ↔ l = -1 :=
  bar_selects_rho (E := fun x : ℝ => q ^ x) (fun _ _ h => rpow_inj_of_one_lt hq h)

/-- The real-power instance of `stabilisation_forces_framing`. -/
example {q a b : ℝ} (hq : 1 < q) (hpos : q ^ (a + b) = q ^ (-3 : ℝ))
    (hneg : q ^ (a - b) = q ^ (1 : ℝ)) : a = -1 ∧ b = -2 :=
  stabilisation_forces_framing (E := fun x : ℝ => q ^ x) (fun _ _ h => rpow_inj_of_one_lt hq h)
    hpos hneg

/-- The real-power instance of `bar_prefactor_iff`. -/
example {q a : ℝ} (hq : 1 < q) :
    (1 + q⁻¹ ^ 2) * q ^ (-a) = (1 + q ^ 2) * q ^ a ↔ a = -1 := by
  have hq0 : 0 < q := by linarith
  have h := bar_prefactor_iff (E := fun x : ℝ => q ^ x) (fun _ _ h => rpow_inj_of_one_lt hq h)
    (Real.rpow_zero q) (fun x y => Real.rpow_add hq0 x y) (Units.mk0 q hq0.ne')
    (by simp [Real.rpow_two]) (by positivity) (a := a)
  simpa using h

/-- Woronowicz's theorem (1987; Klimyk–Schmüdgen §4.3), as a **named hypothesis**. -/
def IsWoronowiczHaarSpectral (p : ℝ) (haar : (ℝ → ℝ) → ℝ) : Prop :=
  ∀ g : ℝ → ℝ, Summable (fun k : ℕ => (1 - p) * p ^ k * g (p ^ k)) →
    haar g = ∑' k : ℕ, (1 - p) * p ^ k * g (p ^ k)

theorem haar_moment {p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) {haar : (ℝ → ℝ) → ℝ}
    (hW : IsWoronowiczHaarSpectral p haar) (n : ℕ) :
    haar (fun t => t ^ n) = (1 - p) / (1 - p ^ (n + 1)) := by
  have hs := jackson_moment_hasSum hp0 hp1 n
  rw [hW (fun t => t ^ n) hs.summable, hs.tsum_eq]

/-- The code's tower term: `F(x) = h Σₘ ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x)`. -/
noncomputable def towerSum (q x : ℝ) : ℝ :=
  (q - q⁻¹) * ∑' m : ℕ, Real.log (1 + x * q⁻¹ ^ (2 * m + 1))

/-- Cited result: arxiv-math-0311245v7#equation:51 (part; missing:
eq. 53, the logarithm, and the asymptotics in eq. 54) (Fock–Goncharov 2009, eqs. (51)–(52)). -/
theorem towerSum_symm_qdiff {q x : ℝ} (hq : 1 < q) (hx : 0 ≤ x) :
    towerSum q (q * x) - towerSum q (x / q) = (q - q⁻¹) * Real.log (1 + x) := by
  have hq0 : q ≠ 0 := by positivity
  set b : ℕ → ℝ := fun m => Real.log (1 + x * q⁻¹ ^ (2 * m)) with hb
  have hqu : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hA : ∀ m : ℕ, Real.log (1 + q * x * q⁻¹ ^ (2 * m + 1)) = b m := by
    intro m
    simp only [hb]
    congr 2
    linear_combination (x * q⁻¹ ^ (2 * m)) * hqu
  have hB : ∀ m : ℕ, Real.log (1 + x / q * q⁻¹ ^ (2 * m + 1)) = b (m + 1) := by
    intro m
    simp only [hb]
    congr 2
    rw [div_eq_mul_inv]
    ring
  have hbs : Summable b := by
    have := summable_log_geom hq hx 0
    simpa only [add_zero] using this
  unfold towerSum
  simp_rw [hA, hB]
  rw [hbs.tsum_eq_zero_add]
  simp [hb]
  ring

end QOU.MTowerF10
