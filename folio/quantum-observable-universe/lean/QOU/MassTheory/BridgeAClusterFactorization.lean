import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Matrix.Basis

/-!
# Bridge A, last step: a pair-local residue from cluster factorization

Audit: `docs/audits/2026-12-07-bridge-a-pair-local-residue.md`.

The Hecke presentation needs one input from the action (audit
`2026-12-07-bridge-a-hecke-from-local-residue.md`): the local monodromy around a diagonal
`z_i = z_j` has the two eigenvalues of a pair residue `α + βP`, and is semisimple. This file
proves the two algebraic facts that reduce it to **cluster factorization**: near the boundary
stratum where `{i, j}` collide far from the other points, the `n`-body system is the two-body
system on the colliding pair tensored with the rest.

* `kron_one_quad`: a quadratic relation of the two-body half-monodromy `m` passes to `m ⊗ 1`. So
  if the local monodromy factorizes as `m ⊗ 1`, it satisfies the same Hecke quadratic. Together
  with `BridgeAHeckeFromLocalResidue.conj_quad`, every half-monodromy at any base point does.
* `eq_kron_one_of_commute`: an operator on `K^α ⊗ K^β` that commutes with `1 ⊗ M` for every
  `M` on the spectator factor is `X ⊗ 1`. This is the fibre-level meaning of "the residue does
  not act on the spectators": it is pair-local exactly when it commutes with every operator on
  the spectators.
* `commute_of_kron_one`: `X ⊗ 1` and `Y ⊗ 1` commute only if `X` and `Y` do.
* `pair_local_of_commute`: these give the content of the open input
  `QOU.Mass.TripleCollision.PairLocalResidue` from two commutation hypotheses on the
  residue `R`: it commutes with every spectator operator `1 ⊗ M`, and with the pair `𝔤𝔩_N`
  generators `Δ(E_ab) ⊗ 1`. The instance is `⟨pair_local_of_commute _ R hspec hgl⟩` with
  `G = fun (a, b) => coprodE a b`. So P2 (c) and P3 rest on cluster factorization of the action's
  `n`-body system, and on nothing else about locality.

Ring-first: `K` is any commutative ring. No measured value enters.
-/

namespace QOU.MassTheory.BridgeAClusterFactorization

open Matrix
open scoped Kronecker

variable {K : Type*} [CommRing K]
variable {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

omit [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] in
private lemma sub_kron {γ δ : Type*} (A₁ A₂ : Matrix γ γ K) (B : Matrix δ δ K) :
    (A₁ - A₂) ⊗ₖ B = A₁ ⊗ₖ B - A₂ ⊗ₖ B := by
  ext ⟨a, b⟩ ⟨c, d⟩
  simp [sub_mul]

/-- **Factorized half-monodromy keeps the quadratic.** If `(m − c)(m + d) = 0` on the pair, then
`(m ⊗ 1 − c)(m ⊗ 1 + d) = 0` on the pair tensored with the spectators. -/
theorem kron_one_quad (m : Matrix α α K) (c d : K)
    (h : (m - c • (1 : Matrix α α K)) * (m + d • (1 : Matrix α α K)) = 0) :
    (m ⊗ₖ (1 : Matrix β β K) - c • (1 : Matrix (α × β) (α × β) K)) *
      (m ⊗ₖ (1 : Matrix β β K) + d • (1 : Matrix (α × β) (α × β) K)) = 0 := by
  have hc : c • (1 : Matrix (α × β) (α × β) K) = (c • (1 : Matrix α α K)) ⊗ₖ (1 : Matrix β β K) := by
    rw [smul_kronecker, one_kronecker_one]
  have hd : d • (1 : Matrix (α × β) (α × β) K) = (d • (1 : Matrix α α K)) ⊗ₖ (1 : Matrix β β K) := by
    rw [smul_kronecker, one_kronecker_one]
  rw [hc, hd, ← sub_kron, ← add_kronecker, ← mul_kronecker_mul, h, mul_one, zero_kronecker]

/-- **Commuting with every spectator operator means pair-local.** If `R` on `K^α ⊗ K^β`
commutes with `1 ⊗ M` for every `M : Matrix β β K`, then `R = X ⊗ 1` for some `X`. -/
theorem eq_kron_one_of_commute [Nonempty β] (R : Matrix (α × β) (α × β) K)
    (h : ∀ M : Matrix β β K, R * ((1 : Matrix α α K) ⊗ₖ M) = ((1 : Matrix α α K) ⊗ₖ M) * R) :
    ∃ X : Matrix α α K, R = X ⊗ₖ (1 : Matrix β β K) := by
  obtain ⟨b₀⟩ := (inferInstance : Nonempty β)
  -- entry form of the hypothesis for `M = single p r 1`
  have key : ∀ (p r : β) (i j : α) (k l : β),
      (if l = r then R (i, k) (j, p) else 0) = (if k = p then R (i, r) (j, l) else 0) := by
    intro p r i j k l
    have := congrFun (congrFun (h (single p r 1)) (i, k)) (j, l)
    simp only [mul_apply, kronecker_apply, one_apply, single, of_apply, Fintype.sum_prod_type] at this
    simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq', mul_ite, ite_mul, eq_comm] using this
  refine ⟨fun i j => R (i, b₀) (j, b₀), ?_⟩
  ext ⟨i, k⟩ ⟨j, l⟩
  simp only [kronecker_apply, one_apply, mul_ite, mul_one, mul_zero]
  by_cases hkl : k = l
  · subst hkl
    simp only [if_true]
    simpa using key k b₀ i j k b₀
  · rw [if_neg hkl]
    simpa [hkl] using key l l i j k l

omit [DecidableEq α] in
/-- `X ⊗ 1` and `Y ⊗ 1` commute only if `X` and `Y` do (the spectator factor is nonempty). -/
theorem commute_of_kron_one [Nonempty β] {X Y : Matrix α α K}
    (h : Commute (X ⊗ₖ (1 : Matrix β β K)) (Y ⊗ₖ (1 : Matrix β β K))) : Commute X Y := by
  obtain ⟨b₀⟩ := (inferInstance : Nonempty β)
  have e : (X * Y) ⊗ₖ (1 : Matrix β β K) = (Y * X) ⊗ₖ (1 : Matrix β β K) := by
    rw [← mul_one (1 : Matrix β β K), mul_kronecker_mul, mul_kronecker_mul]; exact h.eq
  ext i j
  have := congrFun (congrFun e (i, b₀)) (j, b₀)
  simpa [kronecker_apply] using this

/-- **The open input `PairLocalResidue`, from commutation alone.** Let `R` act on
pair ⊗ spectators. If it commutes with every spectator operator `1 ⊗ M` and with `G t ⊗ 1` for a
family `G` of pair operators, then `R = X ⊗ 1` with `X` commuting with every `G t`. With `G` the
pair generators `Δ(E_ab)` (`LagrangianKZ.coprodE`) this is exactly the field `pair_local` of
`QOU.Mass.TripleCollision.PairLocalResidue`. -/
theorem pair_local_of_commute [Nonempty β] {ι : Type*} (G : ι → Matrix α α K)
    (R : Matrix (α × β) (α × β) K)
    (hspec : ∀ M : Matrix β β K, R * ((1 : Matrix α α K) ⊗ₖ M) = ((1 : Matrix α α K) ⊗ₖ M) * R)
    (hG : ∀ t, Commute R (G t ⊗ₖ (1 : Matrix β β K))) :
    ∃ X : Matrix α α K, R = X ⊗ₖ (1 : Matrix β β K) ∧ ∀ t, Commute X (G t) := by
  obtain ⟨X, hX⟩ := eq_kron_one_of_commute R hspec
  refine ⟨X, hX, fun t => commute_of_kron_one (β := β) ?_⟩
  rw [← hX]; exact hG t

end QOU.MassTheory.BridgeAClusterFactorization
