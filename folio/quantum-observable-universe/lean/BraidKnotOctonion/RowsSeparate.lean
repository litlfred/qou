import BraidKnotOctonion.MatrixPrimitive

/-!
# Finitely many maps to polynomials separate the vectors of a module

`exists_separating`: for a finite-dimensional module `V` of `𝔰𝔩_{m+1}` over a field of characteristic `0` there are finitely many maps to the modules `rows ν` whose kernels
have intersection `0`.

*Proof.* Take a family for which the intersection of the kernels is minimal. If it contains `x ≠ 0`, a map with `f x ≠ 0` (`exists_map`) makes it smaller. ∎

Base ring: a field of characteristic `0`.
-/

set_option autoImplicit false

universe u

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt

variable {K : Type u} [Field K] [CharZero K] {m : ℕ}

theorem exists_separating {V : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V] (ρ : QWt (1 : Kˣ) (cartanA m) (fun _ => 1) (Module.End K V)) :
    ∃ (k : ℕ) (ν : Fin k → Fin (m + 1) → ℕ) (f : ∀ i, V →ₗ[K] rows K m (ν i)), (∀ i, Intertwines ρ (rowsClassical K m (ν i)) (f i)) ∧
      ∀ v, (∀ i, f i v = 0) → v = 0 := by
  let T := Σ ν : Fin (m + 1) → ℕ, {f : V →ₗ[K] rows K m ν // Intertwines ρ (rowsClassical K m ν) f}
  let S : Set (Submodule K V) := {N | ∃ (k : ℕ) (t : Fin k → T), N = ⨅ i, LinearMap.ker (t i).2.1}
  obtain ⟨N, ⟨k, t, rfl⟩, hmin⟩ := (IsWellFounded.wf (r := ((· < ·) : Submodule K V → Submodule K V → Prop))).has_min S ⟨_, 0, Fin.elim0, rfl⟩
  refine ⟨k, fun i => (t i).1, fun i => (t i).2.1, fun i => (t i).2.2, fun v hv => ?_⟩
  by_contra h0
  obtain ⟨ν, f, hf, hfv⟩ := exists_map ρ h0
  refine hmin (⨅ i, LinearMap.ker ((Fin.cons ⟨ν, f, hf⟩ t : Fin (k + 1) → T) i).2.1) ⟨k + 1, _, rfl⟩ (lt_of_le_of_ne ?_ fun e => ?_)
  · exact le_iInf fun i => iInf_le_of_le i.succ (by rw [Fin.cons_succ])
  · have h1 : v ∈ ⨅ i, LinearMap.ker (t i).2.1 := (Submodule.mem_iInf _).2 hv
    rw [← e] at h1
    exact hfv ((Submodule.mem_iInf _).1 h1 0)

end QOU.SchurWeyl.MatrixFock
