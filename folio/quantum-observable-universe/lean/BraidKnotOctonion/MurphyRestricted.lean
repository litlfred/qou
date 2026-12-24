import BraidKnotOctonion.MurphyWordVector

/-!
# The simple modules of the Hecke algebra are labelled by restricted partitions

`K` is a commutative ring, `q ∈ K` a unit, `H = H_{n+1}(q)` and `S^λ` the cell module of a partition
`λ` of `n + 1`. Write `[m] = 1 + q + ⋯ + q^{m−1}`.

* `gram_eq_zero`: if `[m] = 0` for some `1 ≤ m ≤ λ_j − λ_{j+1}`, the Gram form of `S^λ` is zero.
* `exists_isUnit_gram`: if `[m]` is a unit for all such `m`, the Gram form of `S^λ` has a unit value.
* `radical_ne_top_iff_restricted`: if each `[m]` with `1 ≤ m ≤ n + 1` is zero or a unit, then
  `D^λ = S^λ / rad S^λ` is not zero exactly when `λ` is restricted: no `[m]` with
  `1 ≤ m ≤ λ_j − λ_{j+1}` is zero.
* `simple_classification`: over a field, `λ ↦ D^λ` is a bijection from the restricted partitions to
  the isomorphism classes of simple `H`-modules.
* `restricted_iff`: if `e ≥ 1` is the least number with `[e] = 0`, then `λ` is restricted exactly
  when `λ_j − λ_{j+1} < e` for all `j`; if there is no such `e`, every `λ` is restricted.

The proof is a computation with words. The Gram form of `S^λ` is the invariant form on the words with
`λ`-content (`MurphyWords.gw_mul_kappa`). The operators that change one letter make it vanish in the
first case (`RowWords.pair_eq_zero`), and a product of generators that gathers the ends of the rows
gives a unit in the second (`RowWords.isUnit_value`).

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, Theorem 6.3 and Theorem 7.6
-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Theorem 3.24
-/

set_option autoImplicit false

namespace QOU.BraidKnot.MurphyRestricted

open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeStarRing (hstar hstar_mul)
open QOU.BraidKnot.MurphySpanning (hstar_xComp)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.MurphySimple
open QOU.BraidKnot.MurphyWords
open QOU.BraidKnot.RowWords

variable {n : ℕ} {K : Type*} [CommRing K] {q : K}

/-! ### Row lengths and their differences -/

theorem gap_eq : ∀ (l : List ℕ) (z : ℕ), z ∈ gap l → ∃ j, z = l.getD j 0 - l.getD (j + 1) 0
  | [], z, h => by simp [gap] at h
  | [a], z, h => ⟨0, by simpa [gap] using h⟩
  | a :: b :: l, z, h => by
    rcases List.mem_cons.1 h with rfl | h
    · exact ⟨0, by simp⟩
    · obtain ⟨j, hj⟩ := gap_eq (b :: l) z h
      exact ⟨j + 1, by simpa using hj⟩

theorem hL_lt : ∀ (l : List ℕ) (p : ℕ), l.Pairwise (· ≥ ·) → ∀ i ∈ hL p l, i + 1 < p + l.sum
  | [], _, _, i, h => by simp [hL] at h
  | a :: l, p, hl, i, h => by
    have hl' := (List.pairwise_cons.1 hl).2
    rw [List.sum_cons]
    have hg : ∀ (l : List ℕ) (a p : ℕ), (a :: l).Pairwise (· ≥ ·) → ∀ i ∈ gL p (a :: l),
        i + 1 < p + (a + l.sum) := by
      intro l
      induction l with
      | nil => intro a p _ i h; simp [gL] at h
      | cons b l ih =>
        intro a p hl i h
        have hab : b ≤ a := (List.pairwise_cons.1 hl).1 b (by simp)
        rw [List.sum_cons]
        rcases List.mem_append.1 h with h | h
        · have := blL_lt _ _ _ i h; omega
        · have := ih b (p + a) (List.pairwise_cons.1 hl).2 i h; omega
    rcases List.mem_append.1 h with h | h
    · have := hL_lt l (p + a) hl' i h; omega
    · exact hg l a p hl i h

/-- The letters of the descending word are smaller than the length of the word. -/
theorem lt_of_mem_wd (p : Nat.Partition (n + 1)) : ∀ x ∈ wd (rows p), x < n + 1 := by
  intro x hx
  rw [wd, List.mem_flatten] at hx
  obtain ⟨r, hr, hxr⟩ := hx
  obtain ⟨b, hb, rfl⟩ := List.mem_map.1 hr
  have h1 := mem_dn.1 hxr
  have h2 := List.single_le_sum (fun x _ => Nat.zero_le x) b hb
  rw [rows_sum] at h2
  omega

/-! ### The Gram form through the form on words -/

variable [Invertible q]

theorem isUnit_gw (w : List ℕ) : IsUnit (gw q w) := by
  induction w with
  | nil => exact isUnit_one
  | cons a l ih => exact ((isUnit_of_invertible q).pow _).mul ih

/-- Each Gram value is a value of the form on words, up to the unit `g(w_λ)`. -/
theorem gw_mul_gram (p : Nat.Partition (n + 1)) {x y : cellModule K q p}
    {a b : QOU.Hecke.IwahoriHecke K q n} (ha : x.1 = Submodule.Quotient.mk (a * xl K q p))
    (hb : y.1 = Submodule.Quotient.mk (b * xl K q p)) :
    gw q (wd (rows p)) * gram K q p x y
      = pair q (n + 1) (n + 1) (rep K q n (hstar K q n a * b) (zeta (rows p))) (zeta (rows p)) := by
  rw [gram_apply K q p x y ha hb, ← gw_mul_kappa p _ (lt_of_mem_wd p)]
  congr 2
  rw [hstar_mul, hstar_xComp]
  simp only [mul_assoc]

/-- **The Gram form of `S^λ` is zero** if `1 + q + ⋯ + q^{m−1} = 0` for some
`1 ≤ m ≤ λ_j − λ_{j+1}`. -/
theorem gram_eq_zero (p : Nat.Partition (n + 1)) {j m : ℕ} (hm : 1 ≤ m)
    (hj : m ≤ (rows p).getD j 0 - (rows p).getD (j + 1) 0) (h0 : qn q m = 0)
    (x y : cellModule K q p) : gram K q p x y = 0 := by
  obtain ⟨a, ha⟩ := exists_mul_xl K q p x
  obtain ⟨b, hb⟩ := exists_mul_xl K q p y
  refine (isUnit_gw (q := q) (wd (rows p))).mul_left_cancel ?_
  rw [gw_mul_gram p ha hb, mul_zero]
  have hlen : j < (rows p).length := by
    by_contra hc
    rw [List.getD_eq_default _ _ (not_lt.1 hc)] at hj; omega
  have hjm : (rows p).getD j 0 ∈ rows p := by
    rw [List.getD_eq_getElem _ _ hlen]; exact List.getElem_mem hlen
  have hle : (rows p).getD j 0 ≤ n + 1 := by
    rw [← rows_sum p]; exact List.single_le_sum (fun x _ => Nat.zero_le x) _ hjm
  have hzl : OfLength (n + 1) (zeta (K := K) (rows p)) := by
    have := zeta_ofLength (K := K) (rows p); rwa [rows_sum] at this
  refine pair_eq_zero q (c := (rows p).getD (j + 1) 0) (m := m) (by omega) h0 _ _ _ ?_ ?_ ?_
  · intro b h1 h2 w
    refine opE_zeta q b _ (fun a ha hba => ?_) w
    obtain ⟨k, hk, rfl⟩ := List.getElem_of_mem ha
    have hanti : ∀ i k, i ≤ k → (rows p).getD k 0 ≤ (rows p).getD i 0 := fun i k hik => by
      rw [rowLens_getD, rowLens_getD]; exact (shape p).1.rowLen_anti i k hik
    rw [← List.getD_eq_getElem _ 0 hk] at hba ⊢
    rcases Nat.lt_or_ge j k with h | h
    · have := hanti (j + 1) k h; omega
    · have := hanti k j h; omega
  · intro b _ _ w
    exact opF_rep b _ _ hzl (opF_zeta q b _) w
  · intro w hw
    refine rep_eq_zero _ _ w fun w' hw' => ?_
    refine zeta_eq_zero_of_notMem _ w' ((rows p).getD (j + 1) 0) _ hjm (by omega) fun h => ?_
    exact hw _ (hw'.subset h) ⟨le_rfl, by omega⟩

/-- **The Gram form of `S^λ` has a unit value** if `1 + q + ⋯ + q^{m−1}` is a unit for all
`1 ≤ m ≤ λ_j − λ_{j+1}`. -/
theorem exists_isUnit_gram (p : Nat.Partition (n + 1))
    (h : ∀ j m, 1 ≤ m → m ≤ (rows p).getD j 0 - (rows p).getD (j + 1) 0 → IsUnit (qn q m)) :
    ∃ x y : cellModule K q p, IsUnit (gram K q p x y) := by
  have hl := rowLens_pairwise (shape p).1
  have hzl : OfLength (n + 1) (zeta (K := K) (rows p)) := by
    have := zeta_ofLength (K := K) (rows p); rwa [rows_sum] at this
  obtain ⟨a, ha⟩ := exists_rep_eq_act (K := K) (q := q) (n := n) (hL 0 (rows p)) fun i hi => by
    have := hL_lt (rows p) 0 hl i hi
    rw [rows_sum] at this; omega
  have hu := isUnit_value q (isUnit_of_invertible q) (n + 1) (rows p) hl
    (fun a ha => by
      rw [← rows_sum p]; exact List.single_le_sum (fun x _ => Nat.zero_le x) _ ha)
    fun z hz m h1 h2 => by
      obtain ⟨j, rfl⟩ := gap_eq _ z hz
      exact h j m h1 h2
  rw [rows_sum, ← ha _ hzl] at hu
  refine ⟨cellGen K q p, a • cellGen K q p, ?_⟩
  have h1 := gw_mul_gram p (x := cellGen K q p) (y := a • cellGen K q p) (a := 1) (b := a)
    (by rw [one_mul]; rfl) rfl
  rw [QOU.BraidKnot.HeckeStarRing.hstar_one, one_mul] at h1
  rw [← h1] at hu
  exact isUnit_of_mul_isUnit_right hu

/-! ### The classification -/

/-- `λ` is restricted for `q`: `1 + q + ⋯ + q^{m−1} ≠ 0` for all `1 ≤ m ≤ λ_j − λ_{j+1}`. -/
def Restricted (q : K) (p : Nat.Partition (n + 1)) : Prop :=
  ∀ j m, 1 ≤ m → m ≤ (rows p).getD j 0 - (rows p).getD (j + 1) 0 → qn q m ≠ 0

omit [Invertible q] in
/-- With `e` the least positive number with `[e] = 0`, `λ` is restricted exactly when
`λ_j − λ_{j+1} < e` for all `j`. -/
theorem restricted_iff (p : Nat.Partition (n + 1)) {e : ℕ} (he : 1 ≤ e) (h0 : qn q e = 0)
    (hmin : ∀ m, 1 ≤ m → m < e → qn q m ≠ 0) :
    Restricted q p ↔ ∀ j, (rows p).getD j 0 - (rows p).getD (j + 1) 0 < e := by
  constructor
  · intro h j
    by_contra hc
    exact h j e he (not_lt.1 hc) h0
  · intro h j m h1 h2
    exact hmin m h1 (h2.trans_lt (h j))

omit [Invertible q] in
theorem restricted_of_forall (p : Nat.Partition (n + 1)) (h : ∀ m, 1 ≤ m → qn q m ≠ 0) :
    Restricted q p := fun _ m h1 _ => h m h1

/-- **`D^λ ≠ 0` exactly when `λ` is restricted**, over a commutative ring in which each
`1 + q + ⋯ + q^{m−1}`, `1 ≤ m ≤ n + 1`, is zero or a unit. -/
theorem radical_ne_top_iff_restricted [Nontrivial K]
    (hq : ∀ m, 1 ≤ m → m ≤ n + 1 → qn q m = 0 ∨ IsUnit (qn q m)) (p : Nat.Partition (n + 1)) :
    radical K q p ≠ ⊤ ↔ Restricted q p := by
  rw [radical_ne_top_iff]
  constructor
  · rintro ⟨x, y, hxy⟩ j m h1 h2 h0
    exact hxy (gram_eq_zero p h1 h2 h0 x y)
  · intro h
    obtain ⟨x, y, hxy⟩ := exists_isUnit_gram (q := q) p fun j m h1 h2 => by
      have hle : (rows p).getD j 0 ≤ n + 1 := by
        by_cases hj : j < (rows p).length
        · rw [List.getD_eq_getElem _ _ hj, ← rows_sum p]
          exact List.single_le_sum (fun x _ => Nat.zero_le x) _ (List.getElem_mem hj)
        · rw [List.getD_eq_default _ _ (not_lt.1 hj)]; omega
      exact (hq m h1 (by omega)).resolve_left (h j m h1 h2)
    exact ⟨x, y, hxy.ne_zero⟩

/-- **The simple modules of `H_{n+1}(q)` at any unit `q` of a field** (Dipper–James): `D^λ` is simple
for `λ` restricted, these are pairwise non-isomorphic, and every simple module is one of them. -/
theorem simple_classification (hK : IsField K) :
    (∀ p : Nat.Partition (n + 1), Restricted q p →
      IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) (simpleHead K q p)) ∧
    (∀ p r : Nat.Partition (n + 1), Restricted q p → Restricted q r →
      Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] simpleHead K q r) → p = r) ∧
    (∀ (L : Type*) [AddCommGroup L] [Module (QOU.Hecke.IwahoriHecke K q n) L],
      IsSimpleModule (QOU.Hecke.IwahoriHecke K q n) L →
      ∃ p : Nat.Partition (n + 1), Restricted q p ∧
        Nonempty (simpleHead K q p ≃ₗ[QOU.Hecke.IwahoriHecke K q n] L)) := by
  haveI : Nontrivial K := hK.nontrivial
  have hq : ∀ m, 1 ≤ m → m ≤ n + 1 → qn q m = 0 ∨ IsUnit (qn q m) := fun m _ _ => by
    by_cases h : qn q m = 0
    · exact Or.inl h
    · obtain ⟨b, hb⟩ := hK.mul_inv_cancel h
      exact Or.inr ⟨⟨_, b, hb, by rw [mul_comm, hb]⟩, rfl⟩
  have hG := gramUnits_of_isField (n := n) K q hK
  have hR := radical_ne_top_iff_restricted (n := n) hq
  refine ⟨fun p hp => isSimpleModule_simpleHead K q p (hG p) ((hR p).2 hp),
    fun p r hp hr ⟨e⟩ => eq_of_simpleHead_equiv K q (hG p) (hG r) ((hR p).2 hp) ((hR r).2 hr) e, ?_⟩
  intro L _ _ hL
  obtain ⟨p, hp, e⟩ := exists_simpleHead_equiv (L := L) K q hG
  exact ⟨p, (hR p).1 hp, e⟩

end QOU.BraidKnot.MurphyRestricted
