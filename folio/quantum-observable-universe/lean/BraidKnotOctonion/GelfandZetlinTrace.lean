/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.IntegralSeminormalJucysMurphy
import BraidKnotOctonion.SpechtCentralC2Scalar
import BraidKnotOctonion.SpechtWedderburnGeneral
import BraidKnotOctonion.SymmetricGroupInclusion
import BraidKnotOctonion.SytContentTuple
import HeckeTemperleyLieb.RegularRepTrace
import MathlibExt.RegTraceMatrix

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Traces of diagonal elements on Specht modules

Every Specht module `S^μ` has a basis indexed by the standard tableaux of `μ` on which each
Jucys–Murphy element acts diagonally, by the content of the cell with the corresponding label
(Okounkov–Vershik). If `z` acts on these bases, for all `μ ⊢ n`, by a function `φ` of the content
vector, then `tr z = Σ_T φ(c(T))` on `S^μ`, and
`n! · z(1) = Σ_{μ ⊢ n} dim S^μ · Σ_{T ∈ SYT(μ)} φ(c(T))`.

The simplest case is `z = Σ_{i<j} (i j) = Σ_s J_s`. Every cell of `μ` carries one label, so `z` acts
on `S^μ` by the content sum (`sum_jucysMurphy_acts`; Frobenius, Jucys, Murphy), and so it does on
the image of any equivariant map out of `S^μ` (`sum_swap_of_shape`).
-/

set_option autoImplicit false

namespace QOU.BraidKnot.GelfandZetlinTrace

open Equiv Finset Module
open QOU.BraidKnot QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (jucysMurphy cellContent)
open QOU.SchurWeyl.TableauCells (cellOf)

variable {k : Type} [Field k] [CharZero k]

/-- Standard tableaux with entries `1, …, |μ|`. -/
abbrev SYT (μ : YoungDiagram) : Type := QOU.Mathlib.StandardYoungTableau μ

noncomputable instance (μ : YoungDiagram) : Fintype (SYT μ) := Fintype.ofFinite _

/-- The content of the cell with label `s + 1`. -/
noncomputable def contentVec {μ : YoungDiagram} (T : SYT μ) (s : ℕ) : ℤ :=
  cellContent (cellOf T (s + 1))

/-- Every standard tableau has a joint eigenvector of the Jucys–Murphy elements in the Specht
module, with the contents as eigenvalues. -/
theorem exists_eigenvector (μ : YoungDiagram) (T : SYT μ) :
    ∃ v : SpechtSubmodule (k := k) μ, v ≠ 0 ∧
      ∀ s : Fin (nOf μ), (spechtRep (k := k) μ).asAlgebraHom (jucysMurphy (nOf μ) s) v =
        (contentVec T s : k) • v := by
  obtain ⟨v, hmem, hnz, hv⟩ :=
    IntegralSeminormalJucysMurphy.seminormalVector_data_exists_integral (k := k) μ T.toBraidKnot
  refine ⟨⟨v, hmem⟩, fun h => hnz (congrArg Subtype.val h), fun s => Subtype.ext ?_⟩
  rw [SpechtCentralC2Scalar.spechtRep_asAlgebraHom_coe]
  refine (hv s).trans ?_
  rw [← QOU.SchurWeyl.cellOf_eq_tableauCellEquiv, ← Int.cast_smul_eq_zsmul k]
  rfl

/-- Such eigenvectors, one for each standard tableau, are linearly independent. -/
theorem linearIndependent_eigenvector (μ : YoungDiagram) (v : SYT μ → SpechtSubmodule (k := k) μ)
    (hnz : ∀ T, v T ≠ 0)
    (hv : ∀ T (s : Fin (nOf μ)), (spechtRep (k := k) μ).asAlgebraHom (jucysMurphy (nOf μ) s) (v T) =
        (contentVec T s : k) • v T) : LinearIndependent k v := by
  haveI : DecidableEq (SYT μ) := QOU.Mathlib.StandardYoungTableau.encode_injective.decidableEq
  refine IntegralSeminormalJucysMurphy.linearIndependent_of_joint_eigenvectors_domain
    (fun s => (spechtRep (k := k) μ).asAlgebraHom (jucysMurphy (nOf μ) s)) v
    (fun T s => (contentVec T s : k)) hnz
    (fun T s => hv T s) (fun T T' h => QOU.SchurWeyl.syt_eq_of_cellContent_eq T T' ?_)
  intro l h1 h2
  have h3 : (contentVec T (l - 1) : k) = (contentVec T' (l - 1) : k) := congrFun h ⟨l - 1, by change l - 1 < μ.cells.card; omega⟩
  have h4 : contentVec T (l - 1) = contentVec T' (l - 1) := by exact_mod_cast h3
  rw [contentVec, contentVec, Nat.sub_add_cancel h1] at h4
  exact h4

omit [CharZero k] in
/-- A linearly independent family of the right size is a basis. -/
theorem exists_basis_eq {M ι : Type*} [AddCommGroup M] [Module k M] (S : Submodule k M) [Fintype ι]
    [Nonempty ι] {v : ι → S} (hli : LinearIndependent k v) (hcard : Fintype.card ι = finrank k S) :
    ∃ b : Basis ι k S, ∀ i, b i = v i :=
  ⟨basisOfLinearIndependentOfCardEqFinrank hli hcard, fun i => by
    rw [coe_basisOfLinearIndependentOfCardEqFinrank]⟩

set_option maxHeartbeats 800000 in
/-- The Gelfand–Zetlin basis of a Specht module. -/
theorem exists_basis (μ : YoungDiagram) :
    ∃ b : Basis (SYT μ) k (SpechtSubmodule (k := k) μ),
      ∀ T (s : Fin (nOf μ)), (spechtRep (k := k) μ).asAlgebraHom (jucysMurphy (nOf μ) s) (b T) =
        (contentVec T s : k) • b T := by
  choose v hnz hv using exists_eigenvector (k := k) μ
  have hli := linearIndependent_eigenvector μ v hnz hv
  have hcard : Fintype.card (SYT μ) = finrank k (SpechtSubmodule (k := k) μ) := by
    rw [SpechtFinrankWired.specht_finrank_eq_numSYT_wired,
      SYTEncodingBridge.numSYT_eq_numStandardYoungTableaux,
      QOU.Mathlib.numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]
  haveI : Nonempty (SYT μ) := by
    refine Fintype.card_pos_iff.1 ?_
    rw [hcard]
    haveI := spechtSubmodule_nontrivial (k := k) μ
    exact Module.finrank_pos (R := k) (M := SpechtSubmodule (k := k) μ)
  obtain ⟨b, hb⟩ := exists_basis_eq (SpechtSubmodule (k := k) μ) hli hcard
  exact ⟨b, fun T s => by rw [hb T]; exact hv T s⟩

/-- `z` acts on the Gelfand–Zetlin basis of every Specht module of `S_n` through `φ`. -/
def ActsBy (n : ℕ) (z : MonoidAlgebra k (Perm (Fin n))) (φ : (ℕ → ℤ) → k) : Prop :=
  ∀ i : PartitionIndex n, ∀ T : SYT i.1,
    (spechtRepAt (k := k) i.2).asAlgebraHom z ((exists_basis (k := k) i.1).choose T) =
      φ (contentVec T) • (exists_basis (k := k) i.1).choose T

theorem ActsBy.mul {n : ℕ} {z w : MonoidAlgebra k (Perm (Fin n))} {φ χ : (ℕ → ℤ) → k}
    (hz : ActsBy n z φ) (hw : ActsBy n w χ) : ActsBy n (z * w) (φ * χ) := fun i T => by
  rw [map_mul, End.mul_apply, hw, map_smul, hz, smul_smul, Pi.mul_apply, mul_comm]

theorem actsBy_one (n : ℕ) : ActsBy (k := k) n 1 1 := fun i T => by
  rw [map_one, End.one_apply, Pi.one_apply, one_smul]

theorem ActsBy.pow {n : ℕ} {z : MonoidAlgebra k (Perm (Fin n))} {φ : (ℕ → ℤ) → k}
    (hz : ActsBy n z φ) (l : ℕ) : ActsBy n (z ^ l) (φ ^ l) := by
  induction l with
  | zero => simpa using actsBy_one n
  | succ l ih => rw [pow_succ, pow_succ]; exact ih.mul hz

omit [CharZero k] in
theorem algHom_affine_apply {A M : Type*} [Ring A] [Algebra k A] [AddCommGroup M] [Module k M]
    (V : Submodule k M) (f : A →ₐ[k] End k V) (a b : k) (z : A) (v : V) :
    f (a • (z - algebraMap k A b)) v = a • (f z v - b • v) := by
  rw [map_smul, map_sub, AlgHom.commutes, LinearMap.smul_apply, LinearMap.sub_apply,
    algebraMap_end_apply]

omit [CharZero k] in
theorem algHom_map_affine {A B : Type*} [Ring A] [Algebra k A] [Ring B] [Algebra k B]
    (f : A →ₐ[k] B) (a b : k) (z : A) :
    f (a • (z - algebraMap k A b)) = a • (f z - algebraMap k B b) := by
  rw [map_smul, map_sub, AlgHom.commutes]

theorem ActsBy.affine {n : ℕ} {z : MonoidAlgebra k (Perm (Fin n))} {φ : (ℕ → ℤ) → k}
    (hz : ActsBy n z φ) (a b : k) :
    ActsBy n (a • (z - algebraMap k _ b)) (fun c => a * (φ c - b)) := fun i T => by
  refine (algHom_affine_apply (SpechtSubmodule (k := k) i.1) _ a b z _).trans ?_
  rw [hz]
  module

theorem actsBy_jucysMurphy {n : ℕ} (s : Fin n) :
    ActsBy (k := k) n (jucysMurphy n s) (fun c => (c s : k)) := by
  rintro ⟨μ, h⟩ T
  change nOf μ = n at h
  subst h
  have h1 := (exists_basis (k := k) μ).choose_spec T s
  have h2 : (spechtRepAt (k := k) (rfl : nOf μ = nOf μ)) = spechtRep (k := k) μ := by
    refine MonoidHom.ext fun g => ?_
    rfl
  exact (congrArg (fun ρ : Representation k _ _ => ρ.asAlgebraHom (jucysMurphy (nOf μ) s) _) h2).trans h1

omit [CharZero k] in
/-- The trace of an endomorphism that is diagonal in a basis. -/
theorem trace_of_diag {M ι : Type*} [AddCommGroup M] [Module k M] (V : Submodule k M) [Fintype ι]
    (b : Basis ι k V) (f : End k V) (c : ι → k) (h : ∀ i, f (b i) = c i • b i) :
    LinearMap.trace k V f = ∑ i, c i := by
  haveI := Module.Finite.of_basis b
  have hf : f = ∑ i, c i • (b.coord i).smulRight (b i) := by
    refine b.ext fun i => ?_
    rw [LinearMap.sum_apply, sum_eq_single i]
    · rw [LinearMap.smul_apply, LinearMap.smulRight_apply, Basis.coord_apply, Basis.repr_self,
        Finsupp.single_eq_same, one_smul]
      exact h i
    · intro j _ hj
      rw [LinearMap.smul_apply, LinearMap.smulRight_apply, Basis.coord_apply, Basis.repr_self,
        Finsupp.single_eq_of_ne hj, zero_smul, smul_zero]
    · exact fun h => absurd (mem_univ i) h
  rw [hf, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [map_smul, LinearMap.trace_smulRight, Basis.coord_apply, Basis.repr_self,
    Finsupp.single_eq_same, smul_eq_mul, mul_one]

/-- The trace on one Specht module. -/
theorem ActsBy.trace {n : ℕ} {z : MonoidAlgebra k (Perm (Fin n))} {φ : (ℕ → ℤ) → k}
    (hz : ActsBy n z φ) (i : PartitionIndex n) :
    LinearMap.trace k _ ((spechtRepAt (k := k) i.2).asAlgebraHom z) =
      ∑ T : SYT i.1, φ (contentVec T) :=
  trace_of_diag _ (exists_basis (k := k) i.1).choose _ _ (hz i)

omit [CharZero k] in
theorem trace_mulLeft_end {V : Type} [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (A : End k V) :
    LinearMap.trace k (End k V) (LinearMap.mulLeft k A) = (finrank k V : k) * LinearMap.trace k V A := by
  let b := finBasis k V
  let e := (LinearMap.toMatrixAlgEquiv b).toLinearEquiv
  have h : e.conj (LinearMap.mulLeft k A) =
      Algebra.lmul k _ (LinearMap.toMatrixAlgEquiv b A) := by
    refine LinearMap.ext fun x => ?_
    change LinearMap.toMatrixAlgEquiv b (A * (LinearMap.toMatrixAlgEquiv b).symm x) = _
    rw [map_mul, AlgEquiv.apply_symm_apply]
    rfl
  rw [← LinearMap.trace_conj' _ e, h, MathlibExt.trace_lmul_matrix, Fintype.card_fin,
    LinearMap.trace_eq_matrix_trace k b]
  rfl

omit [CharZero k] in
/-- The regular trace of a product of matrix algebras. -/
theorem trace_mulLeft_of_algEquiv {A : Type} [Ring A] [Algebra k A] {ι : Type} [Fintype ι]
    [DecidableEq ι] {V : ι → Type} [∀ i, AddCommGroup (V i)] [∀ i, Module k (V i)]
    [∀ i, FiniteDimensional k (V i)] (e : A ≃ₐ[k] ∀ i, End k (V i)) (z : A) :
    LinearMap.trace k A (LinearMap.mulLeft k z) =
      ∑ i, (finrank k (V i) : k) * LinearMap.trace k (V i) (e z i) := by
  have h : e.toLinearEquiv.conj (LinearMap.mulLeft k z) =
      MathlibExt.piDiag fun i => LinearMap.mulLeft k (e z i) := by
    refine LinearMap.ext fun x => ?_
    change e (z * e.symm x) = _
    rw [map_mul, AlgEquiv.apply_symm_apply]
    rfl
  rw [← LinearMap.trace_conj' _ e.toLinearEquiv, h, MathlibExt.trace_piDiag]
  exact sum_congr rfl fun i _ => trace_mulLeft_end _

/-- The coefficient of the identity through the Specht traces. -/
theorem factorial_mul_coeff_one (n : ℕ) (z : MonoidAlgebra k (Perm (Fin n))) :
    (n.factorial : k) * z.coeff 1 = ∑ i : PartitionIndex n,
      (finrank k (SpechtSubmodule (k := k) i.1) : k) *
        LinearMap.trace k _ ((spechtRepAt (k := k) i.2).asAlgebraHom z) := by
  have h := RegularRepTrace.trace_mulLeft_eq_card_mul_coeff_one z
  rw [Fintype.card_perm, Fintype.card_fin] at h
  exact h.symm.trans (trace_mulLeft_of_algEquiv
    (V := fun i : PartitionIndex n => SpechtSubmodule (k := k) i.1)
    (SpechtWedderburnGeneral.spechtEquiv (k := k) n) z)

/-! ### A diagonal element that isolates one content vector -/

theorem actsBy_affine_mul {n : ℕ} (s : Fin n) (a : k) (b : ℤ) {y : MonoidAlgebra k (Perm (Fin n))}
    {φ : (ℕ → ℤ) → k} (hy : ActsBy n y φ) :
    ActsBy n (a • (jucysMurphy n s - algebraMap k _ (b : k)) * y)
      ((fun c => a * ((c s : k) - b)) * φ) :=
  ActsBy.mul (ActsBy.affine (actsBy_jucysMurphy s) a (b : k)) hy

omit [CharZero k] in
theorem inclAlg_affine_mul {q i : ℕ} (hi : i < q) (a b : k) (y : MonoidAlgebra k (Perm (Fin q))) :
    inclAlg q (a • (jucysMurphy q ⟨i, hi⟩ - algebraMap k _ b) * y) =
      a • (jucysMurphy (q + 1) (Fin.castSucc ⟨i, hi⟩) - algebraMap k _ b) * inclAlg q y :=
  (map_mul (inclAlg q) _ _).trans (congrArg (· * inclAlg q y)
    ((algHom_map_affine (inclAlg q) a b _).trans
      (congrArg (fun x => a • (x - algebraMap k _ b)) (inclAlg_jucysMurphy _))))

theorem exists_separating (q : ℕ) (t : ℕ → ℤ) (S : List (ℕ → ℤ)) :
    ∃ (y : MonoidAlgebra k (Perm (Fin q))) (φ : (ℕ → ℤ) → k), ActsBy q y φ ∧
      ActsBy (q + 1) (inclAlg q y) φ ∧ φ t = 1 ∧ (∀ a b, (∀ i < q, a i = b i) → φ a = φ b) ∧
      ∀ s ∈ S, (∃ i < q, s i ≠ t i) → φ s = 0 := by
  induction S with
  | nil =>
    refine ⟨1, 1, actsBy_one q, ?_, rfl, fun _ _ _ => rfl, fun s hs => absurd hs List.not_mem_nil⟩
    rw [map_one]; exact actsBy_one _
  | cons s S ih =>
    obtain ⟨y, φ, h1, h2, h3, h4, h5⟩ := ih
    by_cases hs : ∃ i < q, s i ≠ t i
    · obtain ⟨i, hi, hne⟩ := hs
      have hne' : ((t i : k) - s i) ≠ 0 := by
        rw [sub_ne_zero]; exact_mod_cast hne.symm
      obtain ⟨a, ha⟩ : ∃ a : k, a = ((t i : k) - s i)⁻¹ := ⟨_, rfl⟩
      have e1 := actsBy_affine_mul ⟨i, hi⟩ a (s i) h1
      have e2 := actsBy_affine_mul (Fin.castSucc ⟨i, hi⟩) a (s i) h2
      rw [← inclAlg_affine_mul] at e2
      refine ⟨_, _, e1, e2, ?_, fun b c hbc => ?_, fun r hr hrt => ?_⟩
      · rw [Pi.mul_apply, h3, mul_one, ha]; exact inv_mul_cancel₀ hne'
      · rw [Pi.mul_apply, Pi.mul_apply, h4 b c hbc, hbc i hi]
      · rw [Pi.mul_apply]
        rcases List.mem_cons.1 hr with rfl | hr
        · rw [sub_self, mul_zero, zero_mul]
        · rw [h5 r hr hrt, mul_zero]
    · refine ⟨y, φ, h1, h2, h3, h4, fun r hr hrt => ?_⟩
      rcases List.mem_cons.1 hr with rfl | hr
      · exact absurd hrt hs
      · exact h5 r hr hrt

/-! ### The sum of all transpositions acts by the content sum -/

/-- The labels of a standard tableau run over the cells once, so its contents add up to the content
sum of the shape. -/
theorem sum_contentVec {μ : YoungDiagram} (T : SYT μ) {n : ℕ} (h : nOf μ = n) :
    ∑ s : Fin n, contentVec T s = ∑ c ∈ μ.cells, cellContent c := by
  subst h
  rw [← sum_coe_sort μ.cells]
  refine (sum_congr rfl fun s _ => ?_).trans
    (Equiv.sum_comp (JucysMurphy.tableauCellEquiv μ T.toBraidKnot) fun c => cellContent c.1)
  rw [contentVec, QOU.SchurWeyl.cellOf_eq_tableauCellEquiv]

/-- **The sum of all transpositions acts on `S^μ` by the content sum.** -/
theorem sum_jucysMurphy_acts {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n)
    (v : SpechtSubmodule (k := k) μ) :
    (spechtRepAt (k := k) h).asAlgebraHom (∑ s, jucysMurphy n s) v =
      ((∑ c ∈ μ.cells, cellContent c : ℤ) : k) • v := by
  have hb : ∀ T : SYT μ, (spechtRepAt (k := k) h).asAlgebraHom (∑ s, jucysMurphy n s)
      ((exists_basis (k := k) μ).choose T) =
      ((∑ c ∈ μ.cells, cellContent c : ℤ) : k) • (exists_basis (k := k) μ).choose T := by
    intro T
    rw [map_sum, LinearMap.sum_apply, ← sum_contentVec T h, Int.cast_sum, sum_smul]
    exact sum_congr rfl fun s _ => actsBy_jucysMurphy s ⟨μ, h⟩ T
  exact congrArg (fun f : End k (SpechtSubmodule (k := k) μ) => f v)
    ((exists_basis (k := k) μ).choose.ext (f₂ := ((∑ c ∈ μ.cells, cellContent c : ℤ) : k) • 1) hb)

/-- **States of a given shape.** Let the symmetric group act on `V`, and let `φ : S^μ → V` be
equivariant. Then `Σ_{i<j} (i j)` acts on the image of `φ` by the content sum of `μ`. -/
theorem sum_swap_of_shape {n : ℕ} {μ : YoungDiagram} (h : nOf μ = n) {V : Type*} [AddCommGroup V]
    [Module k V] (act : Perm (Fin n) → V → V) (φ : SpechtSubmodule (k := k) μ → V)
    (hφ : IsLinearMap k φ) (hact : ∀ g v, φ (spechtRepAt (k := k) h g v) = act g (φ v))
    (v : SpechtSubmodule (k := k) μ) :
    ∑ p ∈ univ.filter (fun p : Fin n × Fin n => p.1 < p.2), act (swap p.1 p.2) (φ v) =
      ((∑ c ∈ μ.cells, cellContent c : ℤ) : k) • φ v := by
  rw [← hφ.map_smul, ← sum_jucysMurphy_acts h v, map_sum, LinearMap.sum_apply]
  have e : ∀ s : Fin n, (spechtRepAt (k := k) h).asAlgebraHom (jucysMurphy n s) v =
      ∑ j ∈ univ.filter (fun j : Fin n => j < s), spechtRepAt (k := k) h (swap j s) v := by
    intro s
    rw [jucysMurphy, map_sum, LinearMap.sum_apply]
    refine sum_congr rfl fun j _ => ?_
    rw [Representation.asAlgebraHom_single, one_smul]
  rw [sum_congr rfl fun s _ => e s]
  change _ = (hφ.mk' φ) _
  rw [map_sum, sum_congr rfl fun s _ => map_sum (hφ.mk' φ) _ _]
  simp_rw [sum_filter]
  rw [sum_comm, ← Fintype.sum_prod_type']
  exact sum_congr rfl fun p _ => by split_ifs <;> simp [← hact]

end QOU.BraidKnot.GelfandZetlinTrace
