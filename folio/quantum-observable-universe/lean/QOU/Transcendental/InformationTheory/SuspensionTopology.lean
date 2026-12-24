import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Dynamics.Flow
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Algebra.Ring.Basic
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Order.Compact
import QOU.InformationTheory.SuspensionFlow

/-!
# The topology of the suspension

`QOU.InformationTheory.SuspensionFlow` builds the suspension of a permutation `F` over an ordered
ring `R` of times. Here `K` is a space, `F` is a homeomorphism (`IsHomeoPerm`) and `R` is an ordered
topological ring. The quotient map `K × R → Suspension R F` is continuous and open (`continuous_isOpenMap_mk`), the
translations form a continuous flow (`Suspension.flow`), and the suspension of a compact Hausdorff
second countable space is again compact, Hausdorff and second countable.

Archimedean step: T3 `Suspension.continuous_isOpenMap_mk`
-/

namespace QOU.InformationTheory

variable {K R : Type*} [TopologicalSpace K]

/-- The permutation `F` is a homeomorphism. -/
class IsHomeoPerm (F : Equiv.Perm K) : Prop where
  /-- `F` is continuous. -/
  cont : Continuous F
  /-- The inverse of `F` is continuous. -/
  cont_symm : Continuous F.symm

namespace SuspensionCover
variable (F : Equiv.Perm K)

instance [TopologicalSpace R] : TopologicalSpace (SuspensionCover R F) :=
  inferInstanceAs (TopologicalSpace (K × R))

variable [Ring R] [TopologicalSpace R] [IsTopologicalRing R]

instance [IsHomeoPerm F] : ContinuousConstVAdd ℤ (SuspensionCover R F) where
  continuous_const_vadd n := by
    have hpos : ∀ G : Equiv.Perm K, Continuous G → ∀ m : ℕ, Continuous (G ^ m) := by
      intro G hG m
      induction m with
      | zero => exact continuous_id
      | succ m ih => rw [pow_succ]; exact ih.comp hG
    have h : Continuous (F ^ n) := by
      obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
      · rw [zpow_natCast]; exact hpos F IsHomeoPerm.cont m
      · rw [zpow_neg, zpow_natCast, ← inv_pow]
        exact hpos F.symm IsHomeoPerm.cont_symm m
    change Continuous fun p : K × R => ((F ^ n) p.1, p.2 - (n : R))
    exact (h.comp continuous_fst).prodMk (continuous_snd.sub continuous_const)

instance [LinearOrder R] [IsStrictOrderedRing R] [OrderTopology R] [Archimedean R] :
    ProperlyDiscontinuousVAdd ℤ (SuspensionCover R F) where
  finite_disjoint_inter_image {C D} hC hD := by
    obtain ⟨c₁, h₁⟩ := (hC.image (f := Prod.snd) continuous_snd).bddBelow
    obtain ⟨c₂, h₂⟩ := (hC.image (f := Prod.snd) continuous_snd).bddAbove
    obtain ⟨d₁, h₃⟩ := (hD.image (f := Prod.snd) continuous_snd).bddBelow
    obtain ⟨d₂, h₄⟩ := (hD.image (f := Prod.snd) continuous_snd).bddAbove
    obtain ⟨m, hm⟩ := exists_int_lt (c₁ - d₂)
    obtain ⟨M, hM⟩ := exists_int_gt (c₂ - d₁)
    refine (Set.finite_Icc m M).subset ?_
    rintro n hn
    obtain ⟨_, ⟨p, hp, rfl⟩, hq⟩ := Set.nonempty_iff_ne_empty.2 hn
    have a₁ := h₁ ⟨p, hp, rfl⟩
    have a₂ := h₂ ⟨p, hp, rfl⟩
    have a₃ : d₁ ≤ p.2 - (n : R) := h₃ ⟨_, hq, rfl⟩
    have a₄ : p.2 - (n : R) ≤ d₂ := h₄ ⟨_, hq, rfl⟩
    refine ⟨?_, ?_⟩
    · have : (m : R) < n := lt_of_lt_of_le hm (by
        rw [sub_le_iff_le_add] at a₄ ⊢
        exact a₁.trans (a₄.trans_eq (add_comm _ _)))
      exact (Int.cast_lt.1 this).le
    · have : (n : R) < M := lt_of_le_of_lt (by
        rw [le_sub_iff_add_le] at a₃ ⊢
        exact ((add_comm _ _).trans_le a₃).trans a₂) hM
      exact (Int.cast_lt.1 this).le

end SuspensionCover

namespace Suspension
variable {F : Equiv.Perm K} [Ring R] [TopologicalSpace R]

instance : TopologicalSpace (Suspension R F) :=
  inferInstanceAs (TopologicalSpace (Quotient _))

variable [IsTopologicalRing R] [IsHomeoPerm F]

/-- The projection from `K × R` is continuous and open. -/
theorem continuous_isOpenMap_mk : Continuous (fun p : K × R => mk F p.1 p.2) ∧
    IsOpenMap fun p : K × R => mk F p.1 p.2 :=
  ⟨continuous_quotient_mk', isOpenMap_quotient_mk'_add (Γ := ℤ) (T := SuspensionCover R F)⟩

variable (F) in
/-- **The suspension flow.** -/
def flow : Flow R (Suspension R F) where
  toFun := translate
  cont' := by
    have hq := (IsOpenQuotientMap.id (X := R)).prodMap (⟨Quotient.mk_surjective, continuous_isOpenMap_mk.1,
        continuous_isOpenMap_mk.2⟩ : IsOpenQuotientMap fun p : K × R => mk F p.1 p.2)
    refine hq.isQuotientMap.continuous_iff.2 ?_
    exact continuous_isOpenMap_mk.1.comp ((continuous_fst.comp continuous_snd).prodMk
      ((continuous_snd.comp continuous_snd).add continuous_fst))
  map_add' := translate_add
  map_zero' := translate_zero

variable [LinearOrder R] [IsStrictOrderedRing R] [OrderTopology R] [Archimedean R]

instance [T2Space K] [LocallyCompactSpace K] [LocallyCompactSpace R] : T2Space (Suspension R F) := by
  haveI : T2Space (SuspensionCover R F) := inferInstanceAs (T2Space (K × R))
  haveI : LocallyCompactSpace (SuspensionCover R F) :=
    inferInstanceAs (LocallyCompactSpace (K × R))
  exact t2Space_of_properlyDiscontinuousVAdd_of_t2Space (Γ := ℤ) (T := SuspensionCover R F)

instance [CompactSpace K] [CompactIccSpace R] : CompactSpace (Suspension R F) := by
  refine ⟨?_⟩
  have hc : IsCompact ((fun p : K × R => mk F p.1 p.2) '' (Set.univ ×ˢ Set.Icc 0 1)) :=
    (isCompact_univ.prod isCompact_Icc).image continuous_isOpenMap_mk.1
  convert hc
  refine (Set.eq_univ_of_forall (ind fun k s => ?_)).symm
  obtain ⟨n, hn, -⟩ := existsUnique_zsmul_near_of_pos (zero_lt_one' R) s
  simp only [zsmul_one] at hn
  refine ⟨((F ^ n) k, s - n), ⟨trivial, sub_nonneg.2 hn.1, ?_⟩, mk_eq_mk.2 ⟨n, rfl, rfl⟩⟩
  have := hn.2
  push_cast at this
  rw [sub_le_iff_le_add']
  exact this.le

instance [SecondCountableTopology K] [SecondCountableTopology R] :
    SecondCountableTopology (Suspension R F) := by
  haveI : SecondCountableTopology (SuspensionCover R F) :=
    inferInstanceAs (SecondCountableTopology (K × R))
  exact ContinuousConstVAdd.secondCountableTopology (Γ := ℤ) (T := SuspensionCover R F)

end Suspension
end QOU.InformationTheory
