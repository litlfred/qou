import QOU.Transcendental.HyperbolicVolume.Angled.Statement
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# Critical points of the volume

An angle structure is a critical point of the volume exactly when the function `log sin` of the
angles is orthogonal to all tangent directions ([futer-gueritaud-angled], §5).

Archimedean step: T3 isCritical_iff
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing
open _root_.BlochWignerLobachevsky

variable {n : ℕ} {G : Gluing n} {p : Fin n × Fin 3 → ℝ}

theorem angle_lt (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) : p x < Real.pi := by
  obtain ⟨i, c⟩ := x
  have h := hp.tet i
  rw [Fin.sum_univ_three] at h
  have h0 := hp.pos i 0
  have h1 := hp.pos i 1
  have h2 := hp.pos i 2
  fin_cases c <;> simp <;> linarith

theorem sin_angle_pos (hp : IsAngled G Real.pi p) (x : Fin n × Fin 3) : 0 < Real.sin (p x) :=
  Real.sin_pos_of_pos_of_lt_pi (hp.pos x.1 x.2) (angle_lt hp x)

/-- **The critical points of the volume.** -/
theorem isCritical_iff (hp : IsAngled G Real.pi p) : IsCritical G p ↔
    ∀ w : Fin n × Fin 3 → ℝ, IsTangent G w → ∑ x, w x * Real.log (Real.sin (p x)) = 0 := by
  refine forall₂_congr fun w hw => ?_
  have hd : HasDerivAt (fun t : ℝ => volume (p + t • w))
      (∑ x, -Real.log (2 * Real.sin (p x)) * w x) 0 := by
    unfold volume
    refine HasDerivAt.fun_sum fun x _ => ?_
    have h1 : HasDerivAt (fun t : ℝ => (p + t • w) x) (w x) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (w x)).const_add (p x)
    have h2 := QOU.Archimedean.hasDerivAt_Lob (hp.pos x.1 x.2) (angle_lt hp x)
    have h3 : (p + (0 : ℝ) • w) x = p x := by simp
    exact HasDerivAt.comp (h₂ := Lob) (0 : ℝ) (by rw [h3]; exact h2) h1
  have hs : ∑ x, -Real.log (2 * Real.sin (p x)) * w x =
      -∑ x, w x * Real.log (Real.sin (p x)) := by
    have : ∑ x, w x = 0 := by
      rw [Fintype.sum_prod_type]
      exact Finset.sum_eq_zero fun i _ => hw.tet i
    have e : ∀ x, -Real.log (2 * Real.sin (p x)) * w x =
        -(w x * Real.log (Real.sin (p x))) - Real.log 2 * w x := fun x => by
      rw [Real.log_mul two_ne_zero (sin_angle_pos hp x).ne']
      ring
    simp only [e]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, this, mul_zero, sub_zero, Finset.sum_neg_distrib]
  rw [hs] at hd
  constructor
  · intro h
    exact neg_eq_zero.1 (hd.unique h)
  · intro h
    rwa [h, neg_zero] at hd

end QOU.HyperbolicVolume.Angled
