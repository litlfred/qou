import QOU.Core.Band
import QOU.Core.EndStrip
import QOU.Transcendental.SimplexGluing.InequalityPieces
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FunProp
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: the band at a folded end

`Z` is glued from the four rectangles `EndTile s`, and it is folded by `G s d ↦ G (s + 2) d`: the rectangles 0 and 2
are exchanged, and so are 1 and 3.

* `exists_end_band`: the rectangles 0 and 2, with collars in the rectangles 1 and 3, form a closed band `κ` in `Z`.
  This band, the rest `C` and the map `k` that collapses the inner half of the band satisfy the hypotheses of
  `exists_zip_band`. In the picture by the maps `T s`, the map `k` takes the point `d` of the rectangle 1 to `d`, and
  the point `d` of the rectangle 3 to its mirror image.

Archimedean step: T3 `exists_end_band`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

set_option maxHeartbeats 1600000 in
/-- **The band at a folded end.** -/
theorem exists_end_band {Z : Type*} [TopologicalSpace Z] {G : Fin 4 → ℝ × ℝ → Z}
    (cG : ∀ s, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => G s d)
    (hG : ∀ s, IsClosedMap fun d : {d : ℝ × ℝ // EndTile s d} => G s d) (hcov : ∀ z, ∃ s d, EndTile s d ∧ G s d = z)
    (hglue : ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') → G s d = G s' d')
    (hinj : ∀ s d s' d', EndTile s d → EndTile s' d' → G s d = G s' d' →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d))
    {T : Fin 4 → ℝ × ℝ → ℝ × ℝ}
    (T1 : ∀ d, T 1 d = (d.1 + max (d.2 / 4 - d.1) 0 / 2 - max (d.2 / 4 - (1 - d.1)) 0 / 2,
      d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2))
    (T3 : ∀ d, T 3 d = (d.1, -(d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2)))
    (T0 : ∀ d, T 0 d = (max (d.1 - 1) 0 + d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 + d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8))
    (T2 : ∀ d, T 2 d = (max (d.1 - 1) 0 - d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 - d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8)) :
    ∃ (κ : Band (fun j : {m : ℝ // 0 < m ∧ m < 2} => |j.1 - 1|) → Z) (C : Set Z) (k : Z → Z),
      IsClosedEmbedding κ ∧ IsClosed C ∧ (∀ z, z ∈ C ∨ z ∈ range κ) ∧ (∀ y, κ y ∈ C → |y.1.1| = 2) ∧
      (∀ z ∈ C, k z = z) ∧
      (∀ y y', y'.1.2 = y.1.2 → (0 ≤ y.1.1 → 1 ≤ y.1.1 ∧ y'.1.1 = 2 * (y.1.1 - 1)) →
        (y.1.1 ≤ 0 → y.1.1 ≤ -1 ∧ y'.1.1 = 2 * (y.1.1 + 1)) → k (κ y) = κ y') ∧
      (∀ y y', y'.1.2 = y.1.2 → y'.1.1 = -y.1.1 → |y.1.1| ≤ 1 →
        ∃ s d, EndTile s d ∧ G s d = κ y ∧ G (s + 2) d = κ y') ∧
      (∀ z z', (∃ s d, EndTile s d ∧ G s d = z ∧ G (s + 2) d = z') →
        ((∀ y, κ y = z → 1 ≤ |y.1.1|) ∧ ∀ y, κ y = z' → 1 ≤ |y.1.1|) ∨
        ∃ y y', y'.1.2 = y.1.2 ∧ y'.1.1 = -y.1.1 ∧ |y.1.1| ≤ 1 ∧ κ y = z ∧ κ y' = z') ∧
      (∀ z, (∀ y, κ y = z → |y.1.2.1 - 1| ≠ 0) ↔ ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ z) ∧
      (∀ s d, s = 0 ∨ s = 2 → EndTile s d → (∀ y, κ y = G s d → 1 ≤ |y.1.1|) → d.2 = 1) ∧
      ∀ s d, s = 1 ∨ s = 3 → EndTile s d → (∀ y, κ y = G s d → 1 ≤ |y.1.1|) ∧
        ∃ s' d', EndTile s' d' ∧ (s' = 0 ∨ s' = 2 → d'.1 ≠ 1) ∧ k (G s d) = G s' d' ∧
          (T s' d').2 = (if s = 1 then d.2 else -d.2) ∧ ∃ n : ℤ, (T s' d').1 = d.1 + n := by
  let J := {m : ℝ // 0 < m ∧ m < 2}
  let δ : J → ℝ := fun j => |j.1 - 1|
  have bX : ∀ y : Band δ, -2 ≤ y.1.1 ∧ y.1.1 ≤ 2 := fun y => abs_le.1 y.2.1
  have b1 : ∀ y : Band δ, y.1.2.1 = 1 → -1 < y.1.1 ∧ y.1.1 < 1 := fun y h =>
    abs_lt.1 (y.2.2 (by change |y.1.2.1 - 1| = 0; rw [h, sub_self, abs_zero]))
  -- A point with parameters is a point of the band.
  have mk : ∀ {X m : ℝ} {s : Fin 4} {a b : ℝ}, EndTile s (a, b) → EndStrip X m s a b → -2 ≤ X ∧ X ≤ 2 →
      0 < m ∧ m < 2 → ∃ y : Band δ, y.1.1 = X ∧ y.1.2.1 = m := by
    intro X m s a b ht h hX hm
    refine ⟨⟨(X, ⟨m, hm⟩), abs_le.2 hX, fun h1 => ?_⟩, rfl, rfl⟩
    have h1 : m = 1 := sub_eq_zero.1 (abs_eq_zero.1 h1)
    dsimp only
    rcases h with ⟨rfl, k1, k2, k3⟩ | ⟨rfl, k1, k2, k3⟩ | ⟨rfl, k1, -⟩ | ⟨rfl, k1, -⟩ | ⟨rfl, k1, -⟩
    · obtain ⟨-, -, h2⟩ := (endTile_even (.inl rfl)).1 ht
      have := h2 (k2.trans h1)
      exact abs_lt.2 ⟨by linarith, by linarith⟩
    · obtain ⟨-, -, h2⟩ := (endTile_even (.inr rfl)).1 ht
      have := h2 (k2.trans h1)
      exact abs_lt.2 ⟨by linarith, by linarith⟩
    all_goals exact absurd h1 (by first | exact k1.ne | exact k1.ne')
  -- Every point of the band is a point of a rectangle.
  have two : ∀ y : Band δ, y.1.1 ≤ -1 ∨ (-1 ≤ y.1.1 ∧ y.1.1 ≤ 0) ∨ (0 ≤ y.1.1 ∧ y.1.1 ≤ 1) ∨ 1 ≤ y.1.1 := fun y => by
    rcases le_total y.1.1 0 with h | h
    · rcases le_total y.1.1 (-1) with h' | h'
      · exact .inl h'
      · exact .inr (.inl ⟨h', h⟩)
    · rcases le_total y.1.1 1 with h' | h'
      · exact .inr (.inr (.inl ⟨h, h'⟩))
      · exact .inr (.inr (.inr h'))
  have q0 : ∀ y : Band δ, -1 ≤ y.1.1 ∧ y.1.1 ≤ 0 → EndTile 0 (y.1.2.1, -y.1.1) ∧
      EndStrip y.1.1 y.1.2.1 0 y.1.2.1 (-y.1.1) := fun y h =>
    ⟨(endTile_even (.inl rfl)).2 ⟨y.1.2.2, ⟨by linarith [h.2], by linarith [h.1]⟩, fun e => by linarith [(b1 y e).1]⟩,
      .inl ⟨rfl, h.2, rfl, rfl⟩⟩
  have q2 : ∀ y : Band δ, 0 ≤ y.1.1 ∧ y.1.1 ≤ 1 → EndTile 2 (y.1.2.1, y.1.1) ∧
      EndStrip y.1.1 y.1.2.1 2 y.1.2.1 y.1.1 := fun y h =>
    ⟨(endTile_even (.inr rfl)).2 ⟨y.1.2.2, h, fun e => (b1 y e).2⟩, .inr (.inl ⟨rfl, h.1, rfl, rfl⟩)⟩
  have le1 : ∀ {x y : ℝ}, x ≤ 1 → 0 ≤ y → x * y ≤ y := fun h h' => mul_le_of_le_one_left h' h
  have q1 : ∀ y : Band δ, y.1.1 ≤ -1 → y.1.2.1 ≤ 1 → EndTile 1 ((-y.1.1 - 1) * (1 - y.1.2.1) / 4, 1 - y.1.2.1) ∧
      EndStrip y.1.1 y.1.2.1 1 ((-y.1.1 - 1) * (1 - y.1.2.1) / 4) (1 - y.1.2.1) := fun y h h' => by
    have h1 : y.1.2.1 < 1 := lt_of_le_of_ne h' fun e => by linarith [(b1 y e).1]
    have h2 := le1 (x := -y.1.1 - 1) (y := 1 - y.1.2.1) (by linarith [(bX y).1]) (by linarith)
    have h3 := mul_nonneg (by linarith : 0 ≤ -y.1.1 - 1) (by linarith : 0 ≤ 1 - y.1.2.1)
    have h4 := y.1.2.2.1
    exact ⟨(endTile_odd (.inl rfl)).2 ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, fun e => by linarith⟩,
      .inr (.inr (.inl ⟨rfl, h1, rfl, .inl ⟨h, by ring⟩⟩))⟩
  have q1' : ∀ y : Band δ, 1 ≤ y.1.1 → y.1.2.1 ≤ 1 → EndTile 1 (1 - (y.1.1 - 1) * (1 - y.1.2.1) / 4, 1 - y.1.2.1) ∧
      EndStrip y.1.1 y.1.2.1 1 (1 - (y.1.1 - 1) * (1 - y.1.2.1) / 4) (1 - y.1.2.1) := fun y h h' => by
    have h1 : y.1.2.1 < 1 := lt_of_le_of_ne h' fun e => by linarith [(b1 y e).2]
    have h2 := le1 (x := y.1.1 - 1) (y := 1 - y.1.2.1) (by linarith [(bX y).2]) (by linarith)
    have h3 := mul_nonneg (by linarith : 0 ≤ y.1.1 - 1) (by linarith : 0 ≤ 1 - y.1.2.1)
    have h4 := y.1.2.2.1
    exact ⟨(endTile_odd (.inl rfl)).2 ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, fun e => by linarith⟩,
      .inr (.inr (.inl ⟨rfl, h1, rfl, .inr ⟨h, by ring⟩⟩))⟩
  have pos : ∀ {x : ℝ}, 0 < x → x < 1 → 0 < min x (1 - x) := fun h h' => lt_min h (sub_pos.2 h')
  have half : ∀ x : ℝ, min x (1 - x) ≤ 1 / 2 := fun x => by
    rcases le_total x (1 / 2) with h | h
    · exact (min_le_left _ _).trans h
    · exact (min_le_right _ _).trans (by linarith)
  have q4 : ∀ (y : Band δ) (s : Fin 4) (x : ℝ), s = 1 ∨ s = 3 → 1 ≤ y.1.2.1 → y.1.2.1 ≠ 1 → 0 ≤ x → x ≤ 1 →
      EndTile s (y.1.2.1 - 1, x * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 4) := fun y s x hs h h' h3 h4 => by
    have h1 := lt_of_le_of_ne h h'.symm
    have h2 := y.1.2.2.2
    have h5 := pos (x := y.1.2.1 - 1) (by linarith) (by linarith)
    have h6 := le1 h4 h5.le
    have h7 := mul_nonneg h3 h5.le
    have h8 := half (y.1.2.1 - 1)
    exact (endTile_odd hs).2 ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩,
      fun _ => ⟨by linarith, by linarith⟩⟩
  have q3 : ∀ y : Band δ, y.1.1 ≤ -1 → 1 ≤ y.1.2.1 →
      EndTile 1 (y.1.2.1 - 1, (-y.1.1 - 1) * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 4) ∧
      EndStrip y.1.1 y.1.2.1 1 (y.1.2.1 - 1)
        ((-y.1.1 - 1) * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 4) := fun y h h' => by
    have h1 : y.1.2.1 ≠ 1 := fun e => by linarith [(b1 y e).1]
    exact ⟨q4 y 1 _ (.inl rfl) h' h1 (by linarith) (by linarith [(bX y).1]),
      .inr (.inr (.inr (.inl ⟨rfl, lt_of_le_of_ne h' h1.symm, rfl, h, by ring⟩)))⟩
  have q3' : ∀ y : Band δ, 1 ≤ y.1.1 → 1 ≤ y.1.2.1 →
      EndTile 3 (y.1.2.1 - 1, (y.1.1 - 1) * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 4) ∧
      EndStrip y.1.1 y.1.2.1 3 (y.1.2.1 - 1)
        ((y.1.1 - 1) * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 4) := fun y h h' => by
    have h1 : y.1.2.1 ≠ 1 := fun e => by linarith [(b1 y e).2]
    exact ⟨q4 y 3 _ (.inr rfl) h' h1 (by linarith) (by linarith [(bX y).2]),
      .inr (.inr (.inr (.inr ⟨rfl, lt_of_le_of_ne h' h1.symm, rfl, h, by ring⟩)))⟩
  have ex : ∀ y : Band δ, ∃ s a b, EndTile s (a, b) ∧ EndStrip y.1.1 y.1.2.1 s a b := fun y => by
    rcases two y with h | h | h | h
    · rcases le_total y.1.2.1 1 with h' | h'
      · exact ⟨_, _, _, q1 y h h'⟩
      · exact ⟨_, _, _, q3 y h h'⟩
    · exact ⟨_, _, _, q0 y h⟩
    · exact ⟨_, _, _, q2 y h⟩
    · rcases le_total y.1.2.1 1 with h' | h'
      · exact ⟨_, _, _, q1' y h h'⟩
      · exact ⟨_, _, _, q3' y h h'⟩
  choose sκ aκ bκ tκ eκ using ex
  let κ : Band δ → Z := fun y => G (sκ y) (aκ y, bκ y)
  have κG : ∀ {y : Band δ} {s a b}, EndTile s (a, b) → EndStrip y.1.1 y.1.2.1 s a b → κ y = G s (a, b) := by
    intro y s a b ht h
    rcases (eκ y).eq_or_glue h (tκ y) ht with e | e | e
    · exact congrArg (fun x : Fin 4 × ℝ × ℝ => G x.1 x.2) e
    · exact hglue _ _ _ _ (tκ y) ht e
    · exact (hglue _ _ _ _ ht (tκ y) e).symm
  have Gκ : ∀ {y : Band δ} {s a b}, EndTile s (a, b) → κ y = G s (a, b) → EndStrip y.1.1 y.1.2.1 s a b := by
    intro y s a b ht h
    rcases hinj _ _ _ _ (tκ y) ht h with e | e
    · have := eκ y
      rw [Prod.ext_iff, Prod.ext_iff] at e
      obtain ⟨e1, e2, e3⟩ := e
      dsimp only at e1 e2 e3
      rwa [e1, e2, e3] at this
    · exact (eκ y).glue y.1.2.2 (bX y) (tκ y) ht e
  have yext : ∀ {y y' : Band δ}, y.1.1 = y'.1.1 → y.1.2.1 = y'.1.2.1 → y = y' := fun h h' =>
    Subtype.ext (Prod.ext h (Subtype.ext h'))
  have iκ : Function.Injective κ := fun y y' h => by
    obtain ⟨h1, h2⟩ := EndStrip.unique y.1.2.2 (bX y) y'.1.2.2 (bX y') (Gκ (tκ y') h) (eκ y')
    exact yext h1 h2
  -- Continuity on the closed pieces.
  have cX : Continuous fun y : Band δ => y.1.1 := continuous_fst.comp continuous_subtype_val
  have cm : Continuous fun y : Band δ => y.1.2.1 :=
    continuous_subtype_val.comp (continuous_snd.comp continuous_subtype_val)
  have pc : ∀ (A : Set (Band δ)) (s : Fin 4) (d : ℝ × ℝ → ℝ × ℝ), Continuous d →
      (∀ y ∈ A, EndTile s (d (y.1.1, y.1.2.1)) ∧
        EndStrip y.1.1 y.1.2.1 s (d (y.1.1, y.1.2.1)).1 (d (y.1.1, y.1.2.1)).2) → ContinuousOn κ A := by
    intro A s d cd h
    rw [continuousOn_iff_continuous_restrict]
    refine ((cG s).comp (Continuous.subtype_mk ((cd.comp (cX.prodMk cm)).comp
      continuous_subtype_val) fun y : A => (h y.1 y.2).1)).congr ?_
    exact fun y => (κG (h y.1 y.2).1 (h y.1 y.2).2).symm
  have cκ : Continuous κ := by
    rw [← continuousOn_univ]
    refine continuousOn_pieces cX continuous_const (v := fun _ => 0) ?_ ?_
    · refine continuousOn_pieces cX continuous_const (v := fun _ => -1) ?_ ?_
      · refine continuousOn_pieces cm continuous_const (v := fun _ => 1) ?_ ?_
        · exact pc _ 1 (fun y => ((-y.1 - 1) * (1 - y.2) / 4, 1 - y.2)) (by fun_prop)
            fun y h => q1 y h.1.2 h.2
        · exact pc _ 1 (fun y => (y.2 - 1, (-y.1 - 1) * min (y.2 - 1) (1 - (y.2 - 1)) / 4))
            (by fun_prop) fun y h => q3 y h.1.2 h.2
      · exact pc _ 0 (fun y => (y.2, -y.1)) (by fun_prop) fun y h => q0 y ⟨h.2, h.1.2⟩
    · refine continuousOn_pieces cX continuous_const (v := fun _ => 1) ?_ ?_
      · exact pc _ 2 (fun y => (y.2, y.1)) (by fun_prop) fun y h => q2 y ⟨h.1.2, h.2⟩
      · refine continuousOn_pieces cm continuous_const (v := fun _ => 1) ?_ ?_
        · exact pc _ 1 (fun y => (1 - (y.1 - 1) * (1 - y.2) / 4, 1 - y.2)) (by fun_prop)
            fun y h => q1' y h.1.2 h.2
        · exact pc _ 3 (fun y => (y.2 - 1, (y.1 - 1) * min (y.2 - 1) (1 - (y.2 - 1)) / 4))
            (by fun_prop) fun y h => q3' y h.1.2 h.2
  have c₁ : ∀ {s}, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => d.1.1 := continuous_fst.comp continuous_subtype_val
  have c₂ : ∀ {s}, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => d.1.2 := continuous_snd.comp continuous_subtype_val
  -- Closed sets of the band go to closed sets.
  have closedZ : ∀ S : Set Z, (∀ s, IsClosed {d : {d : ℝ × ℝ // EndTile s d} | G s d ∈ S}) → IsClosed S := by
    intro S h
    have : S = ⋃ s, (fun d : {d : ℝ × ℝ // EndTile s d} => G s d) '' {d | G s d ∈ S} := by
      ext z
      constructor
      · intro hz
        obtain ⟨s, d, hd, rfl⟩ := hcov z
        exact mem_iUnion.2 ⟨s, ⟨d, hd⟩, hz, rfl⟩
      · intro hz
        obtain ⟨s, d, hd, rfl⟩ := mem_iUnion.1 hz
        exact hd
    rw [this]
    exact isClosed_iUnion_of_finite fun s => hG s _ (h s)
  have cl : ∀ {A : Type} [TopologicalSpace A] {K : Set A} {r : A → ℝ × ℝ} {V : Set (ℝ × ℝ)}, IsClosed K →
      ContinuousOn r K → IsClosed V → IsClosed (K ∩ r ⁻¹' V) := fun hK hr hV => hr.preimage_isClosed_of_isClosed hK hV
  have kκ : IsClosedMap κ := by
    intro U hU
    obtain ⟨V₀, hV₀, e₀⟩ := isClosed_induced_iff.1 hU
    obtain ⟨V, hV, e₁⟩ : ∃ V : Set (ℝ × ℝ), IsClosed V ∧ ∀ y : Band δ, y ∈ U ↔ (y.1.1, y.1.2.1) ∈ V := by
      have ind : IsInducing fun y : Band δ => (y.1.1, y.1.2.1) :=
        ((IsInducing.id (X := ℝ)).prodMap (IsInducing.subtypeVal (t := {m : ℝ | 0 < m ∧ m < 2}))).comp
          IsInducing.subtypeVal
      obtain ⟨V, hV, e⟩ := ind.isClosed_iff.1 hU
      exact ⟨V, hV, fun y => by rw [← e]; rfl⟩
    have back : ∀ {X m : ℝ} {s : Fin 4} {a b : ℝ}, EndTile s (a, b) → EndStrip X m s a b → -2 ≤ X ∧ X ≤ 2 →
        0 < m ∧ m < 2 → (G s (a, b) ∈ κ '' U ↔ (X, m) ∈ V) := by
      intro X m s a b ht h hX hm
      constructor
      · rintro ⟨y, hy, e⟩
        obtain ⟨rfl, rfl⟩ := EndStrip.unique y.1.2.2 (bX y) hm hX (Gκ ht e) h
        exact (e₁ y).1 hy
      · intro hV
        obtain ⟨y, rfl, rfl⟩ := mk ht h hX hm
        exact ⟨y, (e₁ y).2 hV, κG ht h⟩
    refine closedZ _ fun s => ?_
    -- The low collars, in the rectangles 1 and 3.
    have lowc : ∀ (s : Fin 4) (ε : ℝ), s = 1 ∨ s = 3 → IsClosed ({d : {d : ℝ × ℝ // EndTile s d} |
        4 * d.1.2 ≤ min d.1.1 (1 - d.1.1)} ∩
          (fun d => (ε * (1 + 4 * d.1.2 / min d.1.1 (1 - d.1.1)), 1 + d.1.1)) ⁻¹' V) ∧
        ∀ d : {d : ℝ × ℝ // EndTile s d}, 4 * d.1.2 ≤ min d.1.1 (1 - d.1.1) → 0 < d.1.1 ∧ d.1.1 < 1 := by
      intro s ε hs
      have h0 : ∀ d : {d : ℝ × ℝ // EndTile s d}, 4 * d.1.2 ≤ min d.1.1 (1 - d.1.1) → 0 < d.1.1 ∧ d.1.1 < 1 := by
        rintro ⟨⟨a, b⟩, hd⟩ h
        obtain ⟨⟨h1, h2⟩, ⟨h3, -⟩, h4⟩ := (endTile_odd hs).1 hd
        dsimp only at h ⊢
        have h5 := min_le_left a (1 - a)
        have h6 := min_le_right a (1 - a)
        by_cases hb : b = 0
        · exact h4 hb
        · have := lt_of_le_of_ne h3 (Ne.symm hb)
          exact ⟨by linarith, by linarith⟩
      refine ⟨cl (isClosed_le (continuous_const.mul c₂) (c₁.min (continuous_const.sub c₁))) ?_ hV, h0⟩
      refine ContinuousOn.prodMk (continuousOn_const.mul (continuousOn_const.add
        ((continuous_const.mul c₂).continuousOn.div (c₁.min (continuous_const.sub c₁)).continuousOn ?_)))
        (continuous_const.add c₁).continuousOn
      exact fun d hd => (pos (h0 d hd).1 (h0 d hd).2).ne'
    have hs : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by fin_cases s <;> decide
    rcases hs with rfl | rfl | rfl | rfl
    · convert hV.preimage (f := fun d : {d : ℝ × ℝ // EndTile 0 d} => (-d.1.2, d.1.1)) (by fun_prop) using 1
      ext ⟨⟨a, b⟩, hd⟩
      obtain ⟨h1, h2, -⟩ := (endTile_even (.inl rfl)).1 hd
      exact back hd (.inl ⟨rfl, by linarith, rfl, by ring⟩) ⟨by linarith, by linarith⟩ h1
    · have h0 : ∀ d : {d : ℝ × ℝ // EndTile 1 d}, (4 * d.1.1 ≤ d.1.2 ∨ 4 * (1 - d.1.1) ≤ d.1.2) → 0 < d.1.2 := by
        rintro ⟨⟨a, b⟩, hd⟩ h
        obtain ⟨⟨h1, h2⟩, ⟨h3, -⟩, h4⟩ := (endTile_odd (.inl rfl)).1 hd
        refine lt_of_le_of_ne h3 fun e => ?_
        dsimp only at h e
        obtain ⟨h5, h6⟩ := h4 e.symm
        rcases h with h | h <;> linarith
      have k₁ := cl (K := {d : {d : ℝ × ℝ // EndTile 1 d} | 4 * d.1.1 ≤ d.1.2})
        (r := fun d => (-1 - 4 * d.1.1 / d.1.2, 1 - d.1.2)) (isClosed_le (continuous_const.mul c₁) c₂)
        (ContinuousOn.prodMk (continuousOn_const.sub ((continuous_const.mul c₁).continuousOn.div c₂.continuousOn
          fun d hd => (h0 d (.inl hd)).ne')) (continuous_const.sub c₂).continuousOn) hV
      have k₂ := cl (K := {d : {d : ℝ × ℝ // EndTile 1 d} | 4 * (1 - d.1.1) ≤ d.1.2})
        (r := fun d => (1 + 4 * (1 - d.1.1) / d.1.2, 1 - d.1.2))
        (isClosed_le (continuous_const.mul (continuous_const.sub c₁)) c₂)
        (ContinuousOn.prodMk (continuousOn_const.add ((continuous_const.mul
          (continuous_const.sub c₁)).continuousOn.div c₂.continuousOn
          fun d hd => (h0 d (.inr hd)).ne')) (continuous_const.sub c₂).continuousOn) hV
      obtain ⟨k₃, h0'⟩ := lowc 1 (-1) (.inl rfl)
      convert (k₁.union k₂).union k₃ using 1
      ext ⟨⟨a, b⟩, hd⟩
      obtain ⟨⟨h1, h2⟩, ⟨h3, h3'⟩, h4⟩ := (endTile_odd (.inl rfl)).1 hd
      have f₁ : 4 * a ≤ b → (G 1 (a, b) ∈ κ '' U ↔ (-1 - 4 * a / b, 1 - b) ∈ V) := fun h => by
        have hb := h0 ⟨(a, b), hd⟩ (.inl h)
        have e1 : 0 ≤ 4 * a / b := by positivity
        have e2 : 4 * a / b ≤ 1 := (div_le_one hb).2 h
        refine back hd (.inr (.inr (.inl ⟨rfl, ?_, by ring, .inl ⟨by linarith, ?_⟩⟩))) ⟨by linarith, by linarith⟩
          ⟨by linarith, by linarith⟩
        · dsimp only at hb; linarith
        · dsimp only at hb; field_simp; ring
      have f₂ : 4 * (1 - a) ≤ b → (G 1 (a, b) ∈ κ '' U ↔ (1 + 4 * (1 - a) / b, 1 - b) ∈ V) := fun h => by
        have hb := h0 ⟨(a, b), hd⟩ (.inr h)
        have e1 : 0 ≤ 4 * (1 - a) / b := div_nonneg (by linarith) h3
        have e2 : 4 * (1 - a) / b ≤ 1 := (div_le_one hb).2 h
        refine back hd (.inr (.inr (.inl ⟨rfl, ?_, by ring, .inr ⟨by linarith, ?_⟩⟩))) ⟨by linarith, by linarith⟩
          ⟨by linarith, by linarith⟩
        · dsimp only at hb; linarith
        · dsimp only at hb; field_simp; ring
      have f₃ : 4 * b ≤ min a (1 - a) → (G 1 (a, b) ∈ κ '' U ↔ (-1 * (1 + 4 * b / min a (1 - a)), 1 + a) ∈ V) := by
        intro h
        obtain ⟨a0, a1⟩ := h0' ⟨(a, b), hd⟩ h
        dsimp only at a0 a1
        have hp := pos a0 a1
        have e1 : 0 ≤ 4 * b / min a (1 - a) := by positivity
        have e2 : 4 * b / min a (1 - a) ≤ 1 := (div_le_one hp).2 h
        refine back hd (.inr (.inr (.inr (.inl ⟨rfl, by linarith, by ring, by linarith, ?_⟩))))
          ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
        rw [show -(-1 * (1 + 4 * b / min a (1 - a))) - 1 = 4 * b / min a (1 - a) by ring, div_mul_cancel₀ _ hp.ne']
      constructor
      · intro h
        have h' := h
        obtain ⟨y, -, e⟩ := h'
        have x1 := (bX y).1
        have x2 := (bX y).2
        rcases Gκ hd e with ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, ⟨k3, k4⟩ | ⟨k3, k4⟩⟩ | ⟨-, k1, k2, k3, k4⟩ | ⟨k, -⟩
        · exact absurd k (by decide)
        · exact absurd k (by decide)
        · have h5 := k4.trans_le (le1 (by linarith) h3)
          exact .inl (.inl ⟨h5, (f₁ h5).1 h⟩)
        · have h5 := k4.trans_le (le1 (by linarith) h3)
          exact .inl (.inr ⟨h5, (f₂ h5).1 h⟩)
        · have h5 := k4.trans_le (le1 (by linarith) (le_min h1 (by linarith)))
          exact .inr ⟨h5, (f₃ h5).1 h⟩
        · exact absurd k (by decide)
      · rintro ((⟨h5, h⟩ | ⟨h5, h⟩) | ⟨h5, h⟩)
        · exact (f₁ h5).2 h
        · exact (f₂ h5).2 h
        · exact (f₃ h5).2 h
    · convert hV.preimage (f := fun d : {d : ℝ × ℝ // EndTile 2 d} => (d.1.2, d.1.1)) (by fun_prop) using 1
      ext ⟨⟨a, b⟩, hd⟩
      obtain ⟨h1, h2, -⟩ := (endTile_even (.inr rfl)).1 hd
      exact back hd (.inr (.inl ⟨rfl, h2.1, rfl, rfl⟩)) ⟨by linarith, by linarith⟩ h1
    · obtain ⟨k₃, h0'⟩ := lowc 3 1 (.inr rfl)
      convert k₃ using 1
      ext ⟨⟨a, b⟩, hd⟩
      obtain ⟨⟨h1, h2⟩, ⟨h3, h3'⟩, h4⟩ := (endTile_odd (.inr rfl)).1 hd
      have f₃ : 4 * b ≤ min a (1 - a) → (G 3 (a, b) ∈ κ '' U ↔ (1 * (1 + 4 * b / min a (1 - a)), 1 + a) ∈ V) := by
        intro h
        obtain ⟨a0, a1⟩ := h0' ⟨(a, b), hd⟩ h
        dsimp only at a0 a1
        have hp := pos a0 a1
        have e1 : 0 ≤ 4 * b / min a (1 - a) := by positivity
        have e2 : 4 * b / min a (1 - a) ≤ 1 := (div_le_one hp).2 h
        refine back hd (.inr (.inr (.inr (.inr ⟨rfl, by linarith, by ring, by linarith, ?_⟩))))
          ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
        rw [show 1 * (1 + 4 * b / min a (1 - a)) - 1 = 4 * b / min a (1 - a) by ring, div_mul_cancel₀ _ hp.ne']
      constructor
      · intro h
        have h' := h
        obtain ⟨y, -, e⟩ := h'
        have x2 := (bX y).2
        rcases Gκ hd e with ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3, k4⟩
        all_goals first | exact absurd k (by decide) | skip
        have h5 := k4.trans_le (le1 (by linarith) (le_min h1 (by linarith)))
        exact ⟨h5, (f₃ h5).1 h⟩
      · rintro ⟨h5, h⟩
        exact (f₃ h5).2 h
  -- The rest of the surface.
  let C : Set Z := (fun d : {d : ℝ × ℝ // EndTile 1 d} => G 1 d) ''
      {d | (d.1.2 ≤ 4 * d.1.1 ∧ d.1.2 ≤ 4 * (1 - d.1.1)) ∧ min d.1.1 (1 - d.1.1) ≤ 4 * d.1.2} ∪
    (fun d : {d : ℝ × ℝ // EndTile 3 d} => G 3 d) '' {d | min d.1.1 (1 - d.1.1) ≤ 4 * d.1.2}
  have hC : IsClosed C := by
    refine (hG 1 _ ?_).union (hG 3 _ ?_)
    · exact ((isClosed_le c₂ (continuous_const.mul c₁)).inter (isClosed_le c₂ (continuous_const.mul
        (continuous_const.sub c₁)))).inter (isClosed_le (c₁.min (continuous_const.sub c₁)) (continuous_const.mul c₂))
    · exact isClosed_le (c₁.min (continuous_const.sub c₁)) (continuous_const.mul c₂)
  -- The parameters of the points of a rectangle, outside of `C`.
  have par₁ : ∀ {a b : ℝ}, EndTile 1 (a, b) → G 1 (a, b) ∈ C ∧ ((b ≤ 4 * a ∧ b ≤ 4 * (1 - a)) ∧ min a (1 - a) ≤ 4 * b) ∨
      ∃ y : Band δ, κ y = G 1 (a, b) ∧ EndStrip y.1.1 y.1.2.1 1 a b := by
    intro a b hd
    obtain ⟨⟨h1, h2⟩, ⟨h3, h3'⟩, h4⟩ := (endTile_odd (.inl rfl)).1 hd
    have hb : 4 * a ≤ b ∨ 4 * (1 - a) ≤ b → 0 < b := fun h => by
      refine lt_of_le_of_ne h3 fun e => ?_
      obtain ⟨h5, h6⟩ := h4 e.symm
      rcases h with h | h <;> linarith
    have fin : ∀ {X m : ℝ}, EndStrip X m 1 a b → -2 ≤ X ∧ X ≤ 2 → 0 < m ∧ m < 2 →
        ∃ y : Band δ, κ y = G 1 (a, b) ∧ EndStrip y.1.1 y.1.2.1 1 a b := by
      intro X m h hX hm
      obtain ⟨y, rfl, rfl⟩ := mk hd h hX hm
      exact ⟨y, κG hd h, h⟩
    by_cases c1 : b ≤ 4 * a
    · by_cases c2 : b ≤ 4 * (1 - a)
      · by_cases c3 : min a (1 - a) ≤ 4 * b
        · exact .inl ⟨.inl ⟨⟨(a, b), hd⟩, ⟨⟨c1, c2⟩, c3⟩, rfl⟩, ⟨c1, c2⟩, c3⟩
        · have h := (not_le.1 c3).le
          have a0 : 0 < a := by
            by_contra hn
            have : a = 0 := le_antisymm (not_lt.1 hn) h1
            exact c3 ((min_le_left _ _).trans (by linarith))
          have a1 : a < 1 := by
            by_contra hn
            have : a = 1 := le_antisymm h2 (not_lt.1 hn)
            exact c3 ((min_le_right _ _).trans (by linarith))
          have hp := pos a0 a1
          have e1 : 0 ≤ 4 * b / min a (1 - a) := by positivity
          have e2 : 4 * b / min a (1 - a) ≤ 1 := (div_le_one hp).2 h
          refine .inr (fin (X := -1 - 4 * b / min a (1 - a)) (m := 1 + a) (.inr (.inr (.inr (.inl ⟨rfl, by linarith,
            by ring, by linarith, ?_⟩)))) ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩)
          rw [show -(-1 - 4 * b / min a (1 - a)) - 1 = 4 * b / min a (1 - a) by ring, div_mul_cancel₀ _ hp.ne']
      · have h := (not_le.1 c2).le
        have hb := hb (.inr h)
        have e1 : 0 ≤ 4 * (1 - a) / b := div_nonneg (by linarith) h3
        have e2 : 4 * (1 - a) / b ≤ 1 := (div_le_one hb).2 h
        refine .inr (fin (X := 1 + 4 * (1 - a) / b) (m := 1 - b) (.inr (.inr (.inl ⟨rfl, by linarith, by ring,
          .inr ⟨by linarith, ?_⟩⟩))) ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩)
        field_simp; ring
    · have h := (not_le.1 c1).le
      have hb := hb (.inl h)
      have e1 : 0 ≤ 4 * a / b := by positivity
      have e2 : 4 * a / b ≤ 1 := (div_le_one hb).2 h
      refine .inr (fin (X := -1 - 4 * a / b) (m := 1 - b) (.inr (.inr (.inl ⟨rfl, by linarith, by ring,
        .inl ⟨by linarith, ?_⟩⟩))) ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩)
      field_simp; ring
  have par₃ : ∀ {a b : ℝ}, EndTile 3 (a, b) → G 3 (a, b) ∈ C ∧ min a (1 - a) ≤ 4 * b ∨
      ∃ y : Band δ, κ y = G 3 (a, b) ∧ EndStrip y.1.1 y.1.2.1 3 a b := by
    intro a b hd
    obtain ⟨⟨h1, h2⟩, ⟨h3, h3'⟩, h4⟩ := (endTile_odd (.inr rfl)).1 hd
    by_cases c3 : min a (1 - a) ≤ 4 * b
    · exact .inl ⟨.inr ⟨⟨(a, b), hd⟩, c3, rfl⟩, c3⟩
    · have h := (not_le.1 c3).le
      have a0 : 0 < a := by
        by_contra hn
        have : a = 0 := le_antisymm (not_lt.1 hn) h1
        exact c3 ((min_le_left _ _).trans (by linarith))
      have a1 : a < 1 := by
        by_contra hn
        have : a = 1 := le_antisymm h2 (not_lt.1 hn)
        exact c3 ((min_le_right _ _).trans (by linarith))
      have hp := pos a0 a1
      have e1 : 0 ≤ 4 * b / min a (1 - a) := by positivity
      have e2 : 4 * b / min a (1 - a) ≤ 1 := (div_le_one hp).2 h
      have e : EndStrip (1 + 4 * b / min a (1 - a)) (1 + a) 3 a b := by
        refine .inr (.inr (.inr (.inr ⟨rfl, by linarith, by ring, by linarith, ?_⟩)))
        rw [show 1 + 4 * b / min a (1 - a) - 1 = 4 * b / min a (1 - a) by ring, div_mul_cancel₀ _ hp.ne']
      obtain ⟨y, h1, h2⟩ := mk hd e ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩
      rw [← h1, ← h2] at e
      exact .inr ⟨y, κG hd e, e⟩
  have par₀ : ∀ {a b : ℝ}, EndTile 0 (a, b) → ∃ y : Band δ, y.1.1 = -b ∧ y.1.2.1 = a ∧ κ y = G 0 (a, b) := by
    intro a b hd
    obtain ⟨h1, h2, -⟩ := (endTile_even (.inl rfl)).1 hd
    have e : EndStrip (-b) a 0 a b := .inl ⟨rfl, by linarith, rfl, by ring⟩
    obtain ⟨y, h3, h4⟩ := mk hd e ⟨by linarith, by linarith⟩ h1
    exact ⟨y, h3, h4, κG hd (by rw [h3, h4]; exact e)⟩
  have par₂ : ∀ {a b : ℝ}, EndTile 2 (a, b) → ∃ y : Band δ, y.1.1 = b ∧ y.1.2.1 = a ∧ κ y = G 2 (a, b) := by
    intro a b hd
    obtain ⟨h1, h2, -⟩ := (endTile_even (.inr rfl)).1 hd
    have e : EndStrip b a 2 a b := .inr (.inl ⟨rfl, h2.1, rfl, rfl⟩)
    obtain ⟨y, h3, h4⟩ := mk hd e ⟨by linarith, by linarith⟩ h1
    exact ⟨y, h3, h4, κG hd (by rw [h3, h4]; exact e)⟩
  have fin4 : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  have hCc : ∀ z, z ∈ C ∨ z ∈ range κ := by
    intro z
    obtain ⟨s, ⟨a, b⟩, hd, rfl⟩ := hcov z
    rcases fin4 s with rfl | rfl | rfl | rfl
    · obtain ⟨y, -, -, h⟩ := par₀ hd; exact .inr ⟨y, h⟩
    · rcases par₁ hd with h | ⟨y, h, -⟩
      · exact .inl h.1
      · exact .inr ⟨y, h⟩
    · obtain ⟨y, -, -, h⟩ := par₂ hd; exact .inr ⟨y, h⟩
    · rcases par₃ hd with h | ⟨y, h, -⟩
      · exact .inl h.1
      · exact .inr ⟨y, h⟩
  have big : ∀ {x y : ℝ}, y ≤ x * y → 0 < y → 1 ≤ x := fun h h' => by
    by_contra hn
    have := mul_lt_mul_of_pos_right (not_le.1 hn) h'
    linarith
  have hCκ : ∀ y, κ y ∈ C → |y.1.1| = 2 := by
    rintro y (⟨⟨⟨a, b⟩, hd⟩, ⟨⟨h1, h2⟩, h3⟩, e⟩ | ⟨⟨⟨a, b⟩, hd⟩, h3, e⟩)
    · have x1 := (bX y).1
      have x2 := (bX y).2
      have hm := y.1.2.2
      dsimp only at h1 h2 h3
      rcases Gκ hd e.symm with ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, ⟨k3, k4⟩ | ⟨k3, k4⟩⟩ | ⟨-, k1, k2, k3, k4⟩ | ⟨k, -⟩
      all_goals first | exact absurd k (by decide) | skip
      · have := big (h1.trans_eq k4) (by linarith)
        rw [abs_of_nonpos (by linarith)]; linarith
      · have := big (h2.trans_eq k4) (by linarith)
        rw [abs_of_nonneg (by linarith)]; linarith
      · have := big (h3.trans_eq k4) (pos (by linarith) (by linarith))
        rw [abs_of_nonpos (by linarith)]; linarith
    · have x2 := (bX y).2
      have hm := y.1.2.2
      rcases Gκ hd e.symm with ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3, k4⟩
      all_goals first | exact absurd k (by decide) | skip
      have := big (h3.trans_eq k4) (pos (by linarith) (by linarith))
      rw [abs_of_nonneg (by linarith)]; linarith
  -- The collapse.
  have exk : ∀ z, ∃ z', (z ∈ C → z' = z) ∧ ∀ y y' : Band δ, κ y = z → y'.1.2 = y.1.2 →
      (0 ≤ y.1.1 → 1 ≤ y.1.1 ∧ y'.1.1 = 2 * (y.1.1 - 1)) → (y.1.1 ≤ 0 → y.1.1 ≤ -1 ∧ y'.1.1 = 2 * (y.1.1 + 1)) →
      z' = κ y' := by
    intro z
    by_cases hz : z ∈ C
    · refine ⟨z, fun _ => rfl, ?_⟩
      rintro y y' rfl h1 h2 h3
      refine congrArg κ (yext ?_ (by rw [h1]))
      have h := hCκ y hz
      rcases le_total 0 y.1.1 with h' | h'
      · rw [abs_of_nonneg h'] at h
        rw [(h2 h').2, h]; norm_num
      · rw [abs_of_nonpos h'] at h
        rw [(h3 h').2]; linarith
    · by_cases h : ∃ y y' : Band δ, κ y = z ∧ y'.1.2 = y.1.2 ∧ (0 ≤ y.1.1 → 1 ≤ y.1.1 ∧ y'.1.1 = 2 * (y.1.1 - 1)) ∧
          (y.1.1 ≤ 0 → y.1.1 ≤ -1 ∧ y'.1.1 = 2 * (y.1.1 + 1))
      · obtain ⟨y, y', rfl, h1, h2, h3⟩ := h
        refine ⟨κ y', fun h => absurd h hz, fun w w' e h1' h2' h3' => ?_⟩
        obtain rfl := iκ e
        refine congrArg κ (yext ?_ (by rw [h1, h1']))
        rcases le_total 0 w.1.1 with h' | h'
        · rw [(h2 h').2, (h2' h').2]
        · rw [(h3 h').2, (h3' h').2]
      · exact ⟨z, fun _ => rfl, fun y y' h0 h1 h2 h3 => absurd ⟨y, y', h0, h1, h2, h3⟩ h⟩
  choose k k1 k2 using exk
  -- The picture of the band.
  have pic : ∀ (y : Band δ), y.1.2.1 ≠ 1 → ∃ s d, EndTile s d ∧ (s = 0 ∨ s = 2 → d.1 ≠ 1) ∧ κ y = G s d ∧
      (y.1.2.1 < 1 → (T s d).2 = 1 - y.1.2.1 ∧ ∃ n : ℤ, (T s d).1 = -(y.1.1 * (1 - y.1.2.1) / 8) + n) ∧
      (1 < y.1.2.1 → (T s d).2 = -(y.1.1 * min (y.1.2.1 - 1) (1 - (y.1.2.1 - 1)) / 8) ∧ (T s d).1 = y.1.2.1 - 1) := by
    intro y hy
    refine ⟨sκ y, (aκ y, bκ y), tκ y, ?_, rfl, ?_⟩
    · intro hs e
      rcases eκ y with ⟨h, k1, k2, -⟩ | ⟨h, k1, k2, -⟩ | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
      · exact hy (k2.symm.trans e)
      · exact hy (k2.symm.trans e)
      all_goals rw [h] at hs; exact absurd hs (by decide)
    · have ht := tκ y
      have he := eκ y
      have hm := y.1.2.2
      have hX := bX y
      generalize sκ y = s at ht he ⊢
      generalize aκ y = a at ht he ⊢
      generalize bκ y = b at ht he ⊢
      generalize y.1.2.1 = m at he hm hy ⊢
      generalize y.1.1 = X at he hX ⊢
      have even : ∀ {m : ℝ}, 0 < m ∧ m < 2 → (m < 1 → max (m - 1) 0 = 0 ∧ max (1 - m) 0 = 1 - m ∧
          max (min (m - 1) (2 - m)) 0 = 0) ∧ (1 < m → max (m - 1) 0 = m - 1 ∧ max (1 - m) 0 = 0 ∧
          max (min (m - 1) (2 - m)) 0 = min (m - 1) (1 - (m - 1))) := by
        intro m hm
        refine ⟨fun h => ⟨max_eq_right (by linarith), max_eq_left (by linarith),
          max_eq_right ((min_le_left _ _).trans (by linarith))⟩, fun h => ⟨max_eq_left (by linarith),
          max_eq_right (by linarith), ?_⟩⟩
        rw [max_eq_left (le_min (by linarith) (by linarith [hm.2])), show 1 - (m - 1) = 2 - m by ring]
      rcases he with ⟨rfl, k1, rfl, rfl⟩ | ⟨rfl, k1, rfl, rfl⟩ | ⟨rfl, k1, rfl, k3⟩ | ⟨rfl, k1, rfl, k3, k4⟩ |
        ⟨rfl, k1, rfl, k3, k4⟩
      · rw [T0]; dsimp only
        constructor
        · intro h
          obtain ⟨e1, e2, e3⟩ := (even hm).1 h
          rw [e1, e2, e3]; exact ⟨by ring, 0, by rw [Int.cast_zero]; ring⟩
        · intro h
          obtain ⟨e1, e2, e3⟩ := (even hm).2 h
          rw [e1, e2, e3]; exact ⟨by ring, by ring⟩
      · rw [T2]; dsimp only
        constructor
        · intro h
          obtain ⟨e1, e2, e3⟩ := (even hm).1 h
          rw [e1, e2, e3]; exact ⟨by ring, 0, by rw [Int.cast_zero]; ring⟩
        · intro h
          obtain ⟨e1, e2, e3⟩ := (even hm).2 h
          rw [e1, e2, e3]; exact ⟨by ring, by ring⟩
      · refine ⟨fun _ => ?_, fun h => absurd h (not_lt.2 k1.le)⟩
        rw [T1]; dsimp only
        have b0 : 0 ≤ 1 - m := by linarith
        rcases k3 with ⟨k3, k4⟩ | ⟨k3, k4⟩
        · have h5 := k4.trans_le (le1 (by linarith [hX.1]) b0)
          rw [max_eq_left (by linarith : 0 ≤ (1 - m) / 4 - a),
            max_eq_right (by linarith [hm.1] : (1 - m) / 4 - (1 - a) ≤ 0),
            max_eq_right (by linarith [min_le_left a (1 - a)])]
          exact ⟨by ring, 0, by rw [Int.cast_zero]; linarith⟩
        · have h5 := k4.trans_le (le1 (by linarith [hX.2]) b0)
          rw [max_eq_right (by linarith [hm.1] : (1 - m) / 4 - a ≤ 0),
            max_eq_left (by linarith : 0 ≤ (1 - m) / 4 - (1 - a)),
            max_eq_right (by linarith [min_le_right a (1 - a)])]
          exact ⟨by ring, 1, by rw [Int.cast_one]; linarith⟩
      · refine ⟨fun h => absurd h (not_lt.2 k1.le), fun _ => ?_⟩
        rw [T1]; dsimp only
        have h5 := k4.trans_le (le1 (by linarith [hX.1]) (pos (by linarith) (by linarith [hm.2])).le)
        have h6 := min_le_left (m - 1) (1 - (m - 1))
        have h7 := min_le_right (m - 1) (1 - (m - 1))
        rw [max_eq_right (by linarith : b / 4 - (m - 1) ≤ 0), max_eq_right (by linarith : b / 4 - (1 - (m - 1)) ≤ 0),
          max_eq_left (by linarith)]
        exact ⟨by linarith, by ring⟩
      · refine ⟨fun h => absurd h (not_lt.2 k1.le), fun _ => ?_⟩
        rw [T3]; dsimp only
        have h5 := k4.trans_le (le1 (by linarith [hX.2]) (pos (by linarith) (by linarith [hm.2])).le)
        rw [max_eq_left (by linarith)]
        exact ⟨by linarith, rfl⟩
  have collar : ∀ {y : Band δ} {s a b}, s = 1 ∨ s = 3 → EndStrip y.1.1 y.1.2.1 s a b → 1 ≤ |y.1.1| := by
    rintro y s a b hs (⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨rfl, -, -, ⟨h, -⟩ | ⟨h, -⟩⟩ | ⟨rfl, -, -, h, -⟩ | ⟨rfl, -, -, h, -⟩)
    · exact absurd hs (by decide)
    · exact absurd hs (by decide)
    · rw [abs_of_nonpos (by linarith)]; linarith
    · rw [abs_of_nonneg (by linarith)]; linarith
    · rw [abs_of_nonpos (by linarith)]; linarith
    · rw [abs_of_nonneg (by linarith)]; linarith
  refine ⟨κ, C, k, .of_continuous_injective_isClosedMap cκ iκ kκ, hC, hCc, hCκ, k1,
    fun y y' h1 h2 h3 => k2 _ y y' rfl h1 h2 h3, ?_, ?_, ?_, ?_, ?_⟩
  · intro y y' h1 h2 h3
    obtain ⟨h4, h5⟩ := abs_le.1 h3
    rcases le_total y.1.1 0 with h | h
    · obtain ⟨t, e⟩ := q0 y ⟨h4, h⟩
      obtain ⟨t', e'⟩ := q2 y' (by rw [h2]; exact ⟨by linarith, by linarith⟩)
      refine ⟨0, _, t, (κG t e).symm, ?_⟩
      rw [κG t' e', h1, h2]; rfl
    · obtain ⟨t, e⟩ := q2 y ⟨h, h5⟩
      obtain ⟨t', e'⟩ := q0 y' (by rw [h2]; exact ⟨by linarith, by linarith⟩)
      refine ⟨2, _, t, (κG t e).symm, ?_⟩
      rw [κG t' e', h1, h2, neg_neg]; rfl
  · rintro z z' ⟨s, ⟨a, b⟩, hd, rfl, rfl⟩
    rcases fin4 s with rfl | rfl | rfl | rfl
    · right
      obtain ⟨-, h2, -⟩ := (endTile_even (.inl rfl)).1 hd
      obtain ⟨y, h3, h4, h5⟩ := par₀ hd
      obtain ⟨y', h3', h4', h5'⟩ := par₂ ((endTile_even (.inr rfl)).2 ((endTile_even (.inl rfl)).1 hd))
      refine ⟨y, y', Subtype.ext (h4'.trans h4.symm), by rw [h3, h3', neg_neg], ?_, h5, h5'⟩
      rw [h3, abs_neg, abs_of_nonneg h2.1]; exact h2.2
    · left
      have hd' : EndTile 3 (a, b) := (endTile_odd (.inr rfl)).2 ((endTile_odd (.inl rfl)).1 hd)
      exact ⟨fun y h => collar (.inl rfl) (Gκ hd h), fun y h => collar (.inr rfl) (Gκ hd' h)⟩
    · right
      obtain ⟨-, h2, -⟩ := (endTile_even (.inr rfl)).1 hd
      obtain ⟨y, h3, h4, h5⟩ := par₂ hd
      obtain ⟨y', h3', h4', h5'⟩ := par₀ ((endTile_even (.inl rfl)).2 ((endTile_even (.inr rfl)).1 hd))
      refine ⟨y, y', Subtype.ext (h4'.trans h4.symm), by rw [h3, h3'], ?_, h5, h5'⟩
      rw [h3, abs_of_nonneg h2.1]; exact h2.2
    · left
      have hd' : EndTile 1 (a, b) := (endTile_odd (.inl rfl)).2 ((endTile_odd (.inr rfl)).1 hd)
      exact ⟨fun y h => collar (.inr rfl) (Gκ hd h), fun y h => collar (.inl rfl) (Gκ hd' h)⟩
  · intro z
    constructor
    · rintro h s ⟨a, b⟩ hs hd (rfl : a = 1) rfl
      obtain ⟨y, h1, h2⟩ : ∃ y : Band δ, y.1.2.1 = 1 ∧ κ y = G s (1, b) := by
        rcases hs with rfl | rfl
        · obtain ⟨y, -, h⟩ := par₀ hd; exact ⟨y, h⟩
        · obtain ⟨y, -, h⟩ := par₂ hd; exact ⟨y, h⟩
      exact h y h2 (by rw [h1, sub_self, abs_zero])
    · rintro h y rfl h1
      have h1 : y.1.2.1 = 1 := sub_eq_zero.1 (abs_eq_zero.1 h1)
      rcases le_total y.1.1 0 with h' | h'
      · obtain ⟨t, e⟩ := q0 y ⟨(b1 y h1).1.le, h'⟩
        exact h 0 _ (.inl rfl) t h1 (κG t e).symm
      · obtain ⟨t, e⟩ := q2 y ⟨h', (b1 y h1).2.le⟩
        exact h 2 _ (.inr rfl) t h1 (κG t e).symm
  · rintro s ⟨a, b⟩ hs hd h
    obtain ⟨-, ⟨h1, h2⟩, -⟩ := (endTile_even hs).1 hd
    refine le_antisymm h2 ?_
    rcases hs with rfl | rfl
    · obtain ⟨y, h3, -, h5⟩ := par₀ hd
      have := h y h5
      rwa [h3, abs_neg, abs_of_nonneg h1] at this
    · obtain ⟨y, h3, -, h5⟩ := par₂ hd
      have := h y h5
      rwa [h3, abs_of_nonneg h1] at this
  · rintro s ⟨a, b⟩ hs hd
    refine ⟨fun y h => collar hs (Gκ hd h), ?_⟩
    have ne1 : ∀ {y : Band δ}, 1 ≤ |y.1.1| → y.1.2.1 ≠ 1 := fun {y} h e =>
      absurd (abs_lt.2 (b1 y e)) (not_lt.2 h)
    -- The image of a point with parameters.
    have go : ∀ y : Band δ, κ y = G s (a, b) → 1 ≤ |y.1.1| → ∃ y' : Band δ, k (G s (a, b)) = κ y' ∧ y'.1.2 = y.1.2 ∧
        (0 ≤ y.1.1 → y'.1.1 = 2 * (y.1.1 - 1)) ∧ (y.1.1 ≤ 0 → y'.1.1 = 2 * (y.1.1 + 1)) := by
      intro y h h1
      have h2 := bX y
      have nz : δ y.1.2 ≠ 0 := fun e => ne1 h1 (sub_eq_zero.1 (abs_eq_zero.1 e))
      rcases le_total 0 y.1.1 with h' | h'
      · rw [abs_of_nonneg h'] at h1
        let y' : Band δ := ⟨(2 * (y.1.1 - 1), y.1.2), abs_le.2 ⟨by dsimp only; linarith, by dsimp only; linarith⟩,
          fun e => absurd e nz⟩
        exact ⟨y', k2 _ y y' h rfl (fun _ => ⟨h1, rfl⟩) (fun e => by linarith), rfl, fun _ => rfl, fun e => by linarith⟩
      · rw [abs_of_nonpos h'] at h1
        let y' : Band δ := ⟨(2 * (y.1.1 + 1), y.1.2), abs_le.2 ⟨by dsimp only; linarith, by dsimp only; linarith⟩,
          fun e => absurd e nz⟩
        exact ⟨y', k2 _ y y' h rfl (fun e => by linarith) (fun _ => ⟨by linarith, rfl⟩), rfl, fun e => by linarith,
          fun _ => rfl⟩
    obtain ⟨⟨h1, h2⟩, ⟨h3, h3'⟩, h4⟩ := (endTile_odd hs).1 hd
    rcases hs with rfl | rfl
    · rw [if_pos rfl]
      rcases par₁ hd with ⟨h, ⟨c1, c2⟩, c3⟩ | ⟨y, h, e⟩
      · refine ⟨1, (a, b), hd, fun h => absurd h (by decide), k1 _ h, ?_, 0, ?_⟩
        · rw [T1]; dsimp only; rw [max_eq_right (by linarith)]; ring
        · rw [T1]; dsimp only
          rw [max_eq_right (by linarith : b / 4 - a ≤ 0), max_eq_right (by linarith : b / 4 - (1 - a) ≤ 0),
            Int.cast_zero]
          ring
      · have hy := collar (.inl rfl) e
        obtain ⟨y', g1, g2, g3, g4⟩ := go y h hy
        have g2 := congrArg Subtype.val g2
        obtain ⟨s', d', t1, t2, t3, t4, t5⟩ := pic y' (by rw [g2]; exact ne1 hy)
        rw [g2] at t4 t5
        rcases e with ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, ⟨k3, k4⟩ | ⟨k3, k4⟩⟩ | ⟨-, k1, k2, k3, k4⟩ | ⟨k, -⟩
        all_goals first | exact absurd k (by decide) | skip
        · obtain ⟨u1, n, u2⟩ := t4 k1
          refine ⟨s', d', t1, t2, g1.trans t3, u1.trans k2.symm, n, u2.trans ?_⟩
          rw [g4 (by linarith), ← k2]; linarith
        · obtain ⟨u1, n, u2⟩ := t4 k1
          refine ⟨s', d', t1, t2, g1.trans t3, u1.trans k2.symm, n - 1, u2.trans ?_⟩
          rw [g3 (by linarith), ← k2]; push_cast; linarith
        · obtain ⟨u1, u2⟩ := t5 k1
          refine ⟨s', d', t1, t2, g1.trans t3, u1.trans ?_, 0, by rw [u2, k2, Int.cast_zero, add_zero]⟩
          rw [g4 (by linarith), ← k2]; linarith
    · rw [if_neg (by decide)]
      rcases par₃ hd with ⟨h, c3⟩ | ⟨y, h, e⟩
      · refine ⟨3, (a, b), hd, fun h => absurd h (by decide), k1 _ h, ?_, 0, ?_⟩
        · rw [T3]; dsimp only; rw [max_eq_right (by linarith)]; ring
        · rw [T3]; dsimp only; rw [Int.cast_zero, add_zero]
      · have hy := collar (.inr rfl) e
        obtain ⟨y', g1, g2, g3, g4⟩ := go y h hy
        have g2 := congrArg Subtype.val g2
        obtain ⟨s', d', t1, t2, t3, t4, t5⟩ := pic y' (by rw [g2]; exact ne1 hy)
        rw [g2] at t4 t5
        rcases e with ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨k, -⟩ | ⟨-, k1, k2, k3, k4⟩
        all_goals first | exact absurd k (by decide) | skip
        obtain ⟨u1, u2⟩ := t5 k1
        refine ⟨s', d', t1, t2, g1.trans t3, u1.trans ?_, 0, by rw [u2, k2, Int.cast_zero, add_zero]⟩
        rw [g3 (by linarith), ← k2]; dsimp only; linarith

end QOU.Core.SimplexGluing
