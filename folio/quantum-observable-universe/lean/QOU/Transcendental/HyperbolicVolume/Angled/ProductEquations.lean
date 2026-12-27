import QOU.Core.AngledGluingCount
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape
import QOU.Transcendental.HyperbolicVolume.Angled.ShapeOfArg
import QOU.Core.AngledGluingSpan

/-!
# The gluing equations as products

The edge equations ask that the logarithms of the shape parameters around an edge add up to `2 π i`. This says that the
product of the shape parameters is `1` and that the angles add up to `2 π`, not to another multiple. If there are as many
edges as tetrahedra, the product is enough (`edgeEquations_of_prod`): the angles around every edge add up to a positive multiple of
`2 π`, so to at least `2 π`, and `edgeSum_eq_of_le` applies.

The completeness equations are products too: `exp H = 1` for the holonomy `H`. It is enough to ask for this on closed curves that
span the homology of the vertex links (`completenessEquations_iff_prod`).

Archimedean step: T3 edgeEquations_of_prod

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

/-- The product of the shape parameters once around the edge of a flag. -/
noncomputable def edgeProd (G : Gluing n) (z : Fin n × Fin 3 → ℂ) (φ : Flag n) : ℂ :=
  ∏ j ∈ Finset.range (Function.minimalPeriod G.next φ), z (edgeKey (G.next^[j] φ))

/-- The product of the shape parameters along a curve: `z` at a corner on the left, `z⁻¹` at a corner on the right. -/
noncomputable def curveProd (z : Fin n × Fin 3 → ℂ) (s : ℕ → Seg n) (N : ℕ) : ℂ :=
  ∏ j ∈ Finset.range N, z (s j).corner ^ (s j).turn

theorem IsShape.im_pos (hz : IsShape z) (x : Fin n × Fin 3) : 0 < (z x).im := by
  obtain ⟨i, c⟩ := x
  obtain ⟨h0, h1, h2⟩ := hz i
  obtain ⟨⟨p1, p2⟩, -⟩ := shape_triangle h0
  fin_cases c
  · exact h0
  · exact h1 ▸ p1
  · exact h2 ▸ p2

theorem IsShape.ne_zero (hz : IsShape z) (x : Fin n × Fin 3) : z x ≠ 0 := fun h => by
  have := hz.im_pos x
  rw [h] at this
  exact this.ne rfl

theorem exp_edgeSum_log (hz : IsShape z) (φ : Flag n) :
    Complex.exp (edgeSum G (fun x => Complex.log (z x)) φ) = edgeProd G z φ := by
  rw [edgeSum, cycleSum_eq_sum_range, Complex.exp_sum]
  exact Finset.prod_congr rfl fun j _ => Complex.exp_log (hz.ne_zero _)

theorem exp_holonomy_log (hz : IsShape z) (s : ℕ → Seg n) (N : ℕ) :
    Complex.exp (holonomy (fun x => Complex.log (z x)) s N) = curveProd z s N := by
  rw [holonomy, Complex.exp_sum]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [zsmul_eq_mul, Complex.exp_int_mul, Complex.exp_log (hz.ne_zero _)]

/-- **Products are enough for the edge equations**, if the glued space has as many edges as tetrahedra. -/
theorem edgeEquations_of_prod (h : G.WellFormed) (hr : NoReversedEdge G) (hz : IsShape z) {e : Fin n → Flag n}
    (he : ∀ a, (e a).2.1 ≠ (e a).2.2) (hd : OnDifferentEdges G e)
    (hE : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeProd G z φ = 1) : EdgeEquations G z := by
  have hpos : ∀ x, 0 < Complex.arg (z x) := fun x =>
    (Complex.arg_nonneg_iff.2 (hz.im_pos x).le).lt_of_ne fun h => (hz.im_pos x).ne' (Complex.arg_eq_zero_iff.1 h.symm).2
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
  have key := edgeSum_eq_of_le h hr (π := Real.pi) (p := fun x => Complex.arg (z x)) (fun i c => hpos _) ht he hd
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

/-- **Products are enough for the completeness equations**, on closed curves that span the homology of the vertex links. -/
theorem completenessEquations_iff_prod (h : G.WellFormed) (hz : IsShape z) (hE : EdgeEquations G z)
    {S : Set ((ℕ → Seg n) × ℕ)} (hS : Spans G S) (hc : ∀ c ∈ S, IsClosedCurve G c.1 c.2) :
    CompletenessEquations G z ↔ ∀ c ∈ S, curveProd z c.1 c.2 = 1 := by
  obtain ⟨hp, hzp⟩ := isAngled_arg hz hE
  have hx : ∀ i, ∑ c, Complex.log (z (i, c)) = Real.pi * Complex.I := fun i => by
    have h1 := hp.tet i
    rw [← hzp, Fin.sum_univ_three]
    rw [Fin.sum_univ_three] at h1
    rw [log_shape hp, log_shape hp, log_shape hp, ← h1]
    have e : ∀ a b : ℝ, ((a - b : ℝ) : ℂ) = a - b := Complex.ofReal_sub
    simp only [e, show (0 : Fin 3) + 1 = 1 from rfl, show (0 : Fin 3) + 2 = 2 from rfl,
      show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
      show (2 : Fin 3) + 1 = 0 from rfl, show (2 : Fin 3) + 2 = 1 from rfl]
    push_cast
    ring
  have he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (fun x => Complex.log (z x)) φ =
      2 • (Real.pi * Complex.I) := fun φ hφ => by rw [hE φ hφ, two_nsmul]; ring
  have hexp : ∀ w : ℂ, Complex.exp w = 1 ↔ w ∈ periods (Real.pi * Complex.I : ℂ) := fun w => by
    rw [Complex.exp_eq_one_iff, AddSubgroup.mem_zmultiples_iff]
    refine exists_congr fun m => ?_
    rw [eq_comm, zsmul_eq_mul, two_nsmul]
    ring_nf
  constructor
  · intro hC c hcS
    rw [← exp_holonomy_log hz]
    exact hC c.1 c.2 (hc c hcS)
  · intro hP s N hs
    exact (hexp _).2 (holonomy_mem_of_spans h hx he hS
      (fun c hcS => ⟨hc c hcS, (hexp _).1 ((exp_holonomy_log hz _ _).trans (hP c hcS))⟩) hs)

end QOU.HyperbolicVolume.Angled
