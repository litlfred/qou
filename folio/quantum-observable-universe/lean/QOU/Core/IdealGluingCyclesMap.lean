import QOU.Core.IdealGluingCycles

/-!
# Edge cycles and holonomies of a gluing under homomorphisms

Angle sums and holonomies of a gluing (`QOU.Core.IdealGluingCycles`) commute with
homomorphisms. So the edge conditions can be checked where equality is decidable, for example
over `ℤ` and `SL(2, ℤ[i])`, and then carried to `ℝ` and `SL(2, ℂ)`.

-- Ref: [ratcliffe] §11.2 (cycle conditions of Poincaré's fundamental polyhedron theorem)
-/

namespace QOU.Core.IdealGluingCycles

open QOU.Core.IdealGluingCombinatorics

variable {n : ℕ} (G : Gluing n)

/-- An additive homomorphism carries angle sums to angle sums. -/
theorem cycleSum_map {M N : Type*} [AddCommGroup M] [AddCommGroup N] (f : M →+ N)
    (ang : Fin n × Fin 3 → M) (φ : Flag n) (k : ℕ) :
    cycleSum G (fun x => f (ang x)) φ k = f (cycleSum G ang φ k) := by
  simp only [cycleSum, map_list_sum, List.map_map]
  rfl

/-- A group homomorphism carries holonomies to holonomies. -/
theorem cycleHol_map {H K : Type*} [Group H] [Group K] (f : H →* K)
    (p : Fin n × Fin 4 → H) (φ : Flag n) (k : ℕ) :
    cycleHol G (fun x => f (p x)) φ k = f (cycleHol G p φ k) := by
  simp only [cycleHol, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun m _ => (map_inv f _).symm

variable {G}

/-- A group homomorphism carries a developed path to a developed path. -/
theorem Reach.map {H K : Type*} [Group H] [Group K] (f : H →* K) {pair : Fin n → Fin 4 → H}
    {i₀ i : Fin n} {h : H} (hr : Reach G pair i₀ i h) :
    Reach G (fun i k => f (pair i k)) i₀ i (f h) := by
  induction hr with
  | base => rw [map_one]; exact .base
  | step k _ ih => rw [map_mul, map_inv]; exact .step k ih

end QOU.Core.IdealGluingCycles
