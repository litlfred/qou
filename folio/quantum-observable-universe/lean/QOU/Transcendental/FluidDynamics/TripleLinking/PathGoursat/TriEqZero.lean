import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriPMem
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriStep
import QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat.TriVal

/-!
# Goursat's argument for additive functions of paths: `tri_eq_zero`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PathGoursat`.

Archimedean step: T2 `tri_eq_zero`

-- Ref: E. Goursat, *Sur la définition générale des fonctions analytiques, d'après Cauchy*, Trans. AMS 1 (1900), 14–16.
-/

set_option autoImplicit false

open Set Topology Filter

namespace QOU.TripleLinking

namespace PathHom

variable {V A : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [AddCommGroup A] {U : Set V} (F : PathHom U A)

variable {F}

/-- **Goursat's lemma.** -/
theorem tri_eq_zero [CompleteSpace V] (hU : IsOpen U) (gen : Generic U) (loc : LocallyZero F) {a b c : U} (h : SidesIn a b c) : F.tri a b c = 0 := by
  by_contra hF
  let S := {T : U × U × U × ℝ // SidesIn T.1 T.2.1 T.2.2.1 ∧ F.tri T.1 T.2.1 T.2.2.1 ≠ 0 ∧ 0 < T.2.2.2 ∧ SidesLe T.2.2.2 T.1 T.2.1 T.2.2.1}
  have step : ∀ T : S, ∃ T' : S, T'.1.2.2.2 = 3 / 4 * T.1.2.2.2 ∧ ‖(T'.1.1 : V) - T.1.1‖ ≤ T.1.2.2.2 := fun ⟨⟨a, b, c, d⟩, h1, h2, h3, h4⟩ => by
    obtain ⟨a', b', c', i1, i2, i3, i4⟩ := tri_step hU gen h1 h3 h4 h2
    exact ⟨⟨(a', b', c', 3 / 4 * d), i1, i3, by have : 0 < d := h3; positivity, i2⟩, rfl, i4⟩
  choose f f1 f2 using step
  let D : ℝ := ‖(a : V) - b‖ + ‖(b : V) - c‖ + ‖(c : V) - a‖ + 1
  have n1 := norm_nonneg ((a : V) - b)
  have n2 := norm_nonneg ((b : V) - c)
  have n3 := norm_nonneg ((c : V) - a)
  let T0 : S := ⟨(a, b, c, D), h, hF, by positivity, by show _ ≤ D; linarith, by show _ ≤ D; linarith, by show _ ≤ D; linarith⟩
  let T : ℕ → S := fun n => f^[n] T0
  have Ts : ∀ n, T (n + 1) = f (T n) := fun n => Function.iterate_succ_apply' f n T0
  have Td : ∀ n, (T n).1.2.2.2 = D * (3 / 4) ^ n := fun n => by
    induction n with
    | zero => simp [T, T0]
    | succ n ih => rw [Ts, f1, ih, pow_succ]; ring
  have cu : CauchySeq fun n => ((T n).1.1 : V) := by
    refine cauchySeq_of_le_geometric (3 / 4) D (by norm_num) fun n => ?_
    rw [dist_comm, dist_eq_norm, Ts, ← Td]; exact f2 _
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete cu
  obtain ⟨ε, hε, hl⟩ := loc x
  have t0 : Tendsto (fun n => (T n).1.2.2.2) atTop (𝓝 0) := by
    simp only [Td]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 3 / 4) (by norm_num)).const_mul D
  obtain ⟨n, h1, h2⟩ := ((Metric.tendsto_nhds.1 hx (ε / 2) (half_pos hε)).and (t0.eventually (gt_mem_nhds (half_pos hε)))).exists
  obtain ⟨i1, i2, -, i4, -, i5⟩ := (T n).2
  refine i2 ?_
  rw [tri_val i1]
  refine hl _ _ (triP_mem i1 (convex_ball x ε) ?_ ?_ ?_)
  · exact h1.trans (half_lt_self hε)
  · have : dist ((T n).1.2.1 : V) (T n).1.1 < ε / 2 := by rw [dist_comm, dist_eq_norm]; exact i4.trans_lt h2
    exact (dist_triangle _ _ _).trans_lt (by linarith)
  · have : dist ((T n).1.2.2.1 : V) (T n).1.1 < ε / 2 := by rw [dist_eq_norm]; exact i5.trans_lt h2
    exact (dist_triangle _ _ _).trans_lt (by linarith)

end PathHom

end QOU.TripleLinking
