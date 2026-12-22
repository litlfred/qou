import BraidKnotOctonion.SchenstedPartitionShape
import BraidKnotOctonion.HeckeProductSurjective
import HeckeTemperleyLieb.SeminormalCornerTrace

/-!
# Restricting a seminormal character to a smaller Hecke algebra

For `y ∈ H_{m+1}(q)` included into `H_{m+j+1}(q)` (`heckeInclIter`), the trace of `y` on the
seminormal module `V_μ`, `|μ| = m + j + 1`, is a sum of traces on the level-`m+1` modules:

  `tr_{V_μ}(y) = Σ_{λ ⊢ m+1} f^{μ/λ} · tr_{V_λ}(y)`,

where `f^{μ/λ}` (`skewCount λ μ`) counts the chains `λ = μ₀ ⊂ μ₁ ⊂ ⋯ ⊂ μ_j = μ` of single-cell
additions, i.e. the standard tableaux of skew shape `μ/λ` (`trace_seminormalRepEndOf_heckeInclIter`).
The case `m = 2` is the restriction of `ρ_μ` to `H_3`, the branching rule behind
`prop:universal-braid-branching`.

Everything is over a commutative ring `K` with `q * qi = 1` and `GenericUnits q`, the hypotheses
of `seminormalRepEndOf`.  The one-step rule (`trace_seminormalRepEndOf_heckeIncl`) is the ring form
of `trace_seminormalRep_heckeIncl`: the tableaux of `μ` are the tableaux of `μ ∖ c` with the largest
entry placed in the corner `c` (`branchEquiv`), and compressing `ρ_μ(ι y)` to that block is
`ρ_{μ∖c}(y)` (`compress_seminormalRepOf_heckeIncl`).
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau partitionShape IsCornerCell eraseCorner card_eraseCorner
  exists_partitionShape_eq partitionShape_card partitionShape_injective)
open SeminormalRep HeckeInclusion TableauCells

variable {K : Type*} [CommRing K]

/-- `j`-fold inclusion `H_{m+1}(q) → H_{m+j+1}(q)`. -/
noncomputable def heckeInclIter (q qi : K) (m : ℕ) : ∀ j : ℕ, Hecke K q qi m →ₐ[K] Hecke K q qi (m + j)
  | 0 => AlgHom.id K _
  | j + 1 => (heckeIncl K q qi (m + j)).comp (heckeInclIter q qi m j)

/-! ## Counting chains in Young's lattice -/

/-- Equality of Young diagrams is equality of their cell sets. -/
instance instDecidableEqYoungDiagramRestriction : DecidableEq YoungDiagram := fun a b =>
  decidable_of_iff (a.cells = b.cells) YoungDiagram.ext_iff.symm

/-- Chains of corner removals from `μ` down to `ν`, with at most `k` steps. -/
noncomputable def skewChains (ν : YoungDiagram) : ℕ → YoungDiagram → ℕ
  | 0, μ => if μ = ν then 1 else 0
  | k + 1, μ => if μ = ν then 1 else
      ∑ c : {c : ℕ × ℕ // IsCornerCell μ c}, skewChains ν k (eraseCorner μ c.1 c.2)

/-- **The skew count `f^{μ/ν}`**: the number of ways to reach `ν` from `μ` by removing corner
cells one at a time (the standard tableaux of skew shape `μ/ν`). -/
noncomputable def skewCount (ν μ : YoungDiagram) : ℕ := skewChains ν μ.cells.card μ

theorem skewCount_eq_of_card {ν μ : YoungDiagram} {k : ℕ} (hμ : μ.cells.card = k + 1) :
    skewCount ν μ = if μ = ν then 1 else
      ∑ c : {c : ℕ × ℕ // IsCornerCell μ c}, skewCount ν (eraseCorner μ c.1 c.2) := by
  unfold skewCount
  rw [hμ, skewChains]
  refine if_congr Iff.rfl rfl (Finset.sum_congr rfl fun c _ => ?_)
  have := card_eraseCorner μ c.1 c.2
  rw [show (eraseCorner μ c.1 c.2).cells.card = k by omega]

theorem skewCount_self (ν : YoungDiagram) : skewCount ν ν = 1 := by
  unfold skewCount
  cases ν.cells.card <;> simp [skewChains]

theorem skewCount_eq_zero_of_card_lt {ν : YoungDiagram} :
    ∀ (k : ℕ) (μ : YoungDiagram), μ.cells.card = k → k < ν.cells.card → skewCount ν μ = 0 := by
  intro k
  induction k with
  | zero =>
      intro μ hμ hlt
      have hne : μ ≠ ν := fun h => by subst h; omega
      unfold skewCount
      rw [hμ, skewChains, if_neg hne]
  | succ k ih =>
      intro μ hμ hlt
      have hne : μ ≠ ν := fun h => by subst h; omega
      rw [skewCount_eq_of_card hμ, if_neg hne]
      refine Finset.sum_eq_zero fun c _ => ih _ ?_ (by omega)
      have := card_eraseCorner μ c.1 c.2
      omega

/-- Two different diagrams of the same size are joined by no chain. -/
theorem skewCount_eq_zero_of_card_eq_of_ne {ν μ : YoungDiagram}
    (hcard : μ.cells.card = ν.cells.card) (hne : μ ≠ ν) : skewCount ν μ = 0 := by
  rcases h : μ.cells.card with _ | k
  · unfold skewCount; rw [h, skewChains, if_neg hne]
  · rw [skewCount_eq_of_card h, if_neg hne]
    refine Finset.sum_eq_zero fun c _ => skewCount_eq_zero_of_card_lt k _ ?_ (by omega)
    have := card_eraseCorner μ c.1 c.2
    omega

/-! ## The one-step rule over a commutative ring -/

/-- The trace of `seminormalRepEndOf` is the trace of its entry table. -/
theorem trace_seminormalRepEndOf {μ : YoungDiagram} (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    (x : Hecke K q qi n) :
    LinearMap.trace K (StandardYoungTableau μ → K) (seminormalRepEndOf q qi hqi hq2 n hN x)
      = (seminormalRepOf q qi hqi hq2 n hN x).trace := by
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K (StandardYoungTableau μ)),
    LinearMap.toMatrix_eq_toMatrix']
  congr 1
  exact LinearMap.toMatrixAlgEquiv'.apply_symm_apply (seminormalRepOf q qi hqi hq2 n hN x)

/-- **Branching of seminormal characters, ring form**:
`tr_{V_μ}(ι y) = Σ_{c corner of μ} tr_{V_{μ∖c}}(y)`. -/
theorem trace_seminormalRepEndOf_heckeIncl {μ : YoungDiagram} (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) {m : ℕ} (hN : μ.cells.card = m + 2)
    (y : Hecke K q qi m) :
    LinearMap.trace K (StandardYoungTableau μ → K)
        (seminormalRepEndOf q qi hqi hq2 (m + 1) hN (heckeIncl K q qi m y))
      = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c},
          LinearMap.trace K (StandardYoungTableau (eraseCorner μ c.1 c.2) → K)
            (seminormalRepEndOf q qi hqi hq2 m (card_eraseCorner_of_card c.1 c.2 hN) y) := by
  simp only [trace_seminormalRepEndOf]
  have hμ : 0 < μ.cells.card := by omega
  show ∑ T, _ = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c}, ∑ S, _
  rw [← Equiv.sum_comp (branchEquiv (μ := μ) hμ), Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun S _ => ?_
  have hcomp := compress_seminormalRepOf_heckeIncl qi hqi hq2 m hN c.1 c.2
    (card_eraseCorner_of_card c.1 c.2 hN) y
  exact congrArg (fun M => M S S) hcomp

/-! ## Restriction through `j` levels -/

/-- **Restriction of a seminormal character.**  For `y ∈ H_{m+1}(q)` and `|μ| = m + j + 1`,
`tr_{V_μ}(y) = Σ_{λ ⊢ m+1} f^{μ/λ} · tr_{V_λ}(y)`. -/
theorem trace_seminormalRepEndOf_heckeInclIter (q qi : K) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (m : ℕ) (y : Hecke K q qi m) :
    ∀ (j : ℕ) (μ : YoungDiagram) (hN : μ.cells.card = m + j + 1),
      LinearMap.trace K (StandardYoungTableau μ → K)
          (seminormalRepEndOf q qi hqi hq2 (m + j) hN (heckeInclIter q qi m j y))
        = ∑ lam : Nat.Partition (m + 1),
            (skewCount (partitionShape lam) μ : K)
              * LinearMap.trace K (StandardYoungTableau (partitionShape lam) → K)
                  (seminormalRepEndOf q qi hqi hq2 m (partitionShape_card_succ lam) y) := by
  intro j
  induction j with
  | zero =>
      intro μ hN
      obtain ⟨lam0, h0⟩ := exists_partitionShape_eq μ (show μ.cells.card = m + 1 by omega)
      subst h0
      rw [Finset.sum_eq_single lam0]
      · rw [skewCount_self, Nat.cast_one, one_mul]
        rfl
      · intro lam _ hne
        rw [skewCount_eq_zero_of_card_eq_of_ne, Nat.cast_zero, zero_mul]
        · rw [partitionShape_card, partitionShape_card]
        · exact fun h => hne (partitionShape_injective h.symm)
      · intro h; exact absurd (Finset.mem_univ _) h
  | succ j ih =>
      intro μ hN
      have hN' : μ.cells.card = (m + j) + 2 := by omega
      change LinearMap.trace K (StandardYoungTableau μ → K)
          (seminormalRepEndOf q qi hqi hq2 (m + j + 1) hN'
            (heckeIncl K q qi (m + j) (heckeInclIter q qi m j y))) = _
      rw [trace_seminormalRepEndOf_heckeIncl q qi hqi hq2 hN']
      simp only [fun c : {c : ℕ × ℕ // IsCornerCell μ c} =>
        ih (eraseCorner μ c.1 c.2) (card_eraseCorner_of_card c.1 c.2 hN')]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun lam _ => ?_
      rw [← Finset.sum_mul, ← Nat.cast_sum]
      congr 2
      have hne : μ ≠ partitionShape lam := fun h => by
        have := partitionShape_card lam; rw [← h] at this; omega
      rw [skewCount_eq_of_card hN', if_neg hne]

end QOU.SchurWeyl
