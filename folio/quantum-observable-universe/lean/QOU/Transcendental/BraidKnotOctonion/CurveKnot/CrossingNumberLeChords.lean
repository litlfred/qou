/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ChordDiagram
import BraidKnotOctonion.Topology.PL.Shear
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.DeltaEquivMapOfPath

/-!
# The crossing number is at most the number of chords in a generic direction

Let `P` be a knot polygon and `v` a direction with `v₂ > 0` such that no line parallel to `v` meets
`P` at a vertex and a second point, and no line parallel to `v` meets `P` in three points. Shearing
along `v` (`shear v 1`) turns the projection along `v` into the vertical projection. The shears
`shear v θ`, `θ ∈ [0, 1]`, are injective and move continuously from the identity, so the sheared
knot has the knot type of `P` (`deltaEquiv_map_of_path`). Its diagram is regular, with one double
point for each chord of `P` parallel to `v` (`chordDiagram`). Hence the crossing number of the
type of `P` is at most the number of chords (`crossingNumber_knotOf_le_encard_chords`); when there
are infinitely many chords the bound is trivial. The chords avoid the vertices and join
distinct edges.

Archimedean step: T3 crossingNumber_knotOf_le_encard_chords

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

/-- **The crossing number of a knot polygon is at most its number of chords parallel to a generic
direction.** -/
theorem crossingNumber_knotOf_le_encard_chords {P : Polygon ℝ (Fin 3 → ℝ)} (hP : P.IsSimple)
    {v : Fin 3 → ℝ} (hv : 0 < v 2)
    (hvert : ∀ k, ∀ y ∈ P.carrier, ∀ l : ℝ, y - P.v k = l • v → y = P.v k)
    (htrip : ∀ x ∈ P.carrier, ∀ y ∈ P.carrier, ∀ z ∈ P.carrier, (∃ l : ℝ, y - x = l • v) →
      (∃ m : ℝ, z - x = m • v) → x = y ∨ x = z ∨ y = z) :
    (crossingNumber (⟦knotOf P hP⟧ : Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))) : ℕ∞) ≤
      (chords P (shear v 1) (LinearMap.proj 2)).encard ∧
      ∀ q ∈ chords P (shear v 1) (LinearMap.proj 2),
        Int.fract q.1 ≠ 0 ∧ Int.fract q.2 ≠ 0 ∧ P.idx q.1 ≠ P.idx q.2 := by
  -- two points have the same sheared shadow exactly when they differ by a multiple of `v`
  have hpar : ∀ x y : Fin 3 → ℝ, pr (shear v 1 x) = pr (shear v 1 y) →
      x - y = ((x 2 - y 2) / v 2) • v := by
    intro x y h
    obtain ⟨h0, h1⟩ := (pr_shear_one_eq_iff (v := v) (x := x) y).mp h
    have hv0 : v 2 ≠ 0 := hv.ne'
    funext i
    fin_cases i
    · show x 0 - y 0 = (x 2 - y 2) / v 2 * v 0; field_simp; linear_combination h0
    · show x 1 - y 1 = (x 2 - y 2) / v 2 * v 1; field_simp; linear_combination h1
    · show x 2 - y 2 = (x 2 - y 2) / v 2 * v 2; field_simp
  have hinj : Function.Injective (shear v 1) := shear_injective (by simpa using hv.ne')
  obtain ⟨hreg, hdp, hinjOn, hint⟩ := chordDiagram hP hinj (h := LinearMap.proj 2)
    (fun a ha h2 => by
      have := hpar a 0 (by rw [ha, map_zero, map_zero])
      simpa [show a 2 = 0 from h2] using this)
    (fun k y hy h => hvert k y hy _ (hpar y (P.v k) h))
    (fun x hx y hy z hz hxy hxz =>
      htrip x hx y hy z hz ⟨_, hpar y x hxy.symm⟩ ⟨_, hpar z x hxz.symm⟩)
  -- the sheared knot has the type of the knot
  have hpath : ∀ θ : Icc (0 : ℝ) 1, Function.Injective (shear v (θ : ℝ)) := fun θ =>
    shear_injective (by
      rcases eq_or_lt_of_le θ.2.2 with h | h
      · rw [h]; simpa using hv.ne'
      · nlinarith [mul_nonneg θ.2.1 hv.le])
  have hcont : ∀ e : Fin 3 → ℝ, Continuous fun θ : Icc (0 : ℝ) 1 => shear v (θ : ℝ) e := by
    intro e
    refine continuous_pi fun i => ?_
    fin_cases i
    · simp only [Fin.zero_eta, shear_apply_zero]; fun_prop
    · simp only [Fin.mk_one, shear_apply_one]; fun_prop
    · simp only [Fin.reduceFinMk, shear_apply_two]; fun_prop
  haveI : PreconnectedSpace (Icc (0 : ℝ) 1) := Subtype.preconnectedSpace isPreconnected_Icc
  have hD := PolygonalLink.deltaEquiv_map_of_path (knotOf P hP) (fun θ : Icc (0 : ℝ) 1 => shear v θ)
    hpath hcont ⟨1, by norm_num, le_rfl⟩ ⟨0, le_rfl, by norm_num⟩
  have hid : ∀ (A : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) (hA : Function.Injective A),
      A = LinearMap.id → (knotOf P hP).map A hA = knotOf P hP := by
    rintro A hA rfl; exact PolygonalLink.map_id _
  have h0 : (knotOf P hP).map (shear v ((⟨0, le_rfl, by norm_num⟩ : Icc (0 : ℝ) 1) : ℝ))
      (hpath _) = knotOf P hP := hid _ _ (shear_zero v)
  rw [h0] at hD
  have hK : (⟦(knotOf P hP).map (shear v 1) hinj⟧ :
      Quotient (deltaSetoid (𝕜 := ℝ) (E := Fin 3 → ℝ))) = ⟦knotOf P hP⟧ := Quotient.sound hD
  refine ⟨?_, hint⟩
  by_cases hfin : (chords P (shear v 1) (LinearMap.proj 2)).Finite
  · have hDg : ((knotOf P hP).map (shear v 1) hinj).IsDiagram :=
      ⟨hreg, by rw [hdp]; exact hfin.image _⟩
    have hle := crossingNumber_le hK hDg
    rw [hdp, Set.ncard_image_of_injOn hinjOn] at hle
    rw [← hfin.cast_ncard_eq]; exact_mod_cast hle
  · rw [Set.Infinite.encard_eq hfin]; exact le_top

end QOU.MathlibExt.PL
