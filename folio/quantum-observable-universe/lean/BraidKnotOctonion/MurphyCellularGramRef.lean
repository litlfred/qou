import BraidKnotOctonion.MurphyCellularGram

/-!
# The Gram form at the reference tableau is the Poincaré polynomial of the Young subgroup

Bean `qou-img9`, plan §7 step 2b (owner card 2026-12-15, option A, the link of the cell module
to the Specht module): the first value of the Gram form of `S^λ`.

Let `S_λ` be the Young subgroup of the row shape `λ` and `x_λ = Σ_{w ∈ S_λ} T_w`.

* `xComp_mul_xComp`: `x_λ · x_λ = P_λ(q) · x_λ` with `P_λ(q) = Σ_{w ∈ S_λ} q^{ℓ(w)}`, the
  Poincaré polynomial of `S_λ`. Each `x_λ T_w` with `w ∈ S_λ` is `q^{ℓ(w)} x_λ`
  (`CompositionEigenPower.xComp_mul_Tw_of_mem`), and `x_λ · x_λ` is the sum of these.
* `kappa_xComp`: `κ(x_λ) = 1`, since `x_λ = m_{t^λ t^λ}` is the Murphy basis vector at which `κ`
  reads.
* `gram_ref`: hence `⟨m_{t^λ t^λ}, m_{t^λ t^λ}⟩ = P_λ(q)`.

`P_λ(q) = ∏_i [λ_i]_q!`, with `[k]_q! = ∏_{j ≤ k} (1 + q + ⋯ + q^{j−1})`. It is nonzero
whenever no `1 + q + ⋯ + q^{j−1}`, for `j ≤ λ_1`, vanishes: for every `q` that is not a
nontrivial root of unity of order at most `λ_1`, in characteristic `0`. There the Gram form is
nonzero, so `rad S^λ ≠ S^λ`. That is the first input to the simplicity of `S^λ` at generic `q`.

Ring-first: any commutative ring, `q` a unit.

-- Ref: [mathas1999] Mathas (1999), Lemma 3.2 and §3.4; Dipper–James (1986), §4
-/

namespace QOU.BraidKnot.MurphyGramRef

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing (hstar)
open QOU.BraidKnot.MurphyBasis (murphyBasis)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-- **`x_λ · x_λ = P_λ(q) · x_λ`**, with `P_λ(q) = Σ_{w ∈ S_λ} q^{ℓ(w)}`. -/
theorem xComp_mul_xComp (c : Composition (n + 1)) [DecidablePred (· ∈ youngOfComp c)] :
    xComp K q c * xComp K q c
      = (∑ w ∈ ({w | w ∈ youngOfComp c} : Finset (Perm (Fin (n + 1)))),
          q ^ ((permCoxeterSystem n).length w)) • xComp K q c := by
  conv_lhs => rw [show xComp K q c * xComp K q c
      = xComp K q c * QOU.BraidKnot.HeckeMurphy.murphySum K q n
          ({w | w ∈ youngOfComp c} : Finset (Perm (Fin (n + 1)))) from rfl]
  rw [QOU.BraidKnot.HeckeMurphy.murphySum, Finset.mul_sum, Finset.sum_smul]
  refine Finset.sum_congr rfl fun w hw => ?_
  exact QOU.BraidKnot.CompositionEigenPower.xComp_mul_Tw_of_mem K q c
    (by simpa using hw)

variable [Invertible q]

/-- `x_λ` is the Murphy basis vector `m_{t^λ t^λ}`. -/
theorem murphyBasis_refIdx (p : Nat.Partition (n + 1)) :
    murphyBasis (n := n) K q (refIdx p) = xComp K q (rowComp (shape p).1 (shape p).2) := by
  rw [refIdx, murphyBasis_cellIndex]
  have e : QOU.BraidKnot.toBraidKnotSYT (refSYT p)
      = QOU.BraidKnot.MurphyBasis.tableauToSYT (QOU.BraidKnot.TableauPerm.refTab _)
          QOU.BraidKnot.DescentNodeExists.isStandard_refTab :=
    (QOU.BraidKnot.sytEquiv _).symm_apply_apply _
  rw [e, QOU.BraidKnot.MurphyBasis.sytToTableau_tableauToSYT, D_refTab, Tw_one,
    QOU.BraidKnot.HeckeStarRing.hstar_one, one_mul]

/-- **`κ(x_λ) = 1`.** -/
theorem kappa_xComp (p : Nat.Partition (n + 1)) :
    kappa K q p (xComp K q (rowComp (shape p).1 (shape p).2)) = 1 := by
  rw [← murphyBasis_refIdx, kappa, Module.Basis.coord_apply, Module.Basis.repr_self,
    Finsupp.single_eq_same]

/-- **The Gram form at the reference tableau is the Poincaré polynomial of the Young subgroup**:
`⟨m_{t^λ t^λ}, m_{t^λ t^λ}⟩ = Σ_{w ∈ S_λ} q^{ℓ(w)}`. -/
theorem gram_ref (p : Nat.Partition (n + 1)) :
    gram K q p (cellBasis K q p (refSYT p)) (cellBasis K q p (refSYT p))
      = ∑ w ∈ ({w | w ∈ youngOfComp (rowComp (shape p).1 (shape p).2)} :
            Finset (Perm (Fin (n + 1)))),
          q ^ ((permCoxeterSystem n).length w) := by
  rw [gram_apply K q p _ _ (cellBasis_apply K q p _) (cellBasis_apply K q p _)]
  rw [show cellIndex p (refSYT p) = refIdx p from rfl, murphyBasis_refIdx,
    QOU.BraidKnot.MurphySpanning.hstar_xComp, xComp_mul_xComp, map_smul, kappa_xComp,
    smul_eq_mul, mul_one]

end QOU.BraidKnot.MurphyGramRef
