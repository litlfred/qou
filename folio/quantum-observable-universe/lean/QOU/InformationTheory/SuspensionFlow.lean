import Mathlib.Dynamics.Flow
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Algebra.Ring.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Compactness.LocallyCompact

/-!
# The suspension flow of a homeomorphism

Third layer of `prop:reeb-turing-completeness-classical`. For a homeomorphism `F` of a space `K`
and an ordered topological ring `R` of times, the suspension (mapping torus) is `K × R` with
`(k, s + 1)` glued to `(F k, s)`. Translation in the second coordinate is a flow. The slice `s = 0`
is a cross-section whose first-return map is `F`, with return time `1`.

* `Suspension.flow`: the flow.
* `Suspension.flow_one_section`, `Suspension.flow_section_mem_iff`: the return time to the section
  is `1`, and the return map is `F`.
* `Suspension.flow_ne_self`: the flow has no rest point.
* `Suspension.reaches_region_iff`: a forward orbit enters the open region over `A` exactly when an
  iterate of `F` lands in `A`.
* The suspension of a compact Hausdorff space is compact and Hausdorff, and second countability
  passes to it.

The time ring is abstract: only its order, its topology and the Archimedean property are used.
-/

open Function Topology

namespace QOU.InformationTheory

variable {K : Type*} [TopologicalSpace K]

/-- `F` as a permutation, so that integer powers are available. -/
def perm (F : K ≃ₜ K) : Equiv.Perm K := F.toEquiv

@[simp] theorem perm_apply (F : K ≃ₜ K) (k : K) : perm F k = F k := rfl

theorem continuous_perm_zpow (F : K ≃ₜ K) (n : ℤ) : Continuous (perm F ^ n) := by
  have hpos : ∀ (G : K ≃ₜ K) (m : ℕ), Continuous (perm G ^ m) := by
    intro G m
    induction m with
    | zero => exact continuous_id
    | succ m ih => rw [pow_succ]; exact ih.comp G.continuous
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · rw [zpow_natCast]; exact hpos F m
  · rw [zpow_neg, zpow_natCast, ← inv_pow]
    exact hpos F.symm m

variable (R : Type*)

/-- The space `K × R` that covers the suspension, tagged by `F`. -/
@[nolint unusedArguments]
def SuspensionCover (_F : K ≃ₜ K) : Type _ := K × R

variable {R}
namespace SuspensionCover
variable (F : K ≃ₜ K)

instance [TopologicalSpace R] : TopologicalSpace (SuspensionCover R F) :=
  inferInstanceAs (TopologicalSpace (K × R))

variable [Ring R]

instance : AddAction ℤ (SuspensionCover R F) where
  vadd n p := ((perm F ^ n) p.1, p.2 - n)
  zero_vadd p := by
    change ((perm F ^ (0 : ℤ)) p.1, p.2 - ((0 : ℤ) : R)) = p
    simp
  add_vadd m n p := by
    change ((perm F ^ (m + n)) p.1, p.2 - ((m + n : ℤ) : R)) =
      ((perm F ^ m) ((perm F ^ n) p.1), p.2 - n - m)
    rw [zpow_add]
    refine Prod.ext rfl ?_
    push_cast
    abel

theorem vadd_def (n : ℤ) (p : SuspensionCover R F) : n +ᵥ p = ((perm F ^ n) p.1, p.2 - (n : R)) := rfl

variable [TopologicalSpace R] [IsTopologicalRing R]

instance : ContinuousConstVAdd ℤ (SuspensionCover R F) where
  continuous_const_vadd n := by
    change Continuous fun p : K × R => ((perm F ^ n) p.1, p.2 - (n : R))
    exact ((continuous_perm_zpow F n).comp continuous_fst).prodMk (continuous_snd.sub continuous_const)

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

variable [Ring R] (R)

/-- **The suspension** (mapping torus) of `F`. -/
def Suspension (F : K ≃ₜ K) : Type _ := AddAction.orbitRel.Quotient ℤ (SuspensionCover R F)

namespace Suspension
variable {R} (F : K ≃ₜ K)

/-- The point of the suspension over `(k, s)`. -/
def mk (k : K) (s : R) : Suspension R F :=
  Quotient.mk (AddAction.orbitRel ℤ (SuspensionCover R F)) ((k, s) : K × R)

variable {F}

theorem mk_eq_mk {k k' : K} {s s' : R} :
    mk F k s = mk F k' s' ↔ ∃ n : ℤ, (perm F ^ n) k' = k ∧ s' - (n : R) = s := by
  refine Quotient.eq.trans (AddAction.orbitRel_apply.trans ?_)
  exact exists_congr fun n => Prod.ext_iff

theorem ind {P : Suspension R F → Prop} (h : ∀ k s, P (mk F k s)) (x : Suspension R F) : P x :=
  Quotient.ind (fun p => h p.1 p.2) x

/-- The gluing relation. -/
theorem mk_add_one (k : K) (s : R) : mk F k (s + 1) = mk F (F k) s :=
  (mk_eq_mk.2 ⟨1, by simp, by simp⟩).symm

variable [TopologicalSpace R]

instance : TopologicalSpace (Suspension R F) :=
  inferInstanceAs (TopologicalSpace (Quotient _))

theorem continuous_mk : Continuous fun p : K × R => mk F p.1 p.2 := continuous_quotient_mk'

variable [IsTopologicalRing R]

theorem isOpenQuotientMap_mk : IsOpenQuotientMap fun p : K × R => mk F p.1 p.2 :=
  ⟨Quotient.mk_surjective, continuous_mk,
    isOpenMap_quotient_mk'_add (Γ := ℤ) (T := SuspensionCover R F)⟩

/-- Translation by the time `t`. -/
def translate (t : R) : Suspension R F → Suspension R F :=
  Quotient.map (fun p : K × R => (p.1, p.2 + t)) (by
    rintro ⟨k, s⟩ ⟨k', s'⟩ h
    obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 (Quotient.sound h : mk F k s = mk F k' s')
    refine Quotient.exact (mk_eq_mk.2 ⟨n, h₁, ?_⟩ : mk F k (s + t) = mk F k' (s' + t))
    rw [← h₂]; abel)

omit [TopologicalSpace R] [IsTopologicalRing R] in
@[simp] theorem translate_mk (t : R) (k : K) (s : R) :
    translate t (mk F k s) = mk F k (s + t) := rfl

/-- **The suspension flow.** -/
def flow (F : K ≃ₜ K) : Flow R (Suspension R F) where
  toFun := translate
  cont' := by
    have hq := (IsOpenQuotientMap.id (X := R)).prodMap (isOpenQuotientMap_mk (R := R) (F := F))
    refine hq.isQuotientMap.continuous_iff.2 ?_
    exact continuous_mk.comp ((continuous_fst.comp continuous_snd).prodMk
      ((continuous_snd.comp continuous_snd).add continuous_fst))
  map_add' s t := ind fun k u => by simp [add_assoc, add_comm s t]
  map_zero' := ind fun k u => by simp

@[simp] theorem flow_mk (t : R) (k : K) (s : R) : flow F t (mk F k s) = mk F k (s + t) := rfl

/-- After time `1` the section returns to itself by `F`. -/
theorem flow_one_section (k : K) : flow F (1 : R) (mk F k 0) = mk F (F k) 0 := by
  rw [flow_mk, mk_add_one]

variable [LinearOrder R] [IsStrictOrderedRing R]

omit [TopologicalSpace R] [IsTopologicalRing R] in
theorem section_injective : Injective fun k : K => mk F k (0 : R) := by
  intro k k' h
  obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 h
  have : n = 0 := by simpa using h₂
  subst this
  exact h₁.symm

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- An orbit from the section meets the section exactly at integer times. -/
theorem flow_section_mem_iff (t : R) (k : K) :
    flow F t (mk F k 0) ∈ Set.range (fun k => mk F k (0 : R)) ↔ ∃ n : ℤ, t = n := by
  rw [flow_mk, zero_add]
  constructor
  · rintro ⟨k', h⟩
    obtain ⟨n, -, h₂⟩ := mk_eq_mk.1 h
    exact ⟨n, sub_eq_zero.1 h₂⟩
  · rintro ⟨n, rfl⟩
    exact ⟨(perm F ^ n) k, mk_eq_mk.2 ⟨n, rfl, sub_self _⟩⟩

/-- The flow has no rest point: no positive time below `1` fixes any point. -/
theorem flow_ne_self {t : R} (h₀ : 0 < t) (h₁ : t < 1) (x : Suspension R F) : flow F t x ≠ x := by
  induction x using ind with | _ k s
  intro h
  obtain ⟨n, -, h₂⟩ := mk_eq_mk.1 h
  have ht : t = ((-n : ℤ) : R) := by
    push_cast
    rw [sub_eq_add_neg] at h₂
    exact (add_left_cancel h₂).symm
  rw [ht] at h₀ h₁
  have a : (0 : ℤ) < -n := by exact_mod_cast h₀
  have b : -n < (1 : ℤ) := by exact_mod_cast h₁
  omega

/-- The part of the suspension strictly between two returns, over a subset `A` of the section. -/
def region (F : K ≃ₜ K) (A : Set K) : Set (Suspension R F) :=
  (fun p : K × R => mk F p.1 p.2) '' (A ×ˢ Set.Ioo 0 1)

omit [IsStrictOrderedRing R] in
/-- The region over an open set is open. -/
theorem isOpen_region [OrderTopology R] {A : Set K} (hA : IsOpen A) :
    IsOpen (region (R := R) F A) :=
  isOpenQuotientMap_mk.isOpenMap _ (hA.prod isOpen_Ioo)

/-- **Reachability for the flow is reachability for the return map.** -/
theorem reaches_region_iff [DenselyOrdered R] (A : Set K) (k : K) :
    (∃ t : R, 0 ≤ t ∧ flow F t (mk F k 0) ∈ region F A) ↔ ∃ n : ℕ, F^[n] k ∈ A := by
  have hpow : ∀ (n : ℕ), (perm F ^ (n : ℤ)) k = F^[n] k := by
    intro n
    rw [zpow_natCast]
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ', iterate_succ_apply', ← ih]; rfl
  constructor
  · rintro ⟨t, ht, ⟨k', s⟩, ⟨hk, hs₀, hs₁⟩, h⟩
    rw [flow_mk, zero_add] at h
    obtain ⟨n, h₁, h₂⟩ := mk_eq_mk.1 h
    simp only at hk hs₀ hs₁ h₁ h₂
    have hn : (-1 : ℤ) < n := by
      have : ((-1 : ℤ) : R) < n := by
        push_cast
        rw [← h₂] at hs₁
        rw [neg_lt_iff_pos_add]
        exact lt_of_le_of_lt ht (sub_lt_iff_lt_add.1 hs₁ |>.trans_eq (add_comm _ _))
      exact_mod_cast this
    lift n to ℕ using (by omega)
    exact ⟨n, by rw [← hpow, h₁]; exact hk⟩
  · rintro ⟨n, hn⟩
    obtain ⟨u, hu₀, hu₁⟩ := exists_between (zero_lt_one' R)
    refine ⟨n + u, add_nonneg n.cast_nonneg hu₀.le, ⟨F^[n] k, u⟩, ⟨hn, hu₀, hu₁⟩, ?_⟩
    rw [flow_mk, zero_add]
    exact mk_eq_mk.2 ⟨n, hpow n, by simp⟩

variable [OrderTopology R] [Archimedean R]

instance [T2Space K] [LocallyCompactSpace K] [LocallyCompactSpace R] : T2Space (Suspension R F) := by
  haveI : T2Space (SuspensionCover R F) := inferInstanceAs (T2Space (K × R))
  haveI : LocallyCompactSpace (SuspensionCover R F) :=
    inferInstanceAs (LocallyCompactSpace (K × R))
  exact t2Space_of_properlyDiscontinuousVAdd_of_t2Space (Γ := ℤ) (T := SuspensionCover R F)

instance [CompactSpace K] [CompactIccSpace R] : CompactSpace (Suspension R F) := by
  refine ⟨?_⟩
  have hc : IsCompact ((fun p : K × R => mk F p.1 p.2) '' (Set.univ ×ˢ Set.Icc 0 1)) :=
    (isCompact_univ.prod isCompact_Icc).image continuous_mk
  convert hc
  refine (Set.eq_univ_of_forall (ind fun k s => ?_)).symm
  obtain ⟨n, hn, -⟩ := existsUnique_zsmul_near_of_pos (zero_lt_one' R) s
  simp only [zsmul_one] at hn
  refine ⟨((perm F ^ n) k, s - n), ⟨trivial, sub_nonneg.2 hn.1, ?_⟩, mk_eq_mk.2 ⟨n, rfl, rfl⟩⟩
  have := hn.2
  push_cast at this
  rw [sub_le_iff_le_add']
  exact this.le

instance [SecondCountableTopology K] [SecondCountableTopology R] :
    SecondCountableTopology (Suspension R F) := by
  haveI : SecondCountableTopology (SuspensionCover R F) :=
    inferInstanceAs (SecondCountableTopology (K × R))
  exact ContinuousConstVAdd.secondCountableTopology (Γ := ℤ) (T := SuspensionCover R F)

/-- The section is a closed copy of `K`. -/
theorem isClosedEmbedding_section [CompactSpace K] [T2Space K] [LocallyCompactSpace R] :
    IsClosedEmbedding fun k : K => mk F k (0 : R) :=
  (continuous_mk.comp (continuous_id.prodMk continuous_const)).isClosedEmbedding section_injective

end Suspension
end QOU.InformationTheory
