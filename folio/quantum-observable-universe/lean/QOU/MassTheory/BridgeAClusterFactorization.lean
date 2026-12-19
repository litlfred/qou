import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.Algebra.Ring.Pi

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

Ring-first: `K` is any commutative ring. Operators on a finite type `γ` are kernels
`γ → γ → K` composed by `kmul` (`Σ_y A x y · B y z`), the identity is `kone`, and the tensor
product with the spectator factor is the entrywise kernel `kron X Y (i,k) (j,l) = X i j · Y k l`.
A `Matrix γ γ K` is such a kernel, and `kmul` is its matrix product, so nothing is lost.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BridgeAClusterFactorization

open Finset

variable {K : Type*} [CommRing K]

section Kernels

/-- Composition of kernels on a finite type: `(A ∘ B) x z = Σ_y A x y · B y z`. -/
def kmul {γ : Type*} [Fintype γ] (A B : γ → γ → K) : γ → γ → K :=
  fun x z => ∑ y, A x y * B y z

/-- The identity kernel `δ_{xy}`. -/
def kone {γ : Type*} [DecidableEq γ] : γ → γ → K := fun x y => if x = y then 1 else 0

/-- The tensor product of kernels: `kron X Y (i,k) (j,l) = X i j · Y k l`. -/
def kron {α β : Type*} (X : α → α → K) (Y : β → β → K) : α × β → α × β → K :=
  fun p q => X p.1 q.1 * Y p.2 q.2

variable {α β : Type*} [Fintype α] [Fintype β]

theorem kmul_kron (A C : α → α → K) (B D : β → β → K) :
    kmul (kron A B) (kron C D) = kron (kmul A C) (kmul B D) := by
  funext p q
  simp only [kmul, kron, Fintype.sum_prod_type, sum_mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring

omit [Fintype α] [Fintype β] in
theorem kron_sub (A A' : α → α → K) (B : β → β → K) :
    kron (A - A') B = kron A B - kron A' B := by
  funext p q; simp only [kron, Pi.sub_apply, sub_mul]

omit [Fintype α] [Fintype β] in
theorem kron_add (A A' : α → α → K) (B : β → β → K) :
    kron (A + A') B = kron A B + kron A' B := by
  funext p q; simp only [kron, Pi.add_apply, add_mul]

omit [Fintype α] [Fintype β] in
theorem kron_zero (B : β → β → K) : kron (0 : α → α → K) B = 0 := by
  funext p q; simp only [kron, Pi.zero_apply, zero_mul]

omit [Fintype α] [Fintype β] in
theorem kron_smul_kone [DecidableEq α] [DecidableEq β] (c : K) :
    kron (c • (kone : α → α → K)) (kone : β → β → K) = c • kone := by
  funext p q
  obtain ⟨i, k⟩ := p; obtain ⟨j, l⟩ := q
  simp only [kron, kone, Pi.smul_apply, smul_eq_mul, Prod.mk.injEq]
  by_cases h1 : i = j <;> by_cases h2 : k = l <;> simp [h1, h2, smul_eq_mul]

theorem kmul_kone_kone [DecidableEq β] : kmul (kone : β → β → K) kone = kone := by
  funext x z; simp [kmul, kone]

end Kernels

variable {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]

/-- **Factorized half-monodromy keeps the quadratic.** If `(m − c)(m + d) = 0` on the pair, then
`(m ⊗ 1 − c)(m ⊗ 1 + d) = 0` on the pair tensored with the spectators. -/
theorem kron_one_quad (m : α → α → K) (c d : K)
    (h : kmul (m - c • kone) (m + d • kone) = 0) :
    kmul (kron m (kone : β → β → K) - c • kone) (kron m (kone : β → β → K) + d • kone) = 0 := by
  rw [← kron_smul_kone (β := β) c, ← kron_smul_kone (β := β) d, ← kron_sub, ← kron_add,
    kmul_kron, h, kmul_kone_kone, kron_zero]

/-- **Commuting with every spectator operator means pair-local.** If `R` on pair ⊗ spectators
commutes with `1 ⊗ M` for every spectator kernel `M`, then `R = X ⊗ 1` for some `X`. -/
theorem eq_kron_one_of_commute [Nonempty β] (R : α × β → α × β → K)
    (h : ∀ M : β → β → K, kmul R (kron kone M) = kmul (kron kone M) R) :
    ∃ X : α → α → K, R = kron X (kone : β → β → K) := by
  obtain ⟨b₀⟩ := (inferInstance : Nonempty β)
  -- entry form of the hypothesis for the elementary kernel `M = E_{pr}`
  have key : ∀ (p r : β) (i j : α) (k l : β),
      (if l = r then R (i, k) (j, p) else 0) = (if k = p then R (i, r) (j, l) else 0) := by
    intro p r i j k l
    have := congrFun (congrFun (h (fun x y => if x = p ∧ y = r then 1 else 0)) (i, k)) (j, l)
    simp only [kmul, kron, kone, Fintype.sum_prod_type] at this
    simpa [ite_and, Finset.sum_ite_eq, Finset.sum_ite_eq', mul_ite, ite_mul, eq_comm] using this
  refine ⟨fun i j => R (i, b₀) (j, b₀), ?_⟩
  funext p q
  obtain ⟨i, k⟩ := p; obtain ⟨j, l⟩ := q
  simp only [kron, kone, mul_ite, mul_one, mul_zero]
  by_cases hkl : k = l
  · subst hkl
    simp only [if_true]
    simpa using key k b₀ i j k b₀
  · rw [if_neg hkl]
    simpa [hkl] using key l l i j k l

omit [DecidableEq α] in
/-- `X ⊗ 1` and `Y ⊗ 1` commute only if `X` and `Y` do (the spectator factor is nonempty). -/
theorem commute_of_kron_one [Nonempty β] {X Y : α → α → K}
    (h : kmul (kron X (kone : β → β → K)) (kron Y kone) =
      kmul (kron Y (kone : β → β → K)) (kron X kone)) :
    kmul X Y = kmul Y X := by
  obtain ⟨b₀⟩ := (inferInstance : Nonempty β)
  rw [kmul_kron, kmul_kron, kmul_kone_kone] at h
  funext i j
  have := congrFun (congrFun h (i, b₀)) (j, b₀)
  simpa [kron, kone] using this

/-- **The open input `PairLocalResidue`, from commutation alone.** Let `R` act on
pair ⊗ spectators. If it commutes with every spectator operator `1 ⊗ M` and with `G t ⊗ 1` for a
family `G` of pair operators, then `R = X ⊗ 1` with `X` commuting with every `G t`. With `G` the
pair generators `Δ(E_ab)` (`LagrangianKZ.coprodE`) this is exactly the field `pair_local` of
`QOU.Mass.TripleCollision.PairLocalResidue`. -/
theorem pair_local_of_commute [Nonempty β] {ι : Type*} (G : ι → α → α → K)
    (R : α × β → α × β → K)
    (hspec : ∀ M : β → β → K, kmul R (kron kone M) = kmul (kron kone M) R)
    (hG : ∀ t, kmul R (kron (G t) (kone : β → β → K)) = kmul (kron (G t) kone) R) :
    ∃ X : α → α → K, R = kron X (kone : β → β → K) ∧ ∀ t, kmul X (G t) = kmul (G t) X := by
  obtain ⟨X, hX⟩ := eq_kron_one_of_commute R hspec
  refine ⟨X, hX, fun t => commute_of_kron_one (β := β) ?_⟩
  rw [← hX]; exact hG t

end QOU.MassTheory.BridgeAClusterFactorization
