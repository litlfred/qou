import Mathlib.Tactic
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-!
# Bridge 2 of `conj:ckm-hodge-dual-coupling`: the plane algebra

Bean `qou-89sw`. The block identifies the rank-two fibre `τ(V)` with the two-dimensional
`S₅`-multiplicity plane `M` of `H¹(B; ℝ)` of Bring's surface, with `J` the Hodge star and the
real structure `c` of the surface acting as a reflection `σ` that anticommutes with `J`.

The geometric input is cited, not formalised: `Aut(B) = S₅` acting with signature `(2,4,5)`
and coordinate conjugation `c` commuting with `S₅` (Riera–Rodríguez). From it the Lefschetz
fixed-point count gives `H¹(B; ℂ) ≅ 2·(4 ⊗ sgn)`, so `End_{S₅} H¹(B; ℝ) = End(M)`, and `J`, `c*`
act on `M` with `J² = -1`, `c*² = 1`, `c* J = -J c*`.

This file proves the plane algebra that turns that input into the identification, over any
commutative ring (ring-first, no fractions):

1. `reflection_normal_form`: in a basis with `J = (0, -1; 1, 0)`, an involution anticommuting
   with `J` is `(a, b; b, -a)` with `a² + b² = 1`.
2. `hodgeJ_centraliser`: the maps commuting with `J` are `p + r J`.
3. `reflection_intertwiner`: for two such reflections `σ`, `σ₀`, the map `P = 1 + σ σ₀` commutes
   with `J` and carries `σ₀` to `σ` (`P σ₀ = σ P`); `det P = 2(1 + a c + b d)`.
4. `hodgeJ_intertwines_opposite`: `J` carries `σ_{c,d}` to `σ_{-c,-d}`, covering `det P = 0`.
5. `isometry_images_not_orientation_odd` (bridge 1, `qou-cfkj`): the images `1`, `σ` of Bring's
   isometries on `M` are not orientation-odd, so the up/down flip is not such an image.

So any two planes with a complex structure and an anticommuting involution are isomorphic by a
map that commutes with `J`, and the reflection angle `(a, b)` is fixed only up to `p + r J`.
No measured value enters.

No `sorry`, no axiom, no `native_decide`, no class.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J. Math. 154 (1992)
-/

namespace QOU.StandardModel.BringMultiplicityPlane

open QOU.StandardModel.CkmCyclicSelectionRuleTexture
open PlaneEndo

variable {R : Type*} [CommRing R]

/-- **Normal form of a real structure on the plane.** An involution `σ` anticommuting with the
Hodge star `J = (0, -1; 1, 0)` is a reflection `(a, b; b, -a)` with `a² + b² = 1`. -/
theorem reflection_normal_form (σ : PlaneEndo R)
    (hsq : comp σ σ = scalar 1) (hJ : comp σ hodgeJ = neg (comp hodgeJ σ)) :
    σ = reflection σ.e11 σ.e12 ∧ σ.e11 * σ.e11 + σ.e12 * σ.e12 = 1 := by
  obtain ⟨p, q, r, s⟩ := σ
  have h1 := congrArg PlaneEndo.e11 hJ
  have h2 := congrArg PlaneEndo.e12 hJ
  have h0 := congrArg PlaneEndo.e11 hsq
  simp only [comp, hodgeJ, neg, scalar] at h1 h2 h0
  refine ⟨?_, ?_⟩
  · ext <;> simp only [reflection] <;>
      first | rfl | linear_combination -h1 | linear_combination h1 |
        linear_combination -h2
  · show p * p + q * q = 1
    linear_combination h0 + q * h1

/-- **The centraliser of `J` is `R[J]`.** A map commuting with `J` is `p + r J`. -/
theorem hodgeJ_centraliser (X : PlaneEndo R) (hJ : comp X hodgeJ = comp hodgeJ X) :
    X = ⟨X.e11, -X.e21, X.e21, X.e11⟩ := by
  obtain ⟨x11, x12, x21, x22⟩ := X
  have h1 := congrArg PlaneEndo.e11 hJ
  have h2 := congrArg PlaneEndo.e12 hJ
  simp only [comp, hodgeJ] at h1 h2
  ext <;>
    first | rfl | linear_combination h1 | linear_combination -h1 |
      linear_combination h2

/-- **Intertwiner between two real structures.** For reflections `σ = σ_{a,b}`,
`σ₀ = σ_{c,d}` (unit normals), `P = 1 + σ σ₀` commutes with `J`, satisfies `P σ₀ = σ P`, and
has determinant `2 (1 + a c + b d)`. -/
theorem reflection_intertwiner (a b c d : R) (hab : a * a + b * b = 1)
    (hcd : c * c + d * d = 1) :
    let P : PlaneEndo R :=
      ⟨1 + (a * c + b * d), a * d - b * c, b * c - a * d, 1 + (a * c + b * d)⟩
    P = ⟨1 + (comp (reflection a b) (reflection c d)).e11,
          (comp (reflection a b) (reflection c d)).e12,
          (comp (reflection a b) (reflection c d)).e21,
          1 + (comp (reflection a b) (reflection c d)).e22⟩ ∧
    comp P hodgeJ = comp hodgeJ P ∧
    comp P (reflection c d) = comp (reflection a b) P ∧
    P.e11 * P.e22 - P.e12 * P.e21 = 2 * (1 + (a * c + b * d)) := by
  intro P
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext <;> simp only [P, comp, reflection] <;> ring
  · ext <;> simp only [P, comp, hodgeJ] <;> ring
  · ext <;> simp only [P, comp, reflection]
    · linear_combination (-c) * hab + a * hcd
    · linear_combination (-d) * hab + b * hcd
    · linear_combination (-d) * hab + b * hcd
    · linear_combination c * hab - a * hcd
  · simp only [P]
    linear_combination (c * c + d * d) * hab + hcd

/-- **`J` covers the degenerate case.** `J σ_{c,d} = σ_{-c,-d} J`, so when `1 + a c + b d = 0`
(that is `σ = σ_{-c,-d}`), `J` itself intertwines. -/
theorem hodgeJ_intertwines_opposite (c d : R) :
    comp hodgeJ (reflection c d) = comp (reflection (-c) (-d)) hodgeJ := by
  ext <;> simp only [comp, hodgeJ, reflection] <;> ring

/-- **Bridge 1 no-go on the multiplicity plane (`qou-cfkj`).** Isometries of Bring act on
`M` only through `{1, σ}` (holomorphic ones trivially, by Schur; antiholomorphic ones as `σ`).
Neither is orientation-odd (`σ X σ = -X`), so the up/down flip of the premise is not the image
of an isometry acting through `H¹`. -/
theorem isometry_images_not_orientation_odd {F : Type*} [CommRing F] [LinearOrder F]
    [IsStrictOrderedRing F] (a b : F) (hab : a * a + b * b = 1) :
    comp (reflection a b) (comp (scalar 1) (reflection a b)) ≠ neg (scalar 1) ∧
    comp (reflection a b) (comp (reflection a b) (reflection a b)) ≠ neg (reflection a b) := by
  constructor
  · intro h
    have h1 := congrArg PlaneEndo.e11 h
    simp only [comp, scalar, reflection, neg] at h1
    nlinarith
  · intro h
    have h1 := congrArg PlaneEndo.e11 h
    have h2 := congrArg PlaneEndo.e12 h
    simp only [comp, reflection, neg] at h1 h2
    have ha' : a * (a * a + b * b) = -a := by linear_combination h1
    have hb' : b * (a * a + b * b) = -b := by linear_combination h2
    rw [hab] at ha' hb'
    have ha : a = 0 := by linarith
    have hb : b = 0 := by linarith
    rw [ha, hb] at hab
    norm_num at hab

end QOU.StandardModel.BringMultiplicityPlane
