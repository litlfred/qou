import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.Abel

/-!
# Orthogonal invariance of functions of labels

Let `ι` index an orthonormal basis of `V`. A linear map `V^{⊗β} → M` is a function `F` of the
labellings `w : β → ι`. It is invariant under the orthogonal Lie algebra when moving labels from
`l` to `k` and from `k` to `l` have the same effect (`IsOrthogonalFun`), and invariance under the
reflections in the coordinate hyperplanes makes it vanish as soon as some label is used an odd
number of times (`IsEvenFun`).

For `|β| ≤ 2|ι|` such a function is determined by its values on the labellings that use every label
exactly twice or not at all (`eq_zero_of_isPairing`): a label that is used more often can be spread
over an unused one. On those labellings the names of the labels do not matter
(`IsOrthogonalFun.perm_comp`). For `β = α × Bool` such a labelling is, up to exchanging the two
ends of some of the edges `a ∈ α`, of the form `(p, p ∘ σ)` with `p` injective
(`exists_flip_eq`).

This is the stable first fundamental theorem for the orthogonal group, in the form that needs no
division and no polarisation.
-/

set_option autoImplicit false

namespace LieCohomology

open Function Finset

variable {β ι M : Type*} [Fintype β] [DecidableEq β] [Fintype ι] [DecidableEq ι] [AddCommGroup M]

/-- Invariance under the orthogonal Lie algebra, for a function of labellings. -/
def IsOrthogonalFun (F : (β → ι) → M) : Prop :=
  ∀ (k l : ι), k ≠ l → ∀ w : β → ι, (∑ c, if w c = l then F (update w c k) else 0) =
    ∑ c, if w c = k then F (update w c l) else 0

/-- `F` vanishes on the labellings that use some label an odd number of times. -/
def IsEvenFun (F : (β → ι) → M) : Prop :=
  ∀ (w : β → ι) (i : ι), Odd #{c | w c = i} → F w = 0

/-- Every label is used exactly twice or not at all. -/
def IsPairing (w : β → ι) : Prop := ∀ i, #{c | w c = i} = 0 ∨ #{c | w c = i} = 2

omit [Fintype ι] in
theorem fibre_update_of_ne (w : β → ι) (c : β) {i k : ι} (hk : i ≠ k) :
    ({x | update w c k x = i} : Finset β) = ({x | w x = i} : Finset β).erase c := by
  ext x
  rcases eq_or_ne x c with rfl | hx
  · simp [hk.symm]
  · simp [hx]

/-- **Spreading.** In the stable range an invariant function is determined by its values on the
labellings that use every label exactly twice or not at all. -/
theorem eq_zero_of_isPairing {F : (β → ι) → M} (hF : IsOrthogonalFun F) (hE : IsEvenFun F)
    (hcard : Fintype.card β ≤ 2 * Fintype.card ι) (h : ∀ w, IsPairing w → F w = 0) : F = 0 := by
  suffices ∀ (u : ℕ) (w : β → ι), #{i | ∀ c, w c ≠ i} = u → F w = 0 from
    funext fun w => this _ w rfl
  intro u
  induction u using Nat.strong_induction_on with
  | _ u ih =>
  intro w hu
  by_cases hodd : ∃ i, Odd #{c | w c = i}
  · obtain ⟨i, hi⟩ := hodd; exact hE w i hi
  push_neg at hodd
  simp only [Nat.not_odd_iff_even] at hodd
  by_cases hbig : ∃ l, 2 < #{c | w c = l}
  swap
  · push_neg at hbig
    refine h w fun i => ?_
    have h₁ := hbig i
    obtain ⟨r, hr⟩ := hodd i
    omega
  obtain ⟨l, hl⟩ := hbig
  -- some label is unused
  obtain ⟨k, hk⟩ : ∃ k, ∀ c, w c ≠ k := by
    by_contra hcon
    push_neg at hcon
    have h₁ : ∑ i, #{c | w c = i} = Fintype.card β := by
      rw [← Finset.card_univ]
      exact (Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_univ _).symm
    have h₂ : ∑ _i : ι, 2 < ∑ i, #{c | w c = i} := by
      refine Finset.sum_lt_sum (fun i _ => ?_) ⟨l, Finset.mem_univ _, hl⟩
      obtain ⟨c, hc⟩ := hcon i
      have h₃ : 0 < #{c | w c = i} := Finset.card_pos.mpr ⟨c, by simp [hc]⟩
      obtain ⟨r, hr⟩ := hodd i
      omega
    rw [h₁, Finset.sum_const, Finset.card_univ, smul_eq_mul] at h₂
    omega
  obtain ⟨c₀, hc₀⟩ : ∃ c₀, w c₀ = l := by
    obtain ⟨c, hc⟩ := Finset.card_pos.mp (by omega : 0 < #{c | w c = l})
    exact ⟨c, by simpa using hc⟩
  have hkl : k ≠ l := fun e => hk c₀ (hc₀.trans e.symm)
  have key := hF k l hkl (update w c₀ k)
  have hR : (∑ c, if update w c₀ k c = k then F (update (update w c₀ k) c l) else 0) = F w := by
    rw [Finset.sum_eq_single c₀]
    · rw [if_pos (update_self ..), update_idem, ← hc₀, update_eq_self]
    · intro c _ hc
      rw [update_of_ne hc, if_neg (hk c)]
    · simp
  rw [hR] at key
  rw [← key]
  refine Finset.sum_eq_zero fun c _ => ?_
  split_ifs with hc
  swap
  · rfl
  have hcc : c ≠ c₀ := by
    rintro rfl
    rw [update_self] at hc
    exact hkl hc
  refine ih _ ?_ _ rfl
  rw [← hu]
  refine Finset.card_lt_card ⟨fun i hi => ?_, fun hsub => ?_⟩
  · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
    intro x hx
    have hik : i ≠ k := fun e => hi c (by rw [update_self, e])
    by_cases hil : i = l
    · subst hil
      have h₄ : #((({x | w x = i} : Finset β).erase c₀).erase c) ≠ 0 := by
        have h₅ := Finset.pred_card_le_card_erase (s := ({x | w x = i} : Finset β)) (a := c₀)
        have h₆ := Finset.pred_card_le_card_erase
          (s := ({x | w x = i} : Finset β).erase c₀) (a := c)
        omega
      obtain ⟨y, hy⟩ := Finset.card_ne_zero.mp h₄
      simp only [Finset.mem_erase, Finset.mem_filter, Finset.mem_univ, true_and] at hy
      exact hi y (by rw [update_of_ne hy.1, update_of_ne hy.2.1, hy.2.2])
    · have h₁ : x ≠ c₀ := fun e => hil (by rw [← hx, e, hc₀])
      have h₂ : x ≠ c := fun e => hil (by
        rw [update_of_ne hcc] at hc
        rw [← hx, e, hc])
      exact hi x (by rw [update_of_ne h₂, update_of_ne h₁, hx])
  · have := hsub (Finset.mem_filter.mpr ⟨Finset.mem_univ k, hk⟩)
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at this
    exact this c (update_self ..)

/-! ## Renaming the labels -/

/-- The labelling that is `l` on `T`, `k` on the rest of `W`, and `w` off `W`. -/
def recolour (w : β → ι) (W T : Finset β) (k l : ι) (c : β) : ι :=
  if c ∈ T then l else if c ∈ W then k else w c

omit [Fintype ι] in
theorem IsOrthogonalFun.recolour_sum {F : (β → ι) → M} (hF : IsOrthogonalFun F) {k l : ι}
    (hkl : k ≠ l) (w : β → ι) {W T : Finset β} (hT : T ⊆ W)
    (hW : ∀ c, c ∉ W → w c ≠ k ∧ w c ≠ l) :
    ∑ c ∈ T, F (recolour w W (T.erase c) k l) = ∑ c ∈ W \ T, F (recolour w W (insert c T) k l) := by
  have key := hF k l hkl (recolour w W T k l)
  rw [← Finset.sum_filter, ← Finset.sum_filter] at key
  have h₁ : ({c | recolour w W T k l c = l} : Finset β) = T := by
    ext c
    simp only [recolour, Finset.mem_filter, Finset.mem_univ, true_and]
    split_ifs with a b
    · simp [a]
    · simp [a, hkl]
    · simp [a, (hW c b).2]
  have h₂ : ({c | recolour w W T k l c = k} : Finset β) = W \ T := by
    ext c
    simp only [recolour, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_sdiff]
    split_ifs with a b
    · simp [a, hkl.symm]
    · simp [a, b]
    · simp [b, (hW c b).1]
  rw [h₁, h₂] at key
  refine Eq.trans (Finset.sum_congr rfl fun c hc => ?_)
    (key.trans (Finset.sum_congr rfl fun c hc => ?_))
  · congr 1; funext x
    rcases eq_or_ne x c with rfl | hx
    · simp [recolour, hT hc]
    · simp [recolour, hx]
  · congr 1; funext x
    rcases eq_or_ne x c with rfl | hx
    · simp [recolour]
    · simp [recolour, hx]

variable (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0)
include h2

omit [Fintype ι] in
/-- Exchanging the names of two labels, each used twice or not at all. -/
theorem IsOrthogonalFun.swap_comp {F : (β → ι) → M} (hF : IsOrthogonalFun F) (k l : ι) (w : β → ι)
    (hw : IsPairing w) : F (Equiv.swap k l ∘ w) = F w := by
  rcases eq_or_ne k l with rfl | hkl
  · simp
  set A : Finset β := {c | w c = k} with hA
  set B : Finset β := {c | w c = l} with hB
  have hW : ∀ c, c ∉ A ∪ B → w c ≠ k ∧ w c ≠ l := fun c hc => by simpa [hA, hB] using hc
  have e₁ : w = recolour w (A ∪ B) B k l := by
    funext c
    simp only [recolour, hA, hB, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and]
    split_ifs with a b
    · exact a
    · exact b.resolve_right a
    · rfl
  have e₂ : Equiv.swap k l ∘ w = recolour w (A ∪ B) A k l := by
    funext c
    simp only [recolour, hA, hB, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
      comp_apply]
    split_ifs with a b
    · rw [a, Equiv.swap_apply_left]
    · rw [b.resolve_left a, Equiv.swap_apply_right]
    · push_neg at b
      exact Equiv.swap_apply_of_ne_of_ne b.1 b.2
  have hAB : Disjoint A B := Finset.disjoint_filter.mpr fun c _ h h' => hkl (h.symm.trans h')
  rw [e₂]
  conv_rhs => rw [e₁]
  have rel := fun x (hx : x ∈ A ∪ B) => hF.recolour_sum hkl w (W := A ∪ B) (T := {x})
    (Finset.singleton_subset_iff.mpr hx) hW
  simp only [Finset.sum_singleton, Finset.erase_singleton] at rel
  generalize recolour w (A ∪ B) = H at rel ⊢
  rcases hw k with ha | ha <;> rcases hw l with hb | hb <;> change #A = _ at ha <;>
    change #B = _ at hb
  · rw [Finset.card_eq_zero.mp ha, Finset.card_eq_zero.mp hb]
  · obtain ⟨x, y, hxy, hB'⟩ := Finset.card_eq_two.mp hb
    rw [Finset.card_eq_zero.mp ha, hB', Finset.empty_union] at rel
    rw [Finset.card_eq_zero.mp ha, hB', rel x (by simp)]
    have : ({x, y} : Finset β) \ {x} = {y} := by ext; simp; grind
    rw [this, Finset.sum_singleton, Finset.pair_comm]
  · obtain ⟨x, y, hxy, hA'⟩ := Finset.card_eq_two.mp ha
    rw [Finset.card_eq_zero.mp hb, hA', Finset.union_empty] at rel
    rw [Finset.card_eq_zero.mp hb, hA', rel x (by simp)]
    have : ({x, y} : Finset β) \ {x} = {y} := by ext; simp; grind
    rw [this, Finset.sum_singleton, Finset.pair_comm]
  · obtain ⟨x, y, hxy, hA'⟩ := Finset.card_eq_two.mp ha
    obtain ⟨z, t, hzt, hB'⟩ := Finset.card_eq_two.mp hb
    rw [hA', hB'] at hAB rel ⊢
    simp only [Finset.disjoint_insert_left, Finset.disjoint_singleton_left, Finset.mem_insert,
      Finset.mem_singleton, not_or] at hAB
    obtain ⟨⟨hxz, hxt⟩, hyz, hyt⟩ := hAB
    have d₁ : ({x, y} ∪ {z, t} : Finset β) \ {x} = {y, z, t} := by ext; simp; grind
    have d₂ : ({x, y} ∪ {z, t} : Finset β) \ {y} = {x, z, t} := by ext; simp; grind
    have d₃ : ({x, y} ∪ {z, t} : Finset β) \ {z} = {x, y, t} := by ext; simp; grind
    have d₄ : ({x, y} ∪ {z, t} : Finset β) \ {t} = {x, y, z} := by ext; simp; grind
    have r₁ := rel x (by simp)
    have r₂ := rel y (by simp)
    have r₃ := rel z (by simp)
    have r₄ := rel t (by simp)
    have sum3 : ∀ (f : β → M) (a b c : β), a ≠ b → a ≠ c → b ≠ c →
        ∑ s ∈ {a, b, c}, f s = f a + f b + f c := fun f a b c h h' h'' => by
      rw [Finset.sum_insert (by simp [h, h']), Finset.sum_pair h'', add_assoc]
    rw [d₁, sum3 _ _ _ _ hyz hyt hzt] at r₁
    rw [d₂, sum3 _ _ _ _ hxz hxt hzt] at r₂
    rw [d₃, sum3 _ _ _ _ hxy hxt hyt] at r₃
    rw [d₄, sum3 _ _ _ _ hxy hxz hyz] at r₄
    rw [Finset.pair_comm y x, Finset.pair_comm z x, Finset.pair_comm t x] at r₁
    rw [Finset.pair_comm z y, Finset.pair_comm t y] at r₂
    rw [Finset.pair_comm t z] at r₃
    rw [← sub_eq_zero]
    refine h2 _ ?_
    rw [two_nsmul]
    have e := congrArg₂ (· - ·) (congrArg₂ (· + ·) r₁.symm r₂.symm)
      (congrArg₂ (· + ·) r₃.symm r₄.symm)
    simp only [sub_self] at e
    rw [← e]
    abel

omit [Fintype ι] [DecidableEq β] [AddCommGroup M] h2 in
theorem IsPairing.comp_perm {w : β → ι} (hw : IsPairing w) (π : Equiv.Perm ι) :
    IsPairing (π ∘ w) := fun i => by
  have : ({c | (π ∘ w) c = i} : Finset β) = ({c | w c = π.symm i} : Finset β) := by
    ext c; simp [Equiv.eq_symm_apply]
  rw [this]; exact hw _

/-- **The names of the labels do not matter** when every label is used twice or not at all. -/
theorem IsOrthogonalFun.perm_comp {F : (β → ι) → M} (hF : IsOrthogonalFun F) (π : Equiv.Perm ι)
    (w : β → ι) (hw : IsPairing w) : F (π ∘ w) = F w := by
  induction π using Equiv.Perm.swap_induction_on with
  | one => rfl
  | swap_mul f x y _ ih =>
    rw [← ih, ← hF.swap_comp h2 x y _ (hw.comp_perm f)]
    rfl

/-! ## Edges -/

section Edges

variable {α : Type*} [Fintype α] [DecidableEq α]

omit [Fintype ι] [AddCommGroup M] [Fintype β] [DecidableEq β] h2 in
/-- **Orienting the edges.** If every label is used twice or not at all by the ends `(a, false)`,
`(a, true)` of the edges `a ∈ α`, then the edges can be oriented so that the labels of the first
ends are distinct; the labels of the second ends are then a permutation of them. The orientation
comes from Hall's marriage theorem. -/
theorem IsPairing.exists_flip {w : α × Bool → ι} (hw : IsPairing w) :
    ∃ (s : α → Bool) (p : α ↪ ι) (σ : Equiv.Perm α),
      ∀ a, w (a, s a) = p a ∧ w (a, !s a) = p (σ a) := by
  have fib : ∀ i, #{c | w c = i} ≤ 2 := fun i => by rcases hw i with h | h <;> omega
  -- the orientation
  obtain ⟨p, hp, hpt⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective
    (fun a : α => ({w (a, false), w (a, true)} : Finset ι))).mp fun A => by
      have h₁ : #(A ×ˢ (Finset.univ : Finset Bool)) ≤
          2 * #(A.biUnion fun a => ({w (a, false), w (a, true)} : Finset ι)) := by
        refine Finset.card_le_mul_card_image_of_maps_to (f := w) (fun c hc => ?_) 2 fun i _ =>
          (Finset.card_le_card fun c hc => ?_).trans (fib i)
        · obtain ⟨a, x⟩ := c
          refine Finset.mem_biUnion.mpr ⟨a, (Finset.mem_product.mp hc).1, ?_⟩
          cases x <;> simp
        · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (Finset.mem_filter.mp hc).2⟩
      rw [Finset.card_product, Finset.card_univ, Fintype.card_bool] at h₁
      omega
  have hs : ∀ a, ∃ x, w (a, x) = p a := fun a => by
    have := hpt a
    rw [Finset.mem_insert, Finset.mem_singleton] at this
    rcases this with h | h
    exacts [⟨_, h.symm⟩, ⟨_, h.symm⟩]
  choose s hs using hs
  -- the labels in use are the `p a`
  set U : Finset ι := Finset.univ.image w with hU
  have hUcard : Fintype.card α * 2 = #U * 2 := by
    have h₁ : #(Finset.univ : Finset (α × Bool)) = ∑ i ∈ U, #{c | w c = i} :=
      Finset.card_eq_sum_card_image w Finset.univ
    rw [Finset.card_univ, Fintype.card_prod, Fintype.card_bool] at h₁
    rw [h₁, Finset.sum_const_nat]
    intro i hi
    obtain ⟨c, _, hc⟩ := Finset.mem_image.mp hi
    exact (hw i).resolve_left (Finset.card_ne_zero.mpr ⟨c, by simp [hc]⟩)
  have hPU : Finset.univ.image p = U := by
    refine Finset.eq_of_subset_of_card_le (fun i hi => ?_) ?_
    · obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hi
      exact Finset.mem_image.mpr ⟨_, Finset.mem_univ _, hs a⟩
    · rw [Finset.card_image_of_injective _ hp, Finset.card_univ]; omega
  have hq : ∀ a, ∃ a', w (a, !s a) = p a' := fun a => by
    have : w (a, !s a) ∈ Finset.univ.image p := by
      rw [hPU]; exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
    obtain ⟨a', _, h⟩ := Finset.mem_image.mp this
    exact ⟨a', h.symm⟩
  choose t ht using hq
  have inj : Injective t := by
    intro a a' haa
    by_contra hne
    have h₃ : #({(a, !s a), (a', !s a'), (t a, s (t a))} : Finset (α × Bool)) = 3 := by
      refine Finset.card_eq_three.mpr ⟨_, _, _, ?_, ?_, ?_, rfl⟩
      · exact fun e => hne (congrArg Prod.fst e)
      · intro e
        have e₁ : a = t a := congrArg Prod.fst e
        have e₂ : (!s a) = s (t a) := congrArg Prod.snd e
        rw [← e₁] at e₂; simp at e₂
      · intro e
        have e₁ : a' = t a := congrArg Prod.fst e
        have e₂ : (!s a') = s (t a) := congrArg Prod.snd e
        rw [← e₁] at e₂; simp at e₂
    have h₄ : ({(a, !s a), (a', !s a'), (t a, s (t a))} : Finset (α × Bool)) ⊆
        ({c | w c = p (t a)} : Finset (α × Bool)) := by
      intro c hc
      simp only [Finset.mem_insert, Finset.mem_singleton] at hc
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      rcases hc with rfl | rfl | rfl
      · exact ht a
      · rw [ht a', haa]
      · exact hs _
    have := (Finset.card_le_card h₄).trans (fib _)
    omega
  exact ⟨s, ⟨p, hp⟩, Equiv.ofBijective t (Finite.injective_iff_bijective.mp inj),
    fun a => ⟨hs a, ht a⟩⟩

end Edges

end LieCohomology
