import QOU.Core.AngledGluingSpan
import QOU.Transcendental.HyperbolicVolume.Angled.LogShape

/-!
# The completeness equations on curves that span the homology

Futer–Guéritaud, Definition 2.4, ask for closed normal curves with holonomy `H = 0` that span the first homology of the
boundary. This is the same as `exp H = 1` for every closed normal curve (`CompletenessEquations`), when the edge equations
hold.

Archimedean step: T3 completenessEquations_iff_exists_spans

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing

/-- **The completeness equations, on a spanning set of curves.** With `EdgeEquations` these are Thurston's gluing
equations: `∑ log z = 2πi` around every edge, and `H(σ) = 0` for closed normal curves `σ` that span the homology.

Cited result: angled-survey#definition:2.4 -/
theorem completenessEquations_iff_exists_spans {n : ℕ} {G : Gluing n} (h : G.WellFormed) {p : Fin n × Fin 3 → ℝ}
    (hp : IsAngled G Real.pi p) (hE : EdgeEquations G (shape p)) :
    CompletenessEquations G (shape p) ↔ ∃ S : Set ((ℕ → Seg n) × ℕ), S.Finite ∧
      (∀ c ∈ S, IsClosedCurve G c.1 c.2 ∧ holonomy (fun x => Complex.log (shape p x)) c.1 c.2 = 0) ∧
        Spans G S := by
  have hx : ∀ i, ∑ c, Complex.log (shape p (i, c)) = Real.pi * Complex.I := fun i => by
    have h1 := hp.tet i
    rw [Fin.sum_univ_three] at h1 ⊢
    rw [log_shape hp, log_shape hp, log_shape hp, ← h1]
    have e : ∀ a b : ℝ, ((a - b : ℝ) : ℂ) = a - b := Complex.ofReal_sub
    simp only [e, show (0 : Fin 3) + 1 = 1 from rfl, show (0 : Fin 3) + 2 = 2 from rfl,
      show (1 : Fin 3) + 1 = 2 from rfl, show (1 : Fin 3) + 2 = 0 from rfl,
      show (2 : Fin 3) + 1 = 0 from rfl, show (2 : Fin 3) + 2 = 1 from rfl]
    push_cast
    ring
  have he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (fun x => Complex.log (shape p x)) φ =
      2 • (Real.pi * Complex.I) := fun φ hφ => by rw [hE φ hφ, two_nsmul]; ring
  have hexp : ∀ w : ℂ, Complex.exp w = 1 ↔ w ∈ periods (Real.pi * Complex.I : ℂ) := fun w => by
    rw [Complex.exp_eq_one_iff, AddSubgroup.mem_zmultiples_iff]
    refine exists_congr fun m => ?_
    rw [eq_comm, zsmul_eq_mul, two_nsmul]
    ring_nf
  constructor
  · intro hC
    exact exists_spans_holonomy_eq_zero h he fun s N hs => (hexp _).1 (hC s N hs)
  · rintro ⟨S, -, hS, hspan⟩ s N hs
    exact (hexp _).2 (holonomy_mem_of_spans h hx he hspan
      (fun c hc => ⟨(hS c hc).1, by rw [(hS c hc).2]; exact zero_mem _⟩) hs)

end QOU.HyperbolicVolume.Angled
