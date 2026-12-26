import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Quotient.Basic

/-!
# Pairs of modules without non-split extensions

For modules `C`, `N` over a ring `U`, `NoExt C N` says that every extension
`0 → N → Y → C → 0` splits, that is, `Ext¹ (C, N) = 0`. The property passes to extensions in both
arguments (`NoExt.of_ker`, `NoExt.of_quot`), and it lets linear maps `W → N` on a submodule `W ⊆ M`
with `NoExt (M ⧸ W) N` extend to `M` (`NoExt.exists_extend`).
-/

set_option autoImplicit false

universe u

namespace MathlibExt.TiltingSl2

variable {U : Type u} [Ring U]

/-- Every extension of `C` by `N` splits. -/
def NoExt (C N : Type u) [AddCommGroup C] [Module U C] [AddCommGroup N] [Module U N] : Prop :=
  ∀ (Y : Type u) [AddCommGroup Y] [Module U Y] (i : N →ₗ[U] Y) (f : Y →ₗ[U] C),
    Function.Injective i → Function.Surjective f → LinearMap.range i = LinearMap.ker f →
      ∃ s : C →ₗ[U] Y, f ∘ₗ s = LinearMap.id

namespace NoExt

variable {C C' N N' : Type u} [AddCommGroup C] [Module U C] [AddCommGroup N] [Module U N]
  [AddCommGroup C'] [Module U C'] [AddCommGroup N'] [Module U N']

theorem congr_left (e : C ≃ₗ[U] C') (h : NoExt (U := U) C N) : NoExt (U := U) C' N := by
  intro Y _ _ i f hi hf hk
  obtain ⟨s, hs⟩ := h Y i (e.symm.toLinearMap ∘ₗ f) hi (e.symm.surjective.comp hf) (by
    rw [hk, LinearMap.ker_comp, LinearEquiv.ker, Submodule.comap_bot])
  refine ⟨s ∘ₗ e.symm.toLinearMap, LinearMap.ext fun x => ?_⟩
  exact e.symm.injective (LinearMap.congr_fun hs (e.symm x))

theorem congr_right (e : N ≃ₗ[U] N') (h : NoExt (U := U) C N) : NoExt (U := U) C N' := by
  intro Y _ _ i f hi hf hk
  refine h Y (i ∘ₗ e.toLinearMap) f (hi.comp e.injective) hf ?_
  rw [LinearMap.range_comp, LinearEquiv.range, Submodule.map_top, hk]

theorem of_subsingleton_left [Subsingleton C] : NoExt (U := U) C N := fun _ _ _ _ _ _ _ _ =>
  ⟨0, LinearMap.ext fun _ => Subsingleton.elim _ _⟩

theorem of_subsingleton_right [Subsingleton N] : NoExt (U := U) C N := by
  intro Y _ _ i f _ hf hk
  have hinj : Function.Injective f := by
    rw [← LinearMap.ker_eq_bot, ← hk, LinearMap.range_eq_bot]
    exact LinearMap.ext fun x => by rw [Subsingleton.elim x 0, map_zero, map_zero]
  exact ⟨(LinearEquiv.ofBijective f ⟨hinj, hf⟩).symm.toLinearMap,
    LinearMap.ext fun x => (LinearEquiv.ofBijective f ⟨hinj, hf⟩).apply_symm_apply x⟩

/-- A splitting for the kernel suffices: `i` need not be given separately. -/
theorem exists_section (h : NoExt (U := U) C N) {Y : Type u} [AddCommGroup Y] [Module U Y]
    (f : Y →ₗ[U] C) (hf : Function.Surjective f) (e : N ≃ₗ[U] LinearMap.ker f) :
    ∃ s : C →ₗ[U] Y, f ∘ₗ s = LinearMap.id :=
  h Y ((LinearMap.ker f).subtype ∘ₗ e.toLinearMap) f
    ((Submodule.injective_subtype _).comp e.injective) hf (by
      rw [LinearMap.range_comp, LinearEquiv.range, Submodule.map_top, Submodule.range_subtype])

/-- Extensions in the second argument. -/
theorem of_ker (W : Submodule U N) (h1 : NoExt (U := U) C W) (h2 : NoExt (U := U) C (N ⧸ W)) :
    NoExt (U := U) C N := by
  intro Y _ _ i f hi hf hk
  have hfi : ∀ n, f (i n) = 0 := fun n => by
    have : i n ∈ LinearMap.ker f := hk ▸ LinearMap.mem_range_self i n
    exact this
  let W' : Submodule U Y := W.map i
  have hW' : W' ≤ LinearMap.ker f := by rintro _ ⟨n, -, rfl⟩; exact hfi n
  let f' : (Y ⧸ W') →ₗ[U] C := W'.liftQ f hW'
  let i' : (N ⧸ W) →ₗ[U] (Y ⧸ W') := W.mapQ W' i (Submodule.le_comap_map i W)
  obtain ⟨s, hs⟩ := h2 (Y ⧸ W') i' f' (by
      rw [injective_iff_map_eq_zero]
      intro n hn
      obtain ⟨n, rfl⟩ := W.mkQ_surjective n
      obtain ⟨w, hw, he⟩ := (Submodule.Quotient.mk_eq_zero W').1 hn
      exact (Submodule.Quotient.mk_eq_zero W).2 (hi he ▸ hw))
    (fun c => by obtain ⟨y, rfl⟩ := hf c; exact ⟨W'.mkQ y, rfl⟩) (by
      ext y
      constructor
      · rintro ⟨n, rfl⟩
        obtain ⟨n, rfl⟩ := W.mkQ_surjective n
        exact hfi n
      · intro hy
        obtain ⟨y, rfl⟩ := W'.mkQ_surjective y
        have : y ∈ LinearMap.range i := by rw [hk]; exact hy
        obtain ⟨n, rfl⟩ := this
        exact ⟨W.mkQ n, rfl⟩)
  let Y' : Submodule U Y := (LinearMap.range s).comap W'.mkQ
  have hsec : ∀ y ∈ Y', W'.mkQ y = s (f y) := by
    rintro y ⟨c, hc⟩
    have : c = f y := by
      have := LinearMap.congr_fun hs c
      rw [LinearMap.comp_apply, hc] at this
      exact this.symm
    rw [← this, hc]
  obtain ⟨t, ht⟩ := h1 Y' ((i.domRestrict W).codRestrict Y' fun n => by
      refine ⟨0, ?_⟩
      rw [map_zero]
      exact ((Submodule.Quotient.mk_eq_zero W').2 ⟨n, n.2, rfl⟩).symm) (f.domRestrict Y')
    (fun a b hab => Subtype.ext (hi (congrArg Subtype.val hab)))
    (fun c => by
      obtain ⟨y, hy⟩ := W'.mkQ_surjective (s c)
      refine ⟨⟨y, ⟨c, hy.symm⟩⟩, ?_⟩
      have := LinearMap.congr_fun hs c
      rw [LinearMap.comp_apply, ← hy] at this
      exact this) (by
      ext y
      constructor
      · rintro ⟨n, rfl⟩; exact hfi n
      · intro hy
        have h0 : W'.mkQ y.1 = 0 := by
          rw [hsec y.1 y.2, show f y.1 = 0 from hy, map_zero]
        obtain ⟨n, hn, he⟩ := (Submodule.Quotient.mk_eq_zero W').1 h0
        exact ⟨⟨n, hn⟩, Subtype.ext he⟩)
  exact ⟨Y'.subtype ∘ₗ t, ht⟩

/-- Extensions in the first argument. -/
theorem of_quot (W : Submodule U C) (h1 : NoExt (U := U) W N) (h2 : NoExt (U := U) (C ⧸ W) N) :
    NoExt (U := U) C N := by
  intro Y _ _ i f hi hf hk
  have hfi : ∀ n, f (i n) = 0 := fun n => by
    have : i n ∈ LinearMap.ker f := hk ▸ LinearMap.mem_range_self i n
    exact this
  let Z : Submodule U Y := W.comap f
  let f₀ : Z →ₗ[U] W := (f.domRestrict Z).codRestrict W fun y => y.2
  obtain ⟨s, hs⟩ := h1 Z (i.codRestrict Z fun n => by
      show f (i n) ∈ W; rw [hfi]; exact W.zero_mem) f₀
    (fun a b hab => hi (congrArg Subtype.val hab))
    (fun w => by obtain ⟨y, hy⟩ := hf w.1; exact ⟨⟨y, by show f y ∈ W; rw [hy]; exact w.2⟩,
      Subtype.ext hy⟩) (by
      ext y
      constructor
      · rintro ⟨n, rfl⟩; exact Subtype.ext (hfi n)
      · intro hy
        have : y.1 ∈ LinearMap.range i := by rw [hk]; exact congrArg Subtype.val hy
        obtain ⟨n, hn⟩ := this
        exact ⟨n, Subtype.ext hn⟩)
  have hs' : ∀ w, f (s w).1 = w.1 := fun w => congrArg Subtype.val (LinearMap.congr_fun hs w)
  let S : Submodule U Y := LinearMap.range (Z.subtype ∘ₗ s)
  let g : (Y ⧸ S) →ₗ[U] (C ⧸ W) := S.mapQ W f (by
    rintro _ ⟨w, rfl⟩; show f (s w).1 ∈ W; rw [hs']; exact w.2)
  obtain ⟨t, ht⟩ := h2 (Y ⧸ S) (S.mkQ ∘ₗ i) g
    (by
      rw [injective_iff_map_eq_zero]
      intro n hn
      obtain ⟨w, hw⟩ := (Submodule.Quotient.mk_eq_zero S).1 hn
      have h0 : w = 0 := Subtype.ext (by rw [← hs' w]; exact (congrArg f hw).trans (hfi n))
      rw [h0, map_zero] at hw
      exact hi (by rw [map_zero]; exact hw.symm))
    (fun c => by
      obtain ⟨c, rfl⟩ := W.mkQ_surjective c
      obtain ⟨y, rfl⟩ := hf c
      exact ⟨S.mkQ y, rfl⟩) (by
      ext y
      constructor
      · rintro ⟨n, rfl⟩
        show W.mkQ (f (i n)) = 0
        rw [hfi, map_zero]
      · intro hy
        obtain ⟨y, rfl⟩ := S.mkQ_surjective y
        have hy' : f y ∈ W := (Submodule.Quotient.mk_eq_zero W).1 hy
        have : y - (s ⟨f y, hy'⟩).1 ∈ LinearMap.range i := by
          rw [hk, LinearMap.mem_ker, map_sub, hs', sub_self]
        obtain ⟨n, hn⟩ := this
        refine ⟨n, ?_⟩
        rw [LinearMap.comp_apply, hn, map_sub, sub_eq_self]
        exact (Submodule.Quotient.mk_eq_zero S).2 ⟨_, rfl⟩)
  let Y' : Submodule U Y := (LinearMap.range t).comap S.mkQ
  have hbij : Function.Bijective (f.domRestrict Y') := by
    constructor
    · rw [injective_iff_map_eq_zero]
      rintro ⟨y, c, hc⟩ hy
      have hy0 : f y = 0 := hy
      have h1 : c = 0 := by
        have := LinearMap.congr_fun ht c
        rw [LinearMap.comp_apply, hc] at this
        rw [← show g (S.mkQ y) = c from this]
        show W.mkQ (f y) = 0
        rw [hy0, map_zero]
      rw [h1, map_zero] at hc
      obtain ⟨w, hw⟩ := (Submodule.Quotient.mk_eq_zero S).1 hc.symm
      have h0 : w = 0 := Subtype.ext (by rw [← hs' w]; exact (congrArg f hw).trans hy0)
      rw [h0, map_zero] at hw
      exact Subtype.ext hw.symm
    · intro c
      obtain ⟨y, hy⟩ := S.mkQ_surjective (t (W.mkQ c))
      have h1 : W.mkQ (f y) = W.mkQ c := by
        have := LinearMap.congr_fun ht (W.mkQ c)
        rw [LinearMap.comp_apply, ← hy] at this
        exact this
      have h2 : c - f y ∈ W := by
        rw [← Submodule.Quotient.mk_eq_zero W]
        show W.mkQ (c - f y) = 0
        rw [map_sub, h1, sub_self]
      refine ⟨⟨y + (s ⟨_, h2⟩).1, W.mkQ c, ?_⟩, ?_⟩
      · rw [map_add, hy, left_eq_add]
        exact (Submodule.Quotient.mk_eq_zero S).2 ⟨_, rfl⟩
      · show f (y + (s ⟨_, h2⟩).1) = c
        rw [map_add, hs']; exact add_sub_cancel _ _
  refine ⟨Y'.subtype ∘ₗ (LinearEquiv.ofBijective _ hbij).symm.toLinearMap,
    LinearMap.ext fun c => ?_⟩
  exact (LinearEquiv.ofBijective _ hbij).apply_symm_apply c

/-- A linear map on a submodule `W` of `M` extends to `M` when `M ⧸ W` has no extension by the
target. -/
theorem exists_extend {M : Type u} [AddCommGroup M] [Module U M] (W : Submodule U M)
    (h : NoExt (U := U) (M ⧸ W) N) (u : W →ₗ[U] N) : ∃ v : M →ₗ[U] N, ∀ w : W, v w = u w := by
  let S : Submodule U (M × N) := LinearMap.range (W.subtype.prod (-u))
  let f : ((M × N) ⧸ S) →ₗ[U] (M ⧸ W) := S.liftQ (W.mkQ ∘ₗ LinearMap.fst U M N) (by
    rintro _ ⟨w, rfl⟩; exact (Submodule.Quotient.mk_eq_zero W).2 w.2)
  let i : N →ₗ[U] ((M × N) ⧸ S) := S.mkQ ∘ₗ LinearMap.inr U M N
  have hi : Function.Injective i := by
    rw [injective_iff_map_eq_zero]
    intro n hn
    obtain ⟨w, hw⟩ := (Submodule.Quotient.mk_eq_zero S).1 hn
    have h1 : w = 0 := Subtype.ext (congrArg Prod.fst hw)
    have h2 := congrArg Prod.snd hw
    rw [h1, map_zero] at h2
    exact h2.symm
  have hk : LinearMap.range i = LinearMap.ker f := by
    ext y
    constructor
    · rintro ⟨n, rfl⟩
      show W.mkQ (0 : M) = 0
      exact map_zero _
    · intro hy
      obtain ⟨⟨m, n⟩, rfl⟩ := S.mkQ_surjective y
      have hm : m ∈ W := (Submodule.Quotient.mk_eq_zero W).1 hy
      refine ⟨n + u ⟨m, hm⟩, ?_⟩
      refine (Submodule.Quotient.eq S).2 ⟨-⟨m, hm⟩, ?_⟩
      ext
      · show -m = 0 - m; rw [zero_sub]
      · show -u (-⟨m, hm⟩) = n + u ⟨m, hm⟩ - n
        rw [map_neg, neg_neg, add_sub_cancel_left]
  obtain ⟨s, hs⟩ := h _ i f hi (fun c => by
    obtain ⟨m, rfl⟩ := W.mkQ_surjective c; exact ⟨S.mkQ (m, 0), rfl⟩) hk
  -- the retraction to `N`
  have hr : ∀ y, y - s (f y) ∈ LinearMap.range i := fun y => by
    rw [hk, LinearMap.mem_ker, map_sub]
    exact sub_eq_zero.2 (LinearMap.congr_fun hs (f y)).symm
  let r : ((M × N) ⧸ S) →ₗ[U] N := (LinearEquiv.ofInjective i hi).symm.toLinearMap ∘ₗ
    (LinearMap.id - s ∘ₗ f).codRestrict (LinearMap.range i) hr
  have hri : ∀ n, r (i n) = n := fun n => by
    have h0 : f (i n) = 0 := by
      have : i n ∈ LinearMap.ker f := hk ▸ LinearMap.mem_range_self i n
      exact this
    refine (LinearEquiv.symm_apply_eq _).2 (Subtype.ext ?_)
    show i n - s (f (i n)) = i n
    rw [h0, map_zero, sub_zero]
  refine ⟨r ∘ₗ S.mkQ ∘ₗ LinearMap.inl U M N, fun w => ?_⟩
  rw [← hri (u w)]
  refine congrArg r ((Submodule.Quotient.eq S).2 ⟨w, ?_⟩)
  ext
  · show (w : M) = w - 0; rw [sub_zero]
  · show -u w = 0 - u w; rw [zero_sub]

end NoExt

end MathlibExt.TiltingSl2
