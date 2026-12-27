import QOU.MathlibExt.BringGenus.CurveOfModel
import QOU.MathlibExt.RiemannHurwitz.BringOrbits
import QOU.MathlibExt.RiemannHurwitz.FiniteAutomorphisms
import QOU.MathlibExt.RiemannHurwitz.KleinQuartic
import QOU.MathlibExt.RiemannHurwitz.QuarticOrbit

/-!
# The curves with simple Weierstrass points in one orbit

`weierstrass_transitive_iff`: let `E` be the function field of a curve of genus `g ≥ 3` over an
algebraically closed field of characteristic zero. The curve has `g³ - g` Weierstrass points, and
its automorphisms permute them transitively, if and only if

* `g = 4` and the curve is Bring's curve, or
* `g = 3` and the curve is `x⁴ + y⁴ + z⁴ + t (x² y² + y² z² + z² x²) = 0` for some `t` other than
  `-1, 2, -2, 0, 3`.

The curve has `g³ - g` Weierstrass points exactly when all of them have weight 1.

## Why

`transitive_curves` leaves Bring's curve, Klein's quartic, and the curves of genus 3 with a
transitive group `S₄`. The last are quartics `𝒞_t` (`IsTransitiveType.exists_quartic`), and so is
Klein's quartic (`IsKlein.exists_quartic`). For `t = 0` and `t = 3` some Weierstrass points have
weight 2, so there are fewer than 24 of them (`ncard_lt`). For the other values the 24 Weierstrass
points are one orbit (`weierstrass_orbit`).

-- Ref: [reyes-carocca-2022] Reyes-Carocca, Theorem 2. The source omits the exceptions `t = 0` and
   `t = 3`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

/-- **Curves with `g³ - g` Weierstrass points in one orbit**: Bring's curve and the quartics `𝒞_t`
with `t ≠ 0, 3`. -/
theorem weierstrass_transitive_iff (hg : 3 ≤ genus k E) :
    ((weierstrassSet k E (genus k E)).ncard = genus k E ^ 3 - genus k E ∧
      ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
        ∃ σ : E ≃ₐ[k] E, ν' = fun f => ν (σ f)) ↔
    (genus k E = 4 ∧ ∃ z : Fin 5 → E, IsBring k z) ∨
      (genus k E = 3 ∧ ∃ (t : k) (x y : E), KleinFourQuartic.IsQuartic k t x y ∧
        t ≠ 0 ∧ t ≠ 3) := by
  constructor
  · rintro ⟨hcard, htrans⟩
    haveI : Finite (E ≃ₐ[k] E) := finite_autEquiv (by
      rw [hcard]
      have : genus k E * 9 ≤ genus k E ^ 3 := by nlinarith [Nat.pow_le_pow_left hg 2]
      omega)
    have htrans' : ∀ ν ∈ weierstrassSet k E (genus k E), ∀ ν' ∈ weierstrassSet k E (genus k E),
        ∃ σ ∈ (⊤ : Subgroup (E ≃ₐ[k] E)), ν' = fun f => ν (σ f) := fun ν hν ν' hν' => by
      obtain ⟨σ, h⟩ := htrans ν hν ν' hν'
      exact ⟨σ, Subgroup.mem_top σ, h⟩
    -- the values `t = 0, 3` do not occur
    have hq : genus k E = 3 → ∀ (t : k) (x y : E), KleinFourQuartic.IsQuartic k t x y →
        t ≠ 0 ∧ t ≠ 3 := fun h1 t x y h => by
      rw [← not_or]
      intro ht
      have := KleinFourQuartic.ncard_lt h1 h ht
      rw [h1] at hcard
      omega
    rcases transitive_curves hg hcard ⊤ htrans' with ⟨h1, -⟩ | ⟨h1, u, v, h⟩ | ⟨h1, x, t, h⟩
    · obtain ⟨e, m, h⟩ := exists_type hg hcard ⊤ htrans'
      rcases h.cases₁ with ⟨-, h2, h3⟩ | ⟨-, h2, h3⟩ | ⟨h4, -⟩ | ⟨h4, -⟩ | ⟨h4, -⟩
      · obtain ⟨t, x, y, a1, a2, a3, a4, a5, a6⟩ := h.exists_quartic hcard h1 h2 h3
        have hQ : KleinFourQuartic.IsQuartic k t x y := ⟨a1, a2, a3, a4, a5, a6⟩
        exact .inr ⟨h1, t, x, y, hQ, hq h1 t x y hQ⟩
      · have hK := exists_isKlein_of_card h1 hcard ⊤ (by rw [h.card, h1, h2]; norm_num)
        obtain ⟨u, v, hK⟩ := hK
        obtain ⟨t, x, y, a1, a2, a3, a4, a5, a6, a7, a8, -⟩ := hK.exists_quartic
        exact .inr ⟨h1, t, x, y, ⟨a1, a2, a3, a4, a5, a6⟩, a7, a8⟩
      all_goals omega
    · obtain ⟨t, x, y, a1, a2, a3, a4, a5, a6, a7, a8, -⟩ := h.exists_quartic
      exact .inr ⟨h1, t, x, y, ⟨a1, a2, a3, a4, a5, a6⟩, a7, a8⟩
    · obtain ⟨ζ, hζ⟩ := exists_primitiveRoot (k := k) (by norm_num : 5 ≠ 0)
      exact .inl ⟨h1, _, h.isBring hζ (by norm_num) (by norm_num) (by norm_num)⟩
  · rintro (⟨h1, z, hz⟩ | ⟨h1, t, x, y, h, h2, h3⟩)
    · refine ⟨hz.isTransitiveType.2.1, ?_⟩
      rw [h1]
      obtain ⟨α, β, γ, hR⟩ := exists_isRoots (k := k)
      exact fun ν hν ν' hν' =>
        hz.weierstrass_transitive (by norm_num) hR hν.1 hν'.1 hν.2 hν'.2
    · rw [h1]
      exact KleinFourQuartic.weierstrass_orbit h1 h h2 h3

end RiemannRoch
