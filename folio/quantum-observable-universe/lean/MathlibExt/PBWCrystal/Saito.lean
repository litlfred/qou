import MathlibExt.PBWCrystal.WeightMoves

/-!
# Saito's theorem: PBW monomials and `B(∞)` in types A to F

Let `C` be a Cartan matrix with positive definite form (`PosDef`) whose bonds are simple or double (`Laced`): the types `A`, `B`, `C`, `D`, `E`,
`F` and their sums. Let `K` be a commutative ring, `q` a unit of `K`, and `S` a subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `f̃_i` be Kashiwara's operators on `U_q^-(C)`, and `w` a reduced word
of the longest element.

**Theorem** (`saito`; Saito 1994, Theorem 4.1.2; Salisbury–Schultze–Tingley, Theorem 2.12). The PBW monomials of `w` are a `K`-basis of
`U_q^-(C)`, their `S`-span is `L(∞)`, and their classes modulo `q L(∞)` are the elements of `B(∞)`, each once.

*Proof.* Let `x` be data on `w`. For each letter `i` there is a reduced word of the longest element that starts with `i`, and braid moves
lead to it from `w`. So modulo `q` the monomial of `x` is a monomial `F_i^{(n)} y` with `e'_i(y) = 0`, and `f̃_i` replaces `n` by `n + 1`
(`raise`). Hence `f̃_i` acts on the classes of the monomials, and every element of `B(∞)` is such a class.
Conversely, if `x` is not zero, some sequence of moves makes the first label positive (`reach`), so the class of `x` is `f̃_i` of a class of
smaller weight (`lower`), and by induction the class of `x` lies in `B(∞)`. Nakayama's lemma in each weight gives `L(∞)`. The classes are
distinct because the monomials are independent. ∎

So data on two reduced words of the longest element that are linked by braid moves give the same element of `B(∞)`, and only these do
(`transition`). For one move this is Lemma 2.16 of Salisbury, Schultze and Tingley (`lemma_2_16_two`, `lemma_2_16_three`), and Lemma 2.17 for four letters
(`lemma_2_17_four`).

*Moving a positive label to the front* (`reach`). Let the first positive label be at the letter `b`, after a letter `a` and a word `u`. If
`a_{ab} = 0`, exchange the two letters. For a simple bond and `u(α_b) > 0`, `uaba` is reduced, the word can be continued in this way, and the move
`(0, n, n') ↦ (n + n', 0, n)` puts a positive label at the place of `a`. If `u(α_b) < 0`, then `u` can be changed to end in `b`, and the move
`(0, 0, n) ↦ (n, 0, 0)` does so. For a double bond write `u = u'v`, up to moves, with `v` a word in `a`, `b` and `u'(α_a), u'(α_b) > 0`. Then `vab` can
be continued to an alternating word of four letters, and the 4-term move makes its first label positive (`four_front`).

-- Ref: Saito, *PBW basis of quantized universal enveloping algebras*, Publ. RIMS 30 (1994); Lusztig, *Introduction to quantum groups*, 42.1
-/

namespace QuantumWeight.PBWCrystal

open UqMinus UqSl2Mod Weyl Submodule

/-- **Leading terms give the crystal.** If every `f̃_{i₁} ⋯ f̃_{i_r} · x₀` has a leading term in the basis `B` and every `B c` is one of these
leading terms, then `L(∞)` is the span of `B`, and `B(∞)` is the set of the classes of `B`, each once. -/
theorem crystal_of_lead {I K U J W : Type*} [CommRing K] [Nontrivial K] [AddCommGroup U] [Module K U] {S : Subring K} {q : Kˣ}
    (hS : AtZero S q) {wt : J → W} (hfin : ∀ μ, {c | wt c = μ}.Finite) {B : J → U} (hB : LinearIndependent K B)
    {ft : I → U →ₗ[K] U} {x₀ : U} (h1 : ∀ v, ∃ c, Lead S q B wt (word ft x₀ v) c) (h2 : ∀ c, ∃ v, Lead S q B wt (word ft x₀ v) c) :
    latt S B = Linf S ft x₀ ∧ Set.BijOn (fun c => cls S q ft x₀ (B c)) Set.univ (Binf S q ft x₀) := by
  choose w hw using h2
  have e1 : latt S B = Linf S ft x₀ := by
    refine le_antisymm (latt_le fun c => ?_) ?_
    · have := B_mem_Lh S B wt c
      rw [← Lh_eq_of_lead hS hfin hw] at this
      refine span_mono ?_ this
      rintro _ ⟨d, -, rfl⟩
      exact ⟨w d, rfl⟩
    · rw [Linf, span_le]
      rintro _ ⟨v, rfl⟩
      obtain ⟨c, h⟩ := h1 v
      exact Lh_le_latt _ (h.mem hS (B_mem_Lh S B wt c))
  have hcls : ∀ {θ c}, Lead S q B wt θ c → cls S q ft x₀ θ = cls S q ft x₀ (B c) :=
    fun h => cls_eq_iff.2 (Cong.mono (e1 ▸ Lh_le_latt _) h)
  refine ⟨e1, fun c _ => ⟨w c, hcls (hw c)⟩, fun c _ d _ h => ?_, ?_⟩
  · have h : cls S q ft x₀ (B c) = cls S q ft x₀ (B d) := h
    rw [cls_eq_iff, ← e1] at h
    exact lead_injective hS hB h
  · rintro _ ⟨v, rfl⟩
    obtain ⟨c, h⟩ := h1 v
    exact ⟨c, trivial, (hcls h).symm⟩

namespace Lusztig

variable {I : Type*} [Fintype I] [DecidableEq I] {C : SymmCartan I} {K : Type*} [CommRing K] {q : Kˣ} {r : I → K}

local notation "U" => UqMinus C q
local notation "𝐅" => UqMinus.F C q

/-! ### Weights -/

/-- The height of a weight. -/
def ht (μ : I → ℤ) : ℤ := ∑ i, μ i

section Weight

variable (H : PosDef C)
include H

set_option linter.unusedSectionVars false in
theorem root_ht {v : I → ℤ} (h0 : 0 ≤ v) (h : v ≠ 0) : 1 ≤ ht v := by
  by_contra h1
  have h2 : ∑ i, v i = 0 := le_antisymm (by unfold ht at h1; omega) (Finset.sum_nonneg fun i _ => h0 i)
  exact h (funext fun i => (Finset.sum_eq_zero_iff_of_nonneg fun i _ => h0 i).1 h2 i (Finset.mem_univ i))

theorem wtl_bound (x : List (I × ℕ)) (h : Red C (x.map Prod.fst)) : 0 ≤ ht (wtl C x) ∧ ∀ p ∈ x, (p.2 : ℤ) ≤ ht (wtl C x) := by
  induction x using List.reverseRecOn with
  | nil => simp [ht, wtl]
  | append_singleton x p ih =>
    obtain ⟨j, n⟩ := p
    rw [List.map_append] at h
    obtain ⟨h1, h2⟩ := H.red_snoc.1 h
    obtain ⟨h3, h4⟩ := ih h1
    have h5 : 1 ≤ ht (act C (x.map Prod.fst) (Weyl.e j)) := root_ht H h2 fun h0 => by
      have := PosDef.root (C := C) (x.map Prod.fst) j
      exact this.ne h0
    have h6 : ht (wtl C (x ++ [(j, n)])) = ht (wtl C x) + n * ht (act C (x.map Prod.fst) (Weyl.e j)) := by
      rw [wtl_append]
      simp only [wtl, map_zero, add_zero, map_zsmul, ht, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib, Finset.mul_sum]
    have h7 : (n : ℤ) ≤ n * ht (act C (x.map Prod.fst) (Weyl.e j)) := by nlinarith [Int.natCast_nonneg n]
    rw [h6]
    refine ⟨by omega, fun p hp => ?_⟩
    rcases List.mem_append.1 hp with hp | hp
    · have := h4 p hp; omega
    · rw [List.mem_singleton] at hp; subst hp; dsimp only; omega

omit H [Fintype I] [DecidableEq I] in
theorem finite_lab (w : List I) (N : ℕ) : {x : List (I × ℕ) | x.map Prod.fst = w ∧ ∀ p ∈ x, p.2 ≤ N}.Finite := by
  induction w with
  | nil => exact (Set.finite_singleton []).subset fun x hx => List.map_eq_nil_iff.1 hx.1
  | cons i w ih =>
    refine (((Set.finite_Iic N).prod ih).image fun p : ℕ × List (I × ℕ) => (i, p.1) :: p.2).subset ?_
    rintro x ⟨hx, h⟩
    obtain ⟨p, t, rfl, h3, h4⟩ := List.map_eq_cons_iff.1 hx
    obtain ⟨a, n⟩ := p
    simp only at h3; subst h3
    exact ⟨(n, t), ⟨h (a, n) (by simp), h4, fun p hp => h p (by simp [hp])⟩, rfl⟩

theorem finite_wt {w : List I} (hw : Red C w) (μ : I → ℤ) : {x : Lab w | wtl C x.1 = μ}.Finite := by
  refine Set.Finite.of_finite_image (f := Subtype.val) ((finite_lab w (ht μ).toNat).subset ?_) Subtype.val_injective.injOn
  rintro _ ⟨x, hx, rfl⟩
  refine ⟨x.2, fun p hp => ?_⟩
  have := (wtl_bound H x.1 (by rw [x.2]; exact hw)).2 p hp
  rw [show wtl C x.1 = μ from hx] at this
  omega

end Weight

/-! ### A positive label can be moved to the front -/

omit [Fintype I] [DecidableEq I] in
theorem first_pos (x : List (I × ℕ)) (h : ∃ p ∈ x, p.2 ≠ 0) :
    ∃ (z : List (I × ℕ)) (b : I) (n : ℕ) (t : List (I × ℕ)), x = z ++ (b, n + 1) :: t ∧ ∀ p ∈ z, p.2 = 0 := by
  induction x with
  | nil => simp at h
  | cons p x ih =>
    obtain ⟨i, m⟩ := p
    cases m with
    | succ m => exact ⟨[], i, m, x, rfl, by simp⟩
    | zero =>
      obtain ⟨z, b, n, t, h1, h2⟩ := ih (by simpa using h)
      exact ⟨(i, 0) :: z, b, n, t, by rw [h1]; rfl, by simpa using h2⟩

theorem act_cancel {l : List I} {f g : (I → ℤ) →ₗ[ℤ] (I → ℤ)} (h : act C l ∘ₗ f = act C l ∘ₗ g) :
    f = g := by
  have h3 := PosDef.act_reverse (C := C) l.reverse
  rw [List.reverse_reverse] at h3
  calc f = (act C l.reverse ∘ₗ act C l) ∘ₗ f := by rw [h3]; rfl
    _ = act C l.reverse ∘ₗ (act C l ∘ₗ g) := by rw [← h]; rfl
    _ = (act C l.reverse ∘ₗ act C l) ∘ₗ g := rfl
    _ = g := by rw [h3]; rfl

/-- The labels after a reduced word `p` can be moved to a word that starts with `w`, if `pw` is reduced and the whole word is long. -/
theorem tail_moves (H : PosDef C) (hL : Laced C) {p w : List I} {t : List (I × ℕ)} (hx : Long C (p ++ t.map Prod.fst)) (h : Red C (p ++ w)) :
    ∃ y z : List (I × ℕ), y.map Prod.fst = w ∧ Relation.ReflTransGen (Mv C) t (y ++ z) := by
  obtain ⟨m, hm⟩ := H.exists_long h
  rw [List.append_assoc] at hm
  have h1 : act C (t.map Prod.fst) = act C (w ++ m) := by
    have h2 := H.long_unique hx hm
    rw [act_append, act_append C p (w ++ m)] at h2
    exact act_cancel h2
  obtain ⟨y, hy, h2⟩ := lift_moves hL (H.matsumoto hx.1.right hm.1.right h1) t rfl
  obtain ⟨y1, y2, rfl, h3, -⟩ := List.map_eq_append_iff.1 hy
  exact ⟨y1, y2, h3, h2⟩

/-- Data that are all zero on a word `u` with `u(α_b) < 0` can be moved to a word that ends in `b`. -/
theorem end_moves (H : PosDef C) (hL : Laced C) {u : List (I × ℕ)} {b : I} (hu : ∀ p ∈ u, p.2 = 0) (hr : Red C (u.map Prod.fst))
    (h : ¬0 ≤ act C (u.map Prod.fst) (Weyl.e b)) :
    ∃ v : List (I × ℕ), (∀ p ∈ v, p.2 = 0) ∧ v.length + 1 = u.length ∧ Relation.ReflTransGen (Mv C) u (v ++ [(b, 0)]) := by
  obtain ⟨v, v1, v2, v3⟩ := H.descend hr h
  obtain ⟨y, hy, h2⟩ := lift_moves hL (H.matsumoto hr v1 v2.symm) u rfl
  have hy0 := moves_zero h2 hu
  obtain ⟨y1, y2, rfl, rfl, h4⟩ := List.map_eq_append_iff.1 hy
  obtain ⟨p, y3, rfl, h5, h6⟩ := List.map_eq_cons_iff.1 h4
  obtain rfl := List.map_eq_nil_iff.1 h6
  obtain ⟨b', c⟩ := p
  simp only at h5; subst h5
  obtain rfl : c = 0 := hy0 (b', c) (by simp)
  exact ⟨y1, fun p hp => hy0 p (by simp [hp]), by simpa using v3, h2⟩

omit [Fintype I] [DecidableEq I] in
/-- The 4-term move on data `(0, m, n, l) ≠ 0` makes the first label positive. -/
theorem four_front {a b : I} (h : C.A a b = -1 ∧ C.A b a = -2 ∨ C.A a b = -2 ∧ C.A b a = -1) {m n l : ℕ} (h0 : m + n + l ≠ 0)
    (u t : List (I × ℕ)) : ∃ (k : ℕ) (y : List (I × ℕ)), Mv C (u ++ [(a, 0), (b, m), (a, n), (b, l)] ++ t) (u ++ (b, k + 1) :: y) := by
  rcases h with ⟨h, h'⟩ | ⟨h, h'⟩
  · have h1 := Mv.four u t a b h h' (0, m, n, l)
    have h2 : (B2.M (0, m, n, l)).2.2.2 ≠ 0 := by simp only [B2.M, B2.pi2]; omega
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h2
    rw [hk] at h1
    exact ⟨k, _, by simpa using h1⟩
  · have h1 := Mv.four' u t b a h' h (l, n, m, 0)
    have h2 : (B2.M (l, n, m, 0)).1 ≠ 0 := by simp only [B2.M, B2.pi1]; omega
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h2
    rw [hk] at h1
    exact ⟨k, _, by simpa using h1⟩

/-- **A positive label can be moved to the front.** -/
theorem reach (H : PosDef C) (hL : Laced C) (z : List (I × ℕ)) (b : I) (n : ℕ) (t : List (I × ℕ)) (h0 : ∀ p ∈ z, p.2 = 0)
    (hx : Long C ((z ++ (b, n + 1) :: t).map Prod.fst)) :
    ∃ (i : I) (m : ℕ) (y : List (I × ℕ)), Relation.ReflTransGen (Mv C) (z ++ (b, n + 1) :: t) ((i, m + 1) :: y) := by
  induction hk : z.length using Nat.strong_induction_on generalizing z b n t with
  | _ k ih =>
  rcases z.eq_nil_or_concat with rfl | ⟨u, p, rfl⟩
  · exact ⟨b, n, t, .refl⟩
  obtain ⟨a, m⟩ := p
  rw [List.concat_eq_append] at *
  obtain rfl : m = 0 := h0 (a, m) (by simp)
  have hu : ∀ p ∈ u, p.2 = 0 := fun p hp => h0 p (by simp [hp])
  have hlen : u.length + 1 = k := by simpa using hk
  -- it is enough to find moves that put a positive label at an earlier place
  have next : ∀ (z' : List (I × ℕ)) (b' : I) (n' : ℕ) (t' : List (I × ℕ)), (∀ p ∈ z', p.2 = 0) → z'.length < k →
      Relation.ReflTransGen (Mv C) (u ++ [(a, 0)] ++ (b, n + 1) :: t) (z' ++ (b', n' + 1) :: t') →
      ∃ (i : I) (m : ℕ) (y : List (I × ℕ)), Relation.ReflTransGen (Mv C) (u ++ [(a, 0)] ++ (b, n + 1) :: t) ((i, m + 1) :: y) := by
    intro z' b' n' t' h1 h2 h3
    obtain ⟨i, m, y, h4⟩ := ih _ h2 z' b' n' t' h1 (hx.congr (moves_braid h3)) rfl
    exact ⟨i, m, y, h3.trans h4⟩
  have hx' : Long C ((u.map Prod.fst ++ [a] ++ [b]) ++ t.map Prod.fst) := by simpa using hx
  have hr : Red C ((u.map Prod.fst ++ [a]) ++ [b]) := hx'.1.left
  obtain ⟨r1, r2⟩ := H.red_snoc.1 hr
  obtain ⟨r3, r4⟩ := H.red_snoc.1 r1
  have hab : a ≠ b := by
    rintro rfl
    rw [act_snoc, LinearMap.comp_apply, PosDef.s_e, map_neg] at r2
    exact H.nonneg_iff_not.2 r2 r4
  rcases hL.entry a b hab with h | h
  · exact next u b n ((a, 0) :: t) hu (by omega) (.single (by simpa using Mv.two u t a b hab h 0 (n + 1)))
  by_cases hs : C.A a b = -1 ∧ C.A b a = -1
  · obtain ⟨h, h'⟩ := hs
    by_cases hub : 0 ≤ act C (u.map Prod.fst) (Weyl.e b)
    · -- `u a b a` is reduced
      have r5 : Red C ((u.map Prod.fst ++ [a]) ++ [b] ++ [a]) := H.red_snoc.2 ⟨hr, by
        rw [act_snoc, act_snoc, LinearMap.comp_apply, LinearMap.comp_apply, PosDef.ss_one h h']; exact hub⟩
      obtain ⟨y, z, hy, h2⟩ := tail_moves H hL hx' r5
      obtain ⟨p, y, rfl, h3, h4⟩ := List.map_eq_cons_iff.1 hy
      obtain rfl := List.map_eq_nil_iff.1 h4
      obtain ⟨a', c⟩ := p
      simp only at h3; subst h3
      have h4 := moves_context (u ++ [(a', 0), (b, n + 1)]) [] h2
      have h5 := Mv.three u z a' b h h' (0, n + 1, c)
      refine next u b (n + c) ((a', 0) :: (b, n + 1) :: z) hu (by omega) ?_
      have h6 : A2.M (0, n + 1, c) = (n + 1, 0, n + c + 1) := by simp [A2.M]; omega
      rw [h6] at h5
      refine Relation.ReflTransGen.tail ?_ (by simpa using h5)
      simpa using h4
    · -- `u` can be changed to end in `b`
      obtain ⟨v, hv, hl, h2⟩ := end_moves H hL hu r3 hub
      have h7 := moves_context [] ((a, 0) :: (b, n + 1) :: t) h2
      have h8 := Mv.three v t b a h' h (0, 0, n + 1)
      have h9 : A2.M (0, 0, n + 1) = (0, 0, n + 1) := by simp [A2.M]
      rw [h9] at h8
      refine next v a n ((b, 0) :: (a, 0) :: t) hv (by omega) ?_
      refine Relation.ReflTransGen.tail ?_ (by simpa using h8)
      simpa using h7
  -- a double bond
  have hd : C.A a b = -1 ∧ C.A b a = -2 ∨ C.A a b = -2 ∧ C.A b a = -1 := by
    rcases h with h | h
    · rcases hL.entry b a hab.symm with h1 | h1 | ⟨h1, -⟩
      · rw [zero_symm h1] at h; omega
      · exact absurd ⟨h, h1⟩ hs
      · exact .inl ⟨h, h1⟩
    · exact .inr h
  by_cases hub : 0 ≤ act C (u.map Prod.fst) (Weyl.e b)
  · -- `u a b a b` is reduced
    have h5 : ∃ c : ℕ, s C a (s C b (Weyl.e a)) = Weyl.e a + (c : ℤ) • Weyl.e b := by
      rcases hd with ⟨h, h'⟩ | ⟨h, h'⟩
      · exact ⟨2, by simp only [PosDef.s_ne, map_sub, map_zsmul, h, h', C.diag]; push_cast; module⟩
      · exact ⟨1, by simp only [PosDef.s_ne, map_sub, map_zsmul, h, h', C.diag]; push_cast; module⟩
    obtain ⟨c, h5⟩ := h5
    have r5 : Red C ((u.map Prod.fst ++ [a]) ++ [b] ++ [a]) := H.red_snoc.2 ⟨hr, by
      rw [act_snoc, act_snoc, LinearMap.comp_apply, LinearMap.comp_apply, h5, map_add, map_zsmul]
      exact add_nonneg r4 (smul_nonneg (Int.natCast_nonneg c) hub)⟩
    have r6 : Red C ((u.map Prod.fst ++ [a]) ++ [b] ++ [a] ++ [b]) := H.red_snoc.2 ⟨r5, by
      rw [act_snoc, act_snoc, act_snoc, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, PosDef.sss_e hd]; exact hub⟩
    rw [List.append_assoc _ [a] [b]] at r6
    obtain ⟨y, z, hy, h2⟩ := tail_moves H hL hx' r6
    match y, hy with
    | [(a', c), (b', d)], hy =>
      simp at hy; obtain ⟨rfl, rfl⟩ := hy
      obtain ⟨k, y, h3⟩ := four_front hd (m := n + 1) (n := c) (l := d) (by omega) u z
      have h4 := moves_context (u ++ [(a', 0), (b', n + 1)]) [] h2
      refine next u b' k y hu (by omega) (.tail ?_ h3)
      simpa using h4
  · -- `u` can be changed to `v b`
    obtain ⟨v, hv, hl, h2⟩ := end_moves H hL hu r3 hub
    have h7 := moves_context [] ((a, 0) :: (b, n + 1) :: t) h2
    have h7' : Relation.ReflTransGen (Mv C) (u ++ [(a, 0)] ++ (b, n + 1) :: t) (v ++ (b, 0) :: (a, 0) :: (b, n + 1) :: t) := by simpa using h7
    have hx2 : Long C ((v.map Prod.fst ++ [b] ++ [a] ++ [b]) ++ t.map Prod.fst) := by
      have h8 := hx.congr (moves_braid h7')
      simpa using h8
    have s4 := hx2.1.left
    have s1 : Red C (v.map Prod.fst) := s4.left.left.left
    by_cases hva : 0 ≤ act C (v.map Prod.fst) (Weyl.e a)
    · -- `v b a b a` is reduced
      have r5 : Red C ((v.map Prod.fst ++ [b] ++ [a] ++ [b]) ++ [a]) := H.red_snoc.2 ⟨s4, by
        rw [act_snoc, act_snoc, act_snoc, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, PosDef.sss_e (hd.symm.imp And.symm And.symm)]
        exact hva⟩
      obtain ⟨y, z, hy, h3⟩ := tail_moves H hL hx2 r5
      match y, hy with
      | [(a', c)], hy =>
        simp at hy; subst hy
        obtain ⟨k, y, h4⟩ := four_front (hd.symm.imp And.symm And.symm) (m := 0) (n := n + 1) (l := c) (by omega) v z
        have h5 := moves_context (v ++ [(b, 0), (a', 0), (b, n + 1)]) [] h3
        refine next v a' k y hv (by omega) (.tail (.trans h7' ?_) h4)
        simpa using h5
    · -- `v` can be changed to `w a`
      obtain ⟨w, hw, hl', h3⟩ := end_moves H hL hv s1 hva
      obtain ⟨k, y, h4⟩ := four_front hd (m := 0) (n := 0) (l := n + 1) (by omega) w t
      have h5 := moves_context [] ((b, 0) :: (a, 0) :: (b, n + 1) :: t) h3
      refine next w b k y hw (by omega) (.tail (.trans h7' ?_) h4)
      simpa using h5

/-! ### The lattice in `U_q^-` -/

section Main

variable (H : PosDef C) (hL : Laced C) (G : Good C q r) (S : Subring K)

/-- The `S`-span in `U_q^-` of the PBW monomials of the word `w` with weight `μ`. -/
noncomputable abbrev LU (w : List I) (μ : I → ℤ) : Submodule S U := Lh S (fun x : Lab w => PP hL G x.1) (fun x => wtl C x.1) μ

/-- The conclusion of Saito's theorem for the word `w`. -/
structure IsPBWCrystal (k : ∀ i, KashiwaraOps C q i) (w : List I) : Prop where
  /-- The PBW monomials are linearly independent. -/
  independent : LinearIndependent K fun x : Lab w => PP hL G x.1
  /-- They span `U_q^-(C)`. -/
  spans : span K (Set.range fun x : Lab w => PP hL G x.1) = ⊤
  /-- Their `S`-span is `L(∞)`. -/
  lattice : latt S (fun x : Lab w => PP hL G x.1) = Linf S (fun i => (k i).f) 1
  /-- Each element of `B(∞)` is the class of exactly one of them. -/
  bijOn : Set.BijOn (fun x : Lab w => cls S q (fun i => (k i).f) 1 (PP hL G x.1)) Set.univ (Binf S q (fun i => (k i).f) 1)

variable {hL G S}

theorem PP_mem_LU (x : List (I × ℕ)) : PP hL G x ∈ LU hL G S (x.map Prod.fst) (wtl C x) :=
  B_mem_Lh S (fun y : Lab (x.map Prod.fst) => PP hL G y.1) (fun y => wtl C y.1) ⟨x, rfl⟩

include H

theorem mem_LU {w : List I} (hw : Red C w) {μ : I → ℤ} {u : U} : u ∈ LU hL G S w μ ↔ ι C q r u ∈ Lwt hL G S w μ := by
  constructor
  · refine map_span (ι C q r).toLinearMap ?_ u
    rintro _ ⟨x, hx, rfl⟩
    exact subset_span ⟨x.1, x.2, hx, (ι_PP hL G H (by rw [x.2]; exact hw)).symm⟩
  · intro hu
    have key : ∀ z ∈ Lwt hL G S w μ, ∃ u ∈ LU hL G S w μ, ι C q r u = z := by
      intro z hz
      induction hz using Submodule.span_induction with
      | mem z hz =>
        obtain ⟨x, hx, hμ, rfl⟩ := hz
        subst hx hμ
        exact ⟨_, PP_mem_LU x, ι_PP hL G H hw⟩
      | zero => exact ⟨0, zero_mem _, map_zero _⟩
      | add a b _ _ ha hb =>
        obtain ⟨u, hu, rfl⟩ := ha; obtain ⟨v, hv, rfl⟩ := hb
        exact ⟨u + v, add_mem hu hv, map_add _ _ _⟩
      | smul c a _ ha =>
        obtain ⟨u, hu, rfl⟩ := ha
        exact ⟨(c : K) • u, smul_mem' _ c.2 hu, map_smul _ _ _⟩
    obtain ⟨v, hv, h⟩ := key _ hu
    rwa [← ι_injective r hL h]

theorem eqv_LU {x y : List (I × ℕ)} (h : Eqv hL G S x y) (hx : Red C (x.map Prod.fst)) (hy : Red C (y.map Prod.fst)) :
    (∀ μ, LU hL G S (y.map Prod.fst) μ = LU hL G S (x.map Prod.fst) μ) ∧
      Cong q (LU hL G S (x.map Prod.fst) (wtl C x)) (PP hL G y) (PP hL G x) := by
  have h1 : ∀ μ, LU hL G S (y.map Prod.fst) μ = LU hL G S (x.map Prod.fst) μ := fun μ => by
    ext u; rw [mem_LU H hx, mem_LU H hy, h.2.1]
  refine ⟨h1, ?_⟩
  obtain ⟨z, hz, h2⟩ := h.2.2
  rw [← ι_PP hL G H hx, ← ι_PP hL G H hy] at h2
  have h3 : (q : K) • z = ι C q r (PP hL G y - PP hL G x) := by rw [map_sub, h2, add_sub_cancel_left]
  have h4 : z = ι C q r (((q⁻¹ : Kˣ) : K) • (PP hL G y - PP hL G x)) := by
    rw [map_smul, ← h3, smul_smul, Units.inv_mul, one_smul]
  refine ⟨((q⁻¹ : Kˣ) : K) • (PP hL G y - PP hL G x), (mem_LU H hx).2 (h4 ▸ hz), ?_⟩
  rw [smul_smul, Units.mul_inv, one_smul]; abel

variable (hS : AtZero S q) (k : ∀ i, KashiwaraOps C q i)
include hS

/-- All words of the longest element have the same spans. -/
theorem LU_eq {w m : List I} (hw : Long C w) (hm : Long C m) (μ : I → ℤ) : LU hL G S w μ = LU hL G S m μ := by
  have h0 : (w.map fun i => (i, 0)).map Prod.fst = w := by rw [List.map_map]; exact List.map_id w
  obtain ⟨y, hy, h1⟩ := lift_moves hL (H.long_braid hw hm) (w.map fun i => (i, 0)) h0
  have := (eqv_LU (S := S) H (Eqv.of_moves (hL := hL) (G := G) hS h1) (by rw [h0]; exact hw.1) (by rw [hy]; exact hm.1)).1 μ
  rw [h0, hy] at this; exact this.symm

theorem f_PP {i : I} {t : List (I × ℕ)} (h : Red C (i :: t.map Prod.fst)) (n : ℕ) :
    (k i).f (PP hL G ((i, n) :: t)) = PP hL G ((i, n + 1) :: t) := by
  obtain ⟨y, h1, -, h2⟩ := PP_cons hL G H (fun i => isUnit_qInt (hS.pow (C.d_pos i))) h
  rw [h2, h2, (k i).f_dp n y (by rw [e_eq hL, h1])]

omit H hS in
theorem wtl_succ (i : I) (n : ℕ) (t : List (I × ℕ)) : wtl C ((i, n + 1) :: t) = wtl C ((i, n) :: t) + Weyl.e i := by
  simp only [wtl]; push_cast; module

theorem f_mem {i : I} {m : List I} (h : Red C (i :: m)) {μ : I → ℤ} {u : U} (hu : u ∈ LU hL G S (i :: m) μ) :
    (k i).f u ∈ LU hL G S (i :: m) (μ + Weyl.e i) := by
  refine map_span (k i).f ?_ u hu
  rintro _ ⟨⟨x, hx⟩, hμ, rfl⟩
  obtain ⟨p, t, rfl, h3, rfl⟩ := List.map_eq_cons_iff.1 hx
  obtain ⟨a, n⟩ := p
  simp only at h3; subst h3
  have hμ : wtl C ((a, n) :: t) = μ := hμ
  change (k a).f (PP hL G ((a, n) :: t)) ∈ _
  rw [f_PP H hS k h, ← hμ, ← wtl_succ]
  exact PP_mem_LU ((a, n + 1) :: t)

/-- `f̃_i` maps the class of a PBW monomial of a long word to such a class. -/
theorem raise {x : List (I × ℕ)} (hx : Long C (x.map Prod.fst)) {θ : U}
    (h : Cong q (LU hL G S (x.map Prod.fst) (wtl C x)) θ (PP hL G x)) (i : I) : ∃ y : List (I × ℕ),
      y.map Prod.fst = x.map Prod.fst ∧ Cong q (LU hL G S (y.map Prod.fst) (wtl C y)) ((k i).f θ) (PP hL G y) := by
  obtain ⟨m, hm⟩ := H.exists_long (u := [i]) (H.red_snoc (l := []).2 ⟨red_nil, PosDef.e_nonneg i⟩)
  have hm : Long C (i :: m) := hm
  obtain ⟨x', hx', h1⟩ := lift_moves hL (H.long_braid hx hm) x rfl
  obtain ⟨p, t, rfl, h3, rfl⟩ := List.map_eq_cons_iff.1 hx'
  obtain ⟨a, n⟩ := p
  simp only at h3; subst h3
  have h2 := Eqv.of_moves (hL := hL) (G := G) hS h1
  obtain ⟨h4, h5⟩ := eqv_LU H h2 hx.1 hm.1
  have h6 : Cong q (LU hL G S (a :: t.map Prod.fst) (wtl C ((a, n) :: t))) θ (PP hL G ((a, n) :: t)) := by
    have := h.trans h5.symm
    rw [← h4, ← h2.1] at this; exact this
  have h7 := h6.map (k a).f fun u hu => f_mem H hS k hm.1 hu
  rw [f_PP H hS k hm.1, ← wtl_succ] at h7
  obtain ⟨y, hy, h8⟩ := lift_moves hL (H.long_braid (l := ((a, n + 1) :: t).map Prod.fst) hm hx) ((a, n + 1) :: t) rfl
  have h9 := Eqv.of_moves (hL := hL) (G := G) hS h8
  obtain ⟨h10, h11⟩ := eqv_LU H h9 hm.1 (by rw [hy]; exact hx.1)
  refine ⟨y, hy, ?_⟩
  rw [h10, h9.1]
  exact h7.trans h11.symm

/-- The class of a PBW monomial of a long word with data that are not all zero is `f̃_i` of a class of smaller weight. -/
theorem lower {x : List (I × ℕ)} (hx : Long C (x.map Prod.fst)) (h0 : ∃ p ∈ x, p.2 ≠ 0) : ∃ (i : I) (y : List (I × ℕ)),
    y.map Prod.fst = x.map Prod.fst ∧ wtl C x = wtl C y + Weyl.e i ∧ ∀ θ, Cong q (LU hL G S (y.map Prod.fst) (wtl C y)) θ (PP hL G y) →
      Cong q (LU hL G S (x.map Prod.fst) (wtl C x)) ((k i).f θ) (PP hL G x) := by
  obtain ⟨z, b, n, t, hz, h1⟩ := first_pos x h0
  obtain ⟨i, m, t', h2⟩ := reach H hL z b n t h1 (hz ▸ hx)
  rw [← hz] at h2
  have hm : Long C (i :: t'.map Prod.fst) := hx.congr (moves_braid h2)
  have h3 := Eqv.of_moves (hL := hL) (G := G) hS h2
  obtain ⟨h4, h5⟩ := eqv_LU H h3 hx.1 hm.1
  obtain ⟨y, hy, h6⟩ := lift_moves hL (H.long_braid (l := ((i, m) :: t').map Prod.fst) hm hx) ((i, m) :: t') rfl
  have h7 := Eqv.of_moves (hL := hL) (G := G) hS h6
  obtain ⟨h8, h9⟩ := eqv_LU H h7 hm.1 (by rw [hy]; exact hx.1)
  refine ⟨i, y, hy, by rw [h7.1, ← wtl_succ, h3.1], fun θ h => ?_⟩
  rw [h8, h7.1] at h
  have h10 := (h.trans h9).map (k i).f fun u hu => f_mem H hS k hm.1 hu
  rw [f_PP H hS k hm.1, ← wtl_succ, h3.1] at h10
  have h11 : ∀ μ, LU hL G S (((i, m) :: t').map Prod.fst) μ = LU hL G S (x.map Prod.fst) μ := h4
  have h12 : LU hL G S (i :: t'.map Prod.fst) (wtl C x) = LU hL G S (x.map Prod.fst) (wtl C x) := h11 _
  rw [h12] at h10
  exact h10.trans h5

omit hS in
/-- The PBW monomial with all data zero is `1`. -/
theorem PP_zero (x : List (I × ℕ)) (hx : Red C (x.map Prod.fst)) (h0 : ∀ p ∈ x, p.2 = 0) : PP hL G x = 1 := by
  refine ι_injective r hL ?_
  rw [ι_PP hL G H hx, map_one]
  clear hx
  induction x with
  | nil => rfl
  | cons p x ih =>
    obtain ⟨i, n⟩ := p
    obtain rfl : n = 0 := h0 (i, n) (by simp)
    change dp _ _ 0 * T hL G i ((braidData hL G).mon x) = 1
    rw [ih fun p hp => h0 p (by simp [hp]), map_one, dp_zero, one_mul]

/-- **Saito's theorem.** Let `C` be of finite type without `G₂` (types `A` to `F` and sums), `K` a commutative ring, `q` a unit of `K`, and `S` a
subring with `q ∈ S` and `1 + qS ⊆ Sˣ`. Let `f̃_i` be Kashiwara's operators on `U_q^-(C)` and `w` a reduced word of the longest
element. Then the PBW monomials of `w` are linearly independent and span `U_q^-(C)`, their `S`-span is `L(∞)`, and their classes modulo
`q L(∞)` are the elements of `B(∞)`, each once.
Cited result: arxiv-1606.01978v2#theorem:2.12 (part; missing:
the type `G`) -/
theorem saito [Nontrivial K] {w : List I} (hw : Long C w) : IsPBWCrystal hL G S k w := by
  have hu : ∀ i n, IsUnit (qInt (q ^ C.d i) (n + 1)) := fun i => isUnit_qInt (hS.pow (C.d_pos i))
  have hB := PP_independent hL G H hu w hw.1
  let x₀ : Lab w := ⟨w.map fun i => (i, 0), by rw [List.map_map]; exact List.map_id w⟩
  have hx₀ : ∀ p ∈ x₀.1, p.2 = 0 := by
    intro p hp
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hp; rfl
  suffices h : span K (Set.range fun x : Lab w => PP hL G x.1) = ⊤ ∧
      (latt S (fun x : Lab w => PP hL G x.1) = Linf S (fun i => (k i).f) 1 ∧
        Set.BijOn (fun x : Lab w => cls S q (fun i => (k i).f) 1 (PP hL G x.1)) Set.univ (Binf S q (fun i => (k i).f) 1)) from
    ⟨hB, h.1, h.2.1, h.2.2⟩
  refine ⟨?_, crystal_of_lead hS (wt := fun x : Lab w => wtl C x.1) (finite_wt H hw.1) hB (fun v => ?_) fun c => ?_⟩
  · refine top_of_stable C q _ (subset_span ⟨x₀, PP_zero H _ (by rw [x₀.2]; exact hw.1) hx₀⟩) fun i u hu' => ?_
    have hle : ∀ (m : List I) (μ : I → ℤ), ∀ u ∈ LU hL G S m μ, u ∈ span K (Set.range fun x : Lab m => PP hL G x.1) := fun m μ =>
      map_span (L' := (span K (Set.range fun x : Lab m => PP hL G x.1)).restrictScalars S) LinearMap.id
        (by rintro _ ⟨x, -, rfl⟩; exact subset_span ⟨x, rfl⟩)
    obtain ⟨m, hm⟩ := H.exists_long (u := [i]) (H.red_snoc (l := []).2 ⟨red_nil, PosDef.e_nonneg i⟩)
    have hm : Long C (i :: m) := hm
    have hs : ∀ v ∈ span K (Set.range fun x : Lab (i :: m) => PP hL G x.1), 𝐅 i * v ∈ span K (Set.range fun x : Lab w => PP hL G x.1) := by
      intro v hv
      induction hv using span_induction with
      | mem v hv =>
        obtain ⟨⟨x, hx⟩, rfl⟩ := hv
        obtain ⟨p, t, rfl, h3, rfl⟩ := List.map_eq_cons_iff.1 hx
        obtain ⟨a, n⟩ := p
        simp only at h3; subst h3
        obtain ⟨y, -, -, h2⟩ := PP_cons hL G H hu hm.1
        have h3 : 𝐅 a * PP hL G ((a, n) :: t) = qInt (q ^ C.d a) (n + 1) • PP hL G ((a, n + 1) :: t) := by
          rw [h2, h2, ← mul_assoc, ← qInt_smul_dp (hu a), smul_mul_assoc]
        change 𝐅 a * PP hL G ((a, n) :: t) ∈ _
        rw [h3]
        refine smul_mem _ _ (hle w (wtl C ((a, n + 1) :: t)) _ ?_)
        rw [LU_eq H hS hw hm]
        exact PP_mem_LU ((a, n + 1) :: t)
      | zero => simp
      | add s t _ _ hs ht => rw [mul_add]; exact add_mem hs ht
      | smul c s _ hs => rw [mul_smul_comm]; exact smul_mem _ c hs
    refine hs u ?_
    refine span_le.2 ?_ hu'
    rintro _ ⟨⟨x, rfl⟩, rfl⟩
    refine hle _ (wtl C x) _ ?_
    rw [← LU_eq H hS hw hm]
    exact PP_mem_LU x
  · induction v with
    | nil =>
      refine ⟨x₀, ?_⟩
      rw [Lead, PP_zero H _ (by rw [x₀.2]; exact hw.1) hx₀]; exact Cong.refl _ _
    | cons i v ih =>
      obtain ⟨⟨x, rfl⟩, h⟩ := ih
      obtain ⟨y, hy, h1⟩ := raise H hS k hw h i
      refine ⟨⟨y, hy⟩, ?_⟩
      rw [hy] at h1; exact h1
  · obtain ⟨x, rfl⟩ := c
    have h0 : ∀ y : List (I × ℕ), y.map Prod.fst = x.map Prod.fst → 0 ≤ ht (wtl C y) := fun y hy =>
      (wtl_bound H y (by rw [hy]; exact hw.1)).1
    have key : ∀ (n : ℕ) (y : List (I × ℕ)), y.map Prod.fst = x.map Prod.fst → ht (wtl C y) = n →
        ∃ v, Cong q (LU hL G S (x.map Prod.fst) (wtl C y)) (word (fun i => (k i).f) 1 v) (PP hL G y) := by
      intro n
      induction n with
      | zero =>
        intro y hy hn
        refine ⟨[], ?_⟩
        have hb := (wtl_bound H y (by rw [hy]; exact hw.1)).2
        rw [PP_zero H y (by rw [hy]; exact hw.1) fun p hp => by have := hb p hp; omega]
        exact Cong.refl _ _
      | succ n ih =>
        intro y hy hn
        have h1 : ∃ p ∈ y, p.2 ≠ 0 := by
          by_contra h
          push_neg at h
          have : ∀ y : List (I × ℕ), (∀ p ∈ y, p.2 = 0) → wtl C y = 0 := by
            intro y h
            induction y with
            | nil => rfl
            | cons p y ih =>
              obtain ⟨i, m⟩ := p
              obtain rfl : m = 0 := h (i, m) (by simp)
              rw [wtl, ih fun p hp => h p (by simp [hp])]; simp
          rw [this y h] at hn
          simp [ht] at hn; omega
        obtain ⟨i, z, hz, h2, h3⟩ := lower (hL := hL) (G := G) H hS k (x := y) (by rw [hy]; exact hw) h1
        have h4 : ht (wtl C y) = ht (wtl C z) + 1 := by
          rw [h2]; simp [ht, Finset.sum_add_distrib, Weyl.e]
        obtain ⟨v, hv⟩ := ih z (hz.trans hy) (by push_cast at hn; omega)
        refine ⟨i :: v, ?_⟩
        rw [← hy]
        exact h3 _ (by rw [hz, hy]; exact hv)
    obtain ⟨v, hv⟩ := key (ht (wtl C x)).toNat x rfl (by have := h0 x rfl; omega)
    exact ⟨v, hv⟩

/-! ### Lemmas 2.16 and 2.17 -/

/-- **Transition maps.** Let braid moves lead from the data `x` on a reduced word of the longest element to the data `y` on another one.
Then the two PBW monomials give the same element of `B(∞)`, and no other data on the second word give it. -/
theorem transition [Nontrivial K] {x y : List (I × ℕ)} (hx : Long C (x.map Prod.fst)) (h : Relation.ReflTransGen (Mv C) x y) :
    cls S q (fun i => (k i).f) 1 (PP hL G y) = cls S q (fun i => (k i).f) 1 (PP hL G x) ∧ ∀ z : List (I × ℕ),
      z.map Prod.fst = y.map Prod.fst → cls S q (fun i => (k i).f) 1 (PP hL G z) = cls S q (fun i => (k i).f) 1 (PP hL G x) → z = y := by
  have hy : Long C (y.map Prod.fst) := hx.congr (moves_braid h)
  have h1 : cls S q (fun i => (k i).f) 1 (PP hL G y) = cls S q (fun i => (k i).f) 1 (PP hL G x) := by
    obtain ⟨z, hz, h2⟩ := (eqv_LU (S := S) H (Eqv.of_moves (hL := hL) (G := G) hS h) hx.1 hy.1).2
    refine cls_eq_iff.2 ⟨z, ?_, h2⟩
    rw [← (saito (hL := hL) (G := G) H hS k hx).lattice]
    refine span_mono ?_ hz
    rintro _ ⟨c, -, rfl⟩; exact ⟨c, rfl⟩
  refine ⟨h1, fun z hz h2 => ?_⟩
  exact congrArg Subtype.val ((saito (hL := hL) (G := G) H hS k hy).bijOn.injOn (x₁ := ⟨z, hz⟩) (x₂ := ⟨y, rfl⟩) trivial trivial (h2.trans h1.symm))

/-- **Lemma 2.16, 2-term move**, for a reduced word of the longest element in types `A` to `F`: the data of two adjacent commuting letters
are exchanged, and no other label changes.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the type `G`) -/
theorem lemma_2_16_two [Nontrivial K] {a b z : List (I × ℕ)} {i j : I} (hij : i ≠ j) (h : C.A i j = 0) {m n : ℕ}
    (hx : Long C ((a ++ [(i, m), (j, n)] ++ b).map Prod.fst)) (hz : z.map Prod.fst = (a ++ [(j, n), (i, m)] ++ b).map Prod.fst)
    (hc : cls S q (fun i => (k i).f) 1 (PP hL G z) = cls S q (fun i => (k i).f) 1 (PP hL G (a ++ [(i, m), (j, n)] ++ b))) :
    z = a ++ [(j, n), (i, m)] ++ b :=
  (transition H hS k hx (.single (Mv.two a b i j hij h m n))).2 z hz hc

/-- **Lemma 2.16, 3-term move**, for a reduced word of the longest element in types `A` to `F`, with the formulas of the paper: the labels
`(c₁, c₁₂, c₂)` of three letters `i, j, i` with a simple bond become `(c₂', c₁₂', c₁')` on `j, i, j`, and no other label changes.
Cited result: arxiv-1606.01978v2#lemma:2.16 (part; missing:
the type `G`) -/
theorem lemma_2_16_three [Nontrivial K] {a b z : List (I × ℕ)} {i j : I} (h : C.A i j = -1) (h' : C.A j i = -1) {c₁ c₁₂ c₂ : ℕ}
    (hx : Long C ((a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b).map Prod.fst))
    (hz : z.map Prod.fst = a.map Prod.fst ++ [j, i, j] ++ b.map Prod.fst)
    (hc : cls S q (fun i => (k i).f) 1 (PP hL G z) = cls S q (fun i => (k i).f) 1 (PP hL G (a ++ [(i, c₁), (j, c₁₂), (i, c₂)] ++ b))) :
    ∃ c₁' c₁₂' c₂' : ℕ, z = a ++ [(j, c₂'), (i, c₁₂'), (j, c₁')] ++ b ∧ (c₁' : ℤ) = max (c₁₂ : ℤ) (c₁ + c₁₂ - c₂) ∧
      (c₁₂' : ℤ) = min (c₁ : ℤ) c₂ ∧ (c₂' : ℤ) = max (c₁₂ : ℤ) (c₂ + c₁₂ - c₁) :=
  ⟨_, _, _, (transition H hS k hx (.single (Mv.three a b i j h h' (c₁, c₁₂, c₂)))).2 z (by rw [hz]; simp) hc, A2.M_eq c₁ c₁₂ c₂⟩

/-- **Lemma 2.17, 4-term move**, for a reduced word of the longest element in types `B`, `C`, `F`, with the formulas of the paper: let `i` be the
long end of a double bond and `j` the short one. The labels `(c₁, c₁₂, c₁₂₂, c₂)` of four letters `i, j, i, j` become `(c₂', c₁₂₂', c₁₂', c₁')` on
`j, i, j, i`, and no other label changes.
Cited result: arxiv-1606.01978v2#lemma:2.17 -/
theorem lemma_2_17_four [Nontrivial K] {a b z : List (I × ℕ)} {i j : I} (h : C.A i j = -1) (h' : C.A j i = -2) {c₁ c₁₂ c₁₂₂ c₂ : ℕ}
    (hx : Long C ((a ++ [(i, c₁), (j, c₁₂), (i, c₁₂₂), (j, c₂)] ++ b).map Prod.fst))
    (hz : z.map Prod.fst = a.map Prod.fst ++ [j, i, j, i] ++ b.map Prod.fst)
    (hc : cls S q (fun i => (k i).f) 1 (PP hL G z)
      = cls S q (fun i => (k i).f) 1 (PP hL G (a ++ [(i, c₁), (j, c₁₂), (i, c₁₂₂), (j, c₂)] ++ b))) :
    let p₁ : ℤ := min (min ((c₁ : ℤ) + c₁₂) (c₁ + c₂)) (c₁₂₂ + c₂)
    let p₂ : ℤ := min (min (2 * (c₁ : ℤ) + c₁₂) (2 * c₁ + c₂)) (2 * c₁₂₂ + c₂)
    ∃ c₁' c₁₂' c₁₂₂' c₂' : ℕ, z = a ++ [(j, c₂'), (i, c₁₂₂'), (j, c₁₂'), (i, c₁')] ++ b ∧ (c₁' : ℤ) = c₁ + c₁₂ + c₁₂₂ - p₁ ∧
      (c₁₂' : ℤ) = 2 * p₁ - p₂ ∧ (c₁₂₂' : ℤ) = p₂ - p₁ ∧ (c₂' : ℤ) = c₁₂ + 2 * c₁₂₂ + c₂ - p₂ :=
  ⟨_, _, _, _, (transition H hS k hx (.single (Mv.four a b i j h h' (c₁, c₁₂, c₁₂₂, c₂)))).2 z (by rw [hz]; simp) hc, B2.M_eq c₁ c₁₂ c₁₂₂ c₂⟩

end Main

end Lusztig

end QuantumWeight.PBWCrystal
