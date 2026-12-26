import HeckeTemperleyLieb.StrictFlagCount
import HeckeTemperleyLieb.NilpotentOverRing

/-!
# Jordan types of nilpotent endomorphisms over a field, by ranks

The Jordan form itself is proved over any ring in `NilpotentOverRing`. Here is what is special to
fields: the ranks of the powers determine the class. With `JType` as in `StrictFlagCount` (the
column lengths of the Jordan type):

* `jType_iff_hasForm`: the type by ranks is the type of `NilpotentOverRing`;
* `exists_equiv_of_jType`: two nilpotents of the same type are conjugate;
* `exists_diagram`: every nilpotent has a Young diagram as its type;
* `shift_rank`: the ranks of the powers of the shift, over any non-zero commutative ring.

Over `ℤ` the first three fail: `e₂ ↦ e₁` and `e₂ ↦ 2 e₁` on `ℤ²` have the same ranks and are not
conjugate, and the second has no Jordan form.
-/

open scoped BigOperators

namespace QOU.Springer

open Module Submodule QOU.Mathlib

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

/-- The column lengths of a type decrease. -/
lemma jType_anti {N : End F V} {W : Submodule F V} (hW : W.map N ≤ W) {c : ℕ → ℕ}
    (h : JType N W c) : Antitone c := antitone_nat_of_succ_le fun j => by
  have a := finrank_sup_Kj N hW h j
  have b := finrank_sup_Kj N hW h (j + 1)
  have : finrank F (W.map N ⊔ Kj N W j : Submodule F V) ≤
      finrank F (W.map N ⊔ Kj N W (j + 1) : Submodule F V) :=
    Submodule.finrank_mono (sup_le_sup_left (Kj_mono N W (Nat.le_succ j)) _)
  omega

omit [FiniteDimensional F V] in
lemma jType_finrank {N : End F V} {W : Submodule F V} {c : ℕ → ℕ} (h : JType N W c) (j : ℕ) :
    finrank F (W.map (N ^ j)) + ∑ i ∈ Finset.range j, c i = finrank F W := by
  induction j with
  | zero => rw [map_pow_zero, Finset.sum_range_zero, add_zero]
  | succ j ih => rw [Finset.sum_range_succ, ← ih, ← h.2 j]; ring

lemma sum_colLen (μ : YoungDiagram) (r : ℕ) :
    ∑ j ∈ Finset.range r, μ.colLen j = (μ.cells.filter fun x => x.2 < r).card := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [Finset.sum_range_succ, ih, YoungDiagram.colLen_eq_card, ← Finset.card_union_of_disjoint]
    · congr 1
      ext x
      simp only [Finset.mem_union, Finset.mem_filter, YoungDiagram.mem_col_iff,
        YoungDiagram.mem_cells]
      constructor
      · rintro (h | h) <;> exact ⟨h.1, by omega⟩
      · rintro ⟨h1, h2⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 h2 with h | h
        · exact Or.inl ⟨h1, h⟩
        · exact Or.inr ⟨h1, h⟩
    · rw [Finset.disjoint_left]
      intro x hx hx'
      have := (Finset.mem_filter.1 hx).2
      have := (YoungDiagram.mem_col_iff.1 hx').2
      omega

lemma snd_lt_of_mem {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ) : x.2 < μ.cells.card := by
  have h : (Finset.range (x.2 + 1)).image (fun j => (x.1, j)) ⊆ μ.cells := by
    intro y hy
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hy
    exact (YoungDiagram.mem_cells _).2
      (μ.up_left_mem le_rfl (by have := Finset.mem_range.1 hj; omega) (show (x.1, x.2) ∈ μ from hx))
  have := Finset.card_le_card h
  rw [Finset.card_image_of_injective _ fun a b h => (Prod.ext_iff.1 h).2, Finset.card_range] at this
  exact this

lemma sum_colLen_all (μ : YoungDiagram) {r : ℕ} (hr : μ.cells.card ≤ r) :
    ∑ j ∈ Finset.range r, μ.colLen j = μ.cells.card := by
  rw [sum_colLen, Finset.filter_true_of_mem fun x hx =>
    (snd_lt_of_mem ((YoungDiagram.mem_cells _).1 hx)).trans_le hr]

lemma colLen_eq_zero (μ : YoungDiagram) {j : ℕ} (hj : μ.cells.card ≤ j) : μ.colLen j = 0 := by
  by_contra h
  have := snd_lt_of_mem (YoungDiagram.mem_iff_lt_colLen.2 (Nat.pos_of_ne_zero h))
  dsimp only at this
  omega

omit [FiniteDimensional F V] in
/-- The type of `N` on `V` has `dim V` cells. -/
lemma jType_card {N : End F V} {μ : YoungDiagram} (h : JType N ⊤ μ.colLen) :
    μ.cells.card = finrank F V := by
  obtain ⟨s, hs⟩ := h.1
  have h1 := jType_finrank h (s + μ.cells.card)
  have h2 : (⊤ : Submodule F V).map (N ^ (s + μ.cells.card)) = ⊥ :=
    le_bot_iff.1 (hs ▸ map_pow_anti N le_top (Nat.le_add_right _ _))
  rw [h2, finrank_bot, zero_add, sum_colLen_all μ (Nat.le_add_left _ _), finrank_top] at h1
  exact h1

/-- **Every nilpotent has a type.** -/
theorem exists_diagram {N : End F V} (hN : IsNilpotent N) :
    ∃ μ : YoungDiagram, JType N ⊤ μ.colLen := by
  obtain ⟨s, hs⟩ := hN
  have hbot : (⊤ : Submodule F V).map (N ^ s) = ⊥ := by rw [hs, Submodule.map_zero]
  let c : ℕ → ℕ := fun j =>
    finrank F ((⊤ : Submodule F V).map (N ^ j)) - finrank F ((⊤ : Submodule F V).map (N ^ (j + 1)))
  have hc : JType N ⊤ c := ⟨⟨s, hbot⟩, fun j => by
    have := Submodule.finrank_mono (map_pow_anti N (W := ⊤) le_top (Nat.le_add_right j 1))
    show _ + (_ - _) = _
    omega⟩
  have hanti := jType_anti le_top hc
  have hz : ∀ j, s ≤ j → c j = 0 := fun j hj => by
    have h1 : (⊤ : Submodule F V).map (N ^ j) = ⊥ :=
      le_bot_iff.1 (hbot ▸ map_pow_anti N le_top hj)
    have := hc.2 j
    rw [h1, finrank_bot] at this
    omega
  let μ : YoungDiagram :=
    { cells := (Finset.range (c 0) ×ˢ Finset.range s).filter fun x => x.1 < c x.2
      isLowerSet := by
        rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨h1, h2⟩ hx
        simp only [Finset.coe_filter, Finset.mem_product, Finset.mem_range, Set.mem_setOf_eq]
          at hx ⊢
        dsimp only at h1 h2
        have := hanti h2
        have := hanti (Nat.zero_le b')
        omega }
  have hμ : μ.colLen = c := by
    funext j
    refine eq_of_forall_lt_iff fun i => ?_
    rw [← YoungDiagram.mem_iff_lt_colLen, ← YoungDiagram.mem_cells]
    show (i, j) ∈ (Finset.range (c 0) ×ˢ Finset.range s).filter _ ↔ _
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_range]
    refine ⟨fun h => h.2, fun h => ⟨⟨h.trans_le (hanti (Nat.zero_le j)), ?_⟩, h⟩⟩
    by_contra hs'
    rw [hz j (by omega)] at h
    omega
  exact ⟨μ, hμ ▸ hc⟩

/-- `ker N^j` for the shift has a coordinate for each cell in the first `j` columns. -/
lemma finrank_ker_shift {F : Type} [CommRing F] [Nontrivial F] (μ : YoungDiagram) (j : ℕ) :
    finrank F (LinearMap.ker (shift F μ ^ j)) = ∑ i ∈ Finset.range j, μ.colLen i := by
  let I : Set μ.cells := {x | x.1.2 < j}
  have hker : LinearMap.ker (shift F μ ^ j) =
      ⨅ i ∈ Iᶜ, LinearMap.ker (LinearMap.proj i : (μ.cells → F) →ₗ[F] F) := by
    ext f
    simp only [LinearMap.mem_ker, Submodule.mem_iInf, LinearMap.proj_apply]
    constructor
    · intro h y hy
      have hy' : j ≤ y.1.2 := not_lt.1 hy
      have hm : (y.1.1, y.1.2 - j) ∈ μ.cells := (YoungDiagram.mem_cells _).2
        (μ.up_left_mem le_rfl (Nat.sub_le _ _) ((YoungDiagram.mem_cells _).1 y.2))
      have := congrFun h ⟨_, hm⟩
      have he : (y.1.1, y.1.2 - j + j) = y.1 := Prod.ext rfl (Nat.sub_add_cancel hy')
      have hm' : (y.1.1, y.1.2 - j + j) ∈ μ.cells := by rw [he]; exact y.2
      rw [shift_pow, dif_pos hm'] at this
      rw [Pi.zero_apply] at this
      rw [← this]
      exact congrArg f (Subtype.ext he.symm)
    · intro h
      funext x
      rw [shift_pow]
      split_ifs with hx
      · exact h ⟨_, hx⟩ (by show ¬ (x.1.2 + j < j); omega)
      · rfl
  rw [hker, (LinearMap.iInfKerProjEquiv F (fun _ : μ.cells => F) (I := I) (J := Iᶜ)
    disjoint_compl_right (by rw [Set.union_compl_self])).finrank_eq, finrank_fintype_fun_eq_card,
    sum_colLen]
  rw [Fintype.card_subtype]
  refine Finset.card_bij (fun x _ => x.1) (fun x hx => ?_) (fun _ _ _ _ h => Subtype.ext h)
    fun x hx => ?_
  · exact Finset.mem_filter.2 ⟨x.2, (Finset.mem_filter.1 hx).2⟩
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hx
    exact ⟨⟨x, h1⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, h2⟩, rfl⟩

/-- **Every Young diagram is the type of a nilpotent**, given by the ranks of its powers, over any
non-zero commutative ring. -/
theorem shift_rank {F : Type} [CommRing F] [Nontrivial F] (μ : YoungDiagram) (j : ℕ) :
    finrank F (LinearMap.range (shift F μ ^ j)) + ∑ i ∈ Finset.range j, μ.colLen i =
      μ.cells.card := by
  let I : Set μ.cells := {x | (x.1.1, x.1.2 + j) ∈ μ.cells}
  have hran : LinearMap.range (shift F μ ^ j) =
      ⨅ i ∈ Iᶜ, LinearMap.ker (LinearMap.proj i : (μ.cells → F) →ₗ[F] F) := by
    ext f
    simp only [Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.proj_apply]
    constructor
    · rintro ⟨g, rfl⟩ x hx
      rw [shift_pow]
      exact dif_neg hx
    · intro h
      refine ⟨fun y => if hy : j ≤ y.1.2 then f ⟨(y.1.1, y.1.2 - j), (YoungDiagram.mem_cells _).2
        (μ.up_left_mem le_rfl (Nat.sub_le _ _) ((YoungDiagram.mem_cells _).1 y.2))⟩ else 0, ?_⟩
      funext x
      rw [shift_pow]
      by_cases hx : (x.1.1, x.1.2 + j) ∈ μ.cells
      · rw [dif_pos hx, dif_pos (show j ≤ x.1.2 + j from Nat.le_add_left _ _)]
        exact congrArg f (Subtype.ext (Prod.ext rfl (Nat.add_sub_cancel _ _)))
      · rw [dif_neg hx]; exact (h x hx).symm
  rw [hran, (LinearMap.iInfKerProjEquiv F (fun _ : μ.cells => F) (I := I) (J := Iᶜ)
    disjoint_compl_right (by rw [Set.union_compl_self])).finrank_eq, finrank_fintype_fun_eq_card,
    sum_colLen, ← Finset.filter_card_add_filter_neg_card_eq_card (s := μ.cells) (fun x => x.2 < j),
    add_comm]
  congr 1
  rw [Fintype.card_subtype]
  refine Finset.card_bij (fun x _ => (x.1.1, x.1.2 + j)) (fun x hx => ?_) (fun x _ y _ h => ?_)
    fun y hy => ?_
  · exact Finset.mem_filter.2 ⟨(Finset.mem_filter.1 hx).2, not_lt.2 (Nat.le_add_left _ _)⟩
  · have h' := Prod.ext_iff.1 h
    exact Subtype.ext (Prod.ext h'.1 (Nat.add_right_cancel h'.2))
  · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hy
    have he : (y.1, y.2 - j + j) = y := Prod.ext rfl (Nat.sub_add_cancel (not_lt.1 h2))
    refine ⟨⟨(y.1, y.2 - j), (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (Nat.sub_le _ _)
      ((YoungDiagram.mem_cells _).1 h1))⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩, he⟩
    show (y.1, y.2 - j + j) ∈ μ.cells
    rw [he]; exact h1

/-- The rank form of a type. -/
theorem jType_iff_rank {N : End F V} {μ : YoungDiagram} (hμ : μ.cells.card = finrank F V) :
    JType N ⊤ μ.colLen ↔
      ∀ j, finrank F (LinearMap.range (N ^ j)) + ∑ i ∈ Finset.range j, μ.colLen i =
        finrank F V := by
  constructor
  · intro h j
    have := jType_finrank h j
    rwa [Submodule.map_top, finrank_top] at this
  · intro h
    refine ⟨⟨μ.cells.card, ?_⟩, fun j => ?_⟩
    · have := h μ.cells.card
      rw [sum_colLen_all μ le_rfl] at this
      rw [Submodule.map_top]
      exact Submodule.finrank_eq_zero.1 (by omega)
    · have a := h j
      have b := h (j + 1)
      rw [Finset.sum_range_succ] at b
      rw [Submodule.map_top, Submodule.map_top]
      omega

/-- The dimension of `N^j V ∩ ker N`. -/
lemma finrank_jKer {N : End F V} {c : ℕ → ℕ} (h : JType N ⊤ c) (j : ℕ) :
    finrank F (JKer N j) = c j := by
  have a := finrank_map_add ((⊤ : Submodule F V).map (N ^ j)) N
  have b := h.2 j
  rw [map_pow_succ] at b
  rw [Submodule.map_top] at a b
  change _ + finrank F (JKer N j) = _ at a
  omega

/-- The number of blocks of size `j + 1`. -/
lemma finrank_blocks {N : End F V} {c : ℕ → ℕ} (h : JType N ⊤ c) (j : ℕ) :
    finrank F (Blocks N j) = c j - c (j + 1) := by
  have a := Submodule.finrank_quotient_add_finrank ((JKer N (j + 1)).submoduleOf (JKer N j))
  rw [(submoduleOfEquivOfLe (jKer_succ_le N j)).finrank_eq, finrank_jKer h, finrank_jKer h] at a
  change finrank F (Blocks N j) + _ = _ at a
  omega

/-- **The type by ranks is the type of the Jordan form**, over a field. -/
theorem jType_iff_hasForm {N : End F V} {μ : YoungDiagram} (hμ : μ.cells.card = finrank F V) :
    JType N ⊤ μ.colLen ↔ HasForm N μ := by
  constructor
  · intro h
    have hN : IsNilpotent N := by
      obtain ⟨s, hs⟩ := h.1
      rw [Submodule.map_top] at hs
      exact ⟨s, LinearMap.range_eq_bot.1 hs⟩
    refine (hasForm_iff hN μ).2 fun j => ⟨LinearEquiv.ofFinrankEq _ _ ?_⟩
    rw [finrank_blocks h, finrank_fintype_fun_eq_card, card_rowsOf]
  · rintro ⟨e, he⟩
    refine (jType_iff_rank hμ).2 fun j => ?_
    rw [← hμ, ← shift_rank (F := F) μ j]
    congr 1
    have hp : ∀ v, e ((N ^ j) v) = (shift F μ ^ j) (e v) := by
      induction j with
      | zero => intro v; rfl
      | succ j ih => intro v; rw [pow_succ, pow_succ, Module.End.mul_apply, ih, he]; rfl
    have hr : (LinearMap.range (N ^ j)).map e.toLinearMap = LinearMap.range (shift F μ ^ j) := by
      ext y
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨e x, (hp x).symm⟩
      · rintro ⟨x, rfl⟩
        exact ⟨_, ⟨e.symm x, rfl⟩, (hp _).trans (by rw [e.apply_symm_apply])⟩
    rw [← hr]
    exact (LinearEquiv.finrank_map_eq e _).symm

/-- **Nilpotents of the same type are conjugate.** -/
theorem exists_equiv_of_jType {N N' : End F V} {μ : YoungDiagram} (h : JType N ⊤ μ.colLen)
    (h' : JType N' ⊤ μ.colLen) : ∃ e : V ≃ₗ[F] V, ∀ v, e (N v) = N' (e v) :=
  exists_equiv_of_hasForm ((jType_iff_hasForm (jType_card h)).1 h)
    ((jType_iff_hasForm (jType_card h')).1 h')

end QOU.Springer
