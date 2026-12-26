import BraidKnotOctonion.HeckeWedderburnGeneral
import BraidKnotOctonion.OcneanuRingTransfer
import BraidKnotOctonion.SchenstedPartitionShape
import HeckeTemperleyLieb.QSchurWeyl

/-!
# QOU.SchurWeyl.HeckeWedderburnDataGeneral — `HeckeWedderburnData` at every `n`

`HeckeWedderburnData` (`QSchurWeyl.lean`) is a partition-indexed Wedderburn isomorphism of
`H_{n+1}(q)` together with a trace equal to the weighted character sum `Σ_λ w_λ χ_λ`. This file
builds it for every `n` over a commutative ring `R`. The hypotheses on `q` are that it is a unit,
that every `1 − q^m`, `m ≠ 0`, is a unit, and that the content power sums
`Σ_{c ∈ λ} q^{2m c}` of two different partitions differ by a unit for some `m`. Over a field of
characteristic zero they say that `q ≠ 0` is not a root of unity (`contentPowSumR_separates`,
`GenericParameter.notRootOfUnity_iff_genericUnits`).

* `heckeWedderburnDataOfWeights`: for an arbitrary weight family `w`, with the functional
  `Σ_λ w_λ χ_λ`. Here the weights are an input and `markov_eq` holds by definition; the functional
  is a trace, but not a Markov trace in general.
* `markovWedderburnData`: for **any** Markov trace on the tower `H_1(q) ⊂ H_2(q) ⊂ …`,
  with any parameter `z`. The functional is the given trace, and the weights are the Ocneanu
  weights `w_λ(q, z)`, a product over the cells of `λ`. The character formula `markov_eq` is then
  a theorem: the seminormal trace with these weights satisfies the Markov property, and a Markov
  trace is determined by `z`.
* `markovTrace_eq_sum_character`: the same formula written out,
  `tr(x) = Σ_{λ ⊢ n+1} w_λ(q, z) · tr(ρ_λ(x))`. It does not need the separation hypothesis.
* `ocneanuWedderburnData`: the case of Ocneanu's trace, which exists at every `z`.

The Wedderburn isomorphism is Hoefsmit's seminormal form (`heckeWedderburnOf`), with each block
reindexed from standard tableaux to `Fin d_λ`.

LaTeX label: `def:hecke-wedderburn-data-general`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau partitionShape partitionShapeEquiv)
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeCoset

variable {R : Type*} [CommRing R]

/-- Reindex every block from its `SYT` index to `Fin d_λ`, the shape `HeckeWedderburnData` wants. -/
noncomputable def blockFinReindex (n : ℕ) :
    (∀ lam : Partition (n + 1),
        Matrix (StandardYoungTableau (partitionShape lam))
          (StandardYoungTableau (partitionShape lam)) R)
      ≃ₐ[R] (∀ lam : Partition (n + 1),
        Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) R) :=
  AlgEquiv.piCongrRight fun lam =>
    Matrix.reindexAlgEquiv R R (Fintype.equivFin (StandardYoungTableau (partitionShape lam)))

/-- **Every Markov trace is the Ocneanu-weighted sum of the irreducible characters**, for every
parameter `z` and every `n`. -/
theorem markovTrace_eq_sum_character {q qi z : R} (hqi : q * qi = 1)
    (hg : GenericParameter.GenericUnits q) (T : MarkovTraceFamily R q qi z) (n : ℕ)
    (x : Hecke R q qi n) :
    T.tr n x = ∑ lam : Partition (n + 1), ocneanuWeight q z (partitionShape lam)
      * (heckeProductOf q qi hqi hg n x lam).trace := by
  rw [OcneanuRingTransfer.eq_ocneanuWtraceOf_of_markov q qi hqi hg T n x]
  exact (Equiv.sum_comp (partitionShapeEquiv (n + 1)) fun ν =>
    ocneanuWeight q z ν.1 * (seminormalRepOf q qi hqi hg n ν.2 x).trace).symm

section Data

variable {q qi : R} (hqi : q * qi = 1) (hg : GenericParameter.GenericUnits q) (n : ℕ)
  (hsep : ∀ lam lam' : Partition (n + 1), lam ≠ lam' →
    ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m))

/-- The Wedderburn isomorphism in `HeckeWedderburnData`'s indexing. -/
noncomputable def heckeWedderburnFin :
    Hecke R q qi n ≃ₐ[R]
      (∀ lam : Partition (n + 1), Matrix (Fin (dLambda lam)) (Fin (dLambda lam)) R) :=
  (heckeWedderburnOf q qi hqi hg n hsep).trans (blockFinReindex n)

/-- The trace of the `λ`-block is the character of the seminormal representation of shape `λ`. -/
theorem trace_heckeWedderburnFin (x : Hecke R q qi n) (lam : Partition (n + 1)) :
    (heckeWedderburnFin hqi hg n hsep x lam).trace = (heckeProductOf q qi hqi hg n x lam).trace :=
  Equiv.sum_comp (Fintype.equivFin (StandardYoungTableau (partitionShape lam))).symm
    fun T => heckeProductOf q qi hqi hg n x lam T T

/-- **`HeckeWedderburnData` for `H_{n+1}(q)` with an arbitrary weight family.** `markov_eq` is true
by definition. -/
noncomputable def heckeWedderburnDataOfWeights (w : Partition (n + 1) → R) :
    HeckeWedderburnData R (Partition (n + 1)) (Hecke R q qi n) where
  dim := dLambda
  weight := w
  iso := heckeWedderburnFin hqi hg n hsep
  markov := fun h => ∑ l, w l * ((heckeWedderburnFin hqi hg n hsep h) l).trace
  markov_eq := fun _ => rfl

/-- **`HeckeWedderburnData` of a Markov trace on `H_{n+1}(q)`**: the functional is the trace, the
weights are the Ocneanu weights. -/
noncomputable def markovWedderburnData {z : R} (T : MarkovTraceFamily R q qi z) :
    HeckeWedderburnData R (Partition (n + 1)) (Hecke R q qi n) where
  dim := dLambda
  weight := fun lam => ocneanuWeight q z (partitionShape lam)
  iso := heckeWedderburnFin hqi hg n hsep
  markov := T.tr n
  markov_eq := fun x => by
    rw [markovTrace_eq_sum_character hqi hg T n x]
    exact Finset.sum_congr rfl fun lam _ => by rw [trace_heckeWedderburnFin]

/-- **The data of Ocneanu's trace**, at every parameter `z` and every `n`. -/
noncomputable def ocneanuWedderburnData (z : R) :
    HeckeWedderburnData R (Partition (n + 1)) (Hecke R q qi n) :=
  markovWedderburnData hqi hg n hsep (OcneanuRingTransfer.ocneanuMarkovTraceOf q qi hqi hg z)

end Data

/-- The hypotheses hold over `ℚ` at every nonzero `q` other than a root of unity. -/
noncomputable example (q z : ℚ) (hq0 : q ≠ 0) (hq : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    HeckeWedderburnData ℚ (Partition (n + 1)) (Hecke ℚ q q⁻¹ n) :=
  ocneanuWedderburnData (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq) n
    (contentPowSumR_separates q hq0 hq n) z

end QOU.SchurWeyl
