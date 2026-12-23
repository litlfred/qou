import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.FlatFlat
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Defs

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `ambientIsotopic_flat`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `ambientIsotopic_flat`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- Flattening does not change the ambient isotopy class. -/
lemma ambientIsotopic_flat {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) (K : Set V) :
    AmbientIsotopic K (flat u ε '' K) := by
  let a : I → ℝ := fun s => (1 - s) + s * ε
  have ha : ∀ s, 0 < a s := fun s => by
    have h0 := s.2.1
    have h1 := s.2.2
    rcases eq_or_lt_of_le h0 with h | h
    · simp only [a, ← h]; norm_num
    · have := mul_pos h hε
      simp only [a]; linarith
  have hac : Continuous a := by fun_prop
  have hf : ∀ b : I → ℝ, Continuous b → Continuous fun p : I × V => (p.1, flat u (b p.1) p.2) := by
    intro b hb
    unfold flat perp
    fun_prop
  have flat_one : ∀ x : V, flat u 1 x = x := fun x => by rw [flat, perp, one_smul, add_sub_cancel]
  let H : (I × V) ≃ₜ (I × V) :=
    { toFun := fun p => (p.1, flat u (a p.1) p.2)
      invFun := fun p => (p.1, flat u (a p.1)⁻¹ p.2)
      left_inv := fun p => by simp only [flat_flat hu, inv_mul_cancel₀ (ha _).ne', flat_one]
      right_inv := fun p => by simp only [flat_flat hu, mul_inv_cancel₀ (ha _).ne', flat_one]
      continuous_toFun := hf a hac
      continuous_invFun := hf (fun s => (a s)⁻¹) (hac.inv₀ fun s => (ha s).ne') }
  refine ⟨H, fun _ => rfl, fun x => ?_, ?_⟩
  · change ((0 : I), flat u (a 0) x) = _
    have : a 0 = 1 := by simp [a]
    rw [this, flat_one]
  · refine Set.image_congr fun x _ => ?_
    change flat u (a 1) x = _
    have : a 1 = ε := by simp [a]
    rw [this]

end QOU.Transcendental.Knot.MilnorSmooth
