import QOU.Core.observation_energy
import Mathlib.Analysis.Calculus.MeanValue

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Calculus Mean-Value Constructor for `ObservationEnergyContext`

Proves that `C^{1,1}` differentiability near `q` (`HasDerivAt S (S' x) x` on `|x - q| ≤ δq`, with `|S' x - dS_dq| ≤ L · |x - q|`
on `|x - q| ≤ δq`) constructs a valid `QOU.QuantumObservableUniverse.ObservationEnergyContext`
via `Convex.norm_image_sub_le_of_norm_hasDerivWithin_le`.
-/

set_option autoImplicit false

namespace QOU.QuantumObservableUniverse

/-- Mean-value Taylor remainder bound for a `C^{1,1}` action `S`:
`|S (q + δ) - S q - δ * dS_dq| ≤ L * |δ| * |δ|` whenever `|δ| ≤ δq`. -/
theorem hasDerivAt_taylor_remainder_le
    {q δq dS_dq L : ℝ} {S S' : ℝ → ℝ}
    (hL : 0 ≤ L)
    (hderiv : ∀ x : ℝ, |x - q| ≤ δq → HasDerivAt S (S' x) x)
    (hlip : ∀ x : ℝ, |x - q| ≤ δq → |S' x - dS_dq| ≤ L * |x - q|)
    {δ : ℝ} (hδ : |δ| ≤ δq) :
    |S (q + δ) - S q - δ * dS_dq| ≤ L * |δ| * |δ| := by
  have hgderiv : ∀ t : ℝ, |t| ≤ δq →
      HasDerivAt (fun s : ℝ => S (q + s) - S q - s * dS_dq)
        (S' (q + t) - dS_dq) t := by
    intro t ht
    have h1 : HasDerivAt (fun s : ℝ => S (q + s)) (S' (q + t)) t := by
      have hx := hderiv (q + t) (by rw [add_sub_cancel_left]; exact ht)
      exact (hx.comp t ((hasDerivAt_id t).const_add q)).congr_deriv (by simp)
    have h2 : HasDerivAt (fun s : ℝ => s * dS_dq) dS_dq t := by
      exact ((hasDerivAt_id t).mul_const dS_dq).congr_deriv (by simp)
    exact (h1.sub_const (S q)).sub h2
  have hxabs_of : ∀ x ∈ Set.uIcc (0 : ℝ) δ, |x| ≤ |δ| := by
    intro x hx
    rw [Set.mem_uIcc] at hx
    rcases hx with ⟨h0, hd⟩ | ⟨hd, h0⟩
    · rw [abs_of_nonneg h0, abs_of_nonneg (le_trans h0 hd)]; linarith
    · rw [abs_of_nonpos h0, abs_of_nonpos (le_trans hd h0)]; linarith
  have hbnd : ∀ x ∈ Set.uIcc (0 : ℝ) δ,
      ‖S' (q + x) - dS_dq‖ ≤ L * |δ| := by
    intro x hx
    have hxabs : |x| ≤ |δ| := hxabs_of x hx
    have hlip' := hlip (q + x) (by rw [add_sub_cancel_left]; exact le_trans hxabs hδ)
    rw [add_sub_cancel_left] at hlip'
    rw [Real.norm_eq_abs]
    exact le_trans hlip' (mul_le_mul_of_nonneg_left hxabs hL)
  have key := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x hx => (hgderiv x (le_trans (hxabs_of x hx) hδ)).hasDerivWithinAt) hbnd (convex_uIcc 0 δ)
    Set.left_mem_uIcc Set.right_mem_uIcc
  simp only [add_zero, sub_zero, sub_self, zero_mul] at key
  rwa [Real.norm_eq_abs, Real.norm_eq_abs] at key

/-- Construct an `ObservationEnergyContext` from `C^{1,1}` calculus hypotheses near `q`
(`HasDerivAt` and a Lipschitz derivative, both on `|x - q| ≤ δq`). -/
noncomputable def ObservationEnergyContext.ofHasDerivAt
    (q : ℝ) (hq : 0 < q) (δq : ℝ) (hδq : 0 < δq)
    (S S' E_classical : ℝ → ℝ) (dS_dq L : ℝ) (hL : 0 ≤ L)
    (hderiv : ∀ x : ℝ, |x - q| ≤ δq → HasDerivAt S (S' x) x)
    (hlip : ∀ x : ℝ, |x - q| ≤ δq → |S' x - dS_dq| ≤ L * |x - q|) :
    ObservationEnergyContext where
  q := q
  q_pos := hq
  δq := δq
  δq_pos := hδq
  hbar := fun x => 1 - x⁻¹
  hbar_eq := fun _ => rfl
  S := S
  dS_dq := dS_dq
  R_2 := fun δ => S (q + δ) - S q - δ * dS_dq
  R_2_def := fun _ => rfl
  E_classical := E_classical
  chordSlope := fun δ => if δ = 0 then dS_dq else (S (q + δ) - S q) / δ
  chordSlope_eq := by
    intro δ
    by_cases h0 : δ = 0
    · simp [h0]
    · simp [h0, mul_div_cancel₀ _ h0]
  L := L
  L_nonneg := hL
  chordSlope_lipschitz := by
    intro δ hδ
    by_cases h0 : δ = 0
    · simp [h0]
    · simp only [if_neg h0]
      have habs_pos : 0 < |δ| := abs_pos.mpr h0
      have hrem := hasDerivAt_taylor_remainder_le hL hderiv hlip hδ
      have hquot : (S (q + δ) - S q) / δ - dS_dq = (S (q + δ) - S q - δ * dS_dq) / δ := by
        field_simp [h0]
      rw [hquot, abs_div]
      rw [div_le_iff₀ habs_pos]
      exact hrem

end QOU.QuantumObservableUniverse
