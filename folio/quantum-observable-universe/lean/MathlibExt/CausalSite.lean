import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.CategoryTheory.Sites.DenseSubsite.SheafEquiv
import Mathlib.CategoryTheory.Sites.Sheaf
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.WellFounded

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The finite-join topology of a locally distributive order, its sheaves and its points

Let `α` be an order with a least element and binary meets in which any two elements with a common
upper bound have a join, and every element below such a join is the join of its meets with the two
elements (`LocallyDistributive`). Examples are distributive lattices with a least element and trace
monoids with the prefix order.

* `causalTopology α`: a sieve on `w` covers when it contains finitely many elements with join `w`;
* `isSheaf_iff`: a presheaf of types is a sheaf exactly when its value at `⊥` is a singleton and its
  value at a join `x ∨ y` is the fibre product over `x ∧ y`;
* `exists_primes`: if `<` is well-founded, every element is the join of finitely many
  join-irreducible elements;
* `sheafEquivPresheafPrimes`: in that case sheaves are the same as presheaves on the
  join-irreducible elements (comparison lemma).

-- Ref: [johnstone2002] Theorem C2.2.3.
-/

set_option autoImplicit false

open CategoryTheory Opposite

namespace MathlibExt.CausalSite

universe u v w'

/-- Joins of bounded pairs exist, and meets distribute over them. -/
class LocallyDistributive (α : Type u) [SemilatticeInf α] : Prop where
  exists_isLUB : ∀ {x y w : α}, x ≤ w → y ≤ w → ∃ s, IsLUB {x, y} s
  isLUB_inf : ∀ {x y s z : α}, IsLUB {x, y} s → z ≤ s → IsLUB {z ⊓ x, z ⊓ y} z

instance (α : Type u) [DistribLattice α] : LocallyDistributive α where
  exists_isLUB {x y _} _ _ := ⟨x ⊔ y, isLUB_pair⟩
  isLUB_inf {x y s z} hs hz := by
    have e : z ⊓ x ⊔ z ⊓ y = z := by
      rw [← inf_sup_left, ← isLUB_pair.unique hs] at *
      rw [isLUB_pair.unique hs]; exact inf_eq_left.2 hz
    have := isLUB_pair (a := z ⊓ x) (b := z ⊓ y)
    rwa [e] at this

variable {α : Type u} [SemilatticeInf α] [OrderBot α] [LocallyDistributive α]

open LocallyDistributive

omit [OrderBot α] [LocallyDistributive α] in
theorem isLUB_insert {t : Set α} {a s w : α} (ht : IsLUB t s) (h : IsLUB {a, s} w) :
    IsLUB (insert a t) w := by
  constructor
  · rintro x (rfl | hx)
    · exact h.1 (.inl rfl)
    · exact (ht.1 hx).trans (h.1 (.inr rfl))
  · intro m hm
    refine h.2 ?_
    rintro _ (rfl | rfl)
    · exact hm (.inl rfl)
    · exact ht.2 fun x hx => hm (.inr hx)

theorem exists_isLUB_finite {t : Set α} (hf : t.Finite) {w : α} (h : ∀ x ∈ t, x ≤ w) :
    ∃ s, IsLUB t s := by
  induction t, hf using Set.Finite.induction_on with
  | empty => exact ⟨⊥, by simp⟩
  | insert _ _ ih =>
    obtain ⟨s, hs⟩ := ih fun x hx => h x (.inr hx)
    obtain ⟨s', hs'⟩ := exists_isLUB (h _ (.inl rfl)) (hs.2 fun x hx => h x (.inr hx))
    exact ⟨s', isLUB_insert hs hs'⟩

omit [OrderBot α] [LocallyDistributive α] in
theorem isLUB_pair_of_insert {t : Set α} {a s w : α} (ht : IsLUB t s)
    (h : IsLUB (insert a t) w) : IsLUB {a, s} w := by
  constructor
  · rintro _ (rfl | rfl)
    · exact h.1 (.inl rfl)
    · exact ht.2 fun x hx => h.1 (.inr hx)
  · intro m hm
    refine h.2 ?_
    rintro x (rfl | hx)
    · exact hm (.inl rfl)
    · exact (ht.1 hx).trans (hm (.inr rfl))

/-- Meets distribute over joins of finite families. -/
theorem isLUB_image_inf {t : Set α} (hf : t.Finite) {w z : α} (h : IsLUB t w)
    (hz : z ≤ w) : IsLUB ((z ⊓ ·) '' t) z := by
  induction t, hf using Set.Finite.induction_on generalizing w z with
  | empty =>
    have hw : w = ⊥ := by simpa using h.unique (by simp : IsLUB (∅ : Set α) ⊥)
    rw [hw, le_bot_iff] at hz
    simp [hz]
  | @insert a t _ hf ih =>
    obtain ⟨s, hs⟩ := exists_isLUB_finite hf (w := w) fun x hx => h.1 (.inr hx)
    rw [Set.image_insert_eq]
    refine isLUB_insert (s := z ⊓ s) ?_ (isLUB_inf (isLUB_pair_of_insert hs h) hz)
    have := ih hs (inf_le_right : z ⊓ s ≤ s)
    rwa [Set.image_congr (g := (z ⊓ ·)) fun x hx => ?_] at this
    simp only [inf_assoc, inf_eq_right.2 (hs.1 hx)]

variable (α) in
/-- **The finite-join topology.** A sieve on `w` covers when it contains finitely many elements
whose join is `w`. -/
def causalTopology : GrothendieckTopology α where
  sieves w := {S | ∃ t : Set α, t.Finite ∧ (∀ x ∈ t, ∃ h : x ≤ w, S (homOfLE h)) ∧ IsLUB t w}
  top_mem' w := ⟨{w}, Set.finite_singleton w, by simp, by simp⟩
  pullback_stable' := by
    rintro w v S f ⟨t, hf, htS, ht⟩
    refine ⟨(v ⊓ ·) '' t, hf.image _, ?_, isLUB_image_inf hf ht (leOfHom f)⟩
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨h, hS⟩ := htS x hx
    exact ⟨inf_le_left, S.downward_closed hS (homOfLE inf_le_right)⟩
  transitive' := by
    rintro w S ⟨t, hf, htS, ht⟩ R hR
    have h : ∀ x : t, ∃ r : Set α, r.Finite ∧ (∀ y ∈ r, ∃ h : y ≤ w, R (homOfLE h)) ∧
        IsLUB r x := fun x => by
      obtain ⟨hx, hS⟩ := htS x x.2
      obtain ⟨r, hrf, hr, hrx⟩ := hR hS
      exact ⟨r, hrf, fun y hy => let ⟨h, h'⟩ := hr y hy; ⟨h.trans hx, h'⟩, hrx⟩
    choose r hrf hr hrx using h
    haveI := hf.to_subtype
    refine ⟨⋃ x, r x, Set.finite_iUnion hrf, ?_, ?_, ?_⟩
    · intro y hy
      obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hy
      exact hr x y hx
    · intro y hy
      obtain ⟨x, hx⟩ := Set.mem_iUnion.1 hy
      exact ((hrx x).1 hx).trans (ht.1 x.2)
    · intro m hm
      exact ht.2 fun x hx => (hrx ⟨x, hx⟩).2 fun y hy => hm (Set.mem_iUnion.2 ⟨_, hy⟩)

theorem mem_causalTopology {w : α} {S : Sieve w} : S ∈ causalTopology α w ↔
    ∃ t : Set α, t.Finite ∧ (∀ x ∈ t, ∃ h : x ≤ w, S (homOfLE h)) ∧ IsLUB t w := Iff.rfl

/-! ## Sheaves -/

section Sheaves

variable (P : αᵒᵖ ⥤ Type v)

/-- Restriction along `x ≤ y`. -/
def res {x y : α} (h : x ≤ y) : P.obj (op y) → P.obj (op x) := P.map (homOfLE h).op

omit [OrderBot α] [LocallyDistributive α] in
theorem res_res {x y z : α} (h : x ≤ y) (h' : y ≤ z) (a : P.obj (op z)) :
    res P h (res P h' a) = res P (h.trans h') a := by
  simp only [res, ← Functor.map_comp_apply, ← op_comp, homOfLE_comp]

/-- `P` has a unique section over `⊥`. -/
def UniqueInitial : Prop := ∃ a : P.obj (op ⊥), ∀ b, b = a

/-- The value of `P` at a join `x ∨ y` is the fibre product of its values at `x`, `y` over
`x ∧ y`. -/
def BinaryGluing : Prop := ∀ (x y s : α) (h : IsLUB {x, y} s) (a : P.obj (op x)) (b : P.obj (op y)),
  res P (inf_le_left : x ⊓ y ≤ x) a = res P (inf_le_right : x ⊓ y ≤ y) b →
    ∃! c : P.obj (op s), res P (h.1 (.inl rfl)) c = a ∧ res P (h.1 (.inr rfl)) c = b

variable {P}

private theorem separated (h0 : UniqueInitial P) (h2 : BinaryGluing P) {t : Set α}
    (hf : t.Finite) {w : α} (ht : IsLUB t w) {a b : P.obj (op w)}
    (hab : ∀ x (hx : x ∈ t), res P (ht.1 hx) a = res P (ht.1 hx) b) : a = b := by
  induction t, hf using Set.Finite.induction_on generalizing w with
  | empty =>
    obtain rfl : w = ⊥ := by simpa using ht.unique (by simp : IsLUB (∅ : Set α) ⊥)
    obtain ⟨c, hc⟩ := h0
    rw [hc a, hc b]
  | @insert x t _ hf ih =>
    obtain ⟨s, hs⟩ := exists_isLUB_finite hf (w := w) fun y hy => ht.1 (.inr hy)
    have hp := isLUB_pair_of_insert hs ht
    have hsw : s ≤ w := hp.1 (.inr rfl)
    have e : res P hsw a = res P hsw b := ih hs fun y hy => by
      rw [res_res, res_res]; exact hab y (.inr hy)
    obtain ⟨c, -, hc⟩ := h2 x s w hp (res P (hp.1 (.inl rfl)) b) (res P hsw b)
      (by rw [res_res, res_res])
    rw [hc a ⟨hab x (.inl rfl), e⟩, hc b ⟨rfl, rfl⟩]

private theorem glue (h0 : UniqueInitial P) (h2 : BinaryGluing P) {w : α} (S : Sieve w)
    (f : Presieve.FamilyOfElements P S.arrows) (hf : f.Compatible) (t : Set α) (htf : t.Finite)
    (htS : ∀ x ∈ t, ∃ h : x ≤ w, S (homOfLE h)) {s : α} (ht : IsLUB t s) :
    ∃ c : P.obj (op s), ∀ x (hx : x ∈ t), res P (ht.1 hx) c = f _ (htS x hx).choose_spec := by
  have hf' : ∀ x y z (hx : ∃ h : x ≤ w, S (homOfLE h)) (hy : ∃ h : y ≤ w, S (homOfLE h))
      (hzx : z ≤ x) (hzy : z ≤ y), res P hzx (f _ hx.choose_spec) = res P hzy (f _ hy.choose_spec) :=
    fun x y z hx hy hzx hzy => hf _ _ _ _ (Subsingleton.elim _ _)
  induction t, htf using Set.Finite.induction_on generalizing s with
  | empty =>
    obtain rfl : s = ⊥ := by simpa using ht.unique (by simp : IsLUB (∅ : Set α) ⊥)
    exact ⟨h0.choose, fun x hx => absurd hx (Set.notMem_empty x)⟩
  | @insert x t _ htf ih =>
    have htS' : ∀ y ∈ t, ∃ h : y ≤ w, S (homOfLE h) := fun y hy => htS y (.inr hy)
    obtain ⟨s', hs'⟩ := exists_isLUB_finite htf (w := w) fun y hy => (htS' y hy).choose
    obtain ⟨c', hc'⟩ := ih htS' hs'
    have hp := isLUB_pair_of_insert hs' ht
    have hx := htS x (.inl rfl)
    have agree : res P (inf_le_left : x ⊓ s' ≤ x) (f _ hx.choose_spec) =
        res P (inf_le_right : x ⊓ s' ≤ s') c' := by
      refine separated h0 h2 (htf.image _) (isLUB_image_inf htf hs' inf_le_right) fun z hz => ?_
      obtain ⟨y, hy, hyz⟩ := hz
      have hzy : z ≤ y := hyz ▸ inf_le_right
      rw [res_res, res_res, ← res_res P hzy (hs'.1 hy), hc' y hy]
      exact hf' x y z hx (htS' y hy) _ hzy
    obtain ⟨c, ⟨hc1, hc2⟩, -⟩ := h2 x s' s hp _ c' agree
    refine ⟨c, fun y hy => ?_⟩
    rcases hy with rfl | hy'
    · exact hc1
    · rw [← hc' y hy', ← hc2, res_res]

/-- **The sheaf condition.** A presheaf of types is a sheaf for the finite-join topology exactly
when its value at `⊥` is a singleton and its value at a join is the fibre product. -/
theorem isSheaf_iff : Presieve.IsSheaf (causalTopology α) P ↔ UniqueInitial P ∧ BinaryGluing P := by
  constructor
  · intro hP
    constructor
    · have hS : (⊥ : Sieve (⊥ : α)) ∈ causalTopology α ⊥ := ⟨∅, Set.finite_empty, by simp, by simp⟩
      obtain ⟨a, -, ha⟩ := hP _ hS (fun _ _ h => h.elim) fun _ _ _ _ _ _ _ h => h.elim
      exact ⟨a, fun b => ha b fun _ _ h => h.elim⟩
    · intro x y s h a b hab
      let S : Sieve s :=
        { arrows := fun z _ => z ≤ x ∨ z ≤ y
          downward_closed := fun h g => h.imp (leOfHom g).trans (leOfHom g).trans }
      have hS : S ∈ causalTopology α s :=
        ⟨{x, y}, (Set.finite_singleton y).insert x, fun z hz => by
          rcases hz with rfl | rfl
          · exact ⟨h.1 (.inl rfl), .inl le_rfl⟩
          · exact ⟨h.1 (.inr rfl), .inr le_rfl⟩, h⟩
      have agree : ∀ z (hzx : z ≤ x) (hzy : z ≤ y), res P hzx a = res P hzy b := by
        intro z hzx hzy
        have := congrArg (res P (le_inf hzx hzy)) hab
        rwa [res_res, res_res] at this
      have sec : ∀ z (g : z ⟶ s), S g → ∃ c : P.obj (op z),
          (∀ hzx : z ≤ x, c = res P hzx a) ∧ ∀ hzy : z ≤ y, c = res P hzy b := by
        rintro z g (hz | hz)
        · exact ⟨res P hz a, fun _ => rfl, agree z hz⟩
        · exact ⟨res P hz b, fun hzx => (agree z hzx hz).symm, fun _ => rfl⟩
      choose f hfx' hfy' using sec
      have hfx : ∀ z (g : z ⟶ s) (hz : S g) (hzx : z ≤ x), f z g hz = res P hzx a := hfx'
      have hfy : ∀ z (g : z ⟶ s) (hz : S g) (hzy : z ≤ y), f z g hz = res P hzy b := hfy'
      have hf : Presieve.FamilyOfElements.Compatible (P := P) (R := S.arrows) f := by
        intro z₁ z₂ z g₁ g₂ f₁ f₂ h₁ h₂ _
        have e : ∀ z₁ (g₁ : z ⟶ z₁) (f₁ : z₁ ⟶ s) (h₁ : S f₁),
            P.map g₁.op (f z₁ f₁ h₁) = f z (g₁ ≫ f₁) (S.downward_closed h₁ g₁) := by
          intro z₁ g₁ f₁ h₁
          rcases h₁ with h | h
          · rw [hfx _ f₁ (.inl h) h, hfx _ (g₁ ≫ f₁) (.inl ((leOfHom g₁).trans h)) ((leOfHom g₁).trans h)]; exact res_res P (leOfHom g₁) h a
          · rw [hfy _ f₁ (.inr h) h, hfy _ (g₁ ≫ f₁) (.inr ((leOfHom g₁).trans h)) ((leOfHom g₁).trans h)]; exact res_res P (leOfHom g₁) h b
        rw [e z₁ g₁ f₁ h₁, e z₂ g₂ f₂ h₂]
        simp only [Subsingleton.elim (g₁ ≫ f₁) (g₂ ≫ f₂)]
      obtain ⟨c, hc, hu⟩ := hP S hS f hf
      refine ⟨c, ⟨?_, ?_⟩, fun d hd => hu d fun z g hz => ?_⟩
      · refine (hc (homOfLE (h.1 (.inl rfl))) (.inl le_rfl)).trans ?_
        rw [hfx x (homOfLE (h.1 (.inl rfl))) (.inl le_rfl) le_rfl]; first | exact Functor.map_id_apply P _ a | simp | exact congrFun (P.map_id _) a
      · refine (hc (homOfLE (h.1 (.inr rfl))) (.inr le_rfl)).trans ?_
        rw [hfy y (homOfLE (h.1 (.inr rfl))) (.inr le_rfl) le_rfl]; first | exact Functor.map_id_apply P _ b | simp | exact congrFun (P.map_id _) b
      · rcases hz with h' | h'
        · rw [hfx z g (.inl h') h', ← hd.1, res_res]; rfl
        · rw [hfy z g (.inr h') h', ← hd.2, res_res]; rfl
  · rintro ⟨h0, h2⟩ w S ⟨t, htf, htS, ht⟩ f hf
    obtain ⟨c, hc⟩ := glue h0 h2 S f hf t htf htS ht
    refine ⟨c, fun z g hz => ?_, fun d hd => ?_⟩
    · refine separated h0 h2 (htf.image _) (isLUB_image_inf htf ht (leOfHom g)) fun y hy => ?_
      obtain ⟨x, hx, hxy⟩ := hy
      have hyx : y ≤ x := hxy ▸ inf_le_right
      have hyz : y ≤ z := hxy ▸ inf_le_left
      change res P _ (res P (leOfHom g) c) = _
      rw [res_res, ← res_res P hyx (ht.1 hx), hc x hx]
      exact hf _ _ _ _ (Subsingleton.elim _ _)
    · refine separated h0 h2 htf ht fun x hx => ?_
      rw [hc x hx]; exact hd _ _

end Sheaves

/-! ## Join-irreducible elements and the comparison lemma -/

variable (α) in
/-- The join-irreducible elements: not `⊥`, and not a join of two other elements. -/
def Primes : Type u := {p : α // p ≠ ⊥ ∧ ∀ a b, IsLUB {a, b} p → a = p ∨ b = p}

instance : PartialOrder (Primes α) := inferInstanceAs (PartialOrder {p : α // _})

/-- A join-irreducible element that is the join of a finite family belongs to it. -/
theorem Primes.mem_of_isLUB (p : Primes α) {t : Set α} (hf : t.Finite) (ht : IsLUB t p.1) :
    p.1 ∈ t := by
  induction t, hf using Set.Finite.induction_on with
  | empty => exact absurd (ht.unique (by simp : IsLUB (∅ : Set α) ⊥)) p.2.1
  | @insert a t _ hf ih =>
    obtain ⟨s, hs⟩ := exists_isLUB_finite hf (w := p.1) fun y hy => ht.1 (.inr hy)
    rcases p.2.2 a s (isLUB_pair_of_insert hs ht) with h | h
    · exact .inl h.symm
    · rw [h] at hs; exact .inr (ih hs)

omit [LocallyDistributive α] in
/-- Every element is the join of finitely many join-irreducible elements. -/
theorem exists_primes [WellFoundedLT α] (w : α) :
    ∃ t : Set (Primes α), t.Finite ∧ IsLUB (Subtype.val '' t) w := by
  induction w using WellFoundedLT.induction with
  | ind w ih =>
    by_cases h0 : w = ⊥
    · exact ⟨∅, Set.finite_empty, by simp [h0]⟩
    by_cases hw : ∀ a b, IsLUB {a, b} w → a = w ∨ b = w
    · exact ⟨{⟨w, h0, hw⟩}, Set.finite_singleton _, by simp⟩
    · push_neg at hw
      obtain ⟨a, b, hab, ha, hb⟩ := hw
      obtain ⟨t, htf, ht⟩ := ih a ((hab.1 (.inl rfl)).lt_of_ne ha)
      obtain ⟨r, hrf, hr⟩ := ih b ((hab.1 (.inr rfl)).lt_of_ne hb)
      refine ⟨t ∪ r, htf.union hrf, ?_⟩
      rw [Set.image_union]
      constructor
      · rintro x (hx | hx)
        · exact (ht.1 hx).trans (hab.1 (.inl rfl))
        · exact (hr.1 hx).trans (hab.1 (.inr rfl))
      · intro m hm
        refine hab.2 ?_
        rintro _ (rfl | rfl)
        · exact ht.2 fun x hx => hm (.inl hx)
        · exact hr.2 fun x hx => hm (.inr hx)

variable (α) in
/-- The inclusion of the join-irreducible elements. -/
def primesInclusion : Primes α ⥤ α :=
  Monotone.functor (f := (Subtype.val : Primes α → α)) fun _ _ h => h

instance : (primesInclusion α).Full := ⟨fun f => ⟨homOfLE (leOfHom f), Subsingleton.elim _ _⟩⟩

instance : (primesInclusion α).Faithful := ⟨fun _ => Subsingleton.elim _ _⟩

instance [WellFoundedLT α] : (primesInclusion α).IsCoverDense (causalTopology α) where
  is_cover w := by
    obtain ⟨t, htf, ht⟩ := exists_primes w
    refine ⟨Subtype.val '' t, htf.image _, ?_, ht⟩
    rintro _ ⟨p, hp, rfl⟩
    have hpw : p.1 ≤ w := ht.1 ⟨p, hp, rfl⟩
    exact ⟨hpw, ⟨⟨p, 𝟙 _, homOfLE hpw, Subsingleton.elim _ _⟩⟩⟩

/-- The join-irreducible elements, with the trivial topology, are a dense subsite: a covering sieve
of a join-irreducible element contains it. -/
instance [WellFoundedLT α] : (primesInclusion α).IsDenseSubsite ⊥ (causalTopology α) where
  functorPushforward_mem_iff {_ S} := by
    rw [GrothendieckTopology.bot_covering]
    constructor
    · rintro ⟨t, htf, htS, ht⟩
      obtain ⟨h, q, g, k, hS, -⟩ := htS _ (Primes.mem_of_isLUB _ htf ht)
      rw [← Sieve.id_mem_iff_eq_top]
      exact (Subsingleton.elim (homOfLE (leOfHom k) ≫ g) (𝟙 _)) ▸
        S.downward_closed hS (homOfLE (leOfHom k))
    · rintro rfl
      exact ⟨{_}, Set.finite_singleton _, fun x hx => by
        obtain rfl := Set.mem_singleton_iff.1 hx
        exact ⟨le_rfl, _, 𝟙 _, 𝟙 _, trivial, Subsingleton.elim _ _⟩, isLUB_singleton⟩

/-- **Comparison lemma.** Sheaves for the finite-join topology are the same as presheaves on the
join-irreducible elements. -/
noncomputable def sheafEquivPresheafPrimes [WellFoundedLT α] (A : Type w') [Category.{v} A]
    [Limits.HasLimitsOfSize.{u, u} A] :
    Sheaf (causalTopology α) A ≌ (Primes α)ᵒᵖ ⥤ A :=
  (Functor.IsDenseSubsite.sheafEquiv (G := primesInclusion α) (J := ⊥) (K := causalTopology α) (A := A)).symm.trans
    (sheafBotEquivalence A)

variable (α) in
/-- Restriction of a sheaf to the join-irreducible elements. -/
def restrictPrimes (A : Type w') [Category.{v} A] :
    Sheaf (causalTopology α) A ⥤ (Primes α)ᵒᵖ ⥤ A :=
  sheafToPresheaf _ A ⋙ (Functor.whiskeringLeft _ _ A).obj (primesInclusion α).op

/-- The equivalence is restriction. -/
theorem sheafEquivPresheafPrimes_functor [WellFoundedLT α] (A : Type w') [Category.{v} A]
    [Limits.HasLimitsOfSize.{u, u} A] :
    (sheafEquivPresheafPrimes (α := α) A).functor = restrictPrimes α A := rfl

instance [WellFoundedLT α] (A : Type w') [Category.{v} A] [Limits.HasLimitsOfSize.{u, u} A] :
    (restrictPrimes α A).IsEquivalence :=
  inferInstanceAs (sheafEquivPresheafPrimes A).functor.IsEquivalence

end MathlibExt.CausalSite
