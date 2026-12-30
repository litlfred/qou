import BraidKnotOctonion.CentralIdempotentSignTwist
import BraidKnotOctonion.SeminormalIrreducibles
import BraidKnotOctonion.SkewHowe.BalancedTensors

/-!
# The Hecke algebra over a commutative ring is a product of endomorphism algebras

Let `R` be a commutative ring and `q` a unit of `R` with `1 - q^m` a unit for every `m ≠ 0`. The
Hecke algebra `H_{n+1}(q)` over `R` is the product of the algebras `End(R^{SYT(λ)})` over the
partitions `λ` of `n + 1` (`heckeBlocks`). Unlike `heckeProductEndOf_bijective`, this needs no
hypothesis that separates the blocks: the coordinate projection of a tableau `T` is the image of
`tabIdem T`, the Lagrange product in the Jucys–Murphy elements at the contents of `T`, and the
contents separate the tableaux of all shapes.
-/

namespace QOU.SkewHowe

open QOU.SchurWeyl QOU.SchurWeyl.JMProjector QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.GenericParameter
open QOU.BraidKnot.CentralIdempotentInvolution

variable {R : Type*} [CommRing R]

/-- Standard tableaux of the shape of a partition. -/
abbrev Tab {n : ℕ} (lam : Nat.Partition (n + 1)) : Type :=
  QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam)

/-- The factors of the Lagrange product at the contents `c`. -/
def nodes (n : ℕ) (c : ℕ → ℤ) : List (ℕ × ℤ) :=
  (List.range (n + 1)).flatMap fun k => ((contentRange n).filter (fun d => d ≠ c k)).map (k, ·)

theorem mem_nodes {n : ℕ} {c : ℕ → ℤ} {k : ℕ} {d : ℤ} :
    (k, d) ∈ nodes n c ↔ k ∈ Finset.range (n + 1) ∧ d ∈ contentRange n ∧ d ≠ c k := by
  simp [nodes]

/-- The Lagrange product `∏ (M_k - g d) / (g (c k) - g d)`. -/
noncomputable def lagrange {A : Type*} [Ring A] [Algebra R A] (n : ℕ) (M : ℕ → A) (g : ℤ → R)
    (c : ℕ → ℤ) : A :=
  ((nodes n c).map fun p =>
    Ring.inverse (g (c p.1) - g p.2) • (M p.1 - algebraMap R A (g p.2))).prod

theorem map_lagrange {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (φ : A →ₐ[R] B)
    (n : ℕ) (M : ℕ → A) (g : ℤ → R) (c : ℕ → ℤ) :
    φ (lagrange n M g c) = lagrange n (fun k => φ (M k)) g c := by
  rw [lagrange, lagrange, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun p _ => ?_
  rw [Function.comp_apply, map_smul, map_sub, AlgHom.commutes]

/-- On commuting elements the Lagrange product may be taken in the opposite algebra. -/
theorem unop_lagrange {A : Type*} [Ring A] [Algebra R A] (n : ℕ) (M : ℕ → A) (g : ℤ → R)
    (c : ℕ → ℤ) (hM : ∀ i j, M i * M j = M j * M i) :
    MulOpposite.unop (lagrange n (fun k => MulOpposite.op (M k)) g c) = lagrange n M g c := by
  rw [lagrange, lagrange, MulOpposite.unop_list_prod, List.map_map]
  have h : (MulOpposite.unop ∘ fun p : ℕ × ℤ => Ring.inverse (g (c p.1) - g p.2) •
      (MulOpposite.op (M p.1) - algebraMap R Aᵐᵒᵖ (g p.2))) =
      fun p => Ring.inverse (g (c p.1) - g p.2) • (M p.1 - algebraMap R A (g p.2)) := by
    funext p
    rfl
  rw [h]
  refine List.Perm.prod_eq' (List.reverse_perm _) ?_
  rw [List.pairwise_reverse, List.pairwise_map]
  refine List.pairwise_of_forall fun x y => ?_
  have h1 : Commute (M y.1 - algebraMap R A (g y.2)) (M x.1 - algebraMap R A (g x.2)) :=
    ((show Commute (M y.1) (M x.1) from hM _ _).sub_right (Algebra.commute_algebraMap_right _ _)).sub_left
      (Algebra.commute_algebraMap_left _ _)
  exact (h1.smul_left _).smul_right _

/-- A Lagrange product acts on a joint eigenvector by `1` when its eigenvalues are at the nodes,
and by `0` otherwise. -/
theorem lagrange_apply {A V : Type*} [Ring A] [Algebra R A] [AddCommGroup V] [Module R V]
    (φ : A →ₐ[R] Module.End R V) (n : ℕ) (M : ℕ → A) (g : ℤ → R)
    (hg : ∀ a b, a ≠ b → IsUnit (g a - g b)) (c e : ℕ → ℤ)
    (he : ∀ k ∈ Finset.range (n + 1), e k ∈ contentRange n) (v : V)
    (hv : ∀ k ∈ Finset.range (n + 1), φ (M k) v = g (e k) • v) :
    φ (lagrange n M g c) v =
      (if (fun k : Fin (n + 1) => e k) = (fun k : Fin (n + 1) => c k) then (1 : R) else 0) • v := by
  have h : ∀ l : List (ℕ × ℤ), (∀ p ∈ l, p.1 ∈ Finset.range (n + 1)) →
      φ ((l.map fun p =>
        Ring.inverse (g (c p.1) - g p.2) • (M p.1 - algebraMap R A (g p.2))).prod) v =
      ((l.map fun p => Ring.inverse (g (c p.1) - g p.2) * (g (e p.1) - g p.2)).prod) • v := by
    intro l
    induction l with
    | nil => intro _; simp
    | cons p l ih =>
      intro hl
      rw [List.map_cons, List.prod_cons, List.map_cons, List.prod_cons, map_mul,
        Module.End.mul_apply, ih fun x hx => hl x (List.mem_cons_of_mem _ hx), map_smul, map_smul,
        map_sub, AlgHom.commutes, LinearMap.smul_apply, LinearMap.sub_apply,
        hv _ (hl p List.mem_cons_self), Module.algebraMap_end_apply, ← sub_smul, smul_smul,
        smul_smul]
      congr 1
      ring
  rw [lagrange, h _ fun p hp => (mem_nodes.1 (show (p.1, p.2) ∈ _ from hp)).1]
  congr 1
  split_ifs with hS
  · refine List.prod_eq_one fun x hx => ?_
    obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hx
    obtain ⟨hk, _, hd⟩ := mem_nodes.1 (show (p.1, p.2) ∈ _ from hp)
    rw [show e p.1 = c p.1 from congrFun hS ⟨p.1, Finset.mem_range.1 hk⟩]
    exact Ring.inverse_mul_cancel _ (hg _ _ (Ne.symm hd))
  · obtain ⟨⟨k, hk'⟩, hne⟩ := Function.ne_iff.1 hS
    have hk : k ∈ Finset.range (n + 1) := Finset.mem_range.2 hk'
    refine List.prod_eq_zero (List.mem_map.2 ⟨(k, e k), mem_nodes.2 ⟨hk, he k hk, hne⟩, ?_⟩)
    rw [sub_self, mul_zero]

variable (q qi : R) (hqi : q * qi = 1) (hq : GenericUnits q) (n : ℕ)

/-- `d ↦ q^{2d}`. -/
noncomputable def node (d : ℤ) : R := rzpow q (2 * d)

include hqi hq in
theorem isUnit_node_sub {a b : ℤ} (h : a ≠ b) : IsUnit (node q a - node q b) := by
  have hu := IsUnit.of_mul_eq_one (a := q) qi hqi
  have e : node q a - node q b = node q a * (1 - rzpow q (2 * (b - a))) := by
    rw [mul_sub, mul_one, node, node, ← rzpow_add hu]
    congr 2; ring
  rw [e]
  exact (rzpow_isUnit hu _).mul (hq _ (by omega))

/-- The basis vector of a tableau is an eigenvector of the Jucys–Murphy elements. -/
theorem seminormalRepEndOf_qJM_single {mu : Nat.Partition (n + 1)} (S : Tab mu) {k : ℕ}
    (hk : k ∈ Finset.range (n + 1)) :
    seminormalRepEndOf q qi hqi hq n (partitionShape_card_succ mu) (qJM R q qi n k)
      (Pi.single S 1) = node q (contentVec S k) • Pi.single S 1 := by
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf q qi hqi hq n _ _) _ = _
  rw [seminormalRepOf_qJM q qi hqi hq n _ k (by rw [Finset.mem_range] at hk; omega)]
  funext U
  by_cases h : U = S
  · subst h; simp [jmDiagValR, node, contentVec]
  · simp [jmDiagValR, h]

/-- The same for their inverses. -/
theorem seminormalRepEndOf_qJMInv_single {mu : Nat.Partition (n + 1)} (S : Tab mu) {k : ℕ}
    (hk : k ∈ Finset.range (n + 1)) :
    seminormalRepEndOf q qi hqi hq n (partitionShape_card_succ mu) (qJMInv R q qi n k)
      (Pi.single S 1) = node q (-contentVec S k) • Pi.single S 1 := by
  change LinearMap.toMatrixAlgEquiv'.symm (seminormalRepOf q qi hqi hq n _ _) _ = _
  rw [seminormalRepOf_qJMInv q qi hqi hq n _ k (by rw [Finset.mem_range] at hk; omega)]
  funext U
  by_cases h : U = S
  · subst h; simp [jmDiagValInvR, node, contentVec, mul_neg]
  · simp [jmDiagValInvR, h]

/-- **The idempotent of a standard tableau**: the Lagrange product in the Jucys–Murphy elements
at the contents of the tableau. -/
noncomputable def tabIdem {lam : Nat.Partition (n + 1)} (T : Tab lam) : Hecke R q qi n :=
  lagrange n (qJM R q qi n) (node q) (contentVec T)

/-- Tableaux with the same contents have the same shape. -/
theorem shape_eq_of_contents {lam mu : Nat.Partition (n + 1)} {S : Tab mu} {T : Tab lam}
    (h : (fun k : Fin (n + 1) => contentVec S k) = fun k : Fin (n + 1) => contentVec T k) :
    mu = lam :=
  QOU.Mathlib.partitionShape_injective
    (shape_eq_of_contentVec_eq (partitionShape_card_succ mu) (partitionShape_card_succ lam) S T
      fun k hk => congrFun h ⟨k, Finset.mem_range.1 hk⟩)

/-- Tableaux of one shape with the same contents are equal. -/
theorem eq_of_contents {mu : Nat.Partition (n + 1)} {S T : Tab mu}
    (h : (fun k : Fin (n + 1) => contentVec S k) = fun k : Fin (n + 1) => contentVec T k) :
    S = T :=
  eq_of_contentVec_eq (partitionShape_card_succ mu) S T
    fun k hk => congrFun h ⟨k, Finset.mem_range.1 hk⟩

theorem heckeProductEndOf_tabIdem_single {lam mu : Nat.Partition (n + 1)} (T : Tab lam)
    (S : Tab mu) : heckeProductEndOf q qi hqi hq n (tabIdem q qi n T) mu (Pi.single S 1) =
      (if (fun k : Fin (n + 1) => contentVec S k) = (fun k : Fin (n + 1) => contentVec T k)
        then (1 : R) else 0) • Pi.single S 1 :=
  lagrange_apply (seminormalRepEndOf q qi hqi hq n (partitionShape_card_succ mu)) n _ (node q)
    (fun _ _ h => isUnit_node_sub q qi hqi hq h) _ (contentVec S)
    (fun _ hk => contentVec_mem (partitionShape_card_succ mu) S hk) _
    fun _ hk => seminormalRepEndOf_qJM_single q qi hqi hq n S hk

/-- **The idempotent of `T` is the coordinate projection of `T` in the block of its shape.** -/
theorem heckeProductEndOf_tabIdem {lam : Nat.Partition (n + 1)} (T : Tab lam) :
    heckeProductEndOf q qi hqi hq n (tabIdem q qi n T) = Pi.single lam (coordUnit R T T) := by
  funext mu
  refine LinearMap.pi_ext' fun S => LinearMap.ext_ring ?_
  change heckeProductEndOf q qi hqi hq n (tabIdem q qi n T) mu (Pi.single S 1) = _
  rw [heckeProductEndOf_tabIdem_single]
  by_cases hmu : mu = lam
  · subst hmu
    rw [Pi.single_eq_same]
    change _ = (Pi.single T ((Pi.single S 1 : Tab mu → R) T) : Tab mu → R)
    by_cases hST : S = T
    · subst hST; rw [if_pos rfl, one_smul, Pi.single_eq_same]
    · rw [if_neg fun h => hST (eq_of_contents n h), zero_smul,
        Pi.single_eq_of_ne (Ne.symm hST), Pi.single_zero]
  · rw [Pi.single_eq_of_ne hmu, if_neg fun h => hmu (shape_eq_of_contents n h), zero_smul]
    rfl

theorem heckeProductEndOf_surjective :
    Function.Surjective (heckeProductEndOf q qi hqi hq n) := by
  intro x
  have hs := fun lam : Nat.Partition (n + 1) =>
    seminormalRepEndOf_surjective q qi hqi hq n (partitionShape_card_succ lam) (x lam)
  choose h hh using hs
  refine ⟨∑ lam, (∑ T : Tab lam, tabIdem q qi n T) * h lam, ?_⟩
  simp only [map_sum, map_mul, heckeProductEndOf_tabIdem]
  funext mu
  rw [Finset.sum_apply, Finset.sum_eq_single mu]
  · rw [Pi.mul_apply, Finset.sum_apply]
    simp only [Pi.single_eq_same]
    rw [sum_coordUnit, one_mul]
    exact hh mu
  · intro lam _ hne
    rw [Pi.mul_apply, Finset.sum_apply,
      Finset.sum_eq_zero fun T _ => Pi.single_eq_of_ne (Ne.symm hne) _, zero_mul]
  · intro h'; exact absurd (Finset.mem_univ mu) h'

theorem heckeProductEndOf_injective :
    Function.Injective (heckeProductEndOf q qi hqi hq n) := by
  have hsurj : Function.Surjective (heckeProductOf q qi hqi hq n) := fun x => by
    obtain ⟨y, hy⟩ := heckeProductEndOf_surjective q qi hqi hq n
      fun lam => LinearMap.toMatrixAlgEquiv'.symm (x lam)
    refine ⟨y, funext fun lam => ?_⟩
    have := congrFun hy lam
    rw [heckeProductEndOf_apply] at this
    exact LinearMap.toMatrixAlgEquiv'.symm.injective this
  have hinj := (heckeProductOf_bijective_of_surjective q qi hqi hq n hsurj).1
  refine fun x y hxy => hinj (funext fun lam => ?_)
  have h := congrFun hxy lam
  rw [heckeProductEndOf_apply, heckeProductEndOf_apply] at h
  exact LinearMap.toMatrixAlgEquiv'.symm.injective h

/-- **The Hecke algebra is the product of the endomorphism algebras of its seminormal modules**,
over any commutative ring in which `q` and all `1 - q^m`, `m ≠ 0`, are units. -/
noncomputable def heckeBlocks : Hecke R q qi n ≃ₐ[R]
    ∀ lam : Nat.Partition (n + 1), Module.End R (Tab lam → R) :=
  AlgEquiv.ofBijective (heckeProductEndOf q qi hqi hq n)
    ⟨heckeProductEndOf_injective q qi hqi hq n, heckeProductEndOf_surjective q qi hqi hq n⟩

theorem heckeBlocks_tabIdem {lam : Nat.Partition (n + 1)} (T : Tab lam) :
    heckeBlocks q qi hqi hq n (tabIdem q qi n T) = Pi.single lam (coordUnit R T T) :=
  heckeProductEndOf_tabIdem q qi hqi hq n T

include hqi hq in
/-- **The inverse Jucys–Murphy elements give the idempotent of the transposed tableau.** -/
theorem lagrange_qJMInv {lam : Nat.Partition (n + 1)} (T : Tab lam) :
    lagrange n (qJMInv R q qi n) (node q) (contentVec T) = tabIdem q qi n (tr n T) := by
  refine heckeProductEndOf_injective q qi hqi hq n (funext fun mu => ?_)
  refine LinearMap.pi_ext' fun S => LinearMap.ext_ring ?_
  change heckeProductEndOf q qi hqi hq n _ mu (Pi.single S 1) =
    heckeProductEndOf q qi hqi hq n _ mu (Pi.single S 1)
  rw [heckeProductEndOf_tabIdem_single]
  refine (lagrange_apply (seminormalRepEndOf q qi hqi hq n (partitionShape_card_succ mu)) n _
    (node q) (fun _ _ h => isUnit_node_sub q qi hqi hq h) _ (fun k => -contentVec S k)
    (fun _ hk => mem_contentRange_neg (contentVec_mem (partitionShape_card_succ mu) S hk)) _
    fun _ hk => seminormalRepEndOf_qJMInv_single q qi hqi hq n S hk).trans ?_
  congr 1
  refine if_congr ?_ rfl rfl
  constructor
  · intro h; funext k
    rw [contentVec_tr n T (Finset.mem_range.2 k.2), ← congrFun h k, neg_neg]
  · intro h; funext k
    rw [show contentVec S k = _ from congrFun h k, contentVec_tr n T (Finset.mem_range.2 k.2),
      neg_neg]

end QOU.SkewHowe
