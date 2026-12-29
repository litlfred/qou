import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations.ExpEdgeSum

/-!
# The edge equations as products

The edge equations ask that the logarithms of the shape parameters around an edge add up to `2 π i`. This says that the
product of the shape parameters is `1` and that the angles add up to `2 π`, not to another multiple. If there are as many
edges as tetrahedra, the product is enough: the angles around every edge add up to a positive multiple of `2 π`, so to at least
`2 π`, and `edgeSum_eq_of_le` applies.

Archimedean step: T3 edgeEquations_of_prod
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

/-- **Products are enough for the edge equations**, if the glued space has as many edges as tetrahedra. -/
theorem edgeEquations_of_prod (h : G.WellFormed) (hz : IsShape z) {e : Fin n → Flag n}
    (he : ∀ a, (e a).2.1 ≠ (e a).2.2) (hd : OnDifferentEdges G e)
    (hE : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeProd G z φ = 1) : EdgeEquations G z := by
  have hpos : ∀ x, 0 < Complex.arg (z x) := fun x => (exp_log_shape hz x).2
  have ht : ∀ i, ∑ c, Complex.arg (z (i, c)) = Real.pi := fun i => by
    obtain ⟨h0, h1, h2⟩ := hz i
    rw [Fin.sum_univ_three, h1, h2]
    exact (shape_triangle h0).2.1
  have hm : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → ∃ m : ℤ,
      edgeSum G (fun x => Complex.log (z x)) φ = m * (2 * Real.pi * Complex.I) ∧
        edgeSum G (fun x => Complex.arg (z x)) φ = m * (2 * Real.pi) := fun φ hφ => by
    obtain ⟨m, hm⟩ := Complex.exp_eq_one_iff.1 ((exp_edgeSum_log hz φ).trans (hE φ hφ))
    refine ⟨m, hm, ?_⟩
    have h1 := congrArg Complex.im hm
    rw [edgeSum_eq_sum] at h1 ⊢
    rw [Complex.im_sum] at h1
    simpa [Complex.log_im] using h1
  have key := edgeSum_eq_of_le h (π := Real.pi) (p := fun x => Complex.arg (z x)) (fun i c => hpos _) ht he hd
    fun φ hφ => by
      obtain ⟨m, -, hm⟩ := hm φ hφ
      have h0 : 0 < edgeSum G (fun x => Complex.arg (z x)) φ := by
        rw [edgeSum_eq_sum]
        exact Finset.sum_pos (fun ψ _ => hpos _) ⟨φ, (mem_cycleFlags h).2 ⟨0, rfl⟩⟩
      rw [hm] at h0 ⊢
      have h2 : (0 : ℝ) < m := (mul_pos_iff_of_pos_right (by positivity)).1 h0
      have h3 : (1 : ℝ) ≤ m := by exact_mod_cast h2
      exact le_mul_of_one_le_left (by positivity) h3
  intro φ hφ
  obtain ⟨m, h1, h2⟩ := hm φ hφ
  have h3 := key φ hφ
  rw [h2] at h3
  have h4 : (m : ℝ) = 1 := mul_right_cancel₀ (by positivity : (2 * Real.pi) ≠ 0) (by rw [h3, one_mul])
  have h5 : m = 1 := by exact_mod_cast h4
  rw [h1, h5, Int.cast_one, one_mul]

end QOU.HyperbolicVolume.Angled
