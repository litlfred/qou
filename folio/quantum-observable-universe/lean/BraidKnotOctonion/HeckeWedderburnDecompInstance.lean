import BraidKnotOctonion.Wedderburn
import BraidKnotOctonion.MarkovTraceEveryStrandCount
import BraidKnotOctonion.HeckeWedderburnAnyChar
import BraidKnotOctonion.IdentityIHLFBridge
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# The Wedderburn decomposition of `H_n(q)`, as an instance

`QOU.Hecke.WedderburnDecomp n q A` asks for the central idempotents `π_λ` of the Hecke algebra
indexed by the partitions of `n`, the block representations `ρ_λ` of size the number of standard
tableaux, the weights `y_λ` of the Markov trace, and rank `n!`. `wedderburnDecomp` gives it for the
presented algebra `H_n(q)`, `n ≥ 1`, over every field in which `q ≠ 0` is not a root of unity, with
the Ocneanu trace of any parameter `z`:

* `ρ_λ` is the seminormal representation and `π_λ` the preimage of the identity of the block `λ`
  under `heckeWedderburnF`;
* `y_λ` is `ocneanuWeight q z λ`;
* the finite set of partitions is all of them.

So the class is inhabited by the algebra it describes, and its consequences hold for `H_n(q)`:
`markovTrace_eq_sum_characters` is `tr(x) = Σ_λ y_λ χ^λ(x)`.

## Base ring (§7c)

Any field, of any characteristic, as for `heckeWedderburnF`.

-- Ref: [mathas1999] Corollary 3.40; [wenzl1988]; [jones1987].
-/

set_option autoImplicit false

namespace QOU.Hecke

open QOU.SchurWeyl QOU.Mathlib SeminormalRep

universe u

/-- The two ways to write a partition: a multiset of positive parts, or a sorted list. -/
def partitionEquiv (n : ℕ) : Partition n ≃ Nat.Partition n where
  toFun l := ⟨l.parts, fun h => l.positive _ h, by simpa using l.sum_eq⟩
  invFun p := ⟨p.parts.sort (· ≥ ·), by rw [← Multiset.sum_coe, Multiset.sort_eq, p.parts_sum],
    fun _ h => p.parts_pos ((Multiset.mem_sort _).1 h), Multiset.pairwise_sort _ _⟩
  left_inv l := Partition.ext (by
    show (Multiset.sort (l.parts : Multiset ℕ) (· ≥ ·)) = l.parts
    rw [Multiset.coe_sort]
    exact List.mergeSort_eq_self _ (by simpa using l.decreasing))
  right_inv p := Nat.Partition.ext (Multiset.sort_eq _ _)

/-- The Young diagram of a partition. -/
def shape {n : ℕ} (l : Partition n) : YoungDiagram := partitionShape (partitionEquiv n l)

theorem shape_card {n : ℕ} (l : Partition n) : (shape l).cells.card = n := partitionShape_card _

theorem card_tableaux {n : ℕ} (l : Partition n) :
    Nat.card (StandardYoungTableau (shape l)) = blockDim l := by
  rw [← numStandardYoungTableaux_eq_natCard]
  refine (QOU.Mathlib.dimSYT_eq_dimHLF (partitionEquiv n l)).trans ?_
  exact congrArg (QOU.BraidKnot.IdentityI.dimHLF ·)
    (congrArg Partition.parts ((partitionEquiv n).symm_apply_apply l))

/-- There are finitely many partitions of `n`. -/
noncomputable instance instFintypePartition (n : ℕ) : Fintype (Partition n) := Fintype.ofEquiv _ (partitionEquiv n).symm

section

variable {K : Type u} [Field K] (q : K) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
  (hgen : ∀ k : ℤ, k ≠ 0 → (q ^ 2) ^ k ≠ 1) (z : K) (m : ℕ)

/-- The block representation of `H_{m+1}(q)` on `K^{f^λ}`: the seminormal representation, with the
standard tableaux of shape `λ` numbered from `0` to `f^λ - 1`. -/
noncomputable def blockRep (l : Partition (m + 1)) :
    Hecke K q q⁻¹ m →ₐ[K] Module.End K (Fin (blockDim l) → K) :=
  ((LinearMap.toMatrixAlgEquiv' (R := K) (n := StandardYoungTableau (shape l))).symm.trans
      (LinearEquiv.conjAlgEquiv K (LinearEquiv.funCongrLeft K K
        (Finite.equivFinOfCardEq (card_tableaux l)).symm))).toAlgHom.comp
    (seminormalRep q hq0 hq2 m (shape_card l))

/-- The character of the block `λ` is the seminormal character. -/
theorem trace_blockRep (l : Partition (m + 1)) (x : Hecke K q q⁻¹ m) :
    LinearMap.trace K _ (blockRep q hq0 hq2 m l x)
      = (seminormalRep q hq0 hq2 m (shape_card l) x).trace := by
  refine (LinearMap.trace_conj' _ (LinearEquiv.funCongrLeft K K
    (Finite.equivFinOfCardEq (card_tableaux l)).symm)).trans ?_
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basisFun K _)]
  exact congrArg _ (LinearMap.toMatrix'_toLin' _)

/-- The central idempotent `π_λ`: the element whose image is the identity in the block `λ` and zero
in every other block. -/
noncomputable def blockIdempotent (l : Partition (m + 1)) : Hecke K q q⁻¹ m :=
  (AnyChar.heckeWedderburnF q hq0 hq2 m).symm (Pi.single (partitionEquiv (m + 1) l) 1)

theorem heckeProductF_blockIdempotent (l : Partition (m + 1)) :
    AnyChar.heckeWedderburnF q hq0 hq2 m (blockIdempotent q hq0 hq2 m l)
      = Pi.single (partitionEquiv (m + 1) l) 1 :=
  AlgEquiv.apply_symm_apply _ _

/-- `π_λ` acts as the identity on the seminormal module of `λ` and as zero on the others. -/
theorem seminormalRep_blockIdempotent (l : Partition (m + 1))
    (ν : {ν : YoungDiagram // ν.cells.card = m + 1}) :
    seminormalRep q hq0 hq2 m ν.2 (blockIdempotent q hq0 hq2 m l)
      = if ν = ⟨shape l, shape_card l⟩ then 1 else 0 := by
  obtain ⟨p, rfl⟩ := (partitionShapeEquiv (m + 1)).surjective ν
  refine (congrFun (heckeProductF_blockIdempotent q hq0 hq2 m l) p).trans ?_
  by_cases h : p = partitionEquiv (m + 1) l
  · subst h
    rw [Pi.single_eq_same]; exact (if_pos rfl).symm
  · rw [Pi.single_eq_of_ne h, if_neg]
    · rfl
    intro e
    apply h
    apply partitionShape_injective
    have := congrArg Subtype.val e
    exact this

/-- The trace of an endomorphism of `K^d` is the trace of its table of entries. -/
theorem trace_toMatrix {d : ℕ} (f : Module.End K (Fin d → K)) :
    LinearMap.trace K _ f = (LinearMap.toMatrixAlgEquiv' f).trace :=
  LinearMap.trace_eq_matrix_trace K (Pi.basisFun K _) f

/-- **The trace on a block**: `tr(x π_λ) = y_λ χ^λ(x)`, for the weights `w` of any weighted trace. -/
theorem wtraceW_mul_blockIdempotent (w : YoungDiagram → K) (l : Partition (m + 1))
    (x : Hecke K q q⁻¹ m) :
    wtraceW q hq0 hq2 w m (x * blockIdempotent q hq0 hq2 m l)
      = w (shape l) * LinearMap.trace K _ (blockRep q hq0 hq2 m l x) := by
  rw [wtraceW_apply, trace_blockRep,
    Finset.sum_eq_single (⟨shape l, shape_card l⟩ : {ν : YoungDiagram // ν.cells.card = m + 1})]
  · rw [map_mul, seminormalRep_blockIdempotent, if_pos rfl, mul_one]
  · intro ν _ h
    rw [map_mul, seminormalRep_blockIdempotent, if_neg h, mul_zero]
    simp
  · exact fun h => absurd (Finset.mem_univ _) h

/-- **The Wedderburn decomposition of `H_{m+1}(q)`**, with the Ocneanu trace of parameter `z`. -/
noncomputable def wedderburnDecomp :
    @WedderburnDecomp K (m + 1) q (Hecke K q q⁻¹ (m + 1 - 1)) _ _ _ _
      (MarkovTraceEveryStrandCount.heckeAlgebraOf (mul_inv_cancel₀ hq0) (m + 1))
      (MarkovTraceEveryStrandCount.ocneanuMarkovTraceAllN q hq0 hq2 hgen z (m + 1)) :=
  letI := MarkovTraceEveryStrandCount.heckeAlgebraOf (K := K) (mul_inv_cancel₀ hq0) (m + 1)
  letI := MarkovTraceEveryStrandCount.ocneanuMarkovTraceAllN q hq0 hq2 hgen z (m + 1)
  { pi_lambda := blockIdempotent q hq0 hq2 m
    idempotent := fun l => by
      apply (AnyChar.heckeWedderburnF q hq0 hq2 m).injective
      rw [map_mul]
      simp only [heckeProductF_blockIdempotent, ← Pi.single_mul, mul_one]
    orthogonal := fun l k h => by
      have hne : partitionEquiv (m + 1) k ≠ partitionEquiv (m + 1) l := fun e =>
        h (congrArg Partition.parts ((partitionEquiv (m + 1)).injective e)).symm
      apply (AnyChar.heckeWedderburnF q hq0 hq2 m).injective
      rw [map_mul, map_zero]
      simp only [heckeProductF_blockIdempotent]
      funext μ
      by_cases e : μ = partitionEquiv (m + 1) l
      · subst e
        rw [Pi.mul_apply, Pi.single_eq_of_ne hne.symm, mul_zero, Pi.zero_apply]
      · rw [Pi.mul_apply, Pi.single_eq_of_ne e, zero_mul, Pi.zero_apply]
    central := fun l a => by
      apply (AnyChar.heckeWedderburnF q hq0 hq2 m).injective
      rw [map_mul, map_mul]
      simp only [heckeProductF_blockIdempotent]
      funext μ
      by_cases e : μ = partitionEquiv (m + 1) l
      · subst e
        rw [Pi.mul_apply, Pi.mul_apply, Pi.single_eq_same, one_mul, mul_one]
      · rw [Pi.mul_apply, Pi.mul_apply, Pi.single_eq_of_ne e, zero_mul, mul_zero]
    y_lambda := fun l => ocneanuWeight q z (shape l)
    all_parts := Finset.univ
    complete := by
      apply (AnyChar.heckeWedderburnF q hq0 hq2 m).injective
      rw [map_sum, map_one]
      simp only [heckeProductF_blockIdempotent]
      rw [Equiv.sum_comp (partitionEquiv (m + 1)) (fun p => Pi.single p 1)]
      exact Finset.univ_sum_single 1
    rho := fun l => LinearMap.toMatrixAlgEquiv'.toAlgHom.comp (blockRep q hq0 hq2 m l)
    block_scaling := fun x l => by
      refine Eq.trans ?_ ((wtraceW_mul_blockIdempotent q hq0 hq2 m (ocneanuWeight q z) l x).trans
        (congrArg _ (trace_toMatrix _)))
      exact LinearMap.congr_fun (congrFun (ocneanuMarkovTraceEveryZ_tr q hq0 hq2 hgen z) m) _
    full_rank := ⟨inferInstanceAs (Module.Free K (Hecke K q q⁻¹ m)),
      AnyChar.finrank_hecke_eq_factorialF q hq0 hq2 m⟩ }

/-- **The Markov trace is the weighted sum of the block characters**: `tr(x) = Σ_λ y_λ χ^λ(x)`, the
sum over the partitions of `m + 1`, with `y_λ` the Ocneanu weight of `λ`. -/
theorem markovTrace_eq_sum_characters (x : Hecke K q q⁻¹ m) :
    (MarkovTraceEveryStrandCount.ocneanuMarkovTraceAllN q hq0 hq2 hgen z (m + 1)).trace x
      = ∑ l : Partition (m + 1),
          ocneanuWeight q z (shape l) * LinearMap.trace K _ (blockRep q hq0 hq2 m l x) :=
  (@WedderburnDecomp.trace_decomposition K (m + 1) q (Hecke K q q⁻¹ (m + 1 - 1)) _ _ _ _
    (MarkovTraceEveryStrandCount.heckeAlgebraOf (mul_inv_cancel₀ hq0) (m + 1))
    (MarkovTraceEveryStrandCount.ocneanuMarkovTraceAllN q hq0 hq2 hgen z (m + 1))
    (wedderburnDecomp q hq0 hq2 hgen z m) x).trans
    (Finset.sum_congr rfl fun _ _ => congrArg _ (trace_toMatrix _).symm)

end

end QOU.Hecke
