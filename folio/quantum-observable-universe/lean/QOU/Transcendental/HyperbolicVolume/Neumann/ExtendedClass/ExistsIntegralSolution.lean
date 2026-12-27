import QOU.Core.AngledGluingDual
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ChernSimonsFormula

/-!
# The class of a surgery in the extended Bloch group, step 1 of 9: `Surgery.exists_integral_solution`

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.ComplexVolumeRogers`.

Archimedean step: T3 Surgery.exists_integral_solution
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.NeumannGluing

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **Neumann's equation `U c = d` has a solution in integers**, for every triangulation that has a surgery with a Chern–Simons invariant. The
logarithms of the edges of the tiles differ from the logarithms of the shape parameters by integers times `πi`. These integers solve the equations of
the edges, and have even sums along the curves of the cusps. The duals of the curves correct the even sums. -/
theorem Surgery.exists_integral_solution (M : Surgery B) {x : ℝ} (hx : IsChernSimons M.Γ x) :
    ∃ p q : Fin n → ℤ, IsSolution h B.l B.m (fun i => (p i : ℂ)) fun i => (q i : ℂ) := by
  obtain ⟨V, hV, -⟩ := hx
  obtain ⟨E, -, -, -, -⟩ := M.exists_labelData hV
  obtain ⟨N, h1, h2, -⟩ := E.exists_branch M.mem.1
  have hp : (Real.pi : ℂ) * I ≠ 0 := by simp [Real.pi_ne_zero]
  have hN : (fun k => ((N k : ℤ) : ℂ) * (Real.pi * I)) = fun k => E.L.edgeLog k - 1 * logParam M.tiling.shape k := by
    funext k
    rw [h1]
    ring
  have hev : ∀ C : (linkSides h).Curve, ∃ a : ℤ, C.eval (linkCochain fun k => -N k) = 2 * a := fun C => by
    obtain ⟨k, hk⟩ := exp_eq_exp_iff_exists_int.1 (E.exp_eval C)
    refine ⟨-k, ?_⟩
    have e1 : C.eval (linkCochain fun k => ((N k : ℤ) : ℂ) * (Real.pi * I)) = (C.eval (linkCochain N) : ℤ) * (Real.pi * I) := by
      simp only [eval_eq_count, zsmul_eq_mul, Int.cast_sum, Int.cast_mul, Int.cast_id, sum_mul, mul_assoc]
    rw [hN, eval_sub_mul, hk] at e1
    have e2 : (C.eval (linkCochain N) : ℤ) = 2 * k := by
      have : ((C.eval (linkCochain N) : ℤ) : ℂ) = ((2 * k : ℤ) : ℂ) := mul_right_cancel₀ hp (by rw [← e1]; push_cast; ring)
      exact_mod_cast this
    have e3 : C.eval (linkCochain fun k => -N k) = -C.eval (linkCochain N) := by
      simp only [eval_eq_count, smul_neg, sum_neg_distrib]
    rw [e3, e2]
    ring
  obtain ⟨p, q, H⟩ := exists_isSolution B.basis.int (x := fun k => -N k) (fun i => by rw [sum_neg_distrib, h2, neg_neg]) (fun φ hφ => by
    have e1 : edgeSum G (fun k => ((N k : ℤ) : ℂ) * (Real.pi * I)) φ = (edgeSum G N φ : ℤ) * (Real.pi * I) := by
      simp only [edgeSum_eq_count, zsmul_eq_mul, Int.cast_sum, Int.cast_mul, Int.cast_id, sum_mul, mul_assoc]
    rw [hN, edgeSum_sub_mul, E.isTangent.edge φ hφ, M.mem.2 φ hφ] at e1
    have e2 : edgeSum G N φ = -2 := by
      have : ((edgeSum G N φ : ℤ) : ℂ) = ((-2 : ℤ) : ℂ) := mul_right_cancel₀ hp (by rw [← e1]; push_cast; ring)
      exact_mod_cast this
    have e3 : edgeSum G (fun k => -N k) φ = -edgeSum G N φ := by
      simp only [edgeSum_eq_count, smul_neg, sum_neg_distrib]
    rw [e3, e2]
    rfl) (fun j => hev _) fun j => hev _
  exact ⟨p, q, H.map (Int.castRingHom ℂ)⟩

end QOU.HyperbolicVolume.Neumann
