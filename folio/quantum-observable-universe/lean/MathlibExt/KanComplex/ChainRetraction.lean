import MathlibExt.KanComplex.Prism
import MathlibExt.SimplicialChains
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Homology.Homotopy
import Mathlib.Algebra.Homology.QuasiIso

/-!
# The chains of a Kan complex and of a subcomplex to which it can be moved

If all simplices of a Kan complex `X` can be moved to a subcomplex `K` (`SSet.Deformation`), then the
inclusion of the chains of `K` in the chains of `X`, with coefficients in any ring, is a chain
homotopy equivalence (`SSet.Deformation.homotopyEquiv`).

The retraction sends a simplex to the end of its prism. The homotopy sends a simplex to the alternating
sum of the simplices of its prism. In the boundary of this sum the faces between two consecutive
simplices cancel, the first and the last face are the simplex and its end, and the other faces form the
prisms over the faces of the simplex (`SSet.sum_prism`).
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial Finset

universe u

namespace SSet

/-- The boundary of a prism. -/
theorem sum_prism {A : Type*} [AddCommGroup A] (N : ℕ) (D S : ℕ → ℕ → A)
    (hd : ∀ j < N, D (j + 1) (j + 1) = D (j + 1) j) (hl : ∀ j ≤ N, ∀ i < j, D i j = S i (j - 1))
    (hg : ∀ j ≤ N, ∀ i, j < i → i < N + 1 → D (i + 1) j = S i j) :
    ∑ j ∈ range (N + 1), ∑ i ∈ range (N + 2), (-1 : ℤ) ^ (i + j) • D i j +
      ∑ j ∈ range N, ∑ i ∈ range (N + 1), (-1 : ℤ) ^ (i + j) • S i j = D 0 0 - D (N + 1) N := by
  let P : ℕ → A := fun j => ∑ i ∈ range j, (-1 : ℤ) ^ (i + j) • S i (j - 1)
  let Q : ℕ → A := fun j => ∑ i ∈ Ico (j + 1) (N + 1), (-1 : ℤ) ^ (i + 1 + j) • S i j
  have h₁ : ∀ j ∈ range (N + 1), ∑ i ∈ range (N + 2), (-1 : ℤ) ^ (i + j) • D i j =
      P j + Q j + (D j j - D (j + 1) j) := fun j hj => by
    have hj : j ≤ N := Nat.le_of_lt_succ (mem_range.mp hj)
    rw [← sum_range_add_sum_Ico _ (show j ≤ N + 2 by omega),
      sum_eq_sum_Ico_succ_bot (show j < N + 2 by omega),
      sum_eq_sum_Ico_succ_bot (show j + 1 < N + 2 by omega), ← sum_Ico_add' _ (j + 1) (N + 1) 1]
    have e₁ : (-1 : ℤ) ^ (j + j) = 1 := Even.neg_one_pow ⟨j, rfl⟩
    have e₂ : (-1 : ℤ) ^ (j + 1 + j) = -1 := Odd.neg_one_pow ⟨j, by ring⟩
    rw [e₁, e₂, one_smul, neg_smul, one_smul]
    have h₂ : ∑ i ∈ range j, (-1 : ℤ) ^ (i + j) • D i j = P j :=
      sum_congr rfl fun i hi => by rw [hl j hj i (mem_range.mp hi)]
    have h₃ : ∑ i ∈ Ico (j + 1) (N + 1), (-1 : ℤ) ^ (i + 1 + j) • D (i + 1) j = Q j :=
      sum_congr rfl fun i hi => by
        rw [hg j hj i (by have := mem_Ico.mp hi; omega) (mem_Ico.mp hi).2]
    rw [h₂, h₃]
    abel
  have h₂ : ∀ j ∈ range N, ∑ i ∈ range (N + 1), (-1 : ℤ) ^ (i + j) • S i j = -P (j + 1) - Q j :=
    fun j hj => by
      have hj := mem_range.mp hj
      rw [← sum_range_add_sum_Ico _ (show j + 1 ≤ N + 1 by omega), sub_eq_add_neg]
      simp only [P, Q, ← sum_neg_distrib, Nat.add_sub_cancel]
      congr 1 <;> refine sum_congr rfl fun i _ => ?_
      · rw [← add_assoc, pow_succ, mul_neg_one, neg_smul, neg_neg]
      · rw [show i + 1 + j = i + j + 1 by ring, pow_succ, mul_neg_one, neg_smul, neg_neg]
  have h₃ : ∑ j ∈ range (N + 1), (D j j - D (j + 1) j) = D 0 0 - D (N + 1) N := by
    rw [sum_range_succ, sum_congr rfl fun j hj => by rw [← hd j (mem_range.mp hj)],
      sum_range_sub' (fun j => D j j)]
    abel
  rw [sum_congr rfl h₁, sum_congr rfl h₂, sum_add_distrib, h₃, sum_add_distrib, sum_range_succ' P,
    sum_range_succ Q, sum_sub_distrib, sum_neg_distrib, show P 0 = 0 from rfl,
    show Q N = 0 from by simp [Q]]
  abel

variable (k : Type u) [Ring k] {X : SSet.{u}}

theorem chains_d_single_face {n : ℕ} (z : X _⦋n + 1⦌) : ((chains k).obj X).d (n + 1) n (single z) =
    ∑ i ∈ range (n + 2), (-1 : ℤ) ^ i • single (face i z) := by
  rw [chains_d_single, sum_range]
  exact Finset.sum_congr rfl fun i _ => by rw [face_eq i.2]

/-- The chains with coefficients in `k` are determined by the simplices. -/
theorem chains_hom_ext {n : ℕ} {M : ModuleCat.{u} k} {f g : ((chains k).obj X).X n ⟶ M}
    (h : ∀ z : X _⦋n⦌, f (single z) = g (single z)) : f = g :=
  ModuleCat.hom_ext ((chainsBasis X n).ext fun z => h z)

theorem hom_add_apply {M N : ModuleCat.{u} k} (f g : M ⟶ N) (m : M) : (f + g) m = f m + g m := rfl

/-- A map from the chains, from its values on the simplices. -/
noncomputable def chainsLift {n : ℕ} {M : ModuleCat.{u} k} (f : X _⦋n⦌ → M) :
    ((chains k).obj X).X n ⟶ M := ModuleCat.ofHom ((chainsBasis X n).constr ℕ f)

theorem chainsLift_single {n : ℕ} {M : ModuleCat.{u} k} (f : X _⦋n⦌ → M) (z : X _⦋n⦌) :
    chainsLift k f (single z) = f z := (chainsBasis X n).constr_basis ℕ f z

namespace Deformation

variable (E : Deformation X)

/-- The prisms over all simplices, chosen once for all. -/
noncomputable def prism [HornFilling X] (n : ℕ) : X _⦋n⦌ → ℕ → X _⦋n + 1⦌ := E.exists_prisms.choose n

variable [HornFilling X]

theorem isChain_prism (n : ℕ) : IsChain (E.prism n) := E.exists_prisms.choose_spec.1 n

theorem isGood_prism (n : ℕ) : E.IsGood (E.prism n) := E.exists_prisms.choose_spec.2.1 n

theorem isPrism_prism (n : ℕ) (z : X _⦋n + 1⦌) : IsPrism (E.prism n) z (E.prism (n + 1) z) (n + 1) :=
  E.exists_prisms.choose_spec.2.2 n z

/-- The end of the prism over a simplex. -/
noncomputable def toEnd {n : ℕ} (z : X _⦋n⦌) : X _⦋n⦌ := face (n + 1) (E.prism n z n)

theorem toEnd_mem {n : ℕ} (z : X _⦋n⦌) : E.toEnd z ∈ E.carrier n := (E.isGood_prism n).end_mem z

theorem toEnd_eq {n : ℕ} {z : X _⦋n⦌} (hz : z ∈ E.carrier n) : E.toEnd z = z := by
  rw [toEnd, (E.isGood_prism n).const z hz n le_rfl, face_degen_succ (by omega)]

theorem face_toEnd {n i : ℕ} (hi : i < n + 2) (z : X _⦋n + 1⦌) :
    face i (E.toEnd z) = E.toEnd (face i z) := by
  have hH := E.isPrism_prism n z
  rw [toEnd, face_face (by omega) (by omega)]
  by_cases h : i = n + 1
  · subst h
    rw [hH.succ n (by omega), ← face_face le_rfl (by omega),
      hH.gt n (by omega) (n + 1) (by omega) (by omega), toEnd]
  · rw [hH.lt (n + 1) le_rfl i (by omega), Nat.add_sub_cancel, toEnd]

/-- The homotopy on the chains. -/
noncomputable def chainHomotopy (n : ℕ) : ((chains k).obj X).X n ⟶ ((chains k).obj X).X (n + 1) :=
  chainsLift k fun z => ∑ j ∈ range (n + 1), (-1 : ℤ) ^ j • single (E.prism n z j)

theorem d_chainHomotopy (n : ℕ) (z : X _⦋n⦌) :
    ((chains k).obj X).d (n + 1) n (E.chainHomotopy k n (single z)) =
      ∑ j ∈ range (n + 1), ∑ i ∈ range (n + 2), (-1 : ℤ) ^ (i + j) • single (face i (E.prism n z j)) := by
  rw [chainHomotopy, chainsLift_single, map_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [map_zsmul, chains_d_single_face, smul_sum]
  exact sum_congr rfl fun i _ => by rw [smul_smul, add_comm i j, pow_add]

theorem chainHomotopy_d (n : ℕ) (z : X _⦋n + 1⦌) :
    E.chainHomotopy k n (((chains k).obj X).d (n + 1) n (single z)) =
      ∑ j ∈ range (n + 1), ∑ i ∈ range (n + 2), (-1 : ℤ) ^ (i + j) • single (E.prism n (face i z) j) := by
  rw [chains_d_single_face, map_sum, sum_comm]
  refine sum_congr rfl fun i _ => ?_
  rw [map_zsmul, chainHomotopy, chainsLift_single, smul_sum]
  exact sum_congr rfl fun j _ => by rw [smul_smul, pow_add]

theorem chainHomotopy_zero (z : X _⦋0⦌) :
    ((chains k).obj X).d 1 0 (E.chainHomotopy k 0 (single z)) = single z - single (E.toEnd z) := by
  have h := sum_prism 0 (fun i j => (single (face i (E.prism 0 z j)) : ((chains k).obj X).X 0))
    (fun _ _ => 0) (fun j hj => absurd hj (by omega)) (fun j _ i _ => absurd ‹i < j› (by omega))
    fun j _ i _ _ => absurd ‹i < 0 + 1› (by omega)
  rw [d_chainHomotopy]
  simpa [(E.isChain_prism 0).zero, toEnd] using h

theorem chainHomotopy_succ (n : ℕ) (z : X _⦋n + 1⦌) :
    ((chains k).obj X).d (n + 2) (n + 1) (E.chainHomotopy k (n + 1) (single z)) +
      E.chainHomotopy k n (((chains k).obj X).d (n + 1) n (single z)) =
        single z - single (E.toEnd z) := by
  have hH := E.isPrism_prism n z
  rw [d_chainHomotopy, chainHomotopy_d, sum_prism (n + 1)
    (fun i j => (single (face i (E.prism (n + 1) z j)) : ((chains k).obj X).X (n + 1)))
    (fun i j => single (E.prism n (face i z) j)) (fun j hj => congrArg _ (hH.succ j hj))
    (fun j hj i hi => congrArg _ (hH.lt j hj i hi))
    (fun j hj i hi hi' => congrArg _ (hH.gt j hj i hi hi')), hH.zero, toEnd]

variable {K : X.Subcomplex} (hK : ∀ n, K.obj (op ⦋n⦌) = E.carrier n)

/-- The end of the prism, as a simplex of the subcomplex. -/
noncomputable def toSub {n : ℕ} (z : X _⦋n⦌) : (K : SSet.{u}) _⦋n⦌ :=
  ⟨E.toEnd z, (hK n).symm ▸ E.toEnd_mem z⟩

theorem face_toSub {n i : ℕ} (hi : i < n + 2) (z : X _⦋n + 1⦌) :
    face i (E.toSub hK z) = E.toSub hK (face i z) :=
  Subtype.ext ((congrArg Subtype.val (face_eq hi (E.toSub hK z))).trans
    ((face_eq hi (E.toEnd z)).symm.trans (E.face_toEnd hi z)))

theorem toSub_val {n : ℕ} (z : (K : SSet.{u}) _⦋n⦌) : E.toSub hK z.1 = z :=
  Subtype.ext (E.toEnd_eq ((hK n).subset z.2))

/-- The retraction of the chains to the chains of the subcomplex. -/
noncomputable def retraction : (chains k).obj X ⟶ (chains k).obj (K : SSet.{u}) where
  f n := chainsLift k fun z => single (E.toSub hK z)
  comm' i j h := by
    obtain rfl : j + 1 = i := h
    refine chains_hom_ext k fun z => ?_
    rw [ModuleCat.comp_apply, ModuleCat.comp_apply, chainsLift_single, chains_d_single_face,
      chains_d_single_face, map_sum]
    refine sum_congr rfl fun i hi => ?_
    rw [map_zsmul, chainsLift_single, E.face_toSub hK (mem_range.mp hi)]

theorem retraction_single {n : ℕ} (z : X _⦋n⦌) :
    (E.retraction k hK).f n (single z) = single (E.toSub hK z) := chainsLift_single k _ z

theorem retraction_ι_single {n : ℕ} (z : X _⦋n⦌) :
    (E.retraction k hK ≫ (chains k).map K.ι).f n (single z) = single (E.toEnd z) := by
  rw [HomologicalComplex.comp_f, ModuleCat.comp_apply, retraction_single]
  exact chains_map_single K.ι (E.toSub hK z)

theorem ι_retraction : (chains k).map K.ι ≫ E.retraction k hK = 𝟙 _ := by
  refine HomologicalComplex.hom_ext _ _ fun n => chains_hom_ext k fun z => ?_
  rw [HomologicalComplex.comp_f, ModuleCat.comp_apply]
  refine (congrArg _ (chains_map_single K.ι z)).trans ((E.retraction_single k hK _).trans ?_)
  exact congrArg _ (E.toSub_val hK z)

/-- The chain homotopy between the identity and the retraction. -/
noncomputable def homotopy : Homotopy (𝟙 ((chains k).obj X)) (E.retraction k hK ≫ (chains k).map K.ι) where
  hom i j := if h : i + 1 = j then E.chainHomotopy k i ≫ eqToHom (by rw [h]) else 0
  zero i j h := dif_neg h
  comm n := by
    refine chains_hom_ext k fun z => ?_
    rcases n with _ | n
    · rw [Homotopy.dNext_zero_chainComplex, Homotopy.prevD_chainComplex, zero_add, dif_pos rfl,
        eqToHom_refl, Category.comp_id, hom_add_apply]
      refine Eq.trans ?_ (congrArg₂ _ (E.chainHomotopy_zero k z).symm
        (E.retraction_ι_single k hK z).symm)
      exact (sub_add_cancel _ _).symm
    · rw [Homotopy.dNext_succ_chainComplex, Homotopy.prevD_chainComplex, dif_pos rfl, dif_pos rfl,
        eqToHom_refl, eqToHom_refl, Category.comp_id, Category.comp_id, hom_add_apply,
        hom_add_apply]
      refine Eq.trans ?_ (congrArg₂ _ ((add_comm _ _).trans (E.chainHomotopy_succ k n z)).symm
        (E.retraction_ι_single k hK z).symm)
      exact (sub_add_cancel _ _).symm

/-- **The chains of the subcomplex are homotopy equivalent to the chains of `X`.** -/
noncomputable def homotopyEquiv :
    HomotopyEquiv ((chains k).obj (K : SSet.{u})) ((chains k).obj X) where
  hom := (chains k).map K.ι
  inv := E.retraction k hK
  homotopyHomInvId := Homotopy.ofEq (E.ι_retraction k hK)
  homotopyInvHomId := (E.homotopy k hK).symm

include E hK in
theorem quasiIso_ι : QuasiIso ((chains k).map K.ι) :=
  inferInstanceAs (QuasiIso (E.homotopyEquiv k hK).hom)

end Deformation

end SSet
