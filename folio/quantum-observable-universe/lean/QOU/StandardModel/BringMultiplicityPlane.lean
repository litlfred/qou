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

/-! ## The vacuum relation and the axioms (bridge 1, `qou-cfkj`)

`E_s = (0, 1; -s, 0)` is the coefficient matrix of the rank-two vacuum algebra (axiom 3(b) fixes
the rank). A map `X` pulls the relation back to `Xᵀ E_s X`. -/

/-- The coefficient matrix `E_s` of the vacuum relation. -/
def vacForm (s : R) : PlaneEndo R := ⟨0, 1, -s, 0⟩

/-- Transpose. -/
def transpose (X : PlaneEndo R) : PlaneEndo R := ⟨X.e11, X.e21, X.e12, X.e22⟩

/-- Scalar multiple. -/
def smul (μ : R) (X : PlaneEndo R) : PlaneEndo R := ⟨μ * X.e11, μ * X.e12, μ * X.e21, μ * X.e22⟩

/-- **Gauge automorphisms are diagonal.** A monoidal gauge automorphism fixes the unit and is
natural, so it fixes the coform: `gᵀ E_s g = E_s`. When `s² ≠ 1` (two-strand chirality, axiom 5)
over a domain, `g` is diagonal with `g₁₁ g₂₂ = 1`: a torus element. In particular no gauge
automorphism carries the vacuum algebra onto its orientation reversal. -/
theorem gauge_fixing_vacForm_diagonal {F : Type*} [CommRing F] [IsDomain F] (s : F)
    (hs : s * s ≠ 1) (g : PlaneEndo F)
    (h : comp (transpose g) (comp (vacForm s) g) = vacForm s) :
    g.e12 = 0 ∧ g.e21 = 0 ∧ g.e11 * g.e22 = 1 := by
  obtain ⟨a, b, c, d⟩ := g
  have h1 := congrArg PlaneEndo.e11 h
  have h2 := congrArg PlaneEndo.e12 h
  have h3 := congrArg PlaneEndo.e21 h
  have h4 := congrArg PlaneEndo.e22 h
  simp only [comp, transpose, vacForm] at h1 h2 h3 h4
  have hs1 : (1 - s) ≠ 0 := by
    intro h0
    apply hs
    have : s = 1 := by linear_combination -h0
    rw [this]; ring
  have hs2 : (1 - s * s) ≠ 0 := fun h0 => hs (by linear_combination -h0)
  have hbc : b * c * (1 - s * s) = 0 := by linear_combination h3 + s * h2
  have hbc0 : b * c = 0 := (mul_eq_zero.mp hbc).resolve_right hs2
  have had : a * d = 1 := by linear_combination h2 + s * hbc0
  have hac : a * c * (1 - s) = 0 := by linear_combination h1
  have hbd : b * d * (1 - s) = 0 := by linear_combination h4
  have hac0 : a * c = 0 := (mul_eq_zero.mp hac).resolve_right hs1
  have hbd0 : b * d = 0 := (mul_eq_zero.mp hbd).resolve_right hs1
  have ha : a ≠ 0 := fun h0 => by rw [h0] at had; simp at had
  have hd : d ≠ 0 := fun h0 => by rw [h0] at had; simp at had
  refine ⟨(mul_eq_zero.mp hbd0).resolve_right hd, (mul_eq_zero.mp hac0).resolve_left ha, had⟩

/-- **The premise forces `X = r J`.** If `X` commutes with `J` and carries the vacuum algebra onto
its orientation reversal, `Xᵀ E_s X = μ E_sᵀ`, then, when `s² ≠ 1` over a domain, `X = r J`.
At `s = 1` (jet order zero) the second condition holds for every `X` commuting with `J`, so the
selection is a first-jet statement. -/
theorem holomorphic_orientation_reversing_eq_multJ {F : Type*} [CommRing F] [IsDomain F]
    (s μ : F) (hs : s * s ≠ 1) (X : PlaneEndo F)
    (hJ : comp X hodgeJ = comp hodgeJ X)
    (h : comp (transpose X) (comp (vacForm s) X) = smul μ (transpose (vacForm s))) :
    X = multJ X.e21 := by
  have hX := hodgeJ_centraliser X hJ
  obtain ⟨a, b, c, d⟩ := X
  simp only [PlaneEndo.mk.injEq] at hX
  obtain ⟨-, hb, -, hd⟩ := hX
  rw [hb, hd] at h ⊢
  have h2 := congrArg PlaneEndo.e12 h
  have h3 := congrArg PlaneEndo.e21 h
  simp only [comp, transpose, vacForm, smul] at h2 h3
  have hs2 : (1 - s * s) ≠ 0 := fun h0 => hs (by linear_combination -h0)
  have haa : a * a * (1 - s * s) = 0 := by linear_combination h2 + s * h3
  have ha : a = 0 := by
    have := (mul_eq_zero.mp haa).resolve_right hs2
    exact mul_self_eq_zero.mp this
  rw [ha]
  rfl

/-- **At jet order zero the orientation condition is vacuous on holomorphic maps.** At `s = 1`,
every `X = a + c J` satisfies `Xᵀ E_1 X = μ E_1ᵀ` with `μ = -(a² + c²)`. -/
theorem jet_zero_orientation_vacuous (a c : R) :
    comp (transpose ⟨a, -c, c, a⟩) (comp (vacForm 1) ⟨a, -c, c, a⟩) =
      smul (-(a * a + c * c)) (transpose (vacForm 1)) := by
  ext <;> simp only [comp, transpose, vacForm, smul] <;> ring

end QOU.StandardModel.BringMultiplicityPlane
