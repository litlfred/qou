import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations.EdgeEquations
import QOU.Transcendental.HyperbolicVolume.Angled.ProductEquations.ExpHolonomy
import QOU.Core.AngledGluingSpan

/-!
# The completeness equations as products

The completeness equations say `exp H = 1` for the holonomy `H` of the logarithms, so they are equations between products of shape
parameters. It is enough to ask for them on closed curves that span the homology of the vertex links. The edge equations as
products are in `ProductEquations/EdgeEquations.lean`.

Archimedean step: T3 completenessEquations_iff_prod

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definitions 2.2, 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

variable {n : ℕ} {G : Gluing n} {z : Fin n × Fin 3 → ℂ}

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
