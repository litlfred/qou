import HeckeTemperleyLieb.FlagHeckeIso
import Mathlib.RingTheory.SimpleModule.Isotypic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Complete flags of a sum of copies of a simple module

Let `S` be a simple module over a ring `A`, and let `V` be isomorphic to the sum of `n+1` copies of `S`. The maximal chains of submodules
of `V` are its complete flags. For a division ring `A = S = K` these are the complete flags of a vector space of dimension `n+1`.

* `hasOrder` : if `S` has `q` endomorphisms, every interval of length two has `q+1` middle elements.
* `exists_pos` : every permutation is the relative position of two flags.
* `exists_adapted` : two flags have a common adapted decomposition; the position says in which order.
* `pos_eq_iff` : two pairs of flags have the same position exactly when an automorphism takes one pair to the other (the Bruhat
  decomposition).
* `mem_range_iff_equivariant`, `heckeHom_injective_flags` : **Iwahori's theorem.** The Hecke algebra is the algebra of the operators on
  the functions on the flags that commute with the automorphisms of `V`.

**Why no division ring is needed.** A vector `v` of `V` is replaced by a homomorphism `φ : S → V`, and a scalar by an endomorphism of `S`.
By Schur's lemma an endomorphism of `S` is zero or invertible, and this is the only property of the scalars that the proofs use.
-/

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset Submodule

variable {A S V : Type*} [Ring A] [AddCommGroup S] [Module A S] [AddCommGroup V] [Module A V]

/-- The image of `φ` lies in `W`. -/
def In (φ : S →ₗ[A] V) (W : Submodule A V) : Prop := ∀ s, φ s ∈ W

theorem in_iff {φ : S →ₗ[A] V} {W : Submodule A V} : In φ W ↔ LinearMap.range φ ≤ W :=
  ⟨by rintro h _ ⟨s, rfl⟩; exact h s, fun h s => h ⟨s, rfl⟩⟩

theorem In.mono {φ : S →ₗ[A] V} {W W' : Submodule A V} (h : In φ W) (hW : W ≤ W') : In φ W' := fun s => hW (h s)

theorem in_range (φ : S →ₗ[A] V) (W : Submodule A V) : In φ (W ⊔ LinearMap.range φ) := fun s => mem_sup_right ⟨s, rfl⟩

section Simple

variable [IsSimpleModule A S]

/-- A nonzero endomorphism of a simple module has an inverse. -/
theorem exists_inv {l : S →ₗ[A] S} (hl : l ≠ 0) : ∃ m : S →ₗ[A] S, l ∘ₗ m = LinearMap.id ∧ m ∘ₗ l = LinearMap.id := by
  let e := LinearEquiv.ofBijective l (l.bijective_or_eq_zero.resolve_right hl)
  exact ⟨e.symm, LinearMap.ext fun s => e.apply_symm_apply s, LinearMap.ext fun s => e.symm_apply_apply s⟩

/-- If one nonzero value of `φ` lies in `W`, all of them do. -/
theorem in_of_mem {φ : S →ₗ[A] V} {W : Submodule A V} {s : S} (hs : s ≠ 0) (h : φ s ∈ W) : In φ W := by
  have h1 : W.comap φ = ⊤ := (eq_bot_or_eq_top (W.comap φ)).resolve_left fun h2 => hs ((Submodule.eq_bot_iff _).1 h2 s h)
  exact fun t => (h1.ge trivial : t ∈ W.comap φ)

theorem covBy_add {W : Submodule A V} {φ : S →ₗ[A] V} (h : ¬ In φ W) : W ⋖ W ⊔ LinearMap.range φ := by
  refine ⟨lt_of_le_of_ne le_sup_left fun e => h (e ▸ in_range φ W), fun X h1 h2 => ?_⟩
  obtain ⟨x, hx, hxW⟩ := SetLike.exists_of_lt h1
  obtain ⟨w, hw, _, ⟨s, rfl⟩, rfl⟩ := mem_sup.1 (h2.le hx)
  have hs : s ≠ 0 := by rintro rfl; exact hxW (by simpa using hw)
  have h3 : In φ X := in_of_mem hs ((X.add_mem_iff_right (h1.le hw)).1 hx)
  exact h2.not_ge (sup_le h1.le (in_iff.1 h3))

omit [IsSimpleModule A S] in
theorem eq_sup_of_covBy {W W' : Submodule A V} (h : W ⋖ W') {φ : S →ₗ[A] V} (hv : In φ W') (hv' : ¬ In φ W) :
    W' = W ⊔ LinearMap.range φ :=
  ((h.eq_or_eq le_sup_left (sup_le h.le (in_iff.1 hv))).resolve_left fun e => hv' (e ▸ in_range φ W)).symm

variable [IsSemisimpleModule A V]

omit [IsSimpleModule A S] in
/-- A product of two semisimple modules is semisimple. -/
theorem semisimple_prod {P Q : Type*} [AddCommGroup P] [Module A P] [AddCommGroup Q] [Module A Q] [IsSemisimpleModule A P]
    [IsSemisimpleModule A Q] : IsSemisimpleModule A (P × Q) := by
  have h1 : IsSemisimpleModule A (LinearMap.range (LinearMap.inl A P Q)) :=
    IsSemisimpleModule.congr (LinearEquiv.ofInjective _ LinearMap.inl_injective).symm
  have h2 : IsSemisimpleModule A (LinearMap.range (LinearMap.inr A P Q)) :=
    IsSemisimpleModule.congr (LinearEquiv.ofInjective _ LinearMap.inr_injective).symm
  have h3 := IsSemisimpleModule.sup h1 h2
  rw [LinearMap.sup_range_inl_inr] at h3
  exact IsSemisimpleModule.congr (Submodule.topEquiv (R := A) (M := P × Q)).symm

/-- A homomorphism into `W + φ(S)` is a homomorphism into `W` plus a multiple of `φ`. -/
theorem exists_comp {W : Submodule A V} {φ ψ : S →ₗ[A] V} (h : In ψ (W ⊔ LinearMap.range φ)) :
    ∃ (χ : S →ₗ[A] V) (c : S →ₗ[A] S), In χ W ∧ ψ = χ + φ ∘ₗ c := by
  let f : (W × S) →ₗ[A] V := W.subtype.coprod φ
  haveI : IsSemisimpleModule A (W × S) := semisimple_prod
  have hf : LinearMap.range f = W ⊔ LinearMap.range φ := by rw [LinearMap.range_coprod, range_subtype]
  obtain ⟨g, hg⟩ := IsSemisimpleModule.lifting_property f.rangeRestrict f.surjective_rangeRestrict
    (ψ.codRestrict (LinearMap.range f) fun s => hf ▸ h s)
  refine ⟨W.subtype ∘ₗ LinearMap.fst A W S ∘ₗ g, LinearMap.snd A W S ∘ₗ g, fun s => (g s).1.2, LinearMap.ext fun s => ?_⟩
  exact (congrArg Subtype.val (LinearMap.congr_fun hg s)).symm

omit [IsSimpleModule A S] in
/-- In an isotypic module, a submodule that is not contained in `W` contains the image of a homomorphism that is not contained in `W`. -/
theorem exists_hom (hV : IsIsotypicOfType A V S) {W W' : Submodule A V} (h : ¬ W' ≤ W) : ∃ φ : S →ₗ[A] V, In φ W' ∧ ¬ In φ W := by
  rw [le_iff_atom_le_imp] at h
  push_neg at h
  obtain ⟨a, ha, h1, h2⟩ := h
  haveI := isSimpleModule_iff_isAtom.2 ha
  obtain ⟨e⟩ := hV a
  refine ⟨a.subtype ∘ₗ (e.symm : S →ₗ[A] a), fun s => h1 (e.symm s).2, fun h3 => h2 fun x hx => ?_⟩
  simpa using h3 (e ⟨x, hx⟩)

/-- **Every interval of length two has `q+1` middle elements**, where `q` is the number of endomorphisms of `S`. -/
theorem hasOrder [Finite (S →ₗ[A] S)] (hV : IsIsotypicOfType A V S) : HasOrder (Submodule A V) (Nat.card (S →ₗ[A] S)) := by
  intro a x b hax hxb
  obtain ⟨u, hux, hua⟩ := exists_hom hV hax.lt.not_ge
  obtain ⟨v, hvb, hvx⟩ := exists_hom hV hxb.lt.not_ge
  have hx := eq_sup_of_covBy hax hux hua
  have hub : In u b := hux.mono hxb.le
  have hw : ∀ l : S →ₗ[A] S, ¬ In (v + u ∘ₗ l) x := fun l h => hvx fun s => (Submodule.add_mem_iff_left x (hux (l s))).1 (h s)
  have hwb : ∀ l : S →ₗ[A] S, In (v + u ∘ₗ l) b := fun l s => b.add_mem (hvb s) (hub (l s))
  have hy : ∀ l : S →ₗ[A] S, a ⋖ a ⊔ LinearMap.range (v + u ∘ₗ l) ∧ a ⊔ LinearMap.range (v + u ∘ₗ l) ⋖ b := by
    intro l
    have h1 := covBy_add fun h => hw l (h.mono hax.le)
    refine covBy_of_lt hax hxb h1.lt (lt_of_le_of_ne ?_ fun e => ?_)
    · exact sup_le (hax.le.trans hxb.le) (in_iff.1 (hwb l))
    · rw [e] at h1; exact h1.2 hax.lt hxb.lt
  let f : Option (S →ₗ[A] S) → {y : Submodule A V // a ⋖ y ∧ y ⋖ b} := fun o =>
    o.elim ⟨x, hax, hxb⟩ fun l => ⟨a ⊔ LinearMap.range (v + u ∘ₗ l), hy l⟩
  have hf : Function.Bijective f := by
    constructor
    · rintro (_ | l) (_ | m) h
      · rfl
      · have h1 : x = a ⊔ LinearMap.range (v + u ∘ₗ m) := Subtype.ext_iff.1 h
        exact absurd (h1 ▸ in_range _ a) (hw m)
      · have h1 : a ⊔ LinearMap.range (v + u ∘ₗ l) = x := Subtype.ext_iff.1 h
        exact absurd (h1 ▸ in_range _ a) (hw l)
      · by_contra hne
        obtain ⟨c, hc, -⟩ := exists_inv (sub_ne_zero.2 fun e => hne (by rw [e]) : l - m ≠ 0)
        have h' : a ⊔ LinearMap.range (v + u ∘ₗ l) = a ⊔ LinearMap.range (v + u ∘ₗ m) := Subtype.ext_iff.1 h
        have h1 : In (v + u ∘ₗ l) (a ⊔ LinearMap.range (v + u ∘ₗ m)) := h' ▸ in_range _ a
        have h3 : In u (a ⊔ LinearMap.range (v + u ∘ₗ m)) := fun s => by
          have h4 := sub_mem (h1 (c s)) (in_range (v + u ∘ₗ m) a (c s))
          have h5 : (v + u ∘ₗ l) (c s) - (v + u ∘ₗ m) (c s) = u ((l - m) (c s)) := by simp
          rwa [h5, show (l - m) (c s) = s from LinearMap.congr_fun hc s] at h4
        have h4 : In v (a ⊔ LinearMap.range (v + u ∘ₗ m)) := fun s =>
          (Submodule.add_mem_iff_left _ (h3 (m s))).1 (in_range (v + u ∘ₗ m) a s)
        have h5 : x ≤ a ⊔ LinearMap.range (v + u ∘ₗ m) := by
          rw [hx]; exact sup_le le_sup_left (in_iff.1 h3)
        have h6 : b ≤ a ⊔ LinearMap.range (v + u ∘ₗ m) := by
          rw [eq_sup_of_covBy hxb hvb hvx]; exact sup_le h5 (in_iff.1 h4)
        exact (hy m).2.lt.not_ge h6
    · rintro ⟨y, hay, hyb⟩
      by_cases hyx : y = x
      · exact ⟨none, Subtype.ext hyx.symm⟩
      · have h1 : ¬ y ≤ x := fun h => (hyb.eq_or_eq h hxb.le).elim (fun e => hyx e.symm) hxb.ne
        obtain ⟨w, hwy, hwx⟩ := exists_hom hV h1
        obtain ⟨x', c, hx', rfl⟩ := exists_comp (eq_sup_of_covBy hxb hvb hvx ▸ hwy.mono hyb.le)
        have hc : c ≠ 0 := by rintro rfl; exact hwx fun s => by simpa using hx' s
        obtain ⟨c', hc', -⟩ := exists_inv hc
        obtain ⟨a', d, ha', rfl⟩ := exists_comp (hx ▸ hx')
        have h2 : In (v + u ∘ₗ (d ∘ₗ c')) y := fun s => by
          have h3 := sub_mem (hwy (c' s)) (hay.le (ha' (c' s)))
          have h4 : (a' + u ∘ₗ d + v ∘ₗ c) (c' s) - a' (c' s) = (v + u ∘ₗ (d ∘ₗ c')) s := by
            have h5 : c (c' s) = s := LinearMap.congr_fun hc' s
            simp only [LinearMap.add_apply, LinearMap.comp_apply, h5]; abel
          rwa [h4] at h3
        exact ⟨some (d ∘ₗ c'), Subtype.ext (eq_sup_of_covBy hay h2 fun h => hw _ (h.mono hax.le)).symm⟩
  rw [← Nat.card_eq_of_bijective f hf, Finite.card_option]

end Simple

/-! ## Decompositions and flags -/

variable {n : ℕ}

/-- The `i`-th copy of `S` in `V`. -/
def copy (b : (Fin n → S) ≃ₗ[A] V) (i : Fin n) : S →ₗ[A] V := (b : (Fin n → S) →ₗ[A] V) ∘ₗ LinearMap.single A (fun _ => S) i

theorem symm_copy (b : (Fin n → S) ≃ₗ[A] V) (i j : Fin n) (s : S) : b.symm (copy b i s) j = if j = i then s else 0 := by
  simp [copy, Pi.single_apply]

/-- The sum of the copies of `S` whose index `j` has `w j < k`. -/
def flagSpace (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) (k : ℕ) : Submodule A V where
  carrier := {v | ∀ j, k ≤ w j → b.symm v j = 0}
  zero_mem' := by simp
  add_mem' hx hy j hj := by rw [map_add, Pi.add_apply, hx j hj, hy j hj, add_zero]
  smul_mem' a x hx j hj := by rw [map_smul, Pi.smul_apply, hx j hj, smul_zero]

theorem mem_flagSpace {b : (Fin n → S) ≃ₗ[A] V} {w : Perm (Fin n)} {k : ℕ} {v : V} :
    v ∈ flagSpace b w k ↔ ∀ j, k ≤ w j → b.symm v j = 0 := Iff.rfl

theorem in_flagSpace (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) {i : Fin n} {k : ℕ} (h : (w i : ℕ) < k) :
    In (copy b i) (flagSpace b w k) := fun s j hj => by
  rw [symm_copy, if_neg]; rintro rfl; exact h.not_ge hj

theorem flagSpace_mono (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) {k k' : ℕ} (h : k ≤ k') : flagSpace b w k ≤ flagSpace b w k' :=
  fun _ hv j hj => hv j (h.trans hj)

theorem flagSpace_succ (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) (i : Fin n) :
    flagSpace b w (w i + 1) = flagSpace b w (w i) ⊔ LinearMap.range (copy b i) := by
  refine le_antisymm (fun v hv => ?_) (sup_le (flagSpace_mono b w (Nat.le_succ _)) (in_iff.1 (in_flagSpace b w (Nat.lt_succ_self _))))
  refine mem_sup.2 ⟨v - copy b i (b.symm v i), fun j hj => ?_, _, ⟨_, rfl⟩, sub_add_cancel _ _⟩
  rw [map_sub, Pi.sub_apply, symm_copy]
  by_cases hji : j = i
  · rw [if_pos hji, hji, sub_self]
  · have h1 : (w j : ℕ) ≠ w i := fun h => hji (w.injective (Fin.ext h))
    rw [if_neg hji, sub_zero]; exact hv j (by omega)

variable [IsSimpleModule A S]

theorem not_in_flagSpace (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) (i : Fin n) : ¬ In (copy b i) (flagSpace b w (w i)) := fun h => by
  haveI := IsSimpleModule.nontrivial A S
  obtain ⟨s, hs⟩ := exists_ne (0 : S)
  have h1 := h s i le_rfl
  rw [symm_copy, if_pos rfl] at h1
  exact hs h1

/-- The flag of a decomposition in a given order: its `k`-th space is the sum of the copies of `S` with `w j < k`. -/
def basisFlag (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) : Chain (Submodule A V) n where
  at' k := flagSpace b w k
  zero' := (Submodule.eq_bot_iff _).2 fun v hv => b.symm.map_eq_zero_iff.1 (funext fun j => hv j (Nat.zero_le _))
  covBy' k hk := by
    have h1 : ((w (w.symm ⟨k, hk⟩) : Fin n) : ℕ) = k := by rw [Equiv.apply_symm_apply]
    have h2 := flagSpace_succ b w (w.symm ⟨k, hk⟩)
    have h3 := covBy_add (not_in_flagSpace b w (w.symm ⟨k, hk⟩))
    rw [← h2, h1] at h3
    exact h3
  top' k hk := eq_top_iff.2 fun v _ j hj => absurd hj (by omega)

theorem basisFlag_at (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) (k : ℕ) : basisFlag b w k = flagSpace b w k := rfl

/-- Two flags of the same decomposition: the position is the order. -/
theorem pos_basisFlag (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) : (basisFlag b w).pos (basisFlag b 1) = w := by
  have h : ∀ i : Fin n, ∀ k : ℕ, (((basisFlag b w).pos (basisFlag b 1) i : ℕ) ≤ k ↔ (w i : ℕ) ≤ k) := by
    intro i k
    rw [pos_le_iff, basisFlag_at, basisFlag_at, basisFlag_at]
    constructor
    · intro h
      by_contra hk
      haveI := IsSimpleModule.nontrivial A S
      obtain ⟨s, hs⟩ := exists_ne (0 : S)
      obtain ⟨x, hx, y, hy, hxy⟩ := mem_sup.1 (h (in_flagSpace b 1 (Nat.lt_succ_self (i : ℕ)) s))
      have h1 := congrArg (fun v => b.symm v i) hxy
      simp only [map_add, Pi.add_apply, symm_copy, if_true] at h1
      rw [hx i le_rfl, hy i (by omega), add_zero] at h1
      exact hs h1.symm
    · intro h
      have h1 := flagSpace_succ b 1 i
      rw [Perm.one_apply] at h1
      rw [h1]
      exact sup_le_sup_left (in_iff.1 (in_flagSpace b w (Nat.lt_succ_of_le h))) _
  exact Equiv.ext fun i => Fin.ext (le_antisymm ((h i _).2 le_rfl) ((h i _).1 le_rfl))

/-- **Every permutation is the position of two flags.** -/
theorem exists_pos (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (w : Perm (Fin n)) : ∃ c d : Chain (Submodule A V) n, c.pos d = w :=
  h.elim fun b => ⟨_, _, pos_basisFlag b w⟩

/-- A sum of copies of `S` is semisimple, and all its simple submodules are isomorphic to `S`. -/
theorem semisimple_isotypic (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) : IsSemisimpleModule A V ∧ IsIsotypicOfType A V S := by
  obtain ⟨b⟩ := h
  haveI := IsSemisimpleModule.congr b.symm
  refine ⟨this, fun m hm => ?_⟩
  -- some coordinate does not vanish on the simple submodule
  haveI := IsSimpleModule.nontrivial A m
  obtain ⟨x, hx⟩ := exists_ne (0 : m)
  obtain ⟨j, hj⟩ := Function.ne_iff.1 (fun h0 => hx (Subtype.ext (b.symm.map_eq_zero_iff.1 h0)) : b.symm (x : V) ≠ 0)
  let f : m →ₗ[A] S := LinearMap.proj j ∘ₗ (b.symm : V →ₗ[A] (Fin n → S)) ∘ₗ m.subtype
  exact ⟨LinearEquiv.ofBijective f (f.bijective_or_eq_zero.resolve_right fun h0 => hj (LinearMap.congr_fun h0 x))⟩

/-- A flag that is spanned by homomorphisms `φ j` in the order `w`. -/
theorem eq_basisFlag (c : Chain (Submodule A V) n) (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n))
    (h1 : ∀ i, In (copy b i) (c (w i + 1))) (h2 : ∀ i, ¬ In (copy b i) (c (w i))) : c = basisFlag b w := by
  have h : ∀ k ≤ n, c k = flagSpace b w k := by
    intro k
    induction k with
    | zero => intro _; rw [c.zero]; exact (basisFlag b w).zero.symm
    | succ k ih =>
      intro hk
      obtain ⟨i, hi⟩ : ∃ i, (w i : ℕ) = k := ⟨w.symm ⟨k, hk⟩, by rw [Equiv.apply_symm_apply]⟩
      have h3 := eq_sup_of_covBy (c.covBy (w i).2) (h1 i) (h2 i)
      rw [hi] at h3
      rw [h3, ih (by omega), ← hi, flagSpace_succ]
  refine Chain.ext fun k => ?_
  rcases le_total k n with hk | hk
  · exact h k hk
  · rw [c.top hk, Chain.top _ hk]

/-- **Two flags have a common adapted decomposition.** -/
theorem exists_adapted (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c d : Chain (Submodule A V) n) :
    ∃ b : (Fin n → S) ≃ₗ[A] V, c = basisFlag b (c.pos d) ∧ d = basisFlag b 1 := by
  obtain ⟨_, hV⟩ := semisimple_isotypic h
  set w := c.pos d with hw
  have hex : ∀ i : Fin n, ∃ φ : S →ₗ[A] V, In φ (c (w i + 1) ⊓ d (i + 1)) ∧ ¬ In φ (d i) := by
    intro i
    have h1 := (c.pos_le_iff d i _).1 le_rfl
    refine exists_hom hV fun h3 => ?_
    have h4 : d (i + 1) = d i ⊔ c (w i + 1) ⊓ d (i + 1) := by
      rw [← sup_inf_assoc_of_le _ (d.covBy i.2).le, inf_eq_right.2 h1]
    rw [sup_eq_left.2 h3] at h4
    exact (d.covBy i.2).lt.ne h4.symm
  choose φ hφ hφ3 using hex
  have hφ1 : ∀ i, In (φ i) (d (i + 1)) := fun i s => (hφ i s).2
  have hφ2 : ∀ i, In (φ i) (c (w i + 1)) := fun i s => (hφ i s).1
  have hφ4 : ∀ i, ¬ In (φ i) (c (w i)) := by
    intro i hi
    have h1 : d (i + 1) ≤ d i ⊔ c (w i) := by
      rw [eq_sup_of_covBy (d.covBy i.2) (hφ1 i) (hφ3 i)]
      exact sup_le_sup_left (in_iff.1 hi) _
    rcases Nat.eq_zero_or_pos (w i : ℕ) with h0 | h0
    · rw [h0, c.zero, sup_bot_eq] at h1; exact (d.covBy i.2).lt.not_ge h1
    · have h2 := (c.pos_le_iff d i ((w i : ℕ) - 1)).2 (by rwa [Nat.sub_add_cancel h0])
      rw [← hw] at h2; omega
  -- the sum of the homomorphisms is an isomorphism
  let Φ : (Fin n → S) →ₗ[A] V := LinearMap.lsum A (fun _ => S) ℕ φ
  have hΦ : ∀ f, Φ f = ∑ i, φ i (f i) := fun f => by simp [Φ]
  have hinj : Function.Injective Φ := by
    refine (injective_iff_map_eq_zero Φ).2 fun f hf => ?_
    by_contra hne
    obtain ⟨j, hj⟩ := Function.ne_iff.1 hne
    obtain ⟨i, hi, hmax⟩ := (Set.toFinite {i | f i ≠ 0}).exists_maximal ⟨j, hj⟩
    have hi' : f i ≠ 0 := hi
    refine hφ3 i (in_of_mem hi' ?_)
    have h1 : φ i (f i) = - ∑ k ∈ Finset.univ.erase i, φ k (f k) := by
      rw [eq_neg_iff_add_eq_zero, Finset.add_sum_erase _ (fun k => φ k (f k)) (Finset.mem_univ i), ← hΦ, hf]
    rw [h1]
    refine neg_mem (sum_mem fun k hk => ?_)
    by_cases hk0 : f k = 0
    · rw [hk0, map_zero]; exact zero_mem _
    · have h2 : k ≤ i := by
        by_contra h3
        exact h3 (hmax hk0 (le_of_not_ge h3))
      have h3 : (k : ℕ) + 1 ≤ i := Nat.succ_le_of_lt (Fin.lt_def.1 (lt_of_le_of_ne h2 (Finset.ne_of_mem_erase hk)))
      exact d.mono h3 (hφ1 k _)
  have hsingle : ∀ i s, Φ (Pi.single i s) = φ i s := fun i s => by
    rw [hΦ, Finset.sum_eq_single i (fun k _ hk => by rw [Pi.single_eq_of_ne hk, map_zero]) fun h => absurd (Finset.mem_univ i) h,
      Pi.single_eq_same]
  have hle : ∀ k ≤ n, d k ≤ LinearMap.range Φ := by
    intro k
    induction k with
    | zero => intro _; rw [d.zero]; exact bot_le
    | succ k ih =>
      intro hk
      rw [eq_sup_of_covBy (d.covBy hk) (hφ1 ⟨k, hk⟩) (hφ3 ⟨k, hk⟩)]
      refine sup_le (ih (by omega)) ?_
      rintro _ ⟨s, rfl⟩
      exact ⟨_, hsingle ⟨k, hk⟩ s⟩
  have hsurj : Function.Surjective Φ := LinearMap.range_eq_top.1 (top_le_iff.1 (d.top le_rfl ▸ hle n le_rfl))
  let b := LinearEquiv.ofBijective Φ ⟨hinj, hsurj⟩
  have hb : ∀ i, copy b i = φ i := fun i => LinearMap.ext fun s => hsingle i s
  exact ⟨b, eq_basisFlag c b _ (fun i => hb i ▸ hφ2 i) fun i => hb i ▸ hφ4 i,
    eq_basisFlag d b 1 (fun i => hb i ▸ hφ1 i) fun i => hb i ▸ hφ3 i⟩

omit [IsSimpleModule A S] in
/-- The flag moved by an automorphism. -/
def move (g : V ≃ₗ[A] V) (c : Chain (Submodule A V) n) : Chain (Submodule A V) n where
  at' k := orderIsoMapComap g (c k)
  zero' := by rw [c.zero, OrderIso.map_bot]
  covBy' k hk := (apply_covBy_apply_iff (orderIsoMapComap g)).2 (c.covBy hk)
  top' k hk := by rw [c.top hk, OrderIso.map_top]

theorem move_at (g : V ≃ₗ[A] V) (c : Chain (Submodule A V) n) (k : ℕ) : move g c k = orderIsoMapComap g (c k) := rfl

theorem pos_move (g : V ≃ₗ[A] V) (c d : Chain (Submodule A V) n) : (move g c).pos (move g d) = c.pos d := by
  have h : ∀ i : Fin n, ∀ k : ℕ, (((move g c).pos (move g d) i : ℕ) ≤ k ↔ (c.pos d i : ℕ) ≤ k) := by
    intro i k
    rw [pos_le_iff, pos_le_iff, move_at, move_at, move_at, ← OrderIso.map_sup, OrderIso.le_iff_le]
  exact Equiv.ext fun i => Fin.ext (le_antisymm ((h i _).2 le_rfl) ((h i _).1 le_rfl))

theorem move_basisFlag (g : V ≃ₗ[A] V) (b : (Fin n → S) ≃ₗ[A] V) (w : Perm (Fin n)) :
    move g (basisFlag b w) = basisFlag (b.trans g) w := by
  refine Chain.ext fun k => Submodule.ext fun v => ?_
  rw [move_at, basisFlag_at, basisFlag_at]
  show v ∈ Submodule.map (g : V →ₗ[A] V) _ ↔ _
  rw [Submodule.mem_map_equiv]
  exact Iff.rfl

/-- **Bruhat decomposition.** Two pairs of flags have the same position exactly when an automorphism takes one pair to the other. -/
theorem pos_eq_iff (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c d c' d' : Chain (Submodule A V) n) :
    c.pos d = c'.pos d' ↔ ∃ g : V ≃ₗ[A] V, move g c = c' ∧ move g d = d' := by
  constructor
  · intro hp
    obtain ⟨b, h1, h2⟩ := exists_adapted h c d
    obtain ⟨b', h1', h2'⟩ := exists_adapted h c' d'
    have hb : b.trans (b.symm.trans b') = b' := LinearEquiv.ext fun x => by simp
    refine ⟨b.symm.trans b', ?_, ?_⟩
    · rw [h1, move_basisFlag, hb, hp, ← h1']
    · rw [h2, move_basisFlag, hb, ← h2']
  · rintro ⟨g, rfl, rfl⟩; exact (pos_move g c d).symm

/-- The automorphisms act on the flags. -/
instance : MulAction (V ≃ₗ[A] V) (Chain (Submodule A V) n) where
  smul := move
  one_smul c := Chain.ext fun k => Submodule.map_id (c k)
  mul_smul g h c := Chain.ext fun k => Submodule.map_comp (h : V →ₗ[A] V) (g : V →ₗ[A] V) (c k)

theorem exists_move_eq (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) (c d : Chain (Submodule A V) n) : ∃ g : V ≃ₗ[A] V, move g c = d := by
  obtain ⟨g, h1, -⟩ := (pos_eq_iff h c c d d).1 (by rw [pos_self, pos_self])
  exact ⟨g, h1⟩

/-- `hasOrder` for a sum of copies of `S`. -/
theorem hasOrder_of_equiv [Finite (S →ₗ[A] S)] (h : Nonempty ((Fin n → S) ≃ₗ[A] V)) : HasOrder (Submodule A V) (Nat.card (S →ₗ[A] S)) :=
  haveI := (semisimple_isotypic h).1
  hasOrder (semisimple_isotypic h).2

omit [AddCommGroup S] [Module A S] [IsSimpleModule A S] in
/-- The ring as a module over itself has as many endomorphisms as the ring has elements. So `q` is the number of scalars when `V` is a
vector space. -/
theorem card_end_self : Nat.card (A →ₗ[A] A) = Nat.card A :=
  Nat.card_congr ((LinearMap.ringLmapEquivSelf A ℕ A).toEquiv)

section Iwahori

variable [Finite (S →ₗ[A] S)] [Fintype (Chain (Submodule A V) (n + 1))]
  [DecidableEq (Chain (Submodule A V) (n + 1))] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule A V) i)]
  (R : Type*) [CommRing R]

omit [Finite (S →ₗ[A] S)] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule A V) i)] in
/-- An operator commutes with the automorphisms exactly when its coefficients depend only on the relative position. -/
theorem commutes_iff (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) (M : Op R (Chain (Submodule A V) (n + 1))) :
    (∀ (g : V ≃ₗ[A] V) (f : Sp R (Chain (Submodule A V) (n + 1))) c, M (fun d => f (move g d)) c = M f (move g c))
      ↔ ∃ κ : Perm (Fin (n + 1)) → R, ∀ c d, ent M c d = κ (c.pos d) := by
  have hinj : ∀ g : V ≃ₗ[A] V, Function.Injective (move (n := n + 1) g) := fun g c d hcd =>
    Chain.ext fun k => (orderIsoMapComap g).injective (congrArg (fun e : Chain _ _ => e k) hcd)
  constructor
  · intro hM
    have hent : ∀ (g : V ≃ₗ[A] V) c d, ent M (move g c) (move g d) = ent M c d := by
      intro g c d
      have h1 := hM g (Sp.single (move g d)) c
      have h2 : (fun e => (Sp.single (move g d) : Sp R _) (move g e)) = (Sp.single d : Sp R _) := by
        funext e; exact if_congr (hinj g).eq_iff rfl rfl
      rw [h2] at h1
      exact h1.symm
    choose p₁ p₂ hp using exists_pos h
    refine ⟨fun w => ent M (p₁ w) (p₂ w), fun c d => ?_⟩
    obtain ⟨g, h1, h2⟩ := (pos_eq_iff h _ _ c d).1 (hp (c.pos d))
    exact (congrArg₂ (ent M) h1.symm h2.symm).trans (hent g _ _)
  · rintro ⟨κ, hκ⟩ g f c
    rw [Op.apply_eq, Op.apply_eq]
    refine Fintype.sum_bijective _ ((Finite.injective_iff_bijective).1 (hinj g)) _ _ fun d => ?_
    rw [hκ, hκ, pos_move]

variable [Nontrivial R]

/-- **Iwahori's theorem, faithfulness.** The Hecke algebra with `T² = (q-1) T + q`, where `q` is the number of endomorphisms of `S`, acts
faithfully on the functions on the complete flags, over every commutative ring of coefficients. -/
theorem heckeHom_injective_flags (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) :
    Function.Injective (heckeHom (n := n) R (hasOrder_of_equiv h)) :=
  heckeHom_injective R _ (exists_pos h)

/-- **Iwahori's theorem.** The image of the Hecke algebra consists of the operators that commute with all automorphisms of `V`. -/
theorem mem_range_iff_equivariant (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) (M : Op R (Chain (Submodule A V) (n + 1))) :
    M ∈ (heckeHom (n := n) R (hasOrder_of_equiv h)).range ↔
      ∀ (g : V ≃ₗ[A] V) (f : Sp R (Chain (Submodule A V) (n + 1))) c,
        M (fun d => f (move g d)) c = M f (move g c) := by
  rw [mem_range_heckeHom, commutes_iff R h]

omit R [CommRing R] [Nontrivial R] in
/-- **The number of complete flags** is the sum of `q` to the number of inversions, over all permutations. -/
theorem card_flags (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) :
    Nat.card (Chain (Submodule A V) (n + 1)) = ∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w := by
  obtain ⟨c, -⟩ := exists_pos h 1
  rw [Nat.card_eq_fintype_card, card_chain (hasOrder_of_equiv h) c]

omit R [CommRing R] [Nontrivial R] in
/-- The order of the automorphism group is the number of flags times the order of the stabiliser of a flag. -/
theorem card_flags_mul_card_stabilizer (h : Nonempty ((Fin (n + 1) → S) ≃ₗ[A] V)) (c : Chain (Submodule A V) (n + 1)) :
    (∑ w : Perm (Fin (n + 1)), Nat.card (S →ₗ[A] S) ^ ninv w) * Nat.card (MulAction.stabilizer (V ≃ₗ[A] V) c)
      = Nat.card (V ≃ₗ[A] V) := by
  rw [← card_flags h, Nat.card_congr (MulAction.orbitProdStabilizerEquivGroup (V ≃ₗ[A] V) c).symm, Nat.card_prod]
  congr 1
  have h1 : MulAction.orbit (V ≃ₗ[A] V) c = Set.univ := Set.eq_univ_of_forall fun d => exists_move_eq h c d
  rw [h1, Nat.card_congr (Equiv.Set.univ _)]

end Iwahori

end QOU.FlagHecke
