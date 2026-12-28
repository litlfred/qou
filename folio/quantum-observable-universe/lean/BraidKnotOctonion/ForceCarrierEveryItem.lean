import BraidKnotOctonion.ElectronShellSurface
import BraidKnotOctonion.BringEulerEveryItem
import QOU.BringsSurface.BringH1Standard

/-!
# The torus knots with the genus of Bring's surface

`force_carrier_bring_every_item`: the torus knot `T(m, n)` is the closure of the braid `(σ₁ ⋯ σ_{m-1})ⁿ`. Its genus is
`(m - 1)(n - 1)/2`, and it is the genus `4` of Bring's surface exactly for `T(2, 9)` and `T(3, 5)`. A Seifert surface of genus `4` of such
a knot has a first homology of rank `8`, and the first cohomology of the map of Bring's surface is free of rank `8`.
-/

set_option autoImplicit false

namespace QOU.BraidKnotOctonion.ForceCarrier

open QOU.BraidKnot QOU.LinkCarrier QOU.Knot.BraidClosure QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

/-- The torus knot `T(m, n)` as the closure of `(σ₁ ⋯ σ_{m-1})ⁿ` on `m` strands. -/
noncomputable abbrev torusKnot (m n : ℕ) : PolygonalLink ℝ (Fin 3 → ℝ) := closureLink (toBraidWord (pos (torusWord (m - 1) n)))

/-- **`prop:force-carrier-bring-uniqueness`, every item.**
1. For coprime `2 ≤ m ≤ n` the link `T(m, n)` is a knot of genus `(m - 1)(n - 1)/2`. The genus is that of Bring's surface exactly for
   `(m, n) = (2, 9)` and `(3, 5)`.
2. Every Seifert surface of least genus of such a knot has a first homology of rank `8`, over every domain.
3. Every Riemann surface of Bring's curve has genus `4`, and one exists. The first cohomology of the Bring map is free of rank `8`
   over every commutative ring in which `30` is a unit. -/
theorem force_carrier_bring_every_item :
    (∀ X : CompactRiemannSurface, IsCurve X bringEqs → ∀ m n : ℕ, 2 ≤ m → m ≤ n → m.Coprime n →
      (torusKnot m n).k = 1 ∧ 2 * seifertGenus (torusKnot m n) = (m - 1) * (n - 1) ∧
      ((seifertGenus (torusKnot m n) : ℤ) = genus X ↔ (m = 2 ∧ n = 9) ∨ (m = 3 ∧ n = 5)) ∧
      ((seifertGenus (torusKnot m n) : ℤ) = genus X → ∀ S : SeifertSurface (torusKnot m n), S.HasGenus (seifertGenus (torusKnot m n)) →
        (∃ o, S.IsOrientation o) ∧ ∀ (R : Type) [CommRing R] [IsDomain R] (o : S.edges → _) (ho : S.IsOrientation o),
          Module.finrank R (SeifertSurface.H₁ R ho) = 8)) ∧
    ((∃ X : CompactRiemannSurface, IsCurve X bringEqs) ∧ ∀ X : CompactRiemannSurface, IsCurve X bringEqs → genus X = 4) ∧
    ∀ (R : Type) [CommRing R], IsUnit (30 : R) → Nonempty (QOU.BringsSurface.BringH1Standard.H1 R ≃ₗ[R] (Fin 8 → R)) := by
  obtain ⟨hex, hX⟩ := BringEuler.bring_surface_euler
  refine ⟨fun X h m n hm hmn hco => ?_, ⟨hex, fun X h => (hX X h).1⟩, fun R _ h30 => ?_⟩
  · rw [(hX X h).1]
    obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hm
    obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le (hm.trans hmn)
    obtain ⟨h1, h2⟩ := genus_of_positive_braids_and_torus_links.2.2 (a + 1) (2 + b) (by omega)
    have e : 2 + a - 1 = a + 1 := by omega
    have e' : 2 + b - 1 = b + 1 := by omega
    have hg : (a + 1 + 1).gcd (2 + b) = 1 := by rw [show a + 1 + 1 = 2 + a by omega]; exact hco
    unfold torusKnot
    rw [e, e']
    rw [hg] at h1 h2
    rw [e'] at h2
    set g := seifertGenus (closureLink (toBraidWord (pos (torusWord (a + 1) (2 + b)))))
    have h3 : 2 * g = (a + 1) * (b + 1) := by omega
    refine ⟨h1, h3, ⟨fun h4 => ?_, fun h4 => ?_⟩, fun h4 S hS => ⟨SeifertSurface.exists_orientation _, fun R _ _ o ho => ?_⟩⟩
    · have h5 : (a + 1) * (b + 1) = 8 := by omega
      have ha : a ≤ 2 := by
        by_contra hc
        have : 4 * 4 ≤ (a + 1) * (b + 1) := Nat.mul_le_mul (by omega) (by omega)
        omega
      interval_cases a
      · exact Or.inl ⟨rfl, by omega⟩
      · exact Or.inr ⟨rfl, by omega⟩
      · omega
    · rcases h4 with ⟨h4, h5⟩ | ⟨h4, h5⟩
      · obtain ⟨rfl, rfl⟩ : a = 0 ∧ b = 7 := by omega
        omega
      · obtain ⟨rfl, rfl⟩ : a = 1 ∧ b = 3 := by omega
        omega
    · have h5 := SeifertSurface.finrank_H₁ R ho hS.1 (ElectronShellSurface.dedges_nonempty' (dedges_nonempty (by rw [h1]; decide)))
      have h6 := hS.2
      rw [h1] at h6
      push_cast at h6
      omega
  · obtain ⟨i, hi⟩ := h30.exists_right_inv
    exact ⟨(QOU.BringsSurface.BringH1Standard.h1Equiv i hi).trans (LinearEquiv.funCongrLeft R R (finProdFinEquiv (m := 2) (n := 4)).symm)⟩

end QOU.BraidKnotOctonion.ForceCarrier
