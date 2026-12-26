import QOU.Transcendental.SimplexGluing.EndTiling
import QOU.Transcendental.SimplexGluing.SigmaPieces
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Topology.Maps.Proper.Basic

/-!
# SimplexGluing: the surface at a folded end, drawn on a cylinder

The surface `Z` is glued from four triangles, given in coordinates by the rectangles `EndTile s`. The two arcs
`m = 1` in the triangles 0 and 2 form one arc `β` in `Z` that runs from one end of `Z` to another.

* `exists_end_cylinder`: `Z` without `β` is the cylinder `ℝ / ℤ × (-1, 1)` without the point `P = (0, 0)`, by the
  maps `T s` of `exists_end_tiling`.

Archimedean step: T3 `exists_end_cylinder`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The surface at a folded end, drawn on a cylinder.** -/
theorem exists_end_cylinder {Z : Type*} [TopologicalSpace Z] {G : Fin 4 → ℝ × ℝ → Z}
    (cG : ∀ s, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => G s d)
    (hG : ∀ s, IsClosedMap fun d : {d : ℝ × ℝ // EndTile s d} => G s d) (hcov : ∀ z, ∃ s d, EndTile s d ∧ G s d = z)
    (hglue : ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') → G s d = G s' d')
    (hinj : ∀ s d s' d', EndTile s d → EndTile s' d' → G s d = G s' d' →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d))
    {T : Fin 4 → ℝ × ℝ → ℝ × ℝ} (cT : ∀ s, Continuous (T s))
    (T0 : ∀ d, T 0 d = (max (d.1 - 1) 0 + d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 + d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8))
    (T2 : ∀ d, T 2 d = (max (d.1 - 1) 0 - d.2 * max (1 - d.1) 0 / 8,
      max (1 - d.1) 0 - d.2 * max (min (d.1 - 1) (2 - d.1)) 0 / 8))
    (T1 : ∀ d, T 1 d = (d.1 + max (d.2 / 4 - d.1) 0 / 2 - max (d.2 / 4 - (1 - d.1)) 0 / 2,
      d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2))
    (T3 : ∀ d, T 3 d = (d.1, -(d.2 + max (min d.1 (1 - d.1) / 4 - d.2) 0 / 2)))
    (hrng : ∀ s d, EndTile s d → (-1 / 8 ≤ (T s d).1 ∧ (T s d).1 ≤ 1) ∧ (-1 < (T s d).2 ∧ (T s d).2 < 1) ∧
      ((T s d).2 = 0 → (∃ n : ℤ, (T s d).1 = n) → (s = 0 ∨ s = 2) ∧ d.1 = 1))
    (hsurj : ∀ t u, 0 ≤ t → t < 1 → -1 < u → u < 1 → (u = 0 → t ≠ 0) →
      ∃ s d, EndTile s d ∧ ((s = 0 ∨ s = 2) → d.1 ≠ 1) ∧ (T s d).2 = u ∧ ∃ n : ℤ, (T s d).1 = t + n)
    (hfib : ∀ s d s' d', EndTile s d → EndTile s' d' → ((s = 0 ∨ s = 2) → d.1 ≠ 1) →
      ((s' = 0 ∨ s' = 2) → d'.1 ≠ 1) → (T s d).2 = (T s' d').2 → (∃ n : ℤ, (T s d).1 = (T s' d').1 + n) →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d))
    (hglueT : ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') →
      (T s d).2 = (T s' d').2 ∧ ∃ n : ℤ, (T s d).1 = (T s' d').1 + n) :
    ∃ f : {z : Z // ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ z} ≃
        {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧ ¬(c.1 = 0 ∧ c.2 = 0)},
      Continuous f ∧ Continuous f.symm ∧
        ∀ s d h, EndTile s d → (f ⟨G s d, h⟩).1 = (((T s d).1 : AddCircle (1 : ℝ)), (T s d).2) := by
  let B : Set Z := {z | ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ z}
  let C : Set (AddCircle (1 : ℝ) × ℝ) := {c | (-1 < c.2 ∧ c.2 < 1) ∧ ¬(c.1 = 0 ∧ c.2 = 0)}
  let good : Fin 4 → ℝ × ℝ → Prop := fun s d => EndTile s d ∧ ((s = 0 ∨ s = 2) → d.1 ≠ 1)
  have circ : ∀ {t t' : ℝ}, ((t : AddCircle (1 : ℝ)) = t') ↔ ∃ n : ℤ, t = t' + n := by
    intro t t'
    rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff]
    refine exists_congr fun n => ?_
    rw [zsmul_eq_mul, mul_one]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
  have circ0 : ∀ {t : ℝ}, ((t : AddCircle (1 : ℝ)) = 0) ↔ ∃ n : ℤ, t = n := fun {t} => by
    rw [← AddCircle.coe_zero, circ]
    simp only [zero_add]
  let F : Fin 4 → ℝ × ℝ → AddCircle (1 : ℝ) × ℝ := fun s d => ((T s d).1, (T s d).2)
  have cF : ∀ s, Continuous (F s) := fun s =>
    ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_fst.comp (cT s))).prodMk (continuous_snd.comp (cT s))
  have tile₁ : ∀ {s : Fin 4} {d : ℝ × ℝ}, (s = 1 ∨ s = 3) → (EndTile s d ↔
      (0 ≤ d.1 ∧ d.1 ≤ 1) ∧ (0 ≤ d.2 ∧ d.2 < 1) ∧ (d.2 = 0 → 0 < d.1 ∧ d.1 < 1)) := fun hs => by
    unfold EndTile; rw [if_pos hs]
  have tile₀ : ∀ {s : Fin 4} {d : ℝ × ℝ}, ¬(s = 1 ∨ s = 3) → (EndTile s d ↔
      (0 < d.1 ∧ d.1 < 2) ∧ (0 ≤ d.2 ∧ d.2 ≤ 1) ∧ (d.1 = 1 → d.2 < 1)) := fun hs => by
    unfold EndTile; rw [if_neg hs]
  -- The points of the closed rectangles that go to the cylinder without `P`.
  let K : Fin 4 → Set (ℝ × ℝ) := fun s => if s = 1 ∨ s = 3 then Icc 0 1 ×ˢ Icc 0 1 else Icc 0 2 ×ˢ Icc 0 1
  have K₁ : ∀ {s : Fin 4}, (s = 1 ∨ s = 3) → K s = Icc 0 1 ×ˢ Icc 0 1 := fun hs => if_pos hs
  have K₀ : ∀ {s : Fin 4}, ¬(s = 1 ∨ s = 3) → K s = Icc 0 2 ×ˢ Icc 0 1 := fun hs => if_neg hs
  have cK : ∀ s, IsCompact (K s) := fun s => by
    by_cases hs : s = 1 ∨ s = 3
    · rw [K₁ hs]; exact isCompact_Icc.prod isCompact_Icc
    · rw [K₀ hs]; exact isCompact_Icc.prod isCompact_Icc
  have gK : ∀ {s d}, good s d → d ∈ K s := by
    intro s d ⟨h, _⟩
    by_cases hs : s = 1 ∨ s = 3
    · obtain ⟨h1, h2, -⟩ := (tile₁ hs).1 h
      rw [K₁ hs]; exact ⟨h1, h2.1, h2.2.le⟩
    · obtain ⟨h1, h2, -⟩ := (tile₀ hs).1 h
      rw [K₀ hs]; exact ⟨⟨h1.1.le, h1.2.le⟩, h2⟩
  have gC : ∀ {s d}, good s d → F s d ∈ C := by
    intro s d ⟨h, h'⟩
    obtain ⟨-, h2, h3⟩ := hrng s d h
    refine ⟨h2, fun ⟨e1, e2⟩ => ?_⟩
    obtain ⟨k1, k2⟩ := h3 e2 (circ0.1 e1)
    exact h' k1 k2
  have Cg : ∀ {s d}, d ∈ K s → F s d ∈ C → good s d := by
    rintro s ⟨a, b⟩ hK ⟨⟨h1, h2⟩, h3⟩
    have key : ∀ t u, T s (a, b) = (t, u) → (-1 < u ∧ u < 1) ∧ ¬(u = 0 ∧ ∃ n : ℤ, t = n) := by
      intro t u e
      change -1 < (T s (a, b)).2 at h1
      change (T s (a, b)).2 < 1 at h2
      change ¬((((T s (a, b)).1 : ℝ) : AddCircle (1 : ℝ)) = 0 ∧ (T s (a, b)).2 = 0) at h3
      rw [e] at h1 h2 h3
      exact ⟨⟨h1, h2⟩, fun h => h3 ⟨circ0.2 h.2, h.1⟩⟩
    by_cases hs : s = 1 ∨ s = 3
    · rw [K₁ hs] at hK
      obtain ⟨⟨p1, p2⟩, p3, p4⟩ := hK
      dsimp only at p1 p2 p3 p4
      have hs' : ¬(s = 0 ∨ s = 2) := by rcases hs with rfl | rfl <;> decide
      refine ⟨(tile₁ hs).2 ⟨⟨p1, p2⟩, ⟨p3, lt_of_le_of_ne p4 ?_⟩, ?_⟩, fun h => absurd h hs'⟩
      · rintro (rfl : b = 1)
        have m : max (min a (1 - a) / 4 - 1) 0 = 0 :=
          max_eq_right (by linarith [min_le_left a (1 - a)])
        rcases hs with rfl | rfl
        · have := (key _ _ (T1 _)).1.2
          dsimp only at this
          rw [m] at this; linarith
        · have := (key _ _ (T3 _)).1.1
          dsimp only at this
          rw [m] at this; linarith
      · rintro (rfl : b = 0)
        have end0 : ∀ n : ℤ, a = n → False := by
          rintro n rfl
          have m : min (n : ℝ) (1 - n) = 0 := by
            have a1 : (0 : ℤ) ≤ n := by exact_mod_cast p1
            have a2 : n ≤ 1 := by exact_mod_cast p2
            obtain rfl | rfl : n = 0 ∨ n = 1 := by omega
            · norm_num
            · norm_num
          rcases hs with rfl | rfl
          · refine (key _ _ (T1 _)).2 ⟨?_, n, ?_⟩
            · dsimp only; rw [m]; norm_num
            · dsimp only
              rw [max_eq_right (by linarith), max_eq_right (by linarith)]; ring
          · refine (key _ _ (T3 _)).2 ⟨?_, n, rfl⟩
            dsimp only; rw [m]; norm_num
        exact ⟨p1.lt_of_ne fun h => end0 0 (by rw [← h, Int.cast_zero]),
          p2.lt_of_ne fun h => end0 1 (by rw [h, Int.cast_one])⟩
    · rw [K₀ hs] at hK
      obtain ⟨⟨p1, p2⟩, p3, p4⟩ := hK
      dsimp only at p1 p2 p3 p4
      have hs' : s = 0 ∨ s = 2 :=
        (show ∀ s : Fin 4, ¬(s = 1 ∨ s = 3) → s = 0 ∨ s = 2 by decide) s hs
      -- The three lines that are left out.
      have a1 : a ≠ 1 := by
        rintro rfl
        have m : max (min (1 - 1 : ℝ) (2 - 1)) 0 = 0 := by norm_num
        have e : T s (1, b) = (0, 0) := by
          rcases hs' with rfl | rfl
          · rw [T0]; dsimp only; rw [m]; norm_num
          · rw [T2]; dsimp only; rw [m]; norm_num
        exact (key _ _ e).2 ⟨rfl, 0, by norm_num⟩
      have a0 : a ≠ 0 := by
        rintro rfl
        have m : max (min (0 - 1 : ℝ) (2 - 0)) 0 = 0 := by norm_num
        have e : (T s (0, b)).2 = 1 := by
          rcases hs' with rfl | rfl
          · rw [T0]; dsimp only; rw [m]; norm_num
          · rw [T2]; dsimp only; rw [m]; norm_num
        exact absurd (key _ _ rfl).1.2 (by rw [e]; exact lt_irrefl _)
      have a2 : a ≠ 2 := by
        rintro rfl
        have m : max (min (2 - 1 : ℝ) (2 - 2)) 0 = 0 := by norm_num
        have e : T s (2, b) = (1, 0) := by
          rcases hs' with rfl | rfl
          · rw [T0]; dsimp only; rw [m]; norm_num
          · rw [T2]; dsimp only; rw [m]; norm_num
        exact (key _ _ e).2 ⟨rfl, 1, by norm_num⟩
      exact ⟨(tile₀ hs).2 ⟨⟨p1.lt_of_ne' a0, p2.lt_of_ne a2⟩, ⟨p3, p4⟩, fun e => absurd e a1⟩, fun _ => a1⟩
  -- The two maps from the four rectangles.
  let D := Σ s : Fin 4, {d // good s d}
  have gB : ∀ {s d}, EndTile s d → (G s d ∈ B ↔ good s d) := by
    intro s d h
    refine ⟨fun hB => ⟨h, fun hs e => hB s d hs h e rfl⟩, fun hg s' d' hs' h' e he => ?_⟩
    rcases hinj s' d' s d h' h he with e' | e' | e'
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e'; exact hg.2 hs' e
    all_goals
      obtain ⟨a, b⟩ := d
      obtain ⟨a', b'⟩ := d'
      dsimp only at e
      subst e
    · generalize hm : (1 : ℝ) = m at e'
      cases e' with
      | left | right | low | loop | ray => exact absurd hs' (by decide)
      | mid => exact hg.2 (.inr rfl) hm.symm
    · generalize hm : (1 : ℝ) = m at e'
      cases e' with
      | left y => exact absurd (((tile₁ (.inl rfl)).1 h).2.2 (by dsimp only; linarith)).1 (lt_irrefl _)
      | right y => exact absurd (((tile₁ (.inl rfl)).1 h).2.2 (by dsimp only; linarith)).2 (lt_irrefl _)
      | low θ =>
        have := (((tile₁ (.inl rfl)).1 h).2.2 rfl).1
        dsimp only at this; linarith
      | loop θ =>
        have := (((tile₁ (.inr rfl)).1 h).2.2 rfl).1
        dsimp only at this; linarith
      | ray y => exact absurd hs' (by decide)
      | mid => exact hg.2 (.inl rfl) hm.symm
  let P : D → B := fun x => ⟨G x.1 x.2, (gB x.2.2.1).2 x.2.2⟩
  let Q : D → C := fun x => ⟨F x.1 x.2, gC x.2.2⟩
  have qP : IsQuotientMap P := by
    have c : Continuous P := by
      refine Continuous.subtype_mk (continuous_sigma fun s => ?_) _
      exact (cG s).comp (continuous_subtype_val.subtype_mk fun d => d.2.1)
    refine IsClosedMap.isQuotientMap (isClosedMap_of_finite_sigma fun s U hU => ?_) c ?_
    · obtain ⟨V, hV, rfl⟩ := isClosed_induced_iff.1 hU
      refine isClosed_induced_iff.2 ⟨_, hG s _ (hV.preimage continuous_subtype_val), ?_⟩
      ext ⟨z, hz⟩
      constructor
      · rintro ⟨⟨d, hd⟩, h1, h2⟩
        change G s d = z at h2
        subst h2
        exact ⟨⟨d, (gB hd).1 hz⟩, h1, rfl⟩
      · rintro ⟨⟨d, hd⟩, h1, h2⟩
        exact ⟨⟨d, hd.1⟩, h1, congrArg Subtype.val h2⟩
    · rintro ⟨z, hz⟩
      obtain ⟨s, d, hd, rfl⟩ := hcov z
      exact ⟨⟨s, d, (gB hd).1 hz⟩, rfl⟩
  have qQ : IsQuotientMap Q := by
    have c : Continuous Q := by
      refine Continuous.subtype_mk (continuous_sigma fun s => ?_) _
      exact (cF s).comp continuous_subtype_val
    refine IsClosedMap.isQuotientMap (isClosedMap_of_finite_sigma fun s U hU => ?_) c ?_
    · obtain ⟨V, hV, rfl⟩ := isClosed_induced_iff.1 hU
      refine isClosed_induced_iff.2 ⟨F s '' (K s ∩ V), ((cK s).inter_right hV).image (cF s) |>.isClosed, ?_⟩
      ext ⟨z, hz⟩
      constructor
      · rintro ⟨d, ⟨h1, h2⟩, h3⟩
        change F s d = z at h3
        subst h3
        exact ⟨⟨d, Cg h1 hz⟩, h2, rfl⟩
      · rintro ⟨⟨d, hd⟩, h1, h2⟩
        exact ⟨d, ⟨gK hd, h1⟩, congrArg Subtype.val h2⟩
    · rintro ⟨⟨t, u⟩, hu, hP⟩
      obtain ⟨t, ⟨t0, t1⟩, rfl⟩ := AddCircle.eq_coe_Ico t
      obtain ⟨s, d, h1, h2, h3, h4⟩ := hsurj t u t0 t1 hu.1 hu.2 fun e e' =>
        hP ⟨by dsimp only; rw [e', AddCircle.coe_zero], e⟩
      exact ⟨⟨s, d, h1, h2⟩, Subtype.ext (Prod.ext (circ.2 h4) h3)⟩
  have same : ∀ x y : D, P x = P y ↔ Q x = Q y := by
    rintro ⟨s, d, hd⟩ ⟨s', d', hd'⟩
    have glue : ∀ {s d s' d'}, good s d → good s' d' → EndGlue (s, d) (s', d') → F s d = F s' d' :=
      fun hd hd' h => by
        obtain ⟨e1, e2⟩ := hglueT _ _ _ _ hd.1 hd'.1 h
        exact Prod.ext (circ.2 e2) e1
    constructor
    · intro h
      refine Subtype.ext ?_
      rcases hinj s d s' d' hd.1 hd'.1 (congrArg Subtype.val h) with e | e | e
      · exact congrArg (fun x : Fin 4 × ℝ × ℝ => F x.1 x.2) e
      · exact glue hd hd' e
      · exact (glue hd' hd e).symm
    · intro h
      refine Subtype.ext ?_
      have h' : F s d = F s' d' := congrArg Subtype.val h
      rcases hfib s d s' d' hd.1 hd'.1 hd.2 hd'.2 (Prod.ext_iff.1 h').2 (circ.1 (Prod.ext_iff.1 h').1) with
        e | e | e
      · exact congrArg (fun x : Fin 4 × ℝ × ℝ => G x.1 x.2) e
      · exact hglue _ _ _ _ hd.1 hd'.1 e
      · exact (hglue _ _ _ _ hd'.1 hd.1 e).symm
  choose p hp using qP.surjective
  choose q hq using qQ.surjective
  have fP : ∀ x, Q (p (P x)) = Q x := fun x => (same _ _).1 (hp _)
  have gQ : ∀ x, P (q (Q x)) = P x := fun x => (same _ _).2 (hq _)
  refine ⟨⟨fun z => Q (p z), fun c => P (q c), fun z => ?_, fun c => ?_⟩, ?_, ?_, fun s d h hd => ?_⟩
  · dsimp only; rw [gQ, hp]
  · dsimp only; rw [fP, hq]
  · exact qP.continuous_iff.2 (qQ.continuous.congr fun x => (fP x).symm)
  · exact qQ.continuous_iff.2 (qP.continuous.congr fun x => (gQ x).symm)
  · exact congrArg Subtype.val (fP ⟨s, d, (gB hd).1 h⟩)

end QOU.Core.SimplexGluing
