import HeckeTemperleyLieb.StrictFlagCount

/-!
# Jordan types of nilpotent endomorphisms, over any field

With `JType` as in `StrictFlagCount` (the column lengths of the Jordan type):

* `exists_jordanChains`: a nilpotent `N` on `W` has a spanning family `b (i, j)`, zero for
  `i ≥ λ'_j`, with `N b(i, j) = b(i, j + 1)`;
* `exists_equiv_of_jType`: two nilpotents of the same type are conjugate;
* `exists_diagram`: every nilpotent has a Young diagram as its type;
* `exists_nilpotent`: every Young diagram occurs.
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

/-- **Jordan chains.** -/
theorem exists_jordanChains (N : End F V) (s : ℕ) : ∀ (W : Submodule F V) (c : ℕ → ℕ),
    W.map N ≤ W → W.map (N ^ s) = ⊥ → JType N W c →
    ∃ b : ℕ × ℕ → V, (∀ i j, c j ≤ i → b (i, j) = 0) ∧ (∀ i j, N (b (i, j)) = b (i, j + 1)) ∧
      span F (Set.range b) = W := by
  classical
  induction s with
  | zero =>
    intro W c _ hs _
    rw [map_pow_zero] at hs
    refine ⟨fun _ => 0, fun _ _ _ => rfl, fun _ _ => map_zero N, ?_⟩
    rw [hs, Submodule.span_eq_bot]
    rintro _ ⟨_, rfl⟩; rfl
  | succ s ih =>
    intro W c hW hs hJ
    have hJ' : JType N (W.map N) fun j => c (j + 1) :=
      ⟨⟨s, by rw [← map_pow_succ', hs]⟩, fun j => by
        rw [← map_pow_succ', ← map_pow_succ']; exact hJ.2 (j + 1)⟩
    obtain ⟨b, hb0, hbN, hbs⟩ := ih (W.map N) _ (Submodule.map_mono hW)
      (by rw [← map_pow_succ', hs]) hJ'
    have hbmem : ∀ x, b x ∈ W.map N := fun x => hbs ▸ subset_span ⟨x, rfl⟩
    choose u huW huN using fun i => hbmem (i, 0)
    -- a complement `C` of `ker N ∩ N W` in `ker N ∩ W`
    let K : Submodule F V := W ⊓ LinearMap.ker N
    let K' : Submodule F V := W.map N ⊓ LinearMap.ker N
    have hKK : K' ≤ K := inf_le_inf_right _ hW
    obtain ⟨C, hC1, hC2⟩ : ∃ C : Submodule F V, K' ⊔ C = K ∧ finrank F K' + finrank F C =
        finrank F K := by
      obtain ⟨C, hC⟩ := Submodule.exists_isCompl (K'.submoduleOf K)
      refine ⟨C.map K.subtype, ?_, ?_⟩
      · have := congrArg (Submodule.map K.subtype) hC.sup_eq_top
        rw [Submodule.map_sup, Submodule.map_subtype_top] at this
        have hK' : (K'.submoduleOf K).map K.subtype = K' := by
          show (K'.comap K.subtype).map K.subtype = K'
          rw [map_comap_subtype, inf_eq_right.2 hKK]
        rwa [hK'] at this
      · rw [LinearEquiv.finrank_eq (equivMapOfInjective _ K.injective_subtype C).symm,
          ← (submoduleOfEquivOfLe hKK).finrank_eq]
        exact Submodule.finrank_add_eq_of_isCompl hC
    have hKd : finrank F K = c 0 := by
      have a := finrank_map_add W N
      have b := hJ.2 0
      rw [map_pow_zero, map_pow_succ', map_pow_zero] at b
      change _ + finrank F K = _ at a
      omega
    have hKd' : finrank F K' = c 1 := by
      have a := finrank_map_add (W.map N) N
      have b := hJ'.2 0
      rw [map_pow_zero, map_pow_succ', map_pow_zero] at b
      change _ + finrank F K' = _ at a
      dsimp only at b
      rw [zero_add] at b
      omega
    have h10 : c 1 ≤ c 0 := jType_anti hW hJ (Nat.zero_le 1)
    let B := finBasisOfFinrankEq F C (n := c 0 - c 1) (by omega)
    let v : ℕ → V := fun i => if i < c 1 then u i else
      if h : i - c 1 < c 0 - c 1 then (B ⟨i - c 1, h⟩ : V) else 0
    let b' : ℕ × ℕ → V := fun x => Nat.casesOn x.2 (v x.1) fun j => b (x.1, j)
    have hCK : C ≤ K := hC1 ▸ le_sup_right
    have hvW : ∀ i, v i ∈ W := by
      intro i
      simp only [v]
      split_ifs
      · exact huW i
      · exact (hCK (B _).2).1
      · exact W.zero_mem
    refine ⟨b', ?_, ?_, le_antisymm ?_ ?_⟩
    · rintro i (_ | j) hi
      · show v i = 0
        simp only [v]
        rw [if_neg (by omega), dif_neg (by omega)]
      · exact hb0 i j hi
    · rintro i (_ | j)
      · show N (v i) = b (i, 0)
        simp only [v]
        split_ifs with h1 h2
        · exact huN i
        · rw [hb0 i 0 (by simpa using h1)]
          exact (hCK (B _).2).2
        · rw [hb0 i 0 (by simpa using h1), map_zero]
      · exact hbN i j
    · rw [Submodule.span_le]
      rintro _ ⟨⟨i, _ | j⟩, rfl⟩
      · exact hvW i
      · exact hW (hbmem (i, j))
    · -- spanning
      set S := span F (Set.range b') with hS
      have hbS : W.map N ≤ S := by
        rw [← hbs, Submodule.span_le]
        rintro _ ⟨⟨i, j⟩, rfl⟩
        exact subset_span ⟨(i, j + 1), rfl⟩
      have hCS : C ≤ S := by
        have hBs := B.span_eq
        have := congrArg (Submodule.map C.subtype) hBs
        rw [Submodule.map_span, Submodule.map_subtype_top] at this
        rw [← this, Submodule.span_le]
        rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
        refine subset_span ⟨(c 1 + i, 0), ?_⟩
        show v (c 1 + i) = _
        simp only [v]
        rw [if_neg (by omega), dif_pos (by have := i.2; omega)]
        have : (⟨c 1 + (i : ℕ) - c 1, by have := i.2; omega⟩ : Fin (c 0 - c 1)) = i :=
          Fin.ext (by simp)
        rw [this]; rfl
      have hKS : K ≤ S := hC1 ▸ sup_le (inf_le_left.trans hbS) hCS
      have hNS : W.map N ≤ S.map N := by
        rw [← hbs, Submodule.span_le]
        rintro _ ⟨⟨i, _ | j⟩, rfl⟩
        · by_cases h1 : i < c 1
          · refine ⟨v i, subset_span ⟨(i, 0), rfl⟩, ?_⟩
            simp only [v]; rw [if_pos h1]; exact huN i
          · rw [hb0 i 0 (by simpa using h1)]; exact Submodule.zero_mem _
        · exact ⟨b (i, j), subset_span ⟨(i, j + 1), rfl⟩, hbN i j⟩
      have hSW : S ≤ W := by
        rw [hS, Submodule.span_le]
        rintro _ ⟨⟨i, _ | j⟩, rfl⟩
        · exact hvW i
        · exact hW (hbmem (i, j))
      intro w hw
      obtain ⟨x, hx, hxw⟩ := hNS ⟨w, hw, rfl⟩
      have : w - x ∈ K := ⟨W.sub_mem hw (hSW hx), by
        show N (w - x) = 0
        rw [map_sub, hxw, sub_self]⟩
      have := S.add_mem (hKS this) hx
      rwa [sub_add_cancel] at this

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

/-- **A Jordan basis**, indexed by the cells of the type: `N` moves each cell one column on. -/
theorem exists_jordanBasis {N : End F V} {μ : YoungDiagram} (h : JType N ⊤ μ.colLen) :
    ∃ b : Basis μ.cells F V, ∀ x : μ.cells,
      N (b x) = if hx : (x.1.1, x.1.2 + 1) ∈ μ.cells then b ⟨_, hx⟩ else 0 := by
  obtain ⟨s, hs⟩ := h.1
  obtain ⟨b, h0, hN, hsp⟩ := exists_jordanChains N s ⊤ _ le_top hs h
  have hz : ∀ x, x ∉ μ.cells → b x = 0 := fun x hx => h0 x.1 x.2 (by
    by_contra hlt
    exact hx ((YoungDiagram.mem_cells _).2 (YoungDiagram.mem_iff_lt_colLen.2 (by omega))))
  have hsp' : ⊤ ≤ span F (Set.range fun x : μ.cells => b x) := by
    rw [← hsp, Submodule.span_le]
    rintro _ ⟨x, rfl⟩
    by_cases hx : x ∈ μ.cells
    · exact subset_span ⟨⟨x, hx⟩, rfl⟩
    · rw [hz x hx]; exact Submodule.zero_mem _
  refine ⟨basisOfTopLeSpanOfCardEqFinrank _ hsp' (by rw [Fintype.card_coe, jType_card h]),
    fun x => ?_⟩
  rw [coe_basisOfTopLeSpanOfCardEqFinrank]
  split_ifs with hx
  · exact hN _ _
  · exact (hN _ _).trans (hz _ hx)

/-- **Nilpotents of the same type are conjugate.** -/
theorem exists_equiv_of_jType {N N' : End F V} {μ : YoungDiagram} (h : JType N ⊤ μ.colLen)
    (h' : JType N' ⊤ μ.colLen) : ∃ e : V ≃ₗ[F] V, ∀ v, e (N v) = N' (e v) := by
  obtain ⟨b, hb⟩ := exists_jordanBasis h
  obtain ⟨b', hb'⟩ := exists_jordanBasis h'
  let e := b.equiv b' (Equiv.refl _)
  refine ⟨e, fun v => ?_⟩
  have : e.toLinearMap ∘ₗ N = N' ∘ₗ e.toLinearMap := b.ext fun x => by
    show e (N (b x)) = N' (e (b x))
    rw [Basis.equiv_apply, Equiv.refl_apply, hb, hb']
    split_ifs with hx
    · rw [Basis.equiv_apply, Equiv.refl_apply]
    · exact map_zero e
  exact LinearMap.congr_fun this v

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

/-- The shift on functions on the cells of `μ`: `(N f)(i, j) = f(i, j + 1)`. -/
def shift (F : Type) [Field F] (μ : YoungDiagram) : End F (μ.cells → F) where
  toFun f x := if hx : (x.1.1, x.1.2 + 1) ∈ μ.cells then f ⟨_, hx⟩ else 0
  map_add' f g := by funext x; dsimp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' a f := by funext x; dsimp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

lemma shift_pow (μ : YoungDiagram) (j : ℕ) (f : μ.cells → F) (x : μ.cells) :
    (shift F μ ^ j) f x = if hx : (x.1.1, x.1.2 + j) ∈ μ.cells then f ⟨_, hx⟩ else 0 := by
  induction j generalizing x with
  | zero => rw [pow_zero, dif_pos (show (x.1.1, x.1.2 + 0) ∈ μ.cells from x.2)]; rfl
  | succ j ih =>
    rw [pow_succ', Module.End.mul_apply]
    show (if hx : _ then _ else _) = _
    by_cases h1 : (x.1.1, x.1.2 + 1) ∈ μ.cells
    · rw [dif_pos h1, ih]
      simp only [add_assoc, add_comm 1 j]
    · rw [dif_neg h1, dif_neg fun h => h1 ?_]
      exact (YoungDiagram.mem_cells _).2 (μ.up_left_mem le_rfl (by omega)
        ((YoungDiagram.mem_cells _).1 h))

/-- `ker N^j` for the shift has a coordinate for each cell in the first `j` columns. -/
lemma finrank_ker_shift (μ : YoungDiagram) (j : ℕ) :
    finrank F (LinearMap.ker (shift F μ ^ j)) = ∑ i ∈ Finset.range j, μ.colLen i := by
  classical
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

/-- **Every Young diagram is the type of a nilpotent**, given by the ranks of its powers. -/
theorem shift_rank (μ : YoungDiagram) (j : ℕ) :
    finrank F (LinearMap.range (shift F μ ^ j)) + ∑ i ∈ Finset.range j, μ.colLen i =
      μ.cells.card := by
  rw [← finrank_ker_shift (F := F), LinearMap.finrank_range_add_finrank_ker,
    finrank_fintype_fun_eq_card, Fintype.card_coe]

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

end QOU.Springer
