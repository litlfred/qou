import HeckeTemperleyLieb.FlagHeckeIso
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Complete flags of a vector space

Let `V` be a vector space of dimension `n+1` over a division ring `K`. The maximal chains of subspaces
are the complete flags.

* `hasOrder` : if `K` has `q` elements, every interval of length two has `q+1` middle elements.
* `exists_pos` : every permutation is the relative position of two flags.
* `exists_adapted` : two flags have a common adapted basis; the position says in which order.
* `pos_eq_iff` : two pairs of flags have the same position exactly when a linear automorphism takes one
  pair to the other (the Bruhat decomposition).
* `mem_range_iff_equivariant`, `heckeHom_injective_flags` : **Iwahori's theorem.** The Hecke algebra is
  the algebra of the operators on the functions on the flags that commute with `GL(V)`.
-/

namespace QOU.FlagHecke

open MaximalChains MaximalChains.Chain Equiv QOU.LinkCarrier QOU.SchurWeyl.HeckeCoset Submodule

variable {K V : Type*} [DivisionRing K] [AddCommGroup V] [Module K V]

theorem covBy_add {W : Submodule K V} {v : V} (h : v ∉ W) : W ⋖ W ⊔ span K {v} := by
  rw [sup_comm]; exact covBy_span_singleton_sup h

theorem eq_sup_of_covBy {W W' : Submodule K V} (h : W ⋖ W') {v : V} (hv : v ∈ W') (hv' : v ∉ W) :
    W' = W ⊔ span K {v} :=
  ((h.eq_or_eq le_sup_left (sup_le h.le ((span_singleton_le_iff_mem _ _).2 hv))).resolve_left
    fun e => hv' (e ▸ mem_sup_right (mem_span_singleton_self v))).symm

/-- **Every interval of length two has `q+1` middle elements.** -/
theorem hasOrder [Finite K] : HasOrder (Submodule K V) (Nat.card K) := by
  intro a x b hax hxb
  obtain ⟨u, hux, hua⟩ := SetLike.exists_of_lt hax.lt
  obtain ⟨v, hvb, hvx⟩ := SetLike.exists_of_lt hxb.lt
  have hx := eq_sup_of_covBy hax hux hua
  have hub : u ∈ b := hxb.le hux
  have hw : ∀ l : K, v + l • u ∉ x := fun l h => hvx ((Submodule.add_mem_iff_left x (x.smul_mem l hux)).1 h)
  have hwb : ∀ l : K, v + l • u ∈ b := fun l => b.add_mem hvb (b.smul_mem l hub)
  have hy : ∀ l : K, a ⋖ a ⊔ span K {v + l • u} ∧ a ⊔ span K {v + l • u} ⋖ b := by
    intro l
    have h1 := covBy_add (show v + l • u ∉ a from fun h => hw l (hax.le h))
    refine covBy_of_lt hax hxb h1.lt (lt_of_le_of_ne ?_ fun e => ?_)
    · exact sup_le (hax.le.trans hxb.le) ((span_singleton_le_iff_mem _ _).2 (hwb l))
    · rw [e] at h1; exact h1.2 hax.lt hxb.lt
  let f : Option K → {y : Submodule K V // a ⋖ y ∧ y ⋖ b} := fun o =>
    o.elim ⟨x, hax, hxb⟩ fun l => ⟨a ⊔ span K {v + l • u}, hy l⟩
  have hmem : ∀ l : K, v + l • u ∈ a ⊔ span K {v + l • u} := fun l => mem_sup_right (mem_span_singleton_self _)
  have hf : Function.Bijective f := by
    constructor
    · rintro (_ | l) (_ | m) h
      · rfl
      · have h1 : x = a ⊔ span K {v + m • u} := Subtype.ext_iff.1 h
        exact absurd (h1.ge (hmem m)) (hw m)
      · have h1 : a ⊔ span K {v + l • u} = x := Subtype.ext_iff.1 h
        exact absurd (h1.le (hmem l)) (hw l)
      · by_contra hne
        have hlm : l - m ≠ 0 := sub_ne_zero.2 fun e => hne (by rw [e])
        have h' : a ⊔ span K {v + l • u} = a ⊔ span K {v + m • u} := Subtype.ext_iff.1 h
        have h1 : v + l • u ∈ a ⊔ span K {v + m • u} := h' ▸ hmem l
        have h2 : (l - m) • u ∈ a ⊔ span K {v + m • u} := by
          have := sub_mem h1 (hmem m)
          rwa [add_sub_add_left_eq_sub, ← sub_smul] at this
        have h3 : u ∈ a ⊔ span K {v + m • u} := (smul_mem_iff _ hlm).1 h2
        have h4 : v ∈ a ⊔ span K {v + m • u} := (Submodule.add_mem_iff_left _ (smul_mem _ m h3)).1 (hmem m)
        have h5 : x ≤ a ⊔ span K {v + m • u} := by
          rw [hx]; exact sup_le le_sup_left ((span_singleton_le_iff_mem _ _).2 h3)
        have h6 : b ≤ a ⊔ span K {v + m • u} := by
          rw [eq_sup_of_covBy hxb hvb hvx]; exact sup_le h5 ((span_singleton_le_iff_mem _ _).2 h4)
        exact (hy m).2.lt.not_ge h6
    · rintro ⟨y, hay, hyb⟩
      by_cases hyx : y = x
      · exact ⟨none, Subtype.ext hyx.symm⟩
      · have h1 : ¬ y ≤ x := fun h => (hyb.eq_or_eq h hxb.le).elim (fun e => hyx e.symm) hxb.ne
        obtain ⟨w, hwy, hwx⟩ := SetLike.not_le_iff_exists.1 h1
        have hwb' : w ∈ x ⊔ span K {v} := eq_sup_of_covBy hxb hvb hvx ▸ hyb.le hwy
        obtain ⟨x', hx', z, hz, rfl⟩ := mem_sup.1 hwb'
        obtain ⟨c, rfl⟩ := mem_span_singleton.1 hz
        have hc : c ≠ 0 := by rintro rfl; rw [zero_smul, add_zero] at hwx; exact hwx hx'
        rw [hx] at hx'
        obtain ⟨a', ha', z', hz', rfl⟩ := mem_sup.1 hx'
        obtain ⟨d, rfl⟩ := mem_span_singleton.1 hz'
        have h2 : v + (c⁻¹ * d) • u ∈ y := by
          have h3 := y.smul_mem c⁻¹ (sub_mem hwy (hay.le ha'))
          have h4 : c⁻¹ • (a' + d • u + c • v - a') = v + (c⁻¹ * d) • u := by
            rw [add_assoc, add_sub_cancel_left, smul_add, smul_smul, smul_smul, inv_mul_cancel₀ hc, one_smul,
              add_comm]
          rwa [h4] at h3
        exact ⟨some (c⁻¹ * d), Subtype.ext
          (eq_sup_of_covBy hay h2 fun h => hw _ (hax.le h)).symm⟩
  rw [← Nat.card_eq_of_bijective f hf, Finite.card_option]

variable {n : ℕ}

/-- The flag spanned by a basis in a given order: its `k`-th space is spanned by the `b j` with
`w j < k`. -/
def basisFlag (b : Module.Basis (Fin n) K V) (w : Perm (Fin n)) : Chain (Submodule K V) n where
  at' k := span K (b '' {j | (w j : ℕ) < k})
  zero' := by simp
  covBy' k hk := by
    have h1 : {j | (w j : ℕ) < k + 1} = insert (w.symm ⟨k, hk⟩) {j | (w j : ℕ) < k} := by
      ext j
      simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Equiv.eq_symm_apply, Fin.ext_iff]; omega
    rw [h1, Set.image_insert_eq, span_insert]
    refine covBy_span_singleton_sup fun h => ?_
    have h2 := b.mem_span_image.1 h
    rw [b.repr_self] at h2
    have h3 := h2 (Finset.mem_coe.2 (Finsupp.mem_support_iff.2
      (by rw [Finsupp.single_eq_same]; exact one_ne_zero)) : w.symm ⟨k, hk⟩ ∈ _)
    simp at h3
  top' k hk := by
    have h1 : {j | (w j : ℕ) < k} = Set.univ := Set.eq_univ_of_forall fun j => (w j).2.trans_le hk
    rw [h1, Set.image_univ, b.span_eq]

theorem basisFlag_at (b : Module.Basis (Fin n) K V) (w : Perm (Fin n)) (k : ℕ) :
    basisFlag b w k = span K (b '' {j | (w j : ℕ) < k}) := rfl

theorem mem_span_basis (b : Module.Basis (Fin n) K V) (i : Fin n) (s : Set (Fin n)) :
    b i ∈ span K (b '' s) ↔ i ∈ s := by
  rw [b.mem_span_image, b.repr_self, Finsupp.support_single_ne_zero _ one_ne_zero]
  simp

/-- Two flags spanned by the same basis: the position is the order. -/
theorem pos_basisFlag (b : Module.Basis (Fin n) K V) (w : Perm (Fin n)) :
    (basisFlag b w).pos (basisFlag b 1) = w := by
  have h : ∀ i : Fin n, ∀ k : ℕ, (((basisFlag b w).pos (basisFlag b 1) i : ℕ) ≤ k ↔ (w i : ℕ) ≤ k) := by
    intro i k
    rw [pos_le_iff, basisFlag_at, basisFlag_at, basisFlag_at, ← span_union, ← Set.image_union]
    constructor
    · intro h
      have h1 : b i ∈ span K (b '' {j | ((1 : Perm (Fin n)) j : ℕ) < i + 1}) :=
        subset_span ⟨i, Nat.lt_succ_self _, rfl⟩
      rcases (mem_span_basis b i _).1 (h h1) with h2 | h2
      · exact (lt_irrefl (i : ℕ) h2).elim
      · exact Nat.lt_succ_iff.1 h2
    · intro h
      refine span_mono (Set.image_mono fun j hj => ?_)
      rcases Nat.lt_succ_iff_lt_or_eq.1 (hj : (j : ℕ) < i + 1) with h1 | h1
      · exact Or.inl h1
      · have h2 : j = i := Fin.ext h1
        rw [h2]; exact Or.inr (Nat.lt_succ_of_le h)
  exact Equiv.ext fun i => Fin.ext (le_antisymm ((h i _).2 le_rfl) ((h i _).1 le_rfl))

/-- **Every permutation is the position of two flags.** -/
theorem exists_pos [Module.Finite K V] (h : Module.finrank K V = n) (w : Perm (Fin n)) :
    ∃ c d : Chain (Submodule K V) n, c.pos d = w :=
  ⟨_, _, pos_basisFlag (Module.finBasisOfFinrankEq K V h) w⟩

/-- **Two flags have a common adapted basis.** -/
theorem exists_adapted [Module.Finite K V] (h : Module.finrank K V = n) (c d : Chain (Submodule K V) n) :
    ∃ b : Module.Basis (Fin n) K V, c = basisFlag b (c.pos d) ∧ d = basisFlag b 1 := by
  set w := c.pos d with hw
  have hex : ∀ i : Fin n, ∃ v, v ∈ d (i + 1) ∧ v ∈ c (w i + 1) ∧ v ∉ d i := by
    intro i
    have h1 := (c.pos_le_iff d i _).1 le_rfl
    have h2 : ¬ c (w i + 1) ⊓ d (i + 1) ≤ d i := by
      intro h3
      have h4 : d (i + 1) = d i ⊔ c (w i + 1) ⊓ d (i + 1) := by
        rw [← sup_inf_assoc_of_le _ (d.covBy i.2).le, inf_eq_right.2 h1]
      rw [sup_eq_left.2 h3] at h4
      exact (d.covBy i.2).lt.ne h4.symm
    obtain ⟨v, hv, hv'⟩ := SetLike.not_le_iff_exists.1 h2
    exact ⟨v, hv.2, hv.1, hv'⟩
  choose v hv1 hv2 hv3 using hex
  have hd : ∀ k ≤ n, d k = span K (v '' {j | (j : ℕ) < k}) := by
    intro k
    induction k with
    | zero => intro _; simp [d.zero]
    | succ k ih =>
      intro hk
      have h1 : {j : Fin n | (j : ℕ) < k + 1} = insert ⟨k, hk⟩ {j : Fin n | (j : ℕ) < k} := by
        ext j; simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Fin.ext_iff]; omega
      rw [h1, Set.image_insert_eq, span_insert, ← ih (by omega), sup_comm]
      exact eq_sup_of_covBy (d.covBy hk) (hv1 ⟨k, hk⟩) (hv3 ⟨k, hk⟩)
  have hv4 : ∀ i, v i ∉ c (w i) := by
    intro i hi
    have h1 : d (i + 1) ≤ d i ⊔ c (w i) := by
      rw [eq_sup_of_covBy (d.covBy i.2) (hv1 i) (hv3 i)]
      exact sup_le_sup_left ((span_singleton_le_iff_mem _ _).2 hi) _
    rcases Nat.eq_zero_or_pos (w i : ℕ) with h0 | h0
    · rw [h0, c.zero, sup_bot_eq] at h1; exact (d.covBy i.2).lt.not_ge h1
    · have h2 := (c.pos_le_iff d i ((w i : ℕ) - 1)).2 (by rwa [Nat.sub_add_cancel h0])
      rw [← hw] at h2; omega
  have hc : ∀ k ≤ n, c k = span K (v '' {j | (w j : ℕ) < k}) := by
    intro k
    induction k with
    | zero => intro _; simp [c.zero]
    | succ k ih =>
      intro hk
      have h1 : {j | (w j : ℕ) < k + 1} = insert (w.symm ⟨k, hk⟩) {j | (w j : ℕ) < k} := by
        ext j
        simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Equiv.eq_symm_apply, Fin.ext_iff]; omega
      have h2 := hv2 (w.symm ⟨k, hk⟩)
      have h3 := hv4 (w.symm ⟨k, hk⟩)
      rw [Equiv.apply_symm_apply] at h2 h3
      rw [h1, Set.image_insert_eq, span_insert, ← ih (by omega), sup_comm]
      exact eq_sup_of_covBy (c.covBy hk) h2 h3
  have htop : ⊤ ≤ span K (Set.range v) := by
    rw [← d.top le_rfl, hd n le_rfl]; exact span_mono (Set.image_subset_range _ _)
  refine ⟨basisOfTopLeSpanOfCardEqFinrank v htop (by rw [Fintype.card_fin, h]), ?_, ?_⟩
  · refine Chain.ext fun k => ?_
    rcases le_total k n with hk | hk
    · rw [basisFlag_at, coe_basisOfTopLeSpanOfCardEqFinrank]; exact hc k hk
    · rw [c.top hk, Chain.top _ hk]
  · refine Chain.ext fun k => ?_
    rcases le_total k n with hk | hk
    · rw [basisFlag_at, coe_basisOfTopLeSpanOfCardEqFinrank]; exact hd k hk
    · rw [d.top hk, Chain.top _ hk]

/-- The flag moved by a linear automorphism. -/
def move (g : V ≃ₗ[K] V) (c : Chain (Submodule K V) n) : Chain (Submodule K V) n where
  at' k := orderIsoMapComap g (c k)
  zero' := by rw [c.zero, OrderIso.map_bot]
  covBy' k hk := (apply_covBy_apply_iff (orderIsoMapComap g)).2 (c.covBy hk)
  top' k hk := by rw [c.top hk, OrderIso.map_top]

theorem move_at (g : V ≃ₗ[K] V) (c : Chain (Submodule K V) n) (k : ℕ) :
    move g c k = orderIsoMapComap g (c k) := rfl

theorem pos_move (g : V ≃ₗ[K] V) (c d : Chain (Submodule K V) n) : (move g c).pos (move g d) = c.pos d := by
  have h : ∀ i : Fin n, ∀ k : ℕ, (((move g c).pos (move g d) i : ℕ) ≤ k ↔ (c.pos d i : ℕ) ≤ k) := by
    intro i k
    rw [pos_le_iff, pos_le_iff, move_at, move_at, move_at, ← OrderIso.map_sup, OrderIso.le_iff_le]
  exact Equiv.ext fun i => Fin.ext (le_antisymm ((h i _).2 le_rfl) ((h i _).1 le_rfl))

theorem move_basisFlag (g : V ≃ₗ[K] V) (b : Module.Basis (Fin n) K V) (w : Perm (Fin n)) :
    move g (basisFlag b w) = basisFlag (b.map g) w := by
  refine Chain.ext fun k => ?_
  rw [move_at, basisFlag_at, basisFlag_at]
  show Submodule.map (g : V →ₗ[K] V) _ = _
  rw [Submodule.map_span, ← Set.image_comp]
  rfl

/-- **Bruhat decomposition.** Two pairs of flags have the same position exactly when a linear
automorphism takes one pair to the other. -/
theorem pos_eq_iff [Module.Finite K V] (h : Module.finrank K V = n) (c d c' d' : Chain (Submodule K V) n) :
    c.pos d = c'.pos d' ↔ ∃ g : V ≃ₗ[K] V, move g c = c' ∧ move g d = d' := by
  constructor
  · intro hp
    obtain ⟨b, h1, h2⟩ := exists_adapted h c d
    obtain ⟨b', h1', h2'⟩ := exists_adapted h c' d'
    have hb : b.map (b.equiv b' (Equiv.refl _)) = b' := by
      refine Module.Basis.eq_of_apply_eq fun i => ?_
      rw [Module.Basis.map_apply, Module.Basis.equiv_apply, Equiv.refl_apply]
    refine ⟨b.equiv b' (Equiv.refl _), ?_, ?_⟩
    · rw [h1, move_basisFlag, hb, hp, ← h1']
    · rw [h2, move_basisFlag, hb, ← h2']
  · rintro ⟨g, rfl, rfl⟩; exact (pos_move g c d).symm

/-- The linear automorphisms act on the flags. -/
instance : MulAction (V ≃ₗ[K] V) (Chain (Submodule K V) n) where
  smul := move
  one_smul c := Chain.ext fun k => Submodule.map_id (c k)
  mul_smul g h c := Chain.ext fun k => Submodule.map_comp (h : V →ₗ[K] V) (g : V →ₗ[K] V) (c k)

theorem exists_move_eq [Module.Finite K V] (h : Module.finrank K V = n) (c d : Chain (Submodule K V) n) :
    ∃ g : V ≃ₗ[K] V, move g c = d := by
  obtain ⟨g, h1, -⟩ := (pos_eq_iff h c c d d).1 (by rw [pos_self, pos_self])
  exact ⟨g, h1⟩

section Iwahori

variable [Finite K] [Module.Finite K V] [Fintype (Chain (Submodule K V) (n + 1))]
  [DecidableEq (Chain (Submodule K V) (n + 1))] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule K V) i)]
  (R : Type*) [CommRing R]

omit [Finite K] [∀ i : Fin n, DecidableRel (Nbr (Λ := Submodule K V) i)] in
/-- An operator commutes with the linear automorphisms exactly when its coefficients depend only on the
relative position. -/
theorem commutes_iff (h : Module.finrank K V = n + 1) (M : Op R (Chain (Submodule K V) (n + 1))) :
    (∀ (g : V ≃ₗ[K] V) (f : Sp R (Chain (Submodule K V) (n + 1))) c, M (fun d => f (move g d)) c = M f (move g c))
      ↔ ∃ κ : Perm (Fin (n + 1)) → R, ∀ c d, ent M c d = κ (c.pos d) := by
  have hinj : ∀ g : V ≃ₗ[K] V, Function.Injective (move (n := n + 1) g) := fun g c d hcd =>
    Chain.ext fun k => (orderIsoMapComap g).injective (congrArg (fun e : Chain _ _ => e k) hcd)
  constructor
  · intro hM
    have hent : ∀ (g : V ≃ₗ[K] V) c d, ent M (move g c) (move g d) = ent M c d := by
      intro g c d
      have h1 := hM g (Sp.single (move g d)) c
      have h2 : (fun e => (Sp.single (move g d) : Sp R _) (move g e)) = (Sp.single d : Sp R _) := by
        funext e; exact if_congr (hinj g).eq_iff rfl rfl
      rw [h2] at h1
      exact h1.symm
    choose p₁ p₂ hp using exists_pos (K := K) (V := V) h
    refine ⟨fun w => ent M (p₁ w) (p₂ w), fun c d => ?_⟩
    obtain ⟨g, h1, h2⟩ := (pos_eq_iff h _ _ c d).1 (hp (c.pos d))
    exact (congrArg₂ (ent M) h1.symm h2.symm).trans (hent g _ _)
  · rintro ⟨κ, hκ⟩ g f c
    rw [Op.apply_eq, Op.apply_eq]
    refine Fintype.sum_bijective _ ((Finite.injective_iff_bijective).1 (hinj g)) _ _ fun d => ?_
    rw [hκ, hκ, pos_move]

variable [Nontrivial R]

/-- **Iwahori's theorem, faithfulness.** The Hecke algebra with `T² = (q-1) T + q`, where `q` is the
number of elements of `K`, acts faithfully on the functions on the complete flags, over every
commutative ring of coefficients. -/
theorem heckeHom_injective_flags (h : Module.finrank K V = n + 1) :
    Function.Injective (heckeHom (n := n) R (hasOrder (K := K) (V := V))) :=
  heckeHom_injective R _ (exists_pos h)

/-- **Iwahori's theorem.** The image of the Hecke algebra consists of the operators that commute with
all linear automorphisms. -/
theorem mem_range_iff_equivariant (h : Module.finrank K V = n + 1) (M : Op R (Chain (Submodule K V) (n + 1))) :
    M ∈ (heckeHom (n := n) R (hasOrder (K := K) (V := V))).range ↔
      ∀ (g : V ≃ₗ[K] V) (f : Sp R (Chain (Submodule K V) (n + 1))) c,
        M (fun d => f (move g d)) c = M f (move g c) := by
  rw [mem_range_heckeHom, commutes_iff R h]

omit R [CommRing R] [Nontrivial R] in
/-- **The number of complete flags** is the sum of `q` to the number of inversions, over all
permutations. -/
theorem card_flags (h : Module.finrank K V = n + 1) :
    Nat.card (Chain (Submodule K V) (n + 1)) = ∑ w : Perm (Fin (n + 1)), Nat.card K ^ ninv w := by
  obtain ⟨c, -⟩ := exists_pos (K := K) (V := V) h 1
  rw [Nat.card_eq_fintype_card, card_chain hasOrder c]

omit R [CommRing R] [Nontrivial R] in
/-- The order of the linear group is the number of flags times the order of the stabiliser of a flag. -/
theorem card_flags_mul_card_stabilizer (h : Module.finrank K V = n + 1) (c : Chain (Submodule K V) (n + 1)) :
    (∑ w : Perm (Fin (n + 1)), Nat.card K ^ ninv w) * Nat.card (MulAction.stabilizer (V ≃ₗ[K] V) c)
      = Nat.card (V ≃ₗ[K] V) := by
  rw [← card_flags h, Nat.card_congr (MulAction.orbitProdStabilizerEquivGroup (V ≃ₗ[K] V) c).symm, Nat.card_prod]
  congr 1
  have h1 : MulAction.orbit (V ≃ₗ[K] V) c = Set.univ := Set.eq_univ_of_forall fun d => exists_move_eq h c d
  rw [h1, Nat.card_congr (Equiv.Set.univ _)]

end Iwahori

end QOU.FlagHecke
