import QOU.Transcendental.MathlibExt.PlanarDensity

/-!
# Density of the orbit of the empty network, over the real numbers

`corollary_4_7` for real entries, in terms of the topology of the space of matrices.

Archimedean step: T3 `planarResponse_subset_closure` (closure in the space of real matrices).
-/

namespace MathlibExt.Electrical.Response

open ExpBraid Cells

/-- **Corollary 4.7 of Lam–Pylyavskyy, over `ℝ`.** The matrices of the elements of `P(n + 1)` are in the
closure of the orbit of the empty network under the nonnegative part of the electrical group. -/
theorem planarResponse_subset_closure {n : ℕ} {W : Type*} [AddCommGroup W] [Module ℝ W]
    {ω : LinearMap.BilinForm ℝ W} {hω : ω.IsAlt} {x : Fin (2 * n) → W}
    {act : MulAction (nonnegPart (expGen hω x)) (planarResponse ℝ n)}
    (hact : IsElectricalAction (Nat.le_succ _) hω x act) :
    Set.range (fun (L : planarResponse ℝ n) i j => L.1 (unitVec ℝ j) i) ⊆
      closure (Set.range fun (g : nonnegPart (expGen hω x)) i j =>
        (act.smul g (emptyResponse ℝ n)).1 (unitVec ℝ j) i) := by
  rintro _ ⟨L, rfl⟩
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨g, hg⟩ := corollary_4_7 (fun a ha => ha.ne'.isUnit) hact L hε
  refine ⟨_, ⟨g, rfl⟩, (dist_pi_lt_iff hε).mpr fun i => (dist_pi_lt_iff hε).mpr fun j => ?_⟩
  rw [dist_comm, Real.dist_eq]
  exact hg i j

end MathlibExt.Electrical.Response
