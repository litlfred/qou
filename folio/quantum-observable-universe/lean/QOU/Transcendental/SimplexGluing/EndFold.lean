import QOU.Transcendental.SimplexGluing.EndBand
import QOU.Transcendental.SimplexGluing.EndSurface
import QOU.Transcendental.SimplexGluing.Zip

/-!
# SimplexGluing: a folded end is a ball without two arcs

`Z` is glued from the four rectangles `EndTile s`, and it is folded by `G s d ↦ G (s + 2) d`.

* `exists_folded_end`: `Z × [0, 1]` with the bottom folded is the cylinder `ℝ / ℤ × (-1, 1)` times `[0, 1]`, without
  two strands that start at the same point `P` of the bottom, and with the bottom folded by the reflection
  `(t, u) ↦ (t, -u)`. The top `Z × {1}` goes to the top by a homeomorphism `f` of `Z` with the cylinder without two
  points.

The two ends of the cylinder are two punctures of a sphere `S`. The product `S × [0, 1]` with the bottom folded by a
reflection is a ball: it is one half of `S × [-1, 1]`. So a folded end is a ball without two arcs: the line of the
two punctures `u = ± 1`, and the two strands that meet at `P`.

Archimedean step: T3 `exists_folded_end`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

set_option maxHeartbeats 1000000 in
/-- **A folded end is a ball without two arcs.** -/
theorem exists_folded_end {Z : Type*} [TopologicalSpace Z] {G : Fin 4 → ℝ × ℝ → Z}
    (cG : ∀ s, Continuous fun d : {d : ℝ × ℝ // EndTile s d} => G s d)
    (hG : ∀ s, IsClosedMap fun d : {d : ℝ × ℝ // EndTile s d} => G s d) (hcov : ∀ z, ∃ s d, EndTile s d ∧ G s d = z)
    (hglue : ∀ s d s' d', EndTile s d → EndTile s' d' → EndGlue (s, d) (s', d') → G s d = G s' d')
    (hinj : ∀ s d s' d', EndTile s d → EndTile s' d' → G s d = G s' d' →
      (s, d) = (s', d') ∨ EndGlue (s, d) (s', d') ∨ EndGlue (s', d') (s, d)) {r₀ : Z → Z → Prop}
    (hr₀ : ∀ z z', r₀ z z' ↔ ∃ s d, EndTile s d ∧ G s d = z ∧ G (s + 2) d = z') :
    ∃ f : Z ≃ {c : AddCircle (1 : ℝ) × ℝ // (-1 < c.2 ∧ c.2 < 1) ∧
        c ≠ (((9 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 / 32) ∧ c ≠ (((-(1 / 16) : ℝ) : AddCircle (1 : ℝ)), -(1 / 16))},
      Continuous f ∧ Continuous f.symm ∧ ∀ r₁ : Z → Z → Prop,
      ∃ e : Folded (fun _ => (1 : ℝ)) r₀ r₁ ≃
        Quot fun x y : {x : (AddCircle (1 : ℝ) × ℝ) × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (-1 < x.1.2 ∧ x.1.2 < 1) ∧
            x.1 ≠ (((9 * x.2 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * x.2 / 32) ∧
            x.1 ≠ (((-(x.2 / 16) : ℝ) : AddCircle (1 : ℝ)), -(x.2 / 16))} =>
          (y.1.1 = (x.1.1.1, -x.1.1.2) ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨
          ((∃ c c', r₁ (f.symm c) (f.symm c') ∧ x.1.1 = c.1 ∧ y.1.1 = c'.1) ∧ x.1.2 = 1 ∧ y.1.2 = 1),
        Continuous e ∧ Continuous e.symm ∧
          ∀ z h h', e (Quot.mk _ ⟨(z, 1), h⟩) = Quot.mk _ ⟨((f z).1, 1), h'⟩ := by
  obtain ⟨T, f, g, T1, T3, T0, T2, cf, cf', cg, cg', g2, gtop, gbot⟩ := exists_end_surface cG hG hcov hglue hinj
  obtain ⟨κ, C, k, hκ, hC, hCc, hCκ, kC, kκ, hr, hr', arcs, even, odd⟩ :=
    exists_end_band cG hG hcov hglue hinj T1 T3 T0 T2
  refine ⟨f, cf, cf', fun r₁ => ?_⟩
  have cδ : Continuous fun j : {m : ℝ // 0 < m ∧ m < 2} => |j.1 - 1| :=
    continuous_abs.comp (continuous_subtype_val.sub continuous_const)
  obtain ⟨e₁, ce, ce', etop⟩ := exists_zip_band cδ (fun j => ⟨abs_nonneg _, abs_le.2 ⟨by linarith [j.2.1],
    by linarith [j.2.2]⟩⟩) hκ hC hCc hCκ kC kκ (r₀ := r₀) (fun y y' h1 h2 h3 => (hr₀ _ _).2 (hr y y' h1 h2 h3))
    (fun z z' h => hr' z z' ((hr₀ _ _).1 h)) r₁
  let X := {x : Z × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.2 = 0 → ∀ y, κ y = x.1 → |y.1.2.1 - 1| ≠ 0)}
  let X₁ := {x : Z × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧
    (x.2 = 0 → ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ x.1)}
  let N := {x : (AddCircle (1 : ℝ) × ℝ) × ℝ // (0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (-1 < x.1.2 ∧ x.1.2 < 1) ∧
    x.1 ≠ (((9 * x.2 / 32 : ℝ) : AddCircle (1 : ℝ)), 9 * x.2 / 32) ∧
    x.1 ≠ (((-(x.2 / 16) : ℝ) : AddCircle (1 : ℝ)), -(x.2 / 16))}
  have hX : ∀ x : Z × ℝ, ((0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.2 = 0 → ∀ y, κ y = x.1 → |y.1.2.1 - 1| ≠ 0)) ↔
      ((0 ≤ x.2 ∧ x.2 ≤ 1) ∧ (x.2 = 0 → ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 → G s d ≠ x.1)) := fun x =>
    and_congr_right fun _ => forall_congr' fun _ => arcs x.1
  let g' : X ≃ N := (Equiv.subtypeEquivRight hX).trans g
  have cg₁ : Continuous g' := cg.comp (Continuous.subtype_mk continuous_subtype_val _)
  have cg₁' : Continuous g'.symm := (Continuous.subtype_mk continuous_subtype_val _ : Continuous
    (Equiv.subtypeEquivRight hX).symm).comp cg'
  have g'2 : ∀ x, (g' x).1.2 = x.1.2 := fun x => g2 _
  -- The collapsed points of the rectangles 1 and 3.
  have off : ∀ s' d', EndTile s' d' → (s' = 0 ∨ s' = 2 → d'.1 ≠ 1) → ∀ s d, s = 0 ∨ s = 2 → EndTile s d → d.1 = 1 →
      G s d ≠ G s' d' := by
    rintro s' ⟨a', b'⟩ hd' h' s ⟨a, b⟩ hs hd (rfl : a = 1) e
    have hb := ((endTile_even hs).1 hd).2.2 rfl
    rcases hinj _ _ _ _ hd hd' e with e | e | e
    · obtain ⟨e1, e2⟩ := Prod.mk.inj e
      rw [e1] at hs
      exact h' hs (Prod.mk.inj e2).1.symm
    · rw [endGlue_iff] at e
      rcases e with ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨rfl, -⟩ | ⟨-, rfl, -, h, -⟩
      all_goals first | exact absurd hs (by decide) | skip
      exact h' (.inr rfl) h
    · rw [endGlue_iff] at e
      rcases e with ⟨-, -, -, -, h⟩ | ⟨-, -, -, -, h⟩ | ⟨-, -, -, -, h⟩ | ⟨-, -, -, -, h⟩ | ⟨-, rfl, -⟩ |
        ⟨rfl, -, -, h, -⟩
      · linarith
      · linarith
      · linarith
      · linarith
      · exact absurd hs (by decide)
      · exact h' (.inl rfl) h.symm
  have pt : ∀ s d, s = 1 ∨ s = 3 → EndTile s d → ∃ h, (g' ⟨(k (G s d), 0), h⟩).1 =
      (((d.1 : AddCircle (1 : ℝ)), if s = 1 then d.2 else -d.2), 0) := by
    intro s d hs hd
    obtain ⟨-, s', d', t1, t2, t3, t4, n, t5⟩ := odd s d hs hd
    have h0 : ∀ z, z = G s' d' → ∀ hz, (g ⟨(z, 0), hz⟩).1.1 = (((T s' d').1 : AddCircle (1 : ℝ)), (T s' d').2) := by
      rintro z rfl hz; exact gbot s' d' hz t1
    refine ⟨(hX _).2 ⟨⟨le_rfl, zero_le_one⟩, fun _ => ?_⟩, Prod.ext ((h0 _ t3 _).trans ?_) (g2 _)⟩
    · dsimp only; rw [t3]; exact off s' d' t1 t2
    · rw [t4, t5]
      refine Prod.ext ?_ rfl
      dsimp only
      rw [AddCircle.coe_add, add_eq_left, AddCircle.coe_eq_zero_iff]
      exact ⟨n, by rw [zsmul_eq_mul, mul_one]⟩
  have t13 : ∀ {d : ℝ × ℝ}, EndTile 1 d ↔ EndTile 3 d := fun {d} =>
    (endTile_odd (.inl rfl)).trans (endTile_odd (.inr rfl)).symm
  have sym : ∀ {x y : N} (R : Prop), y.1 = ((x.1.1.1, -x.1.1.2), 0) → x.1.2 = 0 →
      (y.1.1 = (x.1.1.1, -x.1.1.2) ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨ R := fun R h h' =>
    .inl ⟨congrArg Prod.fst h, h', congrArg Prod.snd h⟩
  have per : ((0 : ℝ) : AddCircle (1 : ℝ)) = ((1 : ℝ) : AddCircle (1 : ℝ)) :=
    (AddCircle.coe_period 1).symm
  let R := fun x y : X => ((∃ z z', r₀ z z' ∧ (∀ y, κ y = z → 1 ≤ |y.1.1|) ∧ (∀ y, κ y = z' → 1 ≤ |y.1.1|) ∧
    x.1.1 = k z ∧ y.1.1 = k z') ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨ (r₁ x.1.1 y.1.1 ∧ x.1.2 = 1 ∧ y.1.2 = 1)
  let R' := fun x y : N => (y.1.1 = (x.1.1.1, -x.1.1.2) ∧ x.1.2 = 0 ∧ y.1.2 = 0) ∨
    ((∃ c c', r₁ (f.symm c) (f.symm c') ∧ x.1.1 = c.1 ∧ y.1.1 = c'.1) ∧ x.1.2 = 1 ∧ y.1.2 = 1)
  -- The folding goes to the reflection.
  have fwd : ∀ x y : X, R x y → Quot.mk R' (g' x) = Quot.mk R' (g' y) := by
    rintro ⟨⟨x, l⟩, hx⟩ ⟨⟨y, l'⟩, hy⟩ (⟨⟨z, z', h, o, o', e1, e2⟩, h1, h2⟩ | ⟨h, h1, h2⟩)
    · dsimp only at e1 e2 h1 h2
      subst e1 e2 h1 h2
      obtain ⟨s, ⟨a, b⟩, hd, rfl, rfl⟩ := (hr₀ _ _).1 h
      -- The pairs of points of the rectangles 1 and 3.
      have p13 : ∀ {d : ℝ × ℝ}, EndTile 1 d → ∀ hx hy, R' (g' ⟨(k (G 1 d), 0), hx⟩) (g' ⟨(k (G 3 d), 0), hy⟩) := by
        intro d hd hx hy
        obtain ⟨_, e1⟩ := pt 1 d (.inl rfl) hd
        obtain ⟨_, e2⟩ := pt 3 d (.inr rfl) (t13.1 hd)
        rw [if_pos rfl] at e1
        rw [if_neg (by decide)] at e2
        refine sym _ ?_ (congrArg Prod.snd e1)
        rw [e1, e2]
      have fin4 : s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by fin_cases s <;> decide
      -- The sides of the rectangles 0 and 2.
      have p02 : EndTile 0 (a, b) → b = 1 → ∀ hx hy,
          Quot.mk R' (g' ⟨(k (G 0 (a, b)), 0), hx⟩) = Quot.mk R' (g' ⟨(k (G 2 (a, b)), 0), hy⟩) := by
        rintro hd rfl
        have hd' : EndTile 2 (a, 1) := (endTile_even (.inr rfl)).2 ((endTile_even (.inl rfl)).1 hd)
        obtain ⟨⟨h1, h2⟩, -, h3⟩ := (endTile_even (.inl rfl)).1 hd
        rcases lt_or_gt_of_ne (fun e => lt_irrefl _ (h3 e) : a ≠ 1) with h | h
        · have t0 : EndTile 1 (0, 1 - a) := (endTile_odd (.inl rfl)).2 ⟨⟨le_rfl, zero_le_one⟩,
            ⟨by linarith, by linarith⟩, fun e => by linarith⟩
          have t1 : EndTile 1 (1, 1 - a) := (endTile_odd (.inl rfl)).2 ⟨⟨zero_le_one, le_rfl⟩,
            ⟨by linarith, by linarith⟩, fun e => by linarith⟩
          have e0 : G 0 (a, 1) = G 1 (0, 1 - a) :=
            (hglue _ _ _ _ t0 hd (endGlue_iff.2 (.inl ⟨rfl, rfl, rfl, by ring, rfl⟩))).symm
          have e1 : G 2 (a, 1) = G 1 (1, 1 - a) :=
            (hglue _ _ _ _ t1 hd' (endGlue_iff.2 (.inr (.inl ⟨rfl, rfl, rfl, by ring, rfl⟩)))).symm
          rw [e0, e1]
          intro hx hy
          obtain ⟨_, k0⟩ := pt 1 _ (.inl rfl) t0
          obtain ⟨_, k1⟩ := pt 1 _ (.inl rfl) t1
          rw [if_pos rfl] at k0 k1
          exact congrArg _ (Subtype.ext (k0.trans ((congrArg (fun t => ((t, 1 - a), (0 : ℝ))) per).trans k1.symm)))
        · have t0 : EndTile 1 (a - 1, 0) := (endTile_odd (.inl rfl)).2 ⟨⟨by linarith, by linarith⟩,
            ⟨le_rfl, one_pos⟩, fun _ => ⟨by linarith, by linarith⟩⟩
          have e0 : G 0 (a, 1) = G 1 (a - 1, 0) :=
            (hglue _ _ _ _ t0 hd (endGlue_iff.2 (.inr (.inr (.inl ⟨rfl, rfl, rfl, by ring, rfl⟩))))).symm
          have e1 : G 2 (a, 1) = G 3 (a - 1, 0) :=
            (hglue _ _ _ _ (t13.1 t0) hd'
              (endGlue_iff.2 (.inr (.inr (.inr (.inl ⟨rfl, rfl, rfl, by ring, rfl⟩)))))).symm
          rw [e0, e1]
          exact fun hx hy => Quot.sound (p13 t0 hx hy)
      rcases fin4 with rfl | rfl | rfl | rfl
      · exact p02 hd (even _ _ (.inl rfl) hd o) hx hy
      · exact Quot.sound (p13 hd hx hy)
      · exact (p02 ((endTile_even (.inl rfl)).2 ((endTile_even (.inr rfl)).1 hd)) (even _ _ (.inr rfl) hd o) hy hx).symm
      · exact (Quot.sound (p13 (t13.2 hd) hy hx)).symm
    · dsimp only at h h1 h2
      subst h1 h2
      exact Quot.sound (.inr ⟨⟨f x, f y, by rw [f.symm_apply_apply, f.symm_apply_apply]; exact h, gtop _ rfl,
        gtop _ rfl⟩, g'2 _, g'2 _⟩)
  -- The reflection comes from the folding.
  have bwd : ∀ x y : X, R' (g' x) (g' y) → Quot.mk R x = Quot.mk R y := by
    rintro ⟨⟨x, l⟩, hx⟩ ⟨⟨y, l'⟩, hy⟩ (⟨h, h1, h2⟩ | ⟨⟨z, z', h, e1, e2⟩, h1, h2⟩)
    · rw [g'2] at h1 h2
      dsimp only at h1 h2
      subst h1 h2
      obtain ⟨-, ⟨u1, u2⟩, hP, -⟩ := (g' ⟨(x, 0), hx⟩).2
      rw [g'2] at hP
      generalize hc : (g' ⟨(x, 0), hx⟩).1.1 = c at h u1 u2 hP
      obtain ⟨t, u⟩ := c
      obtain ⟨t, ⟨t0, t1⟩, rfl⟩ := AddCircle.eq_coe_Ico t
      dsimp only at h u1 u2 hP
      have find : ∀ {w l} (hw : _) {s} {d : ℝ × ℝ}, s = 1 ∨ s = 3 → EndTile s d → l = 0 → (g' ⟨(w, l), hw⟩).1.1 =
          ((d.1 : AddCircle (1 : ℝ)), if s = 1 then d.2 else -d.2) → w = k (G s d) := by
        rintro w l hw s d hs hd rfl e
        obtain ⟨h, e'⟩ := pt s d hs hd
        have : g' ⟨(w, 0), hw⟩ = g' ⟨(k (G s d), 0), h⟩ := by
          refine Subtype.ext (Eq.trans ?_ e'.symm)
          exact Prod.ext e (g'2 _)
        exact congrArg (fun x : X => x.1.1) (g'.injective this)
      rcases le_total 0 u with hu | hu
      · have hd : EndTile 1 (t, u) := (endTile_odd (.inl rfl)).2 ⟨⟨t0, t1.le⟩, ⟨hu, u2⟩, fun e => ⟨lt_of_le_of_ne t0
          fun e' => hP (by rw [← e', e]; norm_num), t1⟩⟩
        refine Quot.sound (.inl ⟨⟨G 1 (t, u), G 3 (t, u), (hr₀ _ _).2 ⟨1, _, hd, rfl, rfl⟩,
          (odd _ _ (.inl rfl) hd).1, (odd _ _ (.inr rfl) (t13.1 hd)).1, ?_, ?_⟩, rfl, rfl⟩)
        · exact find hx (.inl rfl) hd rfl (by rw [if_pos rfl]; exact hc)
        · exact find hy (.inr rfl) (t13.1 hd) rfl (by rw [if_neg (by decide)]; exact h)
      · have hd : EndTile 3 (t, -u) := (endTile_odd (.inr rfl)).2 ⟨⟨t0, t1.le⟩, ⟨by linarith, by linarith⟩, fun e =>
          ⟨lt_of_le_of_ne t0 fun e' => hP (by rw [← e', neg_eq_zero.1 e]; norm_num), t1⟩⟩
        refine Quot.sound (.inl ⟨⟨G 3 (t, -u), G 1 (t, -u), (hr₀ _ _).2 ⟨3, _, hd, rfl, rfl⟩,
          (odd _ _ (.inr rfl) hd).1, (odd _ _ (.inl rfl) (t13.2 hd)).1, ?_, ?_⟩, rfl, rfl⟩)
        · exact find hx (.inr rfl) hd rfl (by rw [if_neg (by decide)]; dsimp only; rw [neg_neg]; exact hc)
        · exact find hy (.inl rfl) (t13.2 hd) rfl (by rw [if_pos rfl]; exact h)
    · rw [g'2] at h1 h2
      dsimp only at h1 h2
      subst h1 h2
      have x1 : x = f.symm z := f.eq_symm_apply.2 (Subtype.ext ((gtop _ rfl).symm.trans e1))
      have y1 : y = f.symm z' := f.eq_symm_apply.2 (Subtype.ext ((gtop _ rfl).symm.trans e2))
      exact Quot.sound (.inr ⟨by dsimp only; rw [x1, y1]; exact h, rfl, rfl⟩)
  let e₂ : Quot R ≃ Quot R' :=
    ⟨Quot.lift (fun x => Quot.mk R' (g' x)) fwd, Quot.lift (fun x => Quot.mk R (g'.symm x)) fun x y h =>
      bwd _ _ (by rw [g'.apply_symm_apply, g'.apply_symm_apply]; exact h),
      by rintro ⟨x⟩; exact congrArg (Quot.mk R) (g'.symm_apply_apply x),
      by rintro ⟨x⟩; exact congrArg (Quot.mk R') (g'.apply_symm_apply x)⟩
  have ce₂ : Continuous e₂ := continuous_quot_lift _ (continuous_quot_mk.comp cg₁)
  have ce₂' : Continuous e₂.symm := continuous_quot_lift _ (continuous_quot_mk.comp cg₁')
  refine ⟨e₁.trans e₂, ce₂.comp ce, ce'.comp ce₂', fun z h h' => ?_⟩
  have hz : ((0 : ℝ) ≤ 1 ∧ (1 : ℝ) ≤ 1) ∧ ((1 : ℝ) = 0 → ∀ y, κ y = z → |y.1.2.1 - 1| ≠ 0) :=
    ⟨h, fun e => absurd e one_ne_zero⟩
  change e₂ (e₁ (Quot.mk _ ⟨(z, 1), h⟩)) = _
  rw [etop z h hz]
  exact congrArg (Quot.mk R') (Subtype.ext (Prod.ext (gtop _ rfl) (g'2 _)))

end QOU.Core.SimplexGluing
