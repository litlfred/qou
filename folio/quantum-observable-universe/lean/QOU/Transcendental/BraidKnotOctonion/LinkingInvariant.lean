/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal
import BraidKnotOctonion.Topology.PL.HopfLink
import QOU.Core.CutLimit

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The linking number is a Δ-invariant; the Hopf link is not the unlink

`lk P Q` (`LinkingWellDefined`) is the cone count of any generic perturbation of two disjoint
polygons. This file proves:

* `lk_eq_lkCone`: `lk P Q = lkCone o P Q` when the cone point `o` reads only nonzero
  orientations for `(P, Q)` themselves;
* `lk_eq_zero_of_sep`: `lk P Q = 0` when `P` lies in `x₂ ≤ 0` and `Q` in `x₂ ≥ 1`;
* `lk_symm`, `lk_rotate`: symmetry and independence of the starting vertex;
* `lk_subdivideLast`: invariance under a Δ-move whose triangle misses `Q`;
* `lkL_deltaEquiv`: for two-component links, `lkL` is constant on Δ-equivalence classes;
* `hopfLink_not_deltaEquiv_unlink₂`: `lkL hopfLink = 1`, `lkL unlink₂ = 0`.

Every step is proved here; nothing is cited.
-/

namespace QOU.MathlibExt.PL

open Finset Polygon Metric Set Filter Topology

local notation "E3" => Fin 3 → ℝ

lemma Polygon.isClosed_carrier (P : Polygon ℝ E3) : IsClosed P.carrier :=
  isClosed_iUnion_of_finite fun _ => (isCompact_segment' _ _).isClosed

variable (P Q : Polygon ℝ E3)

/-- The configuration of `(P, Q)` itself, with cone point `o`. -/
def baseConf (o : E3) : Idx P.n Q.n → E3
  | none => o
  | some (.inl i) => P.v i
  | some (.inr j) => Q.v j

lemma baseConf_near (o : E3) {ε : ℝ} (hε : 0 < ε) : Near P Q ε (baseConf P Q o) :=
  ⟨fun i => by simp [baseConf, hε], fun j => by simp [baseConf, hε]⟩

/-- The five orientations that `iota p q a b c` reads are nonzero. -/
def ConeGen (p q a b c : E3) : Prop :=
  det4 a b c p ≠ 0 ∧ det4 a b c q ≠ 0 ∧ det4 p q a b ≠ 0 ∧ det4 p q b c ≠ 0 ∧ det4 p q c a ≠ 0

/-- The cone count is locally constant where all its terms read nonzero orientations. -/
lemma lkConeV_eventually_of {c : Idx P.n Q.n → E3}
    (hc : ∀ j i, ConeGen (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
      (c (some (.inl i))) (c (some (.inl (P.next i))))) :
    ∀ᶠ c' in 𝓝 c, lkConeV P Q c' = lkConeV P Q c := by
  have h : ∀ j i, ∀ᶠ c' in 𝓝 c,
      iota (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
        (c' (some (.inl i))) (c' (some (.inl (P.next i)))) =
      iota (c (some (.inr j))) (c (some (.inr (Q.next j)))) (c none)
        (c (some (.inl i))) (c (some (.inl (P.next i)))) := by
    intro j i
    obtain ⟨h1, h2, h3, h4, h5⟩ := hc j i
    exact iota_eventually_eq_of_continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt
      (continuous_apply _).continuousAt (continuous_apply _).continuousAt h1 h2 h3 h4 h5
  filter_upwards [Filter.eventually_all.2 fun j => Filter.eventually_all.2 (h j)] with c' hc'
  rw [lkConeV_eq, lkConeV_eq]
  exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => hc' j i

/-- **`lk` is the cone count at a cone point that is generic for `(P, Q)` itself.** -/
theorem lk_eq_lkCone (h : Disjoint P.carrier Q.carrier) (o : E3)
    (hc : ∀ j i, ConeGen (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) :
    lk P Q = lkCone o P Q := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  obtain ⟨t, ⟨ht1, ht2⟩, ht⟩ := mem_closure_iff_nhds.1
    (dense_generalPosition (baseConf P Q o)) _
    ((lkConeV_eventually_of P Q (c := baseConf P Q o) hc).and
      ((isOpen_near P Q ε).mem_nhds (baseConf_near P Q o hε)))
  rw [hs t ht ht2, ht1]
  rfl

/-- **Separated polygons have linking number zero.** -/
theorem lk_eq_zero_of_sep (h : Disjoint P.carrier Q.carrier) (hP : ∀ i, P.v i 2 ≤ 0)
    (hQ : ∀ j, 1 ≤ Q.v j 2) : lk P Q = 0 := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  have hδ : 0 < min ε (1 / 2) := lt_min hε (by norm_num)
  set δ := min ε (1 / 2) with hδdef
  have hU : IsOpen {y : Idx P.n Q.n → E3 | Near P Q δ y ∧ dist (y none) 0 < δ} :=
    (isOpen_near P Q δ).inter
      (isOpen_lt ((continuous_apply _).dist continuous_const) continuous_const)
  have hX : baseConf P Q 0 ∈ {y : Idx P.n Q.n → E3 | Near P Q δ y ∧ dist (y none) 0 < δ} :=
    ⟨baseConf_near P Q 0 hδ, by simp [baseConf, hδ]⟩
  obtain ⟨t, ⟨nt, ot⟩, ht⟩ :=
    mem_closure_iff_nhds.1 (dense_generalPosition (baseConf P Q 0)) _ (hU.mem_nhds hX)
  have nε : Near P Q ε t :=
    ⟨fun i => (nt.1 i).trans_le (min_le_left _ _), fun j => (nt.2 j).trans_le (min_le_left _ _)⟩
  have coord : ∀ y z : E3, dist y z < δ → |y 2 - z 2| < 1 / 2 := fun y z hyz => by
    have h1 := dist_le_pi_dist y z 2
    rw [Real.dist_eq] at h1
    have : δ ≤ 1 / 2 := min_le_right _ _
    linarith
  have lin : IsLinearMap ℝ (fun w : E3 => w 2) := (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2).isLinear
  have lo : ∀ y z : E3, dist y z < δ → z 2 ≤ 0 → y ∈ {w : E3 | w 2 < 1 / 2} := fun y z hyz hz => by
    have := coord y z hyz
    rw [abs_lt] at this
    show y 2 < 1 / 2
    linarith
  have hi : ∀ y z : E3, dist y z < δ → 1 ≤ z 2 → y ∈ {w : E3 | 1 / 2 < w 2} := fun y z hyz hz => by
    have := coord y z hyz
    rw [abs_lt] at this
    show 1 / 2 < y 2
    linarith
  rw [hs t ht nε, lkConeV_eq]
  refine Finset.sum_eq_zero fun j _ => Finset.sum_eq_zero fun i _ => iota_eq_zero_of_disjoint ?_
  have hseg : segment ℝ (t (some (.inr j))) (t (some (.inr (Q.next j)))) ⊆ {w : E3 | 1 / 2 < w 2} :=
    (convex_halfSpace_gt lin _).segment_subset (hi _ _ (nt.2 j) (hQ j))
      (hi _ _ (nt.2 _) (hQ _))
  have hhull : convexHull ℝ {t none, t (some (.inl i)), t (some (.inl (P.next i)))} ⊆
      {w : E3 | w 2 < 1 / 2} :=
    convexHull_min (triple_sub (lo _ _ ot (by simp)) (lo _ _ (nt.1 i) (hP i))
      (lo _ _ (nt.1 _) (hP _))) (convex_halfSpace_lt lin _)
  refine Set.disjoint_left.2 fun w h1 h2 => ?_
  have a := hseg h1
  have b := hhull h2
  simp only [mem_setOf_eq] at a b
  linarith

/-- **The linking number is symmetric.** -/
theorem lk_symm : lk Q P = lk P Q := by
  by_cases h : Disjoint P.carrier Q.carrier
  swap
  · rw [lk, lk, dif_neg h, dif_neg (fun h' => h h'.symm)]
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec Q P h.symm
  let Y : Option (Idx P.n Q.n) → E3 := fun a => match a with
    | some a => baseConf P Q 0 a
    | none => 0
  obtain ⟨y, hy, hd⟩ := exists_generalPosition_near Y (lt_min hε1 hε2)
  have hdist : ∀ a, dist (y a) (Y a) < min ε1 ε2 := fun a =>
    (dist_le_pi_dist y Y a).trans_lt (by rwa [dist_comm])
  let f : Idx Q.n P.n → Option (Idx P.n Q.n) := fun a => match a with
    | none => none
    | some (.inl j) => some (some (.inr j))
    | some (.inr i) => some (some (.inl i))
  have hf : Function.Injective f := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [f]
  have n1 : Near P Q ε1 (y ∘ some) :=
    ⟨fun i => (hdist (some (some (.inl i)))).trans_le (min_le_left _ _),
      fun j => (hdist (some (some (.inr j)))).trans_le (min_le_left _ _)⟩
  have n2 : Near Q P ε2 (y ∘ f) :=
    ⟨fun j => (hdist (some (some (.inr j)))).trans_le (min_le_right _ _),
      fun i => (hdist (some (some (.inl i)))).trans_le (min_le_right _ _)⟩
  rw [s1 _ (hy.comp (Option.some_injective _)) n1, s2 _ (hy.comp hf) n2]
  have hg : ∀ i j, GenPos6 (y none) (y (some (some (.inr j)))) (y (some (some (.inr (Q.next j)))))
      (y (some none)) (y (some (some (.inl i)))) (y (some (some (.inl (P.next i))))) :=
    fun i j => genPos6_of_generalPosition hy (i0 := none) (i1 := some (some (.inr j)))
      (i2 := some (some (.inr (Q.next j)))) (i3 := some none) (i4 := some (some (.inl i)))
      (i5 := some (some (.inl (P.next i))))
      (by simp [List.nodup_cons, P.next_ne, (P.next_ne _).symm, Q.next_ne, (Q.next_ne _).symm])
  exact (lkCone_symm (y (some none)) (y none) (P.withV fun i => y (some (some (.inl i))))
    (Q.withV fun j => y (some (some (.inr j)))) hg).symm

/-- Rotating `P` re-indexes each edge sum. -/
lemma edgeSum_rotate (F : E3 → E3 → ℤ) : edgeSum P.rotate F = edgeSum P F :=
  Equiv.sum_comp (finRotate (P.n + 1)) (fun i => F (P.v i) (P.v (P.next i)))

lemma lkCone_rotate (o : E3) : lkCone o P.rotate Q = lkCone o P Q := by
  have hL : lkCone o P.rotate Q =
      ∑ j, edgeSum P.rotate (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  have hR : lkCone o P Q = ∑ j, edgeSum P (fun x y => iota (Q.v j) (Q.v (Q.next j)) o x y) := rfl
  rw [hL, hR]
  simp only [edgeSum_rotate]

/-- **The starting vertex of `P` does not matter.** -/
theorem lk_rotate : lk P.rotate Q = lk P Q := by
  by_cases h : Disjoint P.carrier Q.carrier
  swap
  · rw [lk, lk, dif_neg h, dif_neg (by rwa [carrier_rotate])]
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec P.rotate Q (by rwa [carrier_rotate])
  obtain ⟨c, hc, nc⟩ := exists_generic_near P Q (lt_min hε1 hε2)
  let g : Idx P.n Q.n → Idx P.n Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl (P.next i))
    | some (.inr j) => some (.inr j)
  have hg : Function.Injective g := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [g, P.next_injective.eq_iff]
  have n1 : Near P Q ε1 c :=
    ⟨fun i => (nc.1 i).trans_le (min_le_left _ _), fun j => (nc.2 j).trans_le (min_le_left _ _)⟩
  have n2 : Near P.rotate Q ε2 (c ∘ g) :=
    ⟨fun i => (nc.1 (P.next i)).trans_le (min_le_right _ _),
      fun j => (nc.2 j).trans_le (min_le_right _ _)⟩
  rw [s1 c hc n1, s2 (c ∘ g) (hc.comp hg) n2]
  exact lkCone_rotate (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))
    (c none)

theorem lk_rotateBy_left (r : ℕ) : lk (P.rotateBy r) Q = lk P Q := by
  induction r with
  | zero => rfl
  | succ r ih => rw [Polygon.rotateBy, lk_rotate, ih]

theorem lk_rotateBy_right (r : ℕ) : lk P (Q.rotateBy r) = lk P Q := by
  rw [← lk_symm, lk_rotateBy_left, lk_symm]

/-- **Δ-move on the closing edge of `P`.** If the triangle `v_n v_0 z` misses `Q`, inserting
`z` on the closing edge does not change `lk`. -/
theorem lk_subdivideLast (z : E3) (h : Disjoint P.carrier Q.carrier)
    (h' : Disjoint (P.subdivideLast z).carrier Q.carrier)
    (htri : Disjoint (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) Q.carrier) :
    lk (P.subdivideLast z) Q = lk P Q := by
  obtain ⟨ε1, hε1, s1⟩ := lk_spec P Q h
  obtain ⟨ε2, hε2, s2⟩ := lk_spec _ Q h'
  obtain ⟨δ, hδ, hT⟩ := htri.exists_thickenings
    ((Set.toFinite _).isCompact_convexHull ℝ) Q.isClosed_carrier
  have hε : 0 < min (min ε1 ε2) δ := lt_min (lt_min hε1 hε2) hδ
  obtain ⟨c', hc', nc'⟩ := exists_generic_near (P.subdivideLast z) Q hε
  have hvc : ∀ i : Fin (P.n + 1), (P.subdivideLast z).v i.castSucc = P.v i := fun i => by
    simp [Polygon.subdivideLast]
  have hvl : (P.subdivideLast z).v (Fin.last (P.n + 1)) = z := by simp [Polygon.subdivideLast]
  let r : Idx P.n Q.n → Idx (P.subdivideLast z).n Q.n := fun a => match a with
    | none => none
    | some (.inl i) => some (.inl i.castSucc)
    | some (.inr j) => some (.inr j)
  have hr : Function.Injective r := by
    rintro (_ | a | a) (_ | b | b) hab <;> simp_all [r, Fin.castSucc_inj]
  have dP : ∀ i : Fin (P.n + 1), dist (c' (some (.inl i.castSucc))) (P.v i) < min (min ε1 ε2) δ :=
    fun i => by have := nc'.1 i.castSucc; rwa [hvc] at this
  have n1 : Near P Q ε1 (c' ∘ r) :=
    ⟨fun i => (dP i).trans_le ((min_le_left _ _).trans (min_le_left _ _)),
      fun j => (nc'.2 j).trans_le ((min_le_left _ _).trans (min_le_left _ _))⟩
  have n2 : Near (P.subdivideLast z) Q ε2 c' :=
    ⟨fun i => (nc'.1 i).trans_le ((min_le_left _ _).trans (min_le_right _ _)),
      fun j => (nc'.2 j).trans_le ((min_le_left _ _).trans (min_le_right _ _))⟩
  rw [s1 _ (hc'.comp hr) n1, s2 c' hc' n2]
  have e : ((P.subdivideLast z).withV fun i => c' (some (.inl i))) =
      (P.withV fun i => c' (some (.inl i.castSucc))).subdivideLast
        (c' (some (.inl (Fin.last _)))) := by
    show (⟨P.n + 1, _, _⟩ : Polygon ℝ E3) = ⟨P.n + 1, _, _⟩
    congr 1
    exact (Fin.snoc_init_self (α := fun _ => E3) (fun i => c' (some (.inl i)))).symm
  have hl0 : (Fin.last P.n : Fin (P.n + 1)) ≠ 0 := by
    rw [Ne, Fin.ext_iff]; simp; have := P.two_le; omega
  have hgen : ∀ j, GenPos6 (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) (c' none)
      (c' (some (.inl (Fin.last P.n).castSucc))) (c' (some (.inl (Fin.last (P.n + 1)))))
      (c' (some (.inl (0 : Fin (P.n + 1)).castSucc))) := fun j =>
    genPos6_of_generalPosition hc' (i0 := some (.inr j)) (i1 := some (.inr (Q.next j)))
      (i2 := none) (i3 := some (.inl (Fin.last P.n).castSucc))
      (i4 := some (.inl (Fin.last (P.n + 1)))) (i5 := some (.inl (0 : Fin (P.n + 1)).castSucc))
      (by simp [List.nodup_cons, Q.next_ne, (Q.next_ne _).symm, Fin.castSucc_inj, hl0,
        hl0.symm, (Fin.castSucc_lt_last _).ne, (Fin.castSucc_lt_last _).ne'])
  have mem : ∀ {p s : E3}, s ∈ convexHull ℝ {P.v (Fin.last _), P.v 0, z} → dist p s < δ →
      p ∈ thickening δ (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) :=
    fun hs hp => mem_thickening_iff.2 ⟨_, hs, hp⟩
  have hδ' : min (min ε1 ε2) δ ≤ δ := min_le_right _ _
  have hdisj : ∀ j, Disjoint (segment ℝ (c' (some (.inr j))) (c' (some (.inr (Q.next j)))))
      (convexHull ℝ {c' (some (.inl (Fin.last P.n).castSucc)),
        c' (some (.inl (Fin.last (P.n + 1)))), c' (some (.inl (0 : Fin (P.n + 1)).castSucc))}) := by
    intro j
    have hull : convexHull ℝ {c' (some (.inl (Fin.last P.n).castSucc)),
        c' (some (.inl (Fin.last (P.n + 1)))), c' (some (.inl (0 : Fin (P.n + 1)).castSucc))} ⊆
        thickening δ (convexHull ℝ {P.v (Fin.last _), P.v 0, z}) :=
      convexHull_min
        (triple_sub (mem (s := P.v (Fin.last _)) (subset_convexHull ℝ _ (by simp))
            ((dP _).trans_le hδ'))
          (mem (s := z) (subset_convexHull ℝ _ (by simp))
            (by have := nc'.1 (Fin.last (P.n + 1)); rw [hvl] at this; exact this.trans_le hδ'))
          (mem (s := P.v 0) (subset_convexHull ℝ _ (by simp)) ((dP _).trans_le hδ')))
        ((convex_convexHull ℝ _).thickening δ)
    have seg : segment ℝ (c' (some (.inr j))) (c' (some (.inr (Q.next j)))) ⊆
        thickening δ Q.carrier :=
      (((convex_segment _ _).thickening δ).segment_subset
        (mem_thickening_iff.2 ⟨_, left_mem_segment ℝ _ _, (nc'.2 j).trans_le hδ'⟩)
        (mem_thickening_iff.2 ⟨_, right_mem_segment ℝ _ _, (nc'.2 _).trans_le hδ'⟩)).trans
        (thickening_subset_of_subset δ (Q.edge_subset_carrier j))
    exact (hT.mono hull seg).symm
  rw [lkConeV, e]
  exact lkCone_delta_left (c' none) (c' (some (.inl (Fin.last _))))
    (P.withV fun i => c' (some (.inl i.castSucc))) (Q.withV fun j => c' (some (.inr j)))
    hgen hdisj

/-! ## Two-component links -/

/-- **The linking number of a two-component link** (`0` for other links). -/
noncomputable def lkL (L : PolygonalLink ℝ E3) : ℤ :=
  if h : L.k = 2 then lk (L.comp ⟨0, by omega⟩) (L.comp ⟨1, by omega⟩) else 0

lemma lkL_eq (L : PolygonalLink ℝ E3) (h : L.k = 2) (i j : Fin L.k) (hij : i ≠ j) :
    lkL L = lk (L.comp i) (L.comp j) := by
  rw [lkL, dif_pos h]
  have hi := i.2
  have hj := j.2
  have hv : i.val ≠ j.val := fun e => hij (Fin.ext e)
  rcases Nat.lt_or_ge i.val 1 with h1 | h1
  · have ei : i = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
  · have ei : i = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
    exact lk_symm _ _

lemma exists_other {L : PolygonalLink ℝ E3} (h : L.k = 2) (m : Fin L.k) : ∃ m' : Fin L.k, m' ≠ m :=
  ⟨⟨1 - m.val, by omega⟩, fun e => by
    have := congrArg Fin.val e
    simp only at this
    have := m.2
    omega⟩

/-- **`lkL` is invariant under one move.** -/
theorem lkL_move {L L' : PolygonalLink ℝ E3} (hm : Move L L') : lkL L = lkL L' := by
  cases hm with
  | relabel e r h =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [lkL, lkL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := exists_other h2 ⟨0, by omega⟩
    rw [lkL_eq L h2 _ _ hm'.symm, lkL_eq L' (hk ▸ h2) _ _ (e.injective.ne hm'.symm), h, h,
      lk_rotateBy_left, lk_rotateBy_right]
  | delta e m c hother hmm htri =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [lkL, lkL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := exists_other h2 m
    have hd : Disjoint (L.comp m).carrier (L.comp m').carrier := L.disjoint hm'.symm
    have hd' : Disjoint (L'.comp (e m)).carrier (L'.comp (e m')).carrier :=
      L'.disjoint (e.injective.ne hm'.symm)
    rw [hmm, hother m' hm'] at hd'
    rw [lkL_eq L h2 _ _ hm'.symm, lkL_eq L' (hk ▸ h2) _ _ (e.injective.ne hm'.symm), hmm,
      hother m' hm']
    exact (lk_subdivideLast _ _ c hd hd' (deltaTriangle_disjoint_comp L m c htri m' hm')).symm

/-- **The linking number is an invariant of Δ-equivalence.** -/
theorem lkL_deltaEquiv {L L' : PolygonalLink ℝ E3} (h : DeltaEquiv L L') : lkL L = lkL L' := by
  induction h with
  | rel _ _ h => exact lkL_move h
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

/-! ## The Hopf link and the unlink -/

theorem hopf_coneGen : ∀ (j i : Fin 3),
    ConeGen (hopfQ.v j) (hopfQ.v (hopfQ.next j)) hopfO (hopfP.v i) (hopfP.v (hopfP.next i)) := by
  have r0 : finRotate 3 0 = 1 := by decide
  have r1 : finRotate 3 1 = 2 := by decide
  have r2 : finRotate 3 2 = 0 := by decide
  intro j i
  fin_cases i <;> fin_cases j <;>
    simp only [ConeGen, Polygon.next, hopfP, hopfQ, hopfO, det4, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, r0, r1, r2, Matrix.cons_val_zero, Matrix.cons_val_one, vec3_two,
      vec3_two'] <;>
    norm_num

theorem lk_hopf : lk hopfP hopfQ = 1 := by
  rw [lk_eq_lkCone hopfP hopfQ hopf_disjoint hopfO hopf_coneGen, hopf_lkCone]

theorem lkL_hopfLink : lkL hopfLink = 1 := by
  rw [lkL, dif_pos (show hopfLink.k = 2 from rfl)]
  exact lk_hopf

theorem lkL_unlink₂ : lkL unlink₂ = 0 := by
  rw [lkL, dif_pos (show unlink₂.k = 2 from rfl)]
  exact lk_eq_zero_of_sep _ _ (unlink₂.disjoint (by decide))
    (fun i => by fin_cases i <;> simp [unlink₂, stdTriangle])
    (fun j => by fin_cases j <;> simp [unlink₂, stdTriangle])

/-- **The Hopf link is not the unlink**: their linking numbers are `1` and `0`. -/
theorem hopfLink_not_deltaEquiv_unlink₂ : ¬ DeltaEquiv hopfLink unlink₂ := fun h => by
  have := lkL_deltaEquiv h
  rw [lkL_hopfLink, lkL_unlink₂] at this
  exact absurd this (by norm_num)

/-- Finite-resolution located-cut certificate routing `lk`, `lkConeV`, `Near`, and `Polygon.withV`:
for disjoint polygons `P, Q`, there exists a vertex-perturbation resolution `ε > 0` such that
every general-position perturbation `c` within `Near P Q ε c` has its integer cone count
`lkConeV P Q c = lkCone (c none) (P.withV fun i => c (some (.inl i))) (Q.withV fun j => c (some (.inr j)))`
converging as a constant rational sequence cut (`QOU.Core.CutLimit.ConvergesTo`) to `(lk P Q : ℚ)`. -/
def lk_withinResolution_convergesTo (h : Disjoint P.carrier Q.carrier) :
    PLift (∃ ε > 0, ∀ c, GeneralPosition c → Near P Q ε c →
      lkConeV P Q c = lkCone (c none) (P.withV fun i => c (some (.inl i)))
        (Q.withV fun j => c (some (.inr j))) ∧
      QOU.Core.CutLimit.ConvergesTo (fun _ : ℕ => (lkConeV P Q c : ℚ)) (lk P Q : ℚ)) :=
  ⟨let ⟨ε, hε, hs⟩ := lk_spec P Q h
   ⟨ε, hε, fun c hc hnear =>
     ⟨rfl, QOU.Core.CutLimit.convergesTo_of_rate (C := 0) fun _ => by
       rw [hs c hc hnear, sub_self, abs_zero, zero_div]⟩⟩⟩

end QOU.MathlibExt.PL
