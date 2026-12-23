import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ
import BraidKnotOctonion.SchenstedPartitionShape
import HeckeTemperleyLieb.QSchurWeyl

/-!
# QOU.SchurWeyl.HeckeWedderburnDataGeneral — `HeckeWedderburnData` at every `n`

`HeckeWedderburnData` (`QSchurWeyl.lean`) is a partition-indexed Wedderburn isomorphism of
`H_{n+1}(q)` together with a trace equal to the weighted character sum `Σ_λ w_λ χ_λ`. This file
builds it for every `n`, over every field of characteristic zero, at every nonzero `q` that is not
a root of unity.

* `heckeWedderburnDataOfWeights`: for an arbitrary weight family `w`, with the functional
  `Σ_λ w_λ χ_λ`. Here the weights are an input and `markov_eq` holds by definition; the functional
  is a trace, but not a Markov trace in general.
* `markovWedderburnData`: for **any** Markov trace on the tower `H_1(q) ⊂ H_2(q) ⊂ …`,
  with any parameter `z`. The functional is the given trace, and the weights are the Ocneanu
  weights `w_λ(q, z)`, a product over the cells of `λ`. The character formula `markov_eq` is then
  a theorem: the seminormal trace with these weights satisfies the Markov property, and a Markov
  trace is determined by `z`.
* `markovTrace_eq_sum_character`: the same formula written out,
  `tr(x) = Σ_{λ ⊢ n+1} w_λ(q, z) · tr(ρ_λ(x))`.
* `ocneanuWedderburnData`: the case of Ocneanu's trace, which exists at every `z`.

The Wedderburn isomorphism is Hoefsmit's seminormal form (`heckeWedderburn`), with each block
reindexed from standard tableaux to `Fin d_λ`.

LaTeX label: `def:hecke-wedderburn-data-general`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau partitionShape partitionShapeEquiv)
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeCoset

variable {K : Type*} [Field K] [CharZero K]

/-- Reindex every block from its `SYT` index to `Fin d_λ`, the shape `HeckeWedderburnData` wants. -/
noncomputable def blockFinReindex (n : ℕ) :
    (∀ lam : Partition (n + 1),
        Matrix (StandardYoungTableau (partitionShape lam))
          (StandardYoungTableau (partitionShape lam)) K)
      ≃ₐ[K] (∀ lam : Partition (n + 1),
        Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K) :=
  AlgEquiv.piCongrRight fun lam =>
    Matrix.reindexAlgEquiv K K (Fintype.equivFin (StandardYoungTableau (partitionShape lam)))

/-- The Wedderburn isomorphism in `HeckeWedderburnData`'s indexing. -/
noncomputable def heckeWedderburnFin (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Hecke K q q⁻¹ n ≃ₐ[K]
      (∀ lam : Partition (n + 1), Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) K) :=
  (heckeWedderburn q hq0 hq2 n).trans (blockFinReindex n)

/-- The trace of the `λ`-block is the character of the seminormal representation of shape `λ`. -/
theorem trace_heckeWedderburnFin (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (x : Hecke K q q⁻¹ n)
    (lam : Partition (n + 1)) :
    (heckeWedderburnFin q hq0 hq2 n x lam).trace
      = (seminormalRep q hq0 hq2 n (partitionShapeEquiv (n + 1) lam).2 x).trace :=
  Equiv.sum_comp (Fintype.equivFin (StandardYoungTableau (partitionShape lam))).symm
    fun T => heckeWedderburn q hq0 hq2 n x lam T T

/-- **`HeckeWedderburnData` for `H_{n+1}(q)` with an arbitrary weight family.** `markov_eq` is true
by definition. -/
noncomputable def heckeWedderburnDataOfWeights (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) (w : Partition (n + 1) → K) :
    HeckeWedderburnData K (Partition (n + 1)) (Hecke K q q⁻¹ n) where
  dim := dLambda
  weight := w
  iso := heckeWedderburnFin q hq0 hq2 n
  markov := fun h => ∑ l, w l * ((heckeWedderburnFin q hq0 hq2 n h) l).trace
  markov_eq := fun _ => rfl

/-- **Every Markov trace is the Ocneanu-weighted sum of the irreducible characters**, for every
parameter `z` and every `n`. -/
theorem markovTrace_eq_sum_character {q z : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (T : MarkovTraceFamily K q q⁻¹ z) (n : ℕ)
    (x : Hecke K q q⁻¹ n) :
    T.tr n x = ∑ lam : Partition (n + 1), ocneanuWeight q z (partitionShape lam)
      * (heckeWedderburnFin q hq0 hq2 n x lam).trace := by
  rw [eq_ocneanuWtrace_of_markov q hq0 hq2
    (fun _ hk => GenericParameter.zpow_ne_one (GenericParameter.pow_notRootOfUnity hq2 two_pos) hk) z T n x]
  refine (Equiv.sum_comp (partitionShapeEquiv (n + 1)) fun ν =>
    ocneanuWeight q z ν.1 * (seminormalRep q hq0 hq2 n ν.2 x).trace).symm.trans ?_
  exact Finset.sum_congr rfl fun lam _ => by rw [trace_heckeWedderburnFin]; rfl

/-- **`HeckeWedderburnData` of a Markov trace on `H_{n+1}(q)`**: the functional is the trace, the
weights are the Ocneanu weights. -/
noncomputable def markovWedderburnData {q z : K} (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (T : MarkovTraceFamily K q q⁻¹ z) (n : ℕ) :
    HeckeWedderburnData K (Partition (n + 1)) (Hecke K q q⁻¹ n) where
  dim := dLambda
  weight := fun lam => ocneanuWeight q z (partitionShape lam)
  iso := heckeWedderburnFin q hq0 hq2 n
  markov := T.tr n
  markov_eq := markovTrace_eq_sum_character hq0 hq2 T n

/-- **The data of Ocneanu's trace**, at every parameter `z` and every `n`. -/
noncomputable def ocneanuWedderburnData (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (z : K) (n : ℕ) :
    HeckeWedderburnData K (Partition (n + 1)) (Hecke K q q⁻¹ n) :=
  markovWedderburnData hq0 hq2 (ocneanuMarkovTraceEveryZ q hq0 hq2
    (fun _ hk => GenericParameter.zpow_ne_one (GenericParameter.pow_notRootOfUnity hq2 two_pos) hk) z) n

end QOU.SchurWeyl
