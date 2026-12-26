import QOU.Core.CrossingMirror
import QOU.Transcendental.SimplexGluing.Crossing
import QOU.Transcendental.SimplexGluing.PillowAction

/-!
# SimplexGluing: a crossing with either letter is a shear of the pillowcase

* `crossShear b`: the shear `(x, y - x)` for the letter `false`, and `(x - y, y)` for the letter `true`.
* `crossDraw₁ b`, `crossDraw₂ b`: the drawings of the row after the first and after the second flip. Those for the
  letter `true` are the mirror images in the diagonal of those for the letter `false`.
* `exists_row_crossing`: let a row of four triangles be drawn on the pillowcase as in `chainDraw`. Up to an isotopy,
  the row after the three flips of a crossing is drawn as the image of the first row under the shear.

Archimedean step: T3 `exists_row_crossing`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open Point

/-- The shear of a crossing. -/
def crossShear (b : Bool) (x : ℝ × ℝ) : ℝ × ℝ := if b then (x.1 - x.2, x.2) else (x.1, x.2 - x.1)

/-- The row after the first flip of a crossing. -/
noncomputable def crossDraw₁ (b : Bool) (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  if b then
    (![flipDraw₁ 3 (a ∘ Equiv.swap 0 1), flipDraw₁ 2 (a ∘ Equiv.swap 0 1), flipDraw₁ 0 a, flipDraw₁ 1 a] s).swap
  else flipDraw₁ s a

/-- The row after the second flip of a crossing. -/
noncomputable def crossDraw₂ (b : Bool) (s : Fin 4) (a : Fin 3 → ℝ) : ℝ × ℝ :=
  if b then
    (![flipDraw₂ 3 (a ∘ Equiv.swap 0 1), flipDraw₂ 2 a, flipDraw₂ 0 a, flipDraw₂ 1 a] s).swap
  else flipDraw₂ s a

/-- **A crossing with either letter is a shear.** -/
theorem exists_row_crossing {Z : Type*} (b : Bool) {ν M₁ M₂ M₃ : Fin 4 → Point (Fin 3) ℝ 2 → Z}
    {q₀ q₁ q₂ : Point (Fin 4) ℝ 2 → Z}
    (h₀ : FlipMaps (Glue.blockF b 0) (Glue.blockG b 0) q₀ ν M₁)
    (h₁ : FlipMaps (Glue.blockF b 1) (Glue.blockG b 1) q₁
      (fun s (a : Point (Fin 3) ℝ 2) => M₁ s (a.map (Glue.blockρ b 0 s))) M₂)
    (h₂ : FlipMaps (Glue.blockF b 2) (Glue.blockG b 2) q₂
      (fun s (a : Point (Fin 3) ℝ 2) => M₂ s (a.map (Glue.blockρ b 1 s))) M₃)
    (f₀ : ∀ p p', foot p = foot p' → q₀ p = q₀ p') (f₁ : ∀ p p', foot p = foot p' → q₁ p = q₁ p')
    (f₂ : ∀ p p', foot p = foot p' → q₂ p = q₂ p') {h : Z → OpenPillow}
    (hν : ∀ s (a : Point (Fin 3) ℝ 2), (h (ν s a)).1 = Pillowcase.mk (chainDraw s a.coord)) :
    (∀ s (a : Point (Fin 3) ℝ 2), (h (M₁ s a)).1 = Pillowcase.mk (crossDraw₁ b s a.coord)) ∧
      ∃ W : OpenPillow ≃ OpenPillow, Continuous W ∧ Continuous W.symm ∧ IsotopicMaps (id : OpenPillow → OpenPillow) W ∧
        (∀ s (a : Point (Fin 3) ℝ 2), (W (h (M₂ s a))).1 = Pillowcase.mk (crossDraw₂ b s a.coord)) ∧
        ∀ s (a : Point (Fin 3) ℝ 2), (W (h (M₃ s (a.map (Glue.blockρ b 2 s))))).1 =
          Pillowcase.mk (crossShear b (chainDraw s a.coord)) := by
  cases b with
  | false => exact exists_crossing h₀ h₁ h₂ f₀ f₁ f₂ hν
  | true =>
    have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
    -- The reflection in the diagonal.
    obtain ⟨T, cT, cT', hT, hT'⟩ := exists_pillow_action (Equiv.prodComm ℝ ℝ) continuous_swap continuous_swap
      (fun {x y} ⟨m, n, h⟩ => ⟨n, m, h.imp And.symm And.symm⟩) (fun {x y} ⟨m, n, h⟩ => ⟨n, m, h.imp And.symm And.symm⟩)
      (fun x => by
        rw [Pillowcase.isCorner_mk, Pillowcase.isCorner_mk]
        exact ⟨fun ⟨m, n, e⟩ => ⟨n, m, congrArg Prod.swap e⟩, fun ⟨m, n, e⟩ => ⟨n, m, congrArg Prod.swap e⟩⟩)
    -- The row read backwards is the mirror image.
    have rev : ∀ s (a : Fin 3 → ℝ), chainDraw (Fin.rev s) (a ∘ Equiv.swap 0 1) = (chainDraw s a).swap := by
      intro s a
      have w : lineW (a ∘ Equiv.swap 0 1) = lineW a := by
        change 1 - |a 1 - a 0| = 1 - |a 0 - a 1|
        rw [abs_sub_comm]
      rcases four s with rfl | rfl | rfl | rfl
      · change ((lineW (a ∘ Equiv.swap 0 1) - a 2) / 2, 2 * a 1 + a 2) = _; rw [w]; rfl
      · change ((lineW (a ∘ Equiv.swap 0 1) + a 2) / 2, 2 * a 1 + a 2) = _; rw [w]; rfl
      · change (2 * a 0 + a 2, (lineW (a ∘ Equiv.swap 0 1) + a 2) / 2) = _; rw [w]; rfl
      · change (2 * a 0 + a 2, (lineW (a ∘ Equiv.swap 0 1) - a 2) / 2) = _; rw [w]; rfl
    have ss : ∀ a : Point (Fin 3) ℝ 2, (a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1) = a := fun a =>
      Point.ext (funext fun i => congrArg a.coord (by revert i; decide))
    obtain ⟨N₁, N₂, N₃, k₀, k₁, k₂, rfl, rfl, e₃⟩ := mirror_flips h₀ h₁ h₂
    have fs : ∀ p p' : Point (Fin 4) ℝ 2, foot p = foot p' →
        foot (p.map (Equiv.swap 0 1)) = foot (p'.map (Equiv.swap 0 1)) := fun p p' e => by
      have key : ∀ p : Point (Fin 4) ℝ 2, (foot (p.map (Equiv.swap 0 1))).coord =
          (foot p).coord ∘ Equiv.swap 0 1 := fun p => by
        rw [foot_coord, foot_coord]
        exact funext fun i => by fin_cases i <;> rfl
      exact Point.ext (by rw [key, key, e])
    obtain ⟨m1, W, cW, cW', iW, m2, m3⟩ := exists_crossing (h := fun z => T (h z)) k₀ k₁ k₂
      (fun p p' e => f₀ _ _ (fs p p' e)) f₁ (fun p p' e => f₂ _ _ (fs p p' e)) (fun s a => by
        rw [hT _ _ (hν s.rev _)]
        exact congrArg Pillowcase.mk (by
          change (chainDraw s.rev (a.coord ∘ Equiv.swap 0 1)).swap = _
          rw [rev, Prod.swap_swap]))
    -- Back from the mirror.
    have back : ∀ {z : OpenPillow} {x : ℝ × ℝ}, (T z).1 = Pillowcase.mk x → z.1 = Pillowcase.mk x.swap :=
      fun {z x} e => by have := hT' _ _ e; rwa [T.symm_apply_apply] at this
    refine ⟨fun s a => ?_, (T.trans W).trans T.symm, cT'.comp (cW.comp cT), cT'.comp (cW'.comp cT), ?_,
      fun s a => ?_, fun s a => ?_⟩
    · rcases four s with rfl | rfl | rfl | rfl
      · exact back (by
          have := m1 3 (a.map (Equiv.swap 0 1))
          change (T (h (M₁ 0 ((a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1))))).1 = _ at this
          rwa [ss a] at this)
      · exact back (by
          have := m1 2 (a.map (Equiv.swap 0 1))
          change (T (h (M₁ 1 ((a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1))))).1 = _ at this
          rwa [ss a] at this)
      · exact back (m1 0 a)
      · exact back (m1 1 a)
    · obtain ⟨-, -, conj⟩ := isotopicMaps_rules (f := (id : OpenPillow → OpenPillow)) (g := W) (k := W)
        (Y' := OpenPillow)
      obtain ⟨Φ, c, c', h0, h1⟩ := conj T.symm cT' cT iW
      refine ⟨Φ, c, c', h0, fun z => ?_⟩
      have := h1 (T z)
      change Φ 1 (T.symm (T z)) = T.symm (W (T z)) at this
      rwa [T.symm_apply_apply] at this
    · rcases four s with rfl | rfl | rfl | rfl
      · have := m2 3 (a.map (Equiv.swap 0 1))
        change (W (T (h (M₂ 0 ((a.map (Equiv.swap 0 1)).map (Equiv.swap 0 1)))))).1 = _ at this
        rw [ss a] at this
        exact hT' _ _ this
      · exact hT' _ _ (m2 2 a)
      · exact hT' _ _ (m2 0 a)
      · exact hT' _ _ (m2 1 a)
    · have := m3 s.rev (a.map (Equiv.swap 0 1))
      rw [e₃, Fin.rev_rev, ss a] at this
      refine (hT' _ _ this).trans (congrArg _ ?_)
      change (Prod.mk _ _ : ℝ × ℝ).swap = _
      rw [show (a.map (Equiv.swap 0 1)).coord = a.coord ∘ Equiv.swap 0 1 from rfl, rev]
      rfl

end QOU.Core.SimplexGluing
