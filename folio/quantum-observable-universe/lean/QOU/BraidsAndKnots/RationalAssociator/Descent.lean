import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.TensorProduct.Tower

/-!
# Linear descent along a ring extension

Bean `qou-3fdg` (stage 2 of the rational-associator plan, under epic `qou-dk7p`).

In Bar-Natan's degree-by-degree construction (*On associators and the Grothendieck–Teichmüller
group I*, 1998), the next homogeneous coefficient of an associator solves an inhomogeneous
**linear** system `L x = w` whose operator `L` and right-hand side `w` are defined over `ℚ`,
because they depend only on the already-fixed rational lower-degree coefficients. If the
system has a solution after extending scalars to a nontrivial commutative `ℚ`-algebra `K` (for
instance the degree component of an associator over `K`), it has one over `ℚ`.

`exists_of_baseChange_of_retraction` proves this over any commutative ring `k`, for any commutative
`k`-algebra `K` with a `k`-linear map `π : K → k` such that `π 1 = 1`, and any `k`-linear
`L : V → W`, with no finiteness hypothesis. Over a field `k` such a `π` exists for every nontrivial
`K` (`exists_retraction`), which gives `exists_of_baseChange`. No analysis, limit or numerical value
is used.
-/

namespace QOU.BraidsAndKnots.RationalAssociator

open TensorProduct

section Ring

variable {k K V W : Type*} [CommRing k] [CommRing K] [Algebra k K]
  [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]

/-- Contract `K ⊗ M → M` along a functional `π : K → k`: `a ⊗ m ↦ π a • m`. -/
def contract (π : K →ₗ[k] k) (M : Type*) [AddCommGroup M] [Module k M] :
    K ⊗[k] M →ₗ[k] M :=
  TensorProduct.lift ((LinearMap.lsmul k M).comp π)

@[simp] theorem contract_tmul (π : K →ₗ[k] k) {M : Type*} [AddCommGroup M] [Module k M]
    (a : K) (m : M) : contract π M (a ⊗ₜ m) = π a • m := by
  simp [contract]

theorem contract_baseChange (π : K →ₗ[k] k) (L : V →ₗ[k] W) (x : K ⊗[k] V) :
    contract π W (L.baseChange K x) = L (contract π V x) := by
  induction x using TensorProduct.induction_on with
  | zero => simp
  | tmul a v => simp [LinearMap.baseChange_tmul]
  | add x y hx hy => simp only [map_add, hx, hy]

/-- **Linear descent along a retraction.** Let `π : K → k` be `k`-linear with `π 1 = 1`. If the
`k`-linear system `L x = w` has a solution after extending scalars to `K`, it has a solution over
`k`. -/
theorem exists_of_baseChange_of_retraction (π : K →ₗ[k] k) (hπ : π 1 = 1) (L : V →ₗ[k] W) (w : W)
    (h : ∃ x : K ⊗[k] V, L.baseChange K x = (1 : K) ⊗ₜ w) : ∃ v : V, L v = w := by
  obtain ⟨x, hx⟩ := h
  refine ⟨contract π V x, ?_⟩
  rw [← contract_baseChange, hx, contract_tmul, hπ, one_smul]

end Ring

section Field

variable {k K V W : Type*} [Field k] [CommRing K] [Nontrivial K] [Algebra k K]
  [AddCommGroup V] [Module k V] [AddCommGroup W] [Module k W]

/-- A `k`-linear retraction `π : K → k` of the structure map, so `π 1 = 1`. -/
theorem exists_retraction : ∃ π : K →ₗ[k] k, π 1 = 1 := by
  have hinj : Function.Injective (Algebra.linearMap k K) := by
    intro a b hab
    by_contra hne
    have h0 : algebraMap k K (a - b) = 0 := by
      rw [map_sub, sub_eq_zero]; exact hab
    exact ((IsUnit.mk0 _ (sub_ne_zero.2 hne)).map (algebraMap k K)).ne_zero h0
  obtain ⟨π, hπ⟩ := (Algebra.linearMap k K).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.2 hinj)
  refine ⟨π, ?_⟩
  simpa using LinearMap.congr_fun hπ 1

/-- **Linear descent over a field.** If the `k`-linear system `L x = w` has a solution after
extending scalars to a nontrivial `K`, it has a solution over `k`. -/
theorem exists_of_baseChange (L : V →ₗ[k] W) (w : W)
    (h : ∃ x : K ⊗[k] V, L.baseChange K x = (1 : K) ⊗ₜ w) : ∃ v : V, L v = w := by
  obtain ⟨π, hπ⟩ := exists_retraction (k := k) (K := K)
  exact exists_of_baseChange_of_retraction π hπ L w h

end Field

end QOU.BraidsAndKnots.RationalAssociator
