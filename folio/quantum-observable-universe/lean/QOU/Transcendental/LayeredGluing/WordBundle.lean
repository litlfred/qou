import QOU.Transcendental.LayeredGluing.PillowDraw
import QOU.Transcendental.SimplexGluing.ClosedStack
import QOU.Transcendental.SimplexGluing.PillowAction

set_option backward.isDefEq.respectTransparency false

/-!
# LayeredGluing: the layered triangulation of a cyclic word triangulates a bundle over the circle

* `word_bundle`: let `w` be a cyclic word with both letters. The glued space of its layered triangulation is the mapping torus of the homeomorphism of
  the pillowcase without its corners, a sphere with four punctures, on which the linear map `wordEquiv w` acts. This map is the product
  of the matrices of the letters: `true` stands for `(x, y) ↦ (x - y, y)`, and `false` for `(x, y) ↦ (x, y - x)`.

**Why.** The layers are the flips of a sequence of triangulations of the fibre, so the glued space is a part `0 ≤ s ≤ h z` of the fibre times `ℝ`, with its
top glued to its bottom by a homeomorphism `ψ` (`exists_closed_stack`). It takes the last triangulation to the first one. If the first one is
drawn by straight triangles in the basis `a`, `b`, then each of the following ones is drawn by straight triangles in the basis of
its layer (`upper_drawn`, `pillow_letter`), and so `ψ` is the inverse of the linear map. The height `h` is zero only on the edges of the slopes `a`
and `b`. Such an edge keeps its slope until the letter comes that flips this slope next, and then it is the edge of a flip. So
one period later the height is positive, and `exists_mappingTorus` applies.

Archimedean step: T3 `word_bundle`

-- Ref: [gueritaud2006] F. Guéritaud, On canonical triangulations of once-punctured torus bundles and two-bridge link complements,
--   Geom. Topol. 10 (2006) 1239-1284, §3 (the layered triangulation) and the appendix by D. Futer (the sphere with four punctures).
-/

set_option autoImplicit false

namespace QOU.Core.LayeredGluing

open SimplexGluing SimplexGluing.Point ClosedProduct QOU.Observations.MappingTori

/-- A sequence with two terms for each layer. -/
def alt {α : Type*} (x y : ℕ → α) (i : ℕ) : α := if i % 2 = 0 then x (i / 2) else y (i / 2)

/-- The layer `i` of a cyclic word. -/
def lay (n i : ℕ) : Fin (n + 1) := Fin.ofNat (n + 1) i

set_option maxHeartbeats 1000000 in
/-- **The layered triangulation of a cyclic word with both letters triangulates the bundle over the circle** with the fibre a sphere with four punctures and
with the linear map of the word as its monodromy. -/
theorem word_bundle {n : ℕ} {w : Fin (n + 1) → Bool} (hR : ∃ i, w i = true) (hL : ∃ i, w i = false) :
    ∃ T : OpenPillow ≃ₜ OpenPillow, (∀ z x, z.1 = Pillowcase.mk x → (T z).1 = Pillowcase.mk (wordEquiv (fun i => w (lay n i)) (n + 1) x)) ∧
      Nonempty (Glue.Space (Glue.ofGluing (layered (finRotate (n + 1)) w)) ℝ 2 ≃ₜ MappingTorus T fun t : ℝ => t + 1) := by
  let G := Glue.ofGluing (layered (finRotate (n + 1)) w)
  let w' : ℕ → Bool := fun i => w (lay n i)
  have e0 : ∀ {α : Type} (x y : ℕ → α) j, alt x y (2 * j) = x j := fun x y j => by
    rw [alt, if_pos (Nat.mul_mod_right 2 j), Nat.mul_div_cancel_left j two_pos]
  have e1 : ∀ {α : Type} (x y : ℕ → α) j, alt x y (2 * j + 1) = y j := fun x y j => by
    rw [alt, if_neg (by omega), show (2 * j + 1) / 2 = j by omega]
  have layv : ∀ i, (lay n i).1 = i % (n + 1) := fun _ => rfl
  have layS : ∀ i, finRotate (n + 1) (lay n i) = lay n (i + 1) := fun i => by
    refine Fin.ext ?_
    rw [finRotate_apply, Fin.val_add, layv, layv, Nat.add_mod i 1 (n + 1)]
    rfl
  have layL : ∀ i : Fin (n + 1), lay n i = i := fun i => Fin.ext (Nat.mod_eq_of_lt i.2)
  have layN : lay n (n + 1) = lay n 0 := Fin.ext ((Nat.mod_self _).trans (Nat.zero_mod _).symm)
  have par : ∀ {i}, i < 2 * (n + 1) → ∃ j < n + 1, i = 2 * j ∨ i = 2 * j + 1 := fun {i} hi => ⟨i / 2, by omega, by omega⟩
  -- The tetrahedra of the layers in the glued space.
  let u : ℕ → Fin 2 → Point (Fin 4) ℝ 2 → Glue.Space G ℝ 2 := fun i c => Glue.pt G (cell (lay n i) c)
  have su : ∀ i, Stacked (w' i) (u i) (u (i + 1)) := fun i => by
    have := (respects_layered_iff (R := ℝ) (σ := finRotate (n + 1)) (w := w) (u := fun t => Glue.pt G t)).1 (fun t k t' τ h p hp => Quot.sound (Relation.EqvGen.rel _ _ (.mk h hp))) (lay n i)
    rw [layS] at this
    exact this
  -- The sequence of the flips.
  let B : ℕ → Glue (Fin 4) (Fin 3) := alt (fun _ => base) fun _ => base.flip 0 1
  let f : ℕ → Fin 4 := alt (fun _ => 0) fun _ => 2
  let g : ℕ → Fin 4 := alt (fun _ => 1) fun _ => 3
  let θ : ℕ → Equiv.Perm (Fin 4) := alt (fun _ => 1) fun j => slot (w' j)
  let κ : ℕ → Fin 4 → Equiv.Perm (Fin 3) := alt (fun _ _ => 1) fun j => name (w' j)
  let nn : ℕ → Fin ((n + 1) * 2) := alt (fun j => cell (lay n j) 0) fun j => cell (lay n j) 1
  let V : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Glue.Space G ℝ 2 := alt (fun j => lower (u j)) fun j => middle (u j)
  have Beven : ∀ j, B (2 * j) = base := fun j => e0 _ _ j
  have Bodd : ∀ j, B (2 * j + 1) = base.flip 0 1 := fun j => e1 _ _ j
  have feven : ∀ j, f (2 * j) = 0 := fun j => e0 _ _ j
  have fodd : ∀ j, f (2 * j + 1) = 2 := fun j => e1 _ _ j
  have geven : ∀ j, g (2 * j) = 1 := fun j => e0 _ _ j
  have godd : ∀ j, g (2 * j + 1) = 3 := fun j => e1 _ _ j
  have θeven : ∀ j, θ (2 * j) = 1 := fun j => e0 _ _ j
  have θodd : ∀ j, θ (2 * j + 1) = slot (w' j) := fun j => e1 _ _ j
  have κeven : ∀ j, κ (2 * j) = fun _ => 1 := fun j => e0 _ _ j
  have κodd : ∀ j, κ (2 * j + 1) = name (w' j) := fun j => e1 _ _ j
  have neven : ∀ j, nn (2 * j) = cell (lay n j) 0 := fun j => e0 _ _ j
  have nodd : ∀ j, nn (2 * j + 1) = cell (lay n j) 1 := fun j => e1 _ _ j
  have Veven : ∀ j, V (2 * j) = lower (u j) := fun j => e0 _ _ j
  have Vodd : ∀ j, V (2 * j + 1) = middle (u j) := fun j => e1 _ _ j
  have two : ∀ j, 2 * j + 1 + 1 = 2 * (j + 1) := fun j => by ring
  have ex : ∀ L, (∃ i, w i = L) → ∃ i < n + 1, w' i = L := fun L ⟨i, hi⟩ => ⟨i, i.2, by rw [← hi]; exact congrArg w (layL i)⟩
  have rb : Respects ℝ base (lower (u (n + 1))) := respects_base (fun i _ => su i) (ex _ hL) (ex _ hR)
  -- The maps of a sequence of flips, layer by layer.
  have steps : ∀ {Y : Type} {q : ℕ → Point (Fin 4) ℝ 2 → Y} {V' : ℕ → Fin 4 → Point (Fin 3) ℝ 2 → Y},
      (∀ i < 2 * (n + 1), FlipMaps (f i) (g i) (q i) (V' i) (fun s a => V' (i + 1) (θ i s) (a.map (κ i s)))) → ∀ j < n + 1, ∀ s a,
        V' (2 * j) s a = lower ![q (2 * j), q (2 * j + 1)] s a ∧
        upper ![q (2 * j), q (2 * j + 1)] s a = V' (2 * (j + 1)) (slot (w' j) s) (a.map (name (w' j) s)) := by
    intro Y q V' hV' j hj s a
    have h1 := hV' (2 * j) (by omega)
    have h2 := hV' (2 * j + 1) (by omega)
    rw [feven, geven, θeven, κeven] at h1
    rw [fodd, godd, θodd, κodd, two] at h2
    obtain ⟨k1, k2⟩ := eq_of_flipMaps (u := ![q (2 * j), q (2 * j + 1)]) (V₁ := V' (2 * j + 1)) h1 h2 s a
    exact ⟨k1, k2.symm⟩
  obtain ⟨h, ψ, M, q, ch, h0, ⟨Φ⟩, M0, hψ, hM, hq⟩ := exists_closed_stack (G := G) (2 * (n + 1)) (B := B) (f := f) (g := g) (θ := θ) (κ := κ) (n := nn)
    (α := fun _ => 1) (V := V) base_isSurf (by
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
      · rw [two, Beven, Bodd, fodd, godd, θodd, κodd, (base_flips (w' j)).2.2.1, (base_flips (w' j)).2.2.2]) (Beven _) (by omega) rfl (by decide) (by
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
      obtain ⟨j, -, rfl | rfl⟩ := par hi
      · rw [feven, geven, θeven, κeven, Veven, Vodd, neven]; exact (flipMaps_layer (u j)).1
      · rw [fodd, godd, θodd, κodd, two, Veven, Vodd, nodd]
        have := (flipMaps_layer (u j)).2
        rw [show upper (u j) = fun s a => lower (u (j + 1)) (slot (w' j) s) (a.map (name (w' j) s)) from funext fun s => funext fun a => su j s a] at this
        exact this) (by rw [Beven, Veven]; exact rb) (by
      intro s a
      rw [Veven, show V 0 = lower (u 0) from Veven 0]
      change Glue.pt G (cell (lay n (n + 1)) _) _ = _
      rw [layN]; rfl) (by
      intro Y u' V' hV' hN i hi j hj k σ hσ p hp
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
      have key := respects_layered_iff (R := ℝ) (σ := finRotate (n + 1)) (w := w) (u := uu) |>.2 fun i s a => by
        rw [hvec, hvec]
        have hl : lay n i = i := layL i
        have h1 := (steps hV' i i.2 s a).2
        have hw : w' i = w i := congrArg w hl
        rw [hw] at h1
        refine h1.trans ?_
        have hr : finRotate (n + 1) i = lay n (i + 1) := by rw [← layS, hl]
        rw [hr, layv]
        rcases Nat.lt_or_ge (i.1 + 1) (n + 1) with hlt | hge
        · rw [Nat.mod_eq_of_lt hlt]
          exact (steps hV' _ hlt _ _).1
        · obtain h2 : i.1 + 1 = n + 1 := le_antisymm i.2 hge
          rw [h2, Nat.mod_self, hN]
          exact (steps hV' 0 (Nat.succ_pos n) _ _).1
      have := key _ _ _ _ hσ p hp
      rw [un i hi, un j hj] at this
      exact this)
  -- The triangulations of the fibre are linear.
  obtain ⟨k, hk⟩ := exists_pillow_draw
  let v : ℕ → Fin 2 → Point (Fin 4) ℝ 2 → Glue.Space base ℝ 2 := fun j => ![q (2 * j), q (2 * j + 1)]
  have hv : ∀ j < n + 1, ∀ c p p', foot p = foot p' → v j c p = v j c p' := fun j hj c p p' e => by
    rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) c with rfl | rfl
    · exact (hq (2 * j) (by omega) p).2 p' e
    · exact (hq (2 * j + 1) (by omega) p).2 p' e
  have sM := steps hM
  let A : ℕ → (ℝ × ℝ ≃ ℝ × ℝ) := wordEquiv w'
  have lin : ∀ j ≤ n + 1, ∀ s a, (k (M (2 * j) s a)).1 = Pillowcase.mk (A j (draw s a.coord)) := by
    intro j
    induction j with
    | zero => intro _ s a; rw [show M (2 * 0) = Glue.pt base from M0]; exact hk s a
    | succ j ih =>
      intro hj s a
      obtain ⟨t, rfl⟩ := (slot (w' j)).surjective s
      have ha : a = (a.map (name (w' j) t)⁻¹).map (name (w' j) t) :=
        Point.ext (funext fun i => congrArg a.coord ((name (w' j) t).apply_symm_apply i).symm)
      generalize a.map (name (w' j) t)⁻¹ = b at ha
      subst ha
      rw [← (sM j hj t b).2, upper_drawn (hv j hj) (fun z => (k z).1) (fun x => Pillowcase.mk (A j x)) (fun s a =>
        (congrArg (fun z => (k z).1) (sM j hj s a).1).symm.trans (ih (Nat.le_of_succ_le hj) s a))]
      exact (Pillowcase.mk_eq_iff.2 ((word_rel w' j).1 (pillow_letter (w' j) t b))).symm
  -- The linear map of the word acts on the pillowcase.
  have cA : ∀ j, Continuous (A j) ∧ Continuous (A j).symm := by
    intro j
    have c1 : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
    have c2 : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
    induction j with
    | zero => exact ⟨continuous_id, continuous_id⟩
    | succ j ih =>
      have hL : ∀ L, Continuous (letterEquiv (R := ℝ) L) ∧ Continuous (letterEquiv (R := ℝ) L).symm := fun L => by
        cases L
        · exact ⟨c1.prodMk (c2.sub c1), c1.prodMk (c2.add c1)⟩
        · exact ⟨(c1.sub c2).prodMk c2, (c1.add c2).prodMk c2⟩
      exact ⟨ih.1.comp (hL (w' j)).1, (hL (w' j)).2.comp ih.2⟩
  obtain ⟨r1, r2, r3, r4⟩ := word_rel (R := ℝ) w' (n + 1)
  obtain ⟨T, cT, cT', hT, -⟩ := exists_pillow_action (A (n + 1)) (cA _).1 (cA _).2 r1 r2 fun x => by
    rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
    constructor
    · rintro ⟨i, j, e⟩
      obtain ⟨i', j', e'⟩ := r4 i j
      exact ⟨i', j', by rw [← e', ← e]; exact ((A (n + 1)).symm_apply_apply x).symm⟩
    · rintro ⟨i, j, rfl⟩
      exact r3 i j
  let T' : OpenPillow ≃ₜ OpenPillow := ⟨T, cT, cT'⟩
  have surj : ∀ y : Glue.Space base ℝ 2, ∃ s a, Glue.pt base s a = y := fun y => by
    obtain ⟨⟨s, a⟩, e⟩ := Quot.exists_rep y
    exact ⟨s, a, e⟩
  have hTψ : ∀ z, T (k (ψ z)) = k z := fun z => by
    obtain ⟨s, a, e⟩ := surj (ψ z)
    have hz : z = M (2 * (n + 1)) s a := ψ.injective (e.symm.trans (hψ s a).symm)
    rw [← e]
    refine Subtype.ext ((hT _ _ (hk s a)).trans ?_)
    rw [hz]
    exact (lin (n + 1) le_rfl s a).symm
  -- The height is positive after one period.
  have pos0 : ∀ j < n + 1, ∀ s (a : Point (Fin 3) ℝ 2), a.coord 0 ≠ 0 → a.coord 1 ≠ 0 → 0 < h (M (2 * j) s a) := by
    intro j hj s a a0 a1
    rw [(sM j hj s a).1]
    refine (thick_pos a0 a1 s).trans_le ?_
    change _ ≤ h (v j (half s) _)
    rcases (by decide : ∀ c : Fin 2, c = 0 ∨ c = 1) (half s) with e | e <;> rw [e]
    · exact (hq (2 * j) (by omega) _).1
    · exact (hq (2 * j + 1) (by omega) _).1
  have pos : ∀ z, 0 < h z ∨ 0 < h (ψ z) := by
    intro z
    obtain ⟨s, a, e⟩ := surj z
    have e : M 0 s a = z := (congrFun (congrFun M0 s) a).trans e
    by_cases hc : a.coord 0 ≠ 0 ∧ a.coord 1 ≠ 0
    · exact .inl (e ▸ pos0 0 (Nat.succ_pos n) s a hc.1 hc.2)
    obtain ⟨i, hi, ha⟩ : ∃ i : Fin 3, i ≠ 2 ∧ a.coord i = 0 := by
      by_cases a0 : a.coord 0 = 0
      · exact ⟨0, by decide, a0⟩
      · exact ⟨1, by decide, not_not.1 fun a1 => hc ⟨a0, a1⟩⟩
    have key : ∀ j ≤ n + 1, (0 < h z ∨ 0 < h (ψ z)) ∨ ((∀ j' < j, slope s i ≠ flipped (w' j')) ∧
        ∃ s' a' i', M (2 * j) s' a' = z ∧ i' ≠ 2 ∧ a'.coord i' = 0 ∧ slope s' i' = slope s i) := by
      intro j
      induction j with
      | zero => exact fun _ => .inr ⟨fun j hj => absurd hj (Nat.not_lt_zero j), s, a, i, e, hi, ha, rfl⟩
      | succ j ih =>
        intro hj
        rcases ih (Nat.le_of_succ_le hj) with h' | ⟨hf, s', a', i', e', hi', ha', hs'⟩
        · exact .inl h'
        obtain ⟨t, b, hb, ⟨-, b0, b1⟩ | ⟨h1, i'', h2, h3, h4⟩⟩ := carry (fun s a => (sM j hj s a).2) hi' ha'
        · refine .inl ?_
          rw [← (sM j hj _ _).1, e'] at hb
          rcases Nat.lt_or_ge (j + 1) (n + 1) with hlt | hge
          · exact .inl (hb ▸ pos0 _ hlt t b b0 b1)
          · obtain h2 : j + 1 = n + 1 := le_antisymm hj hge
            rw [h2] at hb
            refine .inr ?_
            rw [← hb, hψ]
            have := pos0 0 (Nat.succ_pos n) t b b0 b1
            rwa [show M (2 * 0) = Glue.pt (B 0) from M0] at this
        · rw [← (sM j hj _ _).1, e'] at hb
          refine .inr ⟨fun j' hj' => ?_, t, b, i'', hb, h2, h3, h4.trans hs'⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hj' with hj' | rfl
          · exact hf j' hj'
          · rw [← hs']; exact h1
    rcases key (n + 1) le_rfl with h' | ⟨hf, -⟩
    · exact h'
    obtain ⟨L, hL'⟩ : ∃ L, slope s i = flipped L := (by decide : ∀ s i, i ≠ 2 → ∃ L, slope s i = flipped L) s i hi
    obtain ⟨j, hj, hw⟩ := ex L (by cases L; exacts [hL, hR])
    exact absurd (hw.symm ▸ hL') (hf j hj)
  obtain ⟨Ψ⟩ := exists_mappingTorus ψ ch h0 (N := 2) fun z => by
    rcases pos z with h' | h'
    · exact ⟨0, two_pos, h'⟩
    · exact ⟨1, one_lt_two, by rw [pow_one]; exact h'⟩
  -- The two mapping tori.
  have g1 : ∀ x y, MappingTorusRel ψ (fun t : ℝ => t - 1) x y → (Quot.mk (MappingTorusRel T' fun t : ℝ => t + 1) (k x.1, x.2)) =
      Quot.mk _ (k y.1, y.2) := by
    rintro x y rfl
    refine (Quot.sound ?_).symm
    change (k x.1, x.2) = (T (k (ψ x.1)), x.2 - 1 + 1)
    rw [hTψ, sub_add_cancel]
  have g2 : ∀ x y, MappingTorusRel T' (fun t : ℝ => t + 1) x y → (Quot.mk (MappingTorusRel ψ fun t : ℝ => t - 1) (k.symm x.1, x.2)) =
      Quot.mk _ (k.symm y.1, y.2) := by
    rintro x y rfl
    refine (Quot.sound ?_).symm
    change (k.symm x.1, x.2) = (ψ (k.symm (T x.1)), x.2 + 1 - 1)
    rw [add_sub_cancel_right]
    refine Prod.ext (k.injective (T.injective ?_)) rfl
    rw [hTψ, k.apply_symm_apply, k.apply_symm_apply]
  let Ω : MappingTorus ψ (fun t : ℝ => t - 1) ≃ₜ MappingTorus T' fun t : ℝ => t + 1 :=
    { toFun := Quot.lift (fun x => Quot.mk _ (k x.1, x.2)) g1
      invFun := Quot.lift (fun x => Quot.mk _ (k.symm x.1, x.2)) g2
      left_inv := by
        intro x
        obtain ⟨x, rfl⟩ := Quot.exists_rep x
        exact congrArg (Quot.mk _) (Prod.ext (k.symm_apply_apply x.1) rfl)
      right_inv := by
        intro x
        obtain ⟨x, rfl⟩ := Quot.exists_rep x
        exact congrArg (Quot.mk _) (Prod.ext (k.apply_symm_apply x.1) rfl)
      continuous_toFun := continuous_quot_lift _ (continuous_quot_mk.comp ((k.continuous.comp continuous_fst).prodMk continuous_snd))
      continuous_invFun := continuous_quot_lift _ (continuous_quot_mk.comp ((k.symm.continuous.comp continuous_fst).prodMk continuous_snd)) }
  exact ⟨T', hT, ⟨(Φ.trans Ψ).trans Ω⟩⟩

end QOU.Core.LayeredGluing
