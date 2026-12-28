import QOU.Transcendental.LayeredGluing.FoldedThick
import QOU.Transcendental.LayeredGluing.PillowDraw
import QOU.Transcendental.LayeredGluing.WordBundle
import QOU.Transcendental.SimplexGluing.FanBridge
import QOU.Transcendental.SimplexGluing.FoldedIsotopy
import QOU.Transcendental.SimplexGluing.FoldedStack
import QOU.Transcendental.SimplexGluing.PillowAction
import QOU.Transcendental.SimplexGluing.PillowMap
import QOU.Transcendental.SimplexGluing.SquareEnd

/-!
# LayeredGluing: the folded layers of a 2-bridge word are the closed-up product without the link

* `folded_link`: let `w` be a word with both letters. The glued space of `folded w` is `Bridge ℝ 1 (-1) m n` without its link, where `(m, n)` is
  `bridgeSlope w`: the product of the pillowcase with `[0, 1]`, in which the curves of the slope `(1, -1)` at the bottom and those of the slope `(m, n)` at the top are
  collapsed to points, without the four strands over the corners.

**Why.** The layers are the flips of a sequence of triangulations of the sphere with four punctures, so the glued space is a pinched product with both ends folded
(`exists_folded_stack`). Its height can be made `1` because the word has both letters (`exists_folded_thick`). Each triangulation is drawn by straight triangles in
the basis of its layer, so both foldings are linear images of the one along the slope `d`, which is the folding of the strips of `isFan_square`
(`square_end`), and `exists_fan_bridge` applies.

Archimedean step: T3 `folded_link`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, the appendix by D. Futer (the folded ends of a 2-bridge link).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing SimplexGluing.Point

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
set_option maxHeartbeats 1000000 in
/-- **The folded layers of a 2-bridge word are the closed-up product without the link.** -/
theorem folded_link {n : ℕ} {w : Fin (n + 1 + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    Nonempty (Glue.Space (Glue.ofGluing (folded w)) ℝ 2 ≃ₜ {y : Bridge ℝ 1 (-1) (bridgeSlope w).1 (bridgeSlope w).2 // ¬y.IsLink}) := by
  let G := Glue.ofGluing (folded w)
  let W : ℕ → Bool := fun i => w (lay (n + 1) i)
  have e0 : ∀ {α : Type} (x y : ℕ → α) j, alt x y (2 * j) = x j := fun x y j => by
    rw [alt, if_pos (Nat.mul_mod_right 2 j), Nat.mul_div_cancel_left j two_pos]
  have e1 : ∀ {α : Type} (x y : ℕ → α) j, alt x y (2 * j + 1) = y j := fun x y j => by
    rw [alt, if_neg (by omega), show (2 * j + 1) / 2 = j by omega]
  have layv : ∀ m i, (lay m i).1 = i % (m + 1) := fun _ _ => rfl
  have layL : ∀ m (i : Fin (m + 1)), lay m i = i := fun m i => Fin.ext (Nat.mod_eq_of_lt i.2)
  have par : ∀ {i}, i < 2 * (n + 1) → ∃ j < n + 1, i = 2 * j ∨ i = 2 * j + 1 := fun {i} hi => ⟨i / 2, by omega, by omega⟩
  have two : ∀ j, 2 * j + 1 + 1 = 2 * (j + 1) := fun j => by ring
  have ex : ∀ L, (∃ i, w i = L) → ∃ i ≤ n + 1, W i = L := fun L ⟨i, hi⟩ => ⟨i, Nat.le_of_lt_succ i.2, by rw [← hi]; exact congrArg w (layL _ i)⟩
  have mi : ∀ (σ : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ).map σ⁻¹ = a := fun σ a =>
    Point.ext (funext fun i => congrArg a.coord (σ.symm_apply_apply i))
  -- The letters above and below a layer.
  have wsucc : ∀ i : Fin (n + 1), w i.succ = W (i + 1) := fun i => congrArg w (Fin.ext (by
    rw [layv, Nat.mod_eq_of_lt (Nat.succ_lt_succ i.2)]; rfl))
  have wzero : ∀ i : Fin (n + 1), i.1 = 0 → w i.castSucc = W 0 := fun i hi => congrArg w (Fin.ext (by
    rw [layv, Nat.zero_mod]; exact hi))
  -- The tetrahedra of the layers in the glued space.
  let u : ℕ → Fin 2 → Point (Fin 4) ℝ 2 → Glue.Space G ℝ 2 := fun i c => Glue.pt G (cell (lay n i) c)
  obtain ⟨rs, rb, rt⟩ := (respects_folded_iff (R := ℝ) (w := w) (u := fun t => Glue.pt G t)).1
    fun t k t' τ h p hp => Quot.sound (Relation.EqvGen.rel _ _ (.mk h hp))
  let Lw : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2 := fun j => Nat.casesOn j (lower (u 0)) fun j s a =>
    upper (u j) ((slot (W (j + 1))).symm s) (a.map (name (W (j + 1)) ((slot (W (j + 1))).symm s))⁻¹)
  have hU : ∀ j s a, upper (u j) s a = Lw (j + 1) (slot (W (j + 1)) s) (a.map (name (W (j + 1)) s)) := fun j s a => by
    change _ = upper (u j) ((slot (W (j + 1))).symm (slot (W (j + 1)) s)) ((a.map _).map (name (W (j + 1)) ((slot (W (j + 1))).symm (slot (W (j + 1)) s)))⁻¹)
    rw [Equiv.symm_apply_apply, mi]
  have hLw : ∀ j ≤ n, Lw j = lower (u j) := fun j hj => by
    cases j with
    | zero => rfl
    | succ j =>
      funext s a
      obtain ⟨s, rfl⟩ := (slot (W (j + 1))).surjective s
      obtain ⟨a, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (name (W (j + 1)) s) = a := ⟨_, map_map_inv a _⟩
      rw [← hU]
      have hj1 : (lay n j).1 = j := Nat.mod_eq_of_lt (by omega)
      have hj2 : (lay n (j + 1)).1 = j + 1 := Nat.mod_eq_of_lt (by omega)
      have := rs (lay n j) (lay n (j + 1)) (by rw [hj1, hj2]) s a
      rw [wsucc, hj1] at this
      exact this
  have bot : ∀ s a, Lw 0 s a = Lw 0 (botPhi (W 0) s) (a.map (botTau (W 0) s)) := fun s a => by
    have := rb (lay n 0) (Nat.zero_mod _) s a
    rw [wzero _ (Nat.zero_mod _)] at this
    exact this
  -- The folding above, in the two sorts of names.
  have topN : ∀ {Y : Type} {X : Fin 4 → Point (Fin 3) ℝ 2 → Y} {X' : Fin 4 → Point (Fin 3) ℝ 2 → Y} {L : Bool},
      (∀ s a, X s a = X' (slot L s) (a.map (name L s))) →
        ((∀ s a, X s a = X (topPhi L s) (a.map (topTau L s))) ↔ ∀ s a, X' s a = X' (swapTri s) (a.map 1)) := by
    intro Y X X' L h
    have h' : ∀ s (a : Point (Fin 3) ℝ 2), X (topPhi L s) (a.map (topTau L s)) = X' (swapTri (slot L s)) ((a.map (name L s)).map 1) := fun s a => by
      rw [h, topPhi, Equiv.apply_symm_apply]
      refine congrArg (X' _) (congrArg a.map ?_ : a.map (name L (topPhi L s) * topTau L s) = a.map (1 * name L s))
      rw [topTau, mul_inv_cancel_left, one_mul]
    constructor
    · intro k s a
      obtain ⟨s, rfl⟩ := (slot L).surjective s
      obtain ⟨a, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (name L s) = a := ⟨_, map_map_inv a _⟩
      rw [← h, ← h']; exact k s a
    · intro k s a
      rw [h', h]; exact k _ _
  have top : ∀ s a, Lw (n + 1) s a = Lw (n + 1) (swapTri s) (a.map 1) := by
    refine (topN (hU n)).1 fun s a => ?_
    have hn : (lay n n).1 = n := Nat.mod_eq_of_lt (Nat.lt_succ_self n)
    have := rt (lay n n) (by rw [hn]) s a
    rw [wsucc, hn] at this
    exact this
  -- The sequence of the flips.
  let B : ℕ → Glue (Fin 4) (Fin 3) := alt (fun _ => base) fun _ => base.flip 0 1
  let f : ℕ → Fin 4 := alt (fun _ => 0) fun _ => 2
  let g : ℕ → Fin 4 := alt (fun _ => 1) fun _ => 3
  let θ : ℕ → Equiv.Perm (Fin 4) := alt (fun _ => 1) fun j => slot (W (j + 1))
  let κ : ℕ → Fin 4 → Equiv.Perm (Fin 3) := alt (fun _ _ => 1) fun j => name (W (j + 1))
  let nn : ℕ → Fin ((n + 1) * 2) := alt (fun j => cell (lay n j) 0) fun j => cell (lay n j) 1
  let V : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2 := alt Lw fun j => middle (u j)
  have Beven : ∀ j, B (2 * j) = base := fun j => e0 _ _ j
  have Bodd : ∀ j, B (2 * j + 1) = base.flip 0 1 := fun j => e1 _ _ j
  have feven : ∀ j, f (2 * j) = 0 := fun j => e0 _ _ j
  have fodd : ∀ j, f (2 * j + 1) = 2 := fun j => e1 _ _ j
  have geven : ∀ j, g (2 * j) = 1 := fun j => e0 _ _ j
  have godd : ∀ j, g (2 * j + 1) = 3 := fun j => e1 _ _ j
  have θeven : ∀ j, θ (2 * j) = 1 := fun j => e0 _ _ j
  have θodd : ∀ j, θ (2 * j + 1) = slot (W (j + 1)) := fun j => e1 _ _ j
  have κeven : ∀ j, κ (2 * j) = fun _ => 1 := fun j => e0 _ _ j
  have κodd : ∀ j, κ (2 * j + 1) = name (W (j + 1)) := fun j => e1 _ _ j
  have neven : ∀ j, nn (2 * j) = cell (lay n j) 0 := fun j => e0 _ _ j
  have nodd : ∀ j, nn (2 * j + 1) = cell (lay n j) 1 := fun j => e1 _ _ j
  have Veven : ∀ j, V (2 * j) = Lw j := fun j => e0 _ _ j
  have Vodd : ∀ j, V (2 * j + 1) = middle (u j) := fun j => e1 _ _ j
  -- The maps of a sequence of flips, layer by layer.
  have steps : ∀ {Y : Type} {q : ℕ → Point (Fin 4) ℝ 2 → Y} {V' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Y},
      (∀ i < 2 * (n + 1), FlipMaps (f i) (g i) (q i) (V' i) (fun s a => V' (i + 1) (θ i s) (a.map (κ i s)))) → ∀ j < n + 1, ∀ s a,
        V' (2 * j) s a = lower ![q (2 * j), q (2 * j + 1)] s a ∧
        upper ![q (2 * j), q (2 * j + 1)] s a = V' (2 * (j + 1)) (slot (W (j + 1)) s) (a.map (name (W (j + 1)) s)) := by
    intro Y q V' hV' j hj s a
    have h1 := hV' (2 * j) (by omega)
    have h2 := hV' (2 * j + 1) (by omega)
    rw [feven, geven, θeven, κeven] at h1
    rw [fodd, godd, θodd, κodd, two] at h2
    obtain ⟨k1, k2⟩ := eq_of_flipMaps (u := ![q (2 * j), q (2 * j + 1)]) (V₁ := V' (2 * j + 1)) h1 h2 s a
    exact ⟨k1, k2.symm⟩
  obtain ⟨h, M, q, ch, h0, ⟨Φ⟩, M0, hM, hq, m₁, r₁, p₁⟩ := exists_folded_stack (G := G) (2 * (n + 1)) (B := B) (f := f) (g := g) (θ := θ) (κ := κ) (n := nn)
    (α := fun _ => 1) (V := V) (φ₀ := botPhi (W 0)) (τ₀ := botTau (W 0)) (φ₁ := swapTri) (τ₁ := fun _ => 1) base_isSurf (by
      intro i hi
      obtain ⟨j, -, rfl | rfl⟩ := par hi
      · rw [feven, geven]; decide
      · rw [fodd, godd]; decide) (by
      intro i hi
      obtain ⟨j, -, rfl | rfl⟩ := par hi
      · rw [Beven, feven, geven]; exact (base_flips true).1
      · rw [Bodd, fodd, godd]; exact (base_flips true).2.1) (by
      intro i hi
      obtain ⟨j, -, rfl | rfl⟩ := par hi
      · rw [Beven, Bodd, feven, geven, θeven, κeven, Glue.relab_one]; rfl
      · rw [two, Beven, Bodd, fodd, godd, θodd, κodd, (base_flips (W (j + 1))).2.2.1, (base_flips (W (j + 1))).2.2.2]) (by omega) rfl (by decide) (by
      intro i hi i' hi' e
      obtain ⟨j, hj, rfl | rfl⟩ := par hi <;> obtain ⟨j', hj', rfl | rfl⟩ := par hi' <;>
        simp only [neven, nodd, cell_inj] at e
      · have := congrArg Fin.val e.1
        rw [layv, layv, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hj'] at this
        rw [this]
      · exact absurd e.2 (by decide)
      · exact absurd e.2 (by decide)
      · have := congrArg Fin.val e.1
        rw [layv, layv, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hj'] at this
        rw [this]) (by
      intro t
      obtain ⟨i, c, rfl⟩ := exists_cell t
      have hi := i.2
      rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) c with rfl | rfl
      · exact ⟨2 * i, by omega, by rw [neven, layL]⟩
      · exact ⟨2 * i + 1, by omega, by rw [nodd, layL]⟩)
    (by
      intro i hi
      obtain ⟨j, hj, rfl | rfl⟩ := par hi
      · rw [feven, geven, θeven, κeven, Veven, Vodd, neven, hLw j (Nat.le_of_lt_succ hj)]; exact (flipMaps_layer (u j)).1
      · rw [fodd, godd, θodd, κodd, two, Veven, Vodd, nodd]
        have := (flipMaps_layer (u j)).2
        rw [show upper (u j) = fun s a => Lw (j + 1) (slot (W (j + 1)) s) (a.map (name (W (j + 1)) s)) from funext fun s => funext fun a => hU j s a] at this
        exact this) (by
      rw [Beven, Veven]
      exact respects_top bot hLw (fun j _ => hU j) (fun s a => top s a) (ex _ hL) (ex _ hR)) (by rw [show V 0 = Lw 0 from Veven 0]; exact bot)
    (by rw [Veven]; exact top) (by
      intro Y u' V' hV' hb ht i hi j hj k σ hσ p hp
      let uu : Fin ((n + 1) * 2) → Point (Fin 4) ℝ 2 → Y := fun t => u' (2 * (finProdFinEquiv.symm t).1 + (finProdFinEquiv.symm t).2)
      have huu : ∀ (i : Fin (n + 1)) c, uu (cell i c) = u' (2 * i + c) := fun i c => by
        change u' (2 * (finProdFinEquiv.symm (finProdFinEquiv (i, c))).1 + (finProdFinEquiv.symm (finProdFinEquiv (i, c))).2) = _
        rw [Equiv.symm_apply_apply]
      have hvec : ∀ i : Fin (n + 1), (fun c => uu (cell i c)) = ![u' (2 * i), u' (2 * i + 1)] := fun i => funext fun c => by
        rw [huu]
        rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) c with rfl | rfl <;> rfl
      have un : ∀ i < 2 * (n + 1), uu (nn i) = u' i := fun i hi => by
        obtain ⟨j, hj, rfl | rfl⟩ := par hi
        · rw [neven, huu, layv, Nat.mod_eq_of_lt hj]; rfl
        · rw [nodd, huu, layv, Nat.mod_eq_of_lt hj]; rfl
      have key := respects_folded_iff (R := ℝ) (w := w) (u := uu) |>.2 ⟨fun i j hj s a => by
        rw [hvec, hvec, wsucc, hj]
        exact (steps hV' i i.2 s a).2.trans (steps hV' (i + 1) (hj ▸ j.2) _ _).1, fun i hi s a => by
        rw [hvec, wzero i hi, hi]
        have h1 := (steps hV' 0 (Nat.succ_pos n) s a).1
        have h2 := (steps hV' 0 (Nat.succ_pos n) (botPhi (W 0) s) (a.map (botTau (W 0) s))).1
        exact h1.symm.trans ((hb s a).trans h2), fun i hi => by
        rw [hvec, wsucc]
        have hN : 2 * (i.1 + 1) = 2 * (n + 1) := by rw [hi]
        exact (topN (steps hV' i i.2 · · |>.2)).2 (by rw [hN]; exact ht)⟩
      have := key _ _ _ _ hσ p hp
      rw [un i hi, un j hj] at this
      exact this)
  -- The height can be made `1`.
  have p2 : ∀ s, IsProperMap (Glue.pt base (R := ℝ) (c := 2) s) := fun s => by
    obtain ⟨h1, h2, h3⟩ := Glue.isClosedMap_pt (c := 2) base s
    exact isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨h1, h2, fun y => (h3 y).isCompact⟩
  have m2 : IsMarked (Glue.pt base (R := ℝ) (c := 2)) := base_isSurf.isMarked
    (fun s a s' a' => Glue.isOpen_nbhdSet.1 s s' a a') (by rintro ⟨s, a⟩; exact ⟨s, a, rfl⟩)
  have r2 : Respects ℝ base (Glue.pt base (c := 2)) := fun s k s' σ e a ha => Quot.sound (Relation.EqvGen.rel _ _ (.mk e ha))
  rw [Beven] at r₁
  let v : ℕ → Fin 2 → Point (Fin 4) ℝ 2 → Glue.Space base ℝ 2 := fun j => ![q (2 * j), q (2 * j + 1)]
  have sM := steps hM
  have M0' : M (2 * 0) = Glue.pt base := M0
  have E₁ := exists_folded_thick (Z := Glue.Space base ℝ 2) (n := n) (W := W) ch h0 (V := fun j => M (2 * j)) (v := v)
    (fun j hj s a => (sM j (Nat.lt_succ_of_le hj) s a).1) (fun j hj s a => (sM j (Nat.lt_succ_of_le hj) s a).2) (fun j hj c p => by
      rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) c with rfl | rfl
      · exact (hq (2 * j) (by omega) p).1
      · exact (hq (2 * j + 1) (by omega) p).1) (by rw [M0']; exact m2) (by rw [M0']; exact r2) (by rw [M0']; exact p2)
    m₁ r₁ p₁ (ex _ hL) (ex _ hR)
  rw [M0'] at E₁
  obtain ⟨e₁, ce₁, ce₁'⟩ := E₁
  -- The linear maps.
  have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  let A : ℕ → (ℝ × ℝ ≃ ℝ × ℝ) := wordEquiv W
  have cA : ∀ j, Continuous (A j) ∧ Continuous (A j).symm := by
    intro j
    induction j with
    | zero => exact ⟨continuous_id, continuous_id⟩
    | succ j ih =>
      have hL : ∀ L, Continuous (letterEquiv (R := ℝ) L) ∧ Continuous (letterEquiv (R := ℝ) L).symm := fun L => by
        cases L
        · exact ⟨c1.prodMk (c2.sub c1), c1.prodMk (c2.add c1)⟩
        · exact ⟨(c1.sub c2).prodMk c2, (c1.add c2).prodMk c2⟩
      exact ⟨ih.1.comp (hL (W j)).1, (hL (W j)).2.comp ih.2⟩
  have iA : ∀ j x, (Pillowcase.mk (A j x)).IsCorner ↔ (Pillowcase.mk x).IsCorner := fun j x => by
    obtain ⟨-, -, r3, r4⟩ := word_rel (R := ℝ) W j
    rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
    constructor
    · rintro ⟨i, k, e⟩
      obtain ⟨i', k', e'⟩ := r4 i k
      exact ⟨i', k', by rw [← e', ← e]; exact ((A j).symm_apply_apply x).symm⟩
    · rintro ⟨i, k, rfl⟩
      exact r3 i k
  -- The first surface, drawn in the basis of a layer below it.
  obtain ⟨k, hk⟩ := exists_pillow_draw
  obtain ⟨U, cU, cU', hU', -⟩ := exists_pillow_action (A 1) (cA 1).1 (cA 1).2 (word_rel W 1).1 (word_rel W 1).2.1 (iA 1)
  let k₁ : Glue.Space base ℝ 2 ≃ OpenPillow := k.toEquiv.trans U
  have ck₁ : Continuous k₁ := cU.comp k.continuous
  have ck₁' : Continuous k₁.symm := k.symm.continuous.comp cU'
  have hk₁ : ∀ s (a : Point (Fin 3) ℝ 2), (k₁ (Glue.pt base s a)).1 = Pillowcase.mk (A 1 (draw s a.coord)) := fun s a => hU' _ _ (hk s a)
  have hv : ∀ j < n + 1, ∀ c p p', foot p = foot p' → v j c p = v j c p' := fun j hj c p p' e => by
    rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) c with rfl | rfl
    · exact (hq (2 * j) (by omega) p).2 p' e
    · exact (hq (2 * j + 1) (by omega) p).2 p' e
  have lin : ∀ j ≤ n + 1, ∀ s a, (k₁ (M (2 * j) s a)).1 = Pillowcase.mk (A (j + 1) (draw s a.coord)) := by
    intro j
    induction j with
    | zero => intro _ s a; rw [M0']; exact hk₁ s a
    | succ j ih =>
      intro hj s a
      obtain ⟨t, rfl⟩ := (slot (W (j + 1))).surjective s
      obtain ⟨b, rfl⟩ : ∃ b : Point (Fin 3) ℝ 2, b.map (name (W (j + 1)) t) = a := ⟨_, map_map_inv a _⟩
      rw [← (sM j hj t b).2, upper_drawn (hv j hj) (fun z => (k₁ z).1) (fun x => Pillowcase.mk (A (j + 1) x)) (fun s a =>
        (congrArg (fun z => (k₁ z).1) (sM j hj s a).1).symm.trans (ih (Nat.le_of_succ_le hj) s a))]
      exact (Pillowcase.mk_eq_iff.2 ((word_rel W (j + 1)).1 (pillow_letter (W (j + 1)) t b))).symm
  -- The map for the bottom is a turn, and the one for the top is the map of the word.
  let Q : ℝ × ℝ ≃ ℝ × ℝ := ⟨fun x => (x.2, -x.1), fun x => (-x.2, x.1), fun x => Prod.ext (neg_neg _) rfl, fun x => Prod.ext rfl (neg_neg _)⟩
  have hQ : ∀ {x y : ℝ × ℝ}, PillowRel x y → PillowRel (Q x) (Q y) := fun {x y} h => by
    have := h.linear 0 1 (-1) 0
    push_cast at this
    simpa only [zero_mul, one_mul, zero_add, add_zero, neg_mul] using! this
  have hQ' : ∀ {x y : ℝ × ℝ}, PillowRel x y → PillowRel (Q.symm x) (Q.symm y) := fun {x y} h => by
    have := h.linear 0 (-1) 1 0
    push_cast at this
    simpa only [zero_mul, one_mul, zero_add, add_zero, neg_mul] using! this
  obtain ⟨T₀, cT₀, -, hT₀, x₀, s₀⟩ := exists_pillow_map Q (c2.prodMk c1.neg) (c2.neg.prodMk c1) hQ hQ' fun x => by
    rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
    constructor
    · rintro ⟨i, j, e⟩
      exact ⟨-j, i, Prod.ext (by have := congrArg Prod.snd e; change -x.1 = j at this; push_cast; linarith) (congrArg Prod.fst e)⟩
    · rintro ⟨i, j, rfl⟩
      exact ⟨j, -i, Prod.ext rfl (Int.cast_neg _).symm⟩
  obtain ⟨T₁, cT₁, -, hT₁, x₁, s₁⟩ := exists_pillow_map (A (n + 1 + 1)) (cA _).1 (cA _).2 (word_rel W _).1 (word_rel W _).2.1 (iA _)
  obtain ⟨b1, b2, -, b4⟩ := bottom_draw (R := ℝ) (W 0)
  have E₀ := square_end (ν := Glue.pt base) T₀ hT₀ (botSigma (W 0)) (botPi (W 0)) b1 b2 k₁ fun s a => by
    rw [hk₁, x₀]
    exact Pillowcase.mk_eq_iff.2 (b4 s a)
  have E₂ := square_end (ν := M (2 * (n + 1))) (φ := swapTri) (τ := fun _ => 1) T₁ hT₁ 1 (fun _ => 1) (fun _ => rfl) (fun _ => rfl) k₁ fun s a =>
    (lin (n + 1) le_rfl s a).trans (x₁ _).symm
  obtain ⟨e₂, ce₂, ce₂', -⟩ := exists_folded_isotopy ck₁ ck₁' (g := k₁) ⟨fun _ => Equiv.refl _, continuous_snd, continuous_snd, fun _ => rfl, fun _ => rfl⟩
    (foldOf (Glue.pt base) (botPhi (W 0)) fun s a => a.map (botTau (W 0) s)) (foldOf (M (2 * (n + 1))) swapTri fun _ a => a.map 1)
  obtain ⟨hF, cF⟩ := isFan_square
  obtain ⟨e₃⟩ := exists_fan_bridge pillow_topology.2.2.2 (isFan_square.1.transport T₀ hT₀) (fun i => cT₀.comp (cF i)) (isFan_square.1.transport T₁ hT₁)
    (fun i => cT₁.comp (cF i)) (square_fold.1.transport hT₀ (s₀ (1, 1) (1, -1) fun x => by
      change ((1 : ℤ) : ℝ) * x.2 + ((-1 : ℤ) : ℝ) * -x.1 = _; push_cast; ring))
    (square_fold.1.transport hT₁ (s₁ (1, 1) (bridgeSlope w) (wordEquiv_slope W (n + 1 + 1) (1, 1)))) E₀ E₂
  exact ⟨((Φ.trans ⟨e₁, ce₁, ce₁'⟩).trans ⟨e₂, ce₂, ce₂'⟩).trans e₃⟩

end QOU.Core.LayeredGluing
