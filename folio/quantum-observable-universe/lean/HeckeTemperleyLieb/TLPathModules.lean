import HeckeTemperleyLieb.TLPathCategory

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The hypotheses on modules, for the category of paths

* `seg_split`: a function on the paths of length `n + m` is a sum of products of functions on paths
  of the lengths `n` and `m`;
* `split_pathCat`: every element of the category of paths over `X ⊗ Y` is a sum of composites;
* `conn_pathCat`: a vertex that is joined to `v` by a path is connected to `v` in the category;
* `hom_unit_eq_zero`, `exists_smul_one_pathCat`: the elements over the unit object are the
  multiples of the identities.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §6
-- Ref: [ostrik2003] https://arxiv.org/abs/math/0111139, §3
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLPathPresheaf

open CategoryTheory MonoidalCategory Finset _root_.MathlibExt Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebPath QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLGluedBraided

section Split

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A]

omit [Fintype V] [DecidableEq V] [DecidableRel A] in
/-- The path that follows `g` up to the time `n` and then `q`. -/
def join (n : ℕ) (g q : IPath A) (h : q.1 0 = g.1 n) : IPath A :=
  ⟨fun t => if t ≤ n then g.1 t else q.1 (t - n), fun t => by
    dsimp only
    split_ifs with h1 h2 h2
    · exact g.2 t
    · obtain rfl : t = n := by omega
      have := q.2 0
      rw [h] at this
      rwa [show t + 1 - t = 0 + 1 by omega]
    · omega
    · have := q.2 (t - n)
      rwa [show t - n + 1 = t + 1 - n by omega] at this⟩

/-- The function that is `1` on the paths that agree with `g` up to the time `n`. -/
def ind (K : Type*) [CommRing K] (n : ℕ) (g : IPath A) : IPath A → K := fun p =>
  if ∀ t ≤ n, p.1 t = g.1 t then 1 else 0

omit [Fintype V] [DecidableRel A] in
theorem seg_ind (n : ℕ) (g : IPath A) : Seg (g.1 0) (g.1 n) n (ind K n g) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · unfold ind
    exact if_congr (forall₂_congr fun t ht => by rw [h t ht]) rfl rfl
  · unfold ind at hp
    split_ifs at hp with h
    · exact ⟨h 0 (by omega), h n le_rfl⟩
    · exact absurd rfl hp

/-- The function `q ↦ z (g q)` on the paths that start at the end of `g`. -/
def rest (n : ℕ) (g : IPath A) (z : IPath A → K) : IPath A → K := fun q =>
  if h : q.1 0 = g.1 n then z (join n g q h) else 0

omit [Fintype V] in
theorem seg_rest {u v : V} {n m : ℕ} (g : IPath A) {z : IPath A → K} (hz : Seg u v (n + m) z) :
    Seg (g.1 n) v m (rest n g z) := by
  refine ⟨fun p q h => ?_, fun p hp => ?_⟩
  · unfold rest
    have h0 := h 0 (by omega)
    by_cases h1 : p.1 0 = g.1 n
    · rw [dif_pos h1, dif_pos (h0 ▸ h1)]
      refine hz.1 _ _ fun t ht => ?_
      show (if t ≤ n then _ else _) = if t ≤ n then _ else _
      split_ifs with h2
      · rfl
      · exact h _ (by omega)
    · rw [dif_neg h1, dif_neg fun h2 => h1 (h0.trans h2)]
  · unfold rest at hp
    split_ifs at hp with h
    · refine ⟨h, ?_⟩
      have h2 : (if n + m ≤ n then g.1 (n + m) else p.1 (n + m - n)) = v := (hz.2 _ hp).2
      split_ifs at h2 with h3
      · obtain rfl : m = 0 := by omega
        exact h.trans h2
      · rwa [show n + m - n = m by omega] at h2
    · exact absurd rfl hp

/-- **A function on long paths is a sum of products.** -/
theorem seg_split (hA : ∀ a b, A a b → A b a) {u v : V} {a m : ℕ} {z : IPath A → K}
    (hz : Seg u v (a + 1 + m) z) :
    z = ∑ g : Path A a, prod (a + 1)
      (if (ext hA g).1 0 = u then ind K (a + 1) (ext hA g) else 0) (rest (a + 1) (ext hA g) z) := by
  have hext : ∀ (g : Path A a) t (ht : t < a + 2), (ext hA g).1 t = g.1 ⟨t, ht⟩ := fun g t ht =>
    dif_pos ht
  funext p
  rw [Finset.sum_apply]
  let g0 : Path A a := ⟨fun i => p.1 i, fun i j hij => by
    have := p.2 i
    rwa [hij] at this⟩
  have hg0 : ∀ t ≤ a + 1, p.1 t = (ext hA g0).1 t := fun t ht => by
    rw [hext g0 t (by omega)]
  rw [Finset.sum_eq_single g0]
  · show _ = (if _ then _ else (0 : IPath A → K)) p * rest _ _ z (shift (a + 1) p)
    split_ifs with h
    · have h1 : ind K (a + 1) (ext hA g0) p = 1 := if_pos hg0
      have h2 : (shift (a + 1) p).1 0 = (ext hA g0).1 (a + 1) := by
        rw [← hg0 _ le_rfl]
        show p.1 (0 + (a + 1)) = _
        rw [Nat.zero_add]
      rw [h1, one_mul, rest, dif_pos h2]
      congr 1
      refine Subtype.ext (funext fun t => ?_)
      show p.1 t = if t ≤ a + 1 then _ else p.1 (t - (a + 1) + (a + 1))
      split_ifs with h3
      · exact hg0 t h3
      · rw [show t - (a + 1) + (a + 1) = t by omega]
    · rw [Pi.zero_apply, zero_mul]
      by_contra h1
      exact h ((hg0 0 (by omega)).symm.trans (hz.2 p h1).1)
  · intro g _ hg
    show (if _ then _ else (0 : IPath A → K)) p * _ = 0
    have h1 : ind K (a + 1) (ext hA g) p = 0 := if_neg fun h => hg (Subtype.ext (funext fun i => by
      have := h i (by omega)
      rw [hext g i i.2] at this
      exact this.symm))
    split_ifs
    · rw [h1, zero_mul]
    · rw [Pi.zero_apply, zero_mul]
  · simp

end Split

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop}
  [DecidableRel A] {w : V → V → K} {δ ε : K} {T : MarkovTower δ ε} (H : GraphAction T A w)
  (hε : δ * ε = 1) {μ : V → Kˣ} (hμ : ∀ a x, A a x → w a x = ((μ x * (μ a)⁻¹ : Kˣ) : K))
  {s : V → ℕ} (hs : ∀ a x, A a x → (s a + s x) % 2 = 1) (hs1 : ∀ a, s a ≤ 1)

/-- **Every element over a tensor product is a sum of composites.** -/
theorem split_pathCat (u v : V) (X Y : TLMonObj T hε) : (pathCat H hε hμ hs hs1).Split u v X Y := by
  intro z
  have hz : Seg u v (X.X.a + 1 + (Y.X.a + 1)) z.1 := by
    have := z.2.1
    rwa [show (X ⊗ Y).X.a + 1 = X.X.a + 1 + (Y.X.a + 1) from by
      show X.X.a + Y.X.a + 1 + 1 = _; omega] at this
  have hsum := seg_split H.symm hz
  let E := Fintype.equivFin (Path A X.X.a)
  let c : Path A X.X.a → V := fun g => (ext H.symm g).1 (X.X.a + 1)
  let l : Path A X.X.a → IPath A → K := fun g =>
    if (ext H.symm g).1 0 = u then ind K (X.X.a + 1) (ext H.symm g) else 0
  let r : Path A X.X.a → IPath A → K := fun g => rest (X.X.a + 1) (ext H.symm g) z.1
  have hl : ∀ g, Seg u (c g) (X.X.a + 1) (l g) := fun g => by
    show Seg _ _ _ (if _ then _ else _)
    split_ifs with h
    · rw [← h]; exact seg_ind _ _
    · exact closed_zero
  have hr : ∀ g, Seg (c g) v (Y.X.a + 1) (r g) := fun g => seg_rest _ hz
  let a : ∀ g, segs H hε u (c g) X := fun g =>
    ⟨(((fac μ s u (c g) v (X.X.a + 1))⁻¹ : Kˣ) : K) • gMap H hε X.p (l g),
      Submodule.smul_mem _ _ ⟨closed_gMap H hε _ X.p (hl g), by rw [← gMap_comp, X.idem]⟩⟩
  let b : ∀ g, segs H hε (c g) v Y := fun g =>
    ⟨gMap H hε Y.p (r g), closed_gMap H hε _ Y.p (hr g), by rw [← gMap_comp, Y.idem]⟩
  refine ⟨_, fun j => c (E.symm j), fun j => a (E.symm j), fun j => b (E.symm j), ?_⟩
  rw [E.symm.sum_comp fun g => (pathCat H hε hμ hs hs1).mul (a g) (b g)]
  refine Subtype.ext ?_
  rw [← z.2.2]
  conv_lhs => rw [hsum]
  rw [map_sum, AddSubmonoidClass.coe_finset_sum]
  refine Finset.sum_congr rfl fun g _ => ?_
  refine (gMap_tensHom_seg H hε hμ X.p Y.p (hl g) (hr g)).trans ?_
  show _ = ((fac μ s u (c g) v (X.X.a + 1) : Kˣ) : K) • prod (X.X.a + 1)
    ((((fac μ s u (c g) v (X.X.a + 1))⁻¹ : Kˣ) : K) • gMap H hε X.p (l g)) (gMap H hε Y.p (r g))
  rw [prod_smul_left, smul_smul, ← Units.val_mul, mul_inv_cancel, mul_inv_cancel]

/-- **A path from `c` to `v` connects them in the category of paths.** -/
theorem conn_pathCat {v c : V} (n : ℕ) (g : IPath A) (h0 : g.1 0 = c) (hn : g.1 (n + 1) = v) :
    (pathCat H hε hμ hs hs1).Conn v c := by
  obtain ⟨κ, hκ⟩ := nest_pairing_seg hε hμ T H n
  obtain ⟨W, hW⟩ := hκ c v g h0 hn
  let X : TLMonObj T hε := ⟨GObj.mk n, 𝟙 _, Category.id_comp _⟩
  have hp : Seg c v (n + 1) (ind K (n + 1) g) := by rw [← h0, ← hn]; exact seg_ind _ _
  have hr : Seg v c (n + 1) (revInd K (n + 1) g) := closed_revInd h0 hn
  let p : segs H hε c v X := ⟨(((W * fac μ s c v c (n + 1))⁻¹ : Kˣ) : K) • ind K (n + 1) g,
    Submodule.smul_mem _ _ ⟨hp, gMap_id _ _ _ _⟩⟩
  let r : segs H hε v c X := ⟨revInd K (n + 1) g, hr, gMap_id _ _ _ _⟩
  let κ' : 𝟙_ (TLMonObj T hε) ⟶ X ⊗ X := ⟨vacIdem ≫ κ, by
    show vacIdem ≫ (vacIdem ≫ κ) ≫ tensHom (𝟙 _) (𝟙 _) = vacIdem ≫ κ
    rw [tensHom_id, Category.comp_id, ← Category.assoc, vacIdem_idem]⟩
  refine ⟨X, X, κ', p, r, Subtype.ext ?_⟩
  show gMap H hε (vacIdem ≫ κ) (((fac μ s c v c (n + 1) : Kˣ) : K) • prod (n + 1)
    ((((W * fac μ s c v c (n + 1))⁻¹ : Kˣ) : K) • ind K (n + 1) g) (revInd K (n + 1) g)) =
      eta K A c
  have h1 : ind K (n + 1) g g = 1 := if_pos fun _ _ => rfl
  rw [prod_smul_left, map_smul, map_smul, hW _ hp, h1, mul_one, smul_smul, smul_smul,
    ← Units.val_mul, ← Units.val_mul]
  have h2 : fac μ s c v c (n + 1) * (W * fac μ s c v c (n + 1))⁻¹ * W = 1 := by
    rw [mul_inv_rev, mul_inv_cancel_left, inv_mul_cancel]
  rw [h2, Units.val_one, one_smul]

/-- There are no elements over the unit object between different vertices. -/
theorem hom_unit_eq_zero {c d : V} (h : c ≠ d)
    (t : ((pathCat H hε hμ hs hs1).hom c d).obj (𝟙_ (TLMonObj T hε))) : t = 0 :=
  segs_unit_eq_zero H hε c d h t

/-- The elements over the unit object at one vertex are the multiples of the identity. -/
theorem exists_smul_one_pathCat (c : V)
    (t : ((pathCat H hε hμ hs hs1).hom c c).obj (𝟙_ (TLMonObj T hε))) :
    ∃ a : K, t = a • (pathCat H hε hμ hs hs1).one c := by
  obtain ⟨e⟩ := elems_unit H hε c
  exact (pathLinAlg H hε c hμ).exists_smul_one (e.trans (LinearEquiv.funUnique (Fin 1) K K)) t

end QOU.HeckeTemperleyLieb.TLPathPresheaf
