/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LabelSpread.GoodCases

set_option autoImplicit false

/-!
# From isosceles labels to all labels: `Good.spread`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {Φ : EdgeSpace → ℝ} {p : EdgeSpace}

/-- **Spreading in the edge `12`.** -/
theorem Good.spread (H : IsPhase Φ) (hp : p ∈ tetDom) (iso : p.2.2.2.1 = p.2.2.1) (s : ℕ) (R : ℕ → ℕ → ℕ → ℕ → Prop)
    (G : Good Φ {N | N.2.2.1 = N.2.2.2.1 + s ∧ R N.2.1 N.2.2.1 N.2.2.2.2.1 N.2.2.2.2.2} p)
    (G' : Good Φ {N | N.2.2.1 = N.2.2.2.1 + (s + 2) ∧ R N.2.1 N.2.2.1 N.2.2.2.2.1 N.2.2.2.2.2} p) :
    Good Φ {N | Even (N.2.2.1 + N.2.2.2.1 + s) ∧ R N.2.1 N.2.2.1 N.2.2.2.2.1 N.2.2.2.2.2} p := by
  have g := G.swap02 H (T := {N | N.2.2.1 = N.1 + s ∧ R N.2.2.2.2.1 N.2.2.1 N.2.1 N.2.2.2.2.2}) hp fun _ h => h
  have g' := G'.swap02 H (T := {N | N.2.2.1 = N.1 + (s + 2) ∧ R N.2.2.2.2.1 N.2.2.1 N.2.1 N.2.2.2.2.2}) hp fun _ h => h
  have hp' := swap02_mem hp
  set T' : Set Lab := {N | Even (N.2.2.1 + N.1 + s) ∧ R N.2.2.2.2.1 N.2.2.1 N.2.1 N.2.2.2.2.2} with hT'
  have key : Good Φ T' (EdgeSpace.swap02 p) := by
    have rm := eventually_room (T := T') hp'
    have h0 := near_h T' (EdgeSpace.swap02 p)
    have hl := h0.mono_right nhdsWithin_le_nhds
    have pa : Tendsto (fun z : ℝ × Lab => len z.1 z.2.2.2.1) (nearLabels T' (EdgeSpace.swap02 p)) (𝓝 p.2.2.1) :=
      ((continuous_fst.comp (continuous_snd.comp continuous_snd)).tendsto _).comp (near_pos T' (EdgeSpace.swap02 p))
    have big : ∀ᶠ z : ℝ × Lab in nearLabels T' (EdgeSpace.swap02 p), s + 2 ≤ z.2.2.2.1 := by
      have b : Tendsto (fun z : ℝ × Lab => (s + 3 : ℝ) * z.1) (nearLabels T' (EdgeSpace.swap02 p)) (𝓝 0) := by
        simpa using hl.const_mul (s + 3 : ℝ)
      filter_upwards [b.eventually_lt pa hp.1.2.2.1, h0.eventually self_mem_nhdsWithin] with z hz h0
      have := lt_of_mul_lt_mul_right (show (s + 3 : ℝ) * z.1 < (z.2.2.2.1 + 1) * z.1 from hz) (le_of_lt h0)
      have : (s : ℝ) + 2 < z.2.2.2.1 := by linarith
      exact_mod_cast this.le
    have G1 : Good Φ T' ((EdgeSpace.swap02 p).1, (EdgeSpace.swap02 p).2) := by
      refine Good.move (p₀ := (EdgeSpace.swap02 p).1) H g' g ?_ (fun z => z.2.2.2.1 - (s + 2)) ?_ ?_
      · intro t ht
        rw [uIcc_self, mem_singleton_iff] at ht
        rw [ht]; exact hp'
      · have := pa.sub (hl.const_mul (s + 2 : ℝ))
        rw [mul_zero, sub_zero, ← iso] at this
        refine this.congr' ?_
        filter_upwards [big] with z hz
        unfold len; rw [Nat.cast_sub hz]; push_cast; ring
      · filter_upwards [big, ((eventually_principal.2 fun _ h => h).filter_mono inf_le_right : ∀ᶠ z in nearLabels T' (EdgeSpace.swap02 p), z.2 ∈ T' ∧ Adm z.2)] with z hz hm
        obtain ⟨⟨e, r⟩, -⟩ := hm
        refine ⟨⟨?_, r⟩, ⟨?_, r⟩, ?_⟩
        · dsimp only; omega
        · dsimp only; omega
        · rw [Nat.even_iff] at *; omega
    exact G1
  exact key.swap02 H hp' fun _ h => h

end Lab

end

end QOU.TaylorWoodward
