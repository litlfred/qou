/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Quaternion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Higgs–gauge vertex words `H W W`, `H Z Z`, `H H W W`, `H H Z Z` and the custodial `ρ = 1`

Bean `qou-huev` (audit `docs/audits/2026-12-25-huev-rho-custodial.md`).

The Higgs object is the bidoublet `X_H = End V = V ⊗ V*` of the block
`def:higgs-bidoublet-vacuum`, with vacuum the coevaluation `η`, i.e. a multiple of the
identity. At the classical shadow (`q = 1`) the real form of `End V` for `SU(2)` is the
quaternion algebra `ℍ[R]` (Mathlib `Quaternion`, defined over any commutative ring; no
matrix type, no field, no fraction), the vacuum is `Φ₀ = φ · 1`, and the pivotal-trace pairing
is `Quaternion.normSq`.

The covariant word acts on the bidoublet by the left `SU(2)_L` letter
`L = g (W₁ i + W₂ j + W₃ k)` and by the right hypercharge letter `g' B k`
(hypercharge `Y = T₃ᴿ`, the Cartan operator `cartanHypercharge` of
`ElectroweakVevCustodialClosure`, the bidoublet closure promoting `σ = −1`):
`D Φ = L Φ − Φ (g' B k)`.

## Results (all over an arbitrary `[CommRing R]`, no placeholder proof, no axiom)

1. `vacuum_custodial_fixed`: the bidoublet vacuum `φ · 1` is fixed by the diagonal custodial
   action `Φ ↦ u Φ u⋆` of every unit quaternion `u` (`normSq u = 1`).
2. `covWord_custodial_equivariant`: `u (D_{L,r} Φ) u⋆ = D_{uLu⋆, uru⋆}(u Φ u⋆)`.
   With (1): at `g' = 0` the mass form of the triplet `(W₁, W₂, W₃)` is invariant under every
   custodial rotation (`gaugeMass_custodial_invariant`).
3. `kinetic_word_on_vacuum`: `normSq (D (φ · 1)) = φ² (g² W₁² + g² W₂² + (g W₃ − g' B)²)`.
4. `vertex_words_expansion`: with `φ = v + h` and the division-free neutral rotation
   `W₃ = g Z + g' A`, `B = −g' Z + g A` (`N = g² + g'²`), the kinetic word is exactly
   `(v² + 2 v h + h²) (g² (W₁² + W₂²) + N² Z²)`: the six vertex words `m_W², HWW, HHWW` and
   `m_Z², HZZ, HHZZ`, and no photon term.
5. `rho_eq_one_ring_form`: `ρ = 1` in ring form,
   `m_W² · kin_Z · N = m_Z² · kin_W · g²` (`kin_Z = N`, `kin_W = 1`), equivalently
   `m_W² (g² + g'²) = m_Z²_phys g²`; and the vertex words obey the same law
   (`κ_W = κ_Z`: `HWW · m_Z² = HZZ · m_W²`, `HHWW · m_Z² = HHZZ · m_W²`,
   `HWW² = 4 m_W² HHWW`, `HZZ² = 4 m_Z² HHZZ`).
6. `rho_eq_one_normalised`: with a unit rotation `c² + s² = 1` and a massless photon
   (`g s = g' c`, a coupling statement, not a mass ratio), the Z coefficient is `N` and
   `m_W² = m_Z² c²`.
7. `triplet_rho_defect` / `triplet_rho_one_iff`: adding a `Y = 0` real triplet `Δ = v_T k`
   (a vacuum NOT fixed by the custodial diagonal) gives `m_W² N² − m_Z² g² = 4 g² v_T² N²`,
   so `ρ = 1 ↔ v_T = 0` over a domain with `2 ≠ 0`. `ρ = 1` is not automatic: it is forced by
   the custodial vacuum.
8. `multiplet_rho_one_iff_pell` and examples: for one multiplet `n = 2T+1`, `m = 2|Y|`, the
   textbook tree formula `ρ = (n² − 1 − m²)/(2 m²)` is `1` iff `n² − 1 = 3 m²`; the doublet
   `(2, 1)` and septet `(7, 4)` pass, the triplets `(3, 0)`, `(3, 2)` fail.

## Scope

This is the classical shadow. The premise that is NOT derived here, named in the audit, is the
identification of the corpus covariant derivative (the Jucys–Murphy word
`D = s₁ s₀² s₁ − 1` of `YukawaCovariantReading`, Conditional) with the left-`SU(2)_L` /
right-`T₃ᴿ` gauge letter on `X_H`, together with the kinetic pairing being the pivotal norm.
No measured value enters; `g, g', v, h` and the fields are free ring elements.

Discharge attempt (`HiggsCovariantShadowObstruction`): the premise does NOT follow from the JM
word. The JM word is the monodromy of one strand round the whole cable `X_H`; on the vacuum it is
the scalar `q` (`jmShadow_on_vacuum`), and its single-probe shadow `P Φ − Φ P` kills the vacuum.
The minimal extra premise is `ChiralProbeSplit` (left `su(2)` monodromy round `V_L`, right Cartan
monodromy round `V_R`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho

open Quaternion

section Words

variable {R : Type*} [CommRing R]

/-- Left `SU(2)_L` gauge letter `L = g (W₁ i + W₂ j + W₃ k)` on the bidoublet `X_H`. -/
def leftLetter (g W₁ W₂ W₃ : R) : ℍ[R] := ⟨0, g * W₁, g * W₂, g * W₃⟩

/-- Right hypercharge letter `g' B k` (`Y = T₃ᴿ` acting on the `V_R` factor of `X_H`). -/
def rightLetter (g' B : R) : ℍ[R] := ⟨0, 0, 0, g' * B⟩

/-- General covariant word on the bidoublet: `D_{L,r} Φ = L Φ − Φ r`. -/
def covWordGen (L r Φ : ℍ[R]) : ℍ[R] := L * Φ - Φ * r

/-- The electroweak covariant word `D Φ = L Φ − Φ (g' B k)`. -/
def covWord (g g' W₁ W₂ W₃ B : R) (Φ : ℍ[R]) : ℍ[R] :=
  covWordGen (leftLetter g W₁ W₂ W₃) (rightLetter g' B) Φ

/-- The gauge-boson mass form read off the bidoublet vacuum. -/
def gaugeMassForm (g g' W₁ W₂ W₃ B : R) : R :=
  g ^ 2 * W₁ ^ 2 + g ^ 2 * W₂ ^ 2 + (g * W₃ - g' * B) ^ 2

/-! ### 1–2. Custodial diagonal: the vacuum is fixed, the word is equivariant -/

private theorem unit_right (u : ℍ[R]) (hu : normSq u = 1) :
    u * star u = 1 := by
  rw [self_mul_star, hu, coe_one]

private theorem unit_left (u : ℍ[R]) (hu : normSq u = 1) :
    star u * u = 1 := by
  rw [star_mul_self, hu, coe_one]

/-- **The bidoublet vacuum is custodial.** The vacuum `φ · 1` (the coevaluation of
`def:higgs-bidoublet-vacuum`) is fixed by the diagonal action `Φ ↦ u Φ u⋆` of every unit `u`. -/
theorem vacuum_custodial_fixed (u : ℍ[R]) (hu : normSq u = 1) (φ : R) :
    u * (φ : ℍ[R]) * star u = (φ : ℍ[R]) := by
  rw [← coe_commutes φ u, mul_assoc, unit_right u hu, mul_one]

/-- **Custodial equivariance of the covariant word.** -/
theorem covWord_custodial_equivariant (u L r Φ : ℍ[R]) (hu : normSq u = 1) :
    u * covWordGen L r Φ * star u =
      covWordGen (u * L * star u) (u * r * star u) (u * Φ * star u) := by
  have key : ∀ X Y : ℍ[R], u * X * star u * (u * Y * star u) = u * (X * Y) * star u := by
    intro X Y
    calc u * X * star u * (u * Y * star u) = u * X * (star u * u) * Y * star u := by
          simp only [mul_assoc]
      _ = u * (X * Y) * star u := by rw [unit_left u hu]; simp only [mul_one, mul_assoc]
  unfold covWordGen
  rw [key, key, mul_sub, sub_mul]

/-- **Custodial invariance of the `W` mass form (`g' = 0`).** For every unit `u`, the kinetic
word of the vacuum is the same for the letter `L` and its custodial rotation `u L u⋆`; so the
three `W`'s are degenerate before hypercharge is switched on. -/
theorem gaugeMass_custodial_invariant (u L : ℍ[R]) (hu : normSq u = 1) (φ : R) :
    normSq (covWordGen (u * L * star u) 0 (φ : ℍ[R])) = normSq (covWordGen L 0 (φ : ℍ[R])) := by
  have h := covWord_custodial_equivariant u L 0 (φ : ℍ[R]) hu
  rw [vacuum_custodial_fixed u hu φ, mul_zero, zero_mul] at h
  rw [← h, map_mul, map_mul, normSq_star, hu, one_mul, mul_one]

/-! ### 3. The kinetic word on the vacuum -/

/-- **Kinetic word on the bidoublet vacuum.** -/
theorem kinetic_word_on_vacuum (g g' W₁ W₂ W₃ B φ : R) :
    normSq (covWord g g' W₁ W₂ W₃ B (φ : ℍ[R])) = φ ^ 2 * gaugeMassForm g g' W₁ W₂ W₃ B := by
  simp only [covWord, covWordGen, leftLetter, rightLetter, gaugeMassForm, normSq_def',
    re_sub, imI_sub, imJ_sub, imK_sub, re_mul, imI_mul, imJ_mul, imK_mul,
    re_coe, imI_coe, imJ_coe, imK_coe]
  ring

/-! ### 4. Vertex words `H W W`, `H Z Z`, `H H W W`, `H H Z Z` -/

/-- Division-free neutral rotation `W₃ = g Z + g' A`, `B = −g' Z + g A`: the neutral letter is
`g W₃ − g' B = N Z` with `N = g² + g'²`, and the kinetic weight is `W₃² + B² = N (Z² + A²)`. -/
theorem neutral_rotation (g g' Z A : R) :
    g * (g * Z + g' * A) - g' * (-g' * Z + g * A) = (g ^ 2 + g' ^ 2) * Z ∧
    (g * Z + g' * A) ^ 2 + (-g' * Z + g * A) ^ 2 = (g ^ 2 + g' ^ 2) * (Z ^ 2 + A ^ 2) := by
  constructor <;> ring

/-- Vertex-word coefficients, per real component. `W`: kinetic weight `1`; `Z` (unnormalised,
from `neutral_rotation`): kinetic weight `N = g² + g'²`. -/
def mW2 (g v : R) : R := v ^ 2 * g ^ 2
def hWW (g v : R) : R := 2 * v * g ^ 2
def hhWW (g : R) : R := g ^ 2
def mZ2 (g g' v : R) : R := v ^ 2 * (g ^ 2 + g' ^ 2) ^ 2
def hZZ (g g' v : R) : R := 2 * v * (g ^ 2 + g' ^ 2) ^ 2
def hhZZ (g g' : R) : R := (g ^ 2 + g' ^ 2) ^ 2

/-- **The six vertex words.** The kinetic word of the vacuum `(v + h) · 1` is exactly
`m_W² (W₁² + W₂²) + m_Z² Z² + h (HWW (W₁² + W₂²) + HZZ Z²) + h² (HHWW (W₁² + W₂²) + HHZZ Z²)`,
with no photon term. -/
theorem vertex_words_expansion (g g' v h W₁ W₂ Z A : R) :
    normSq (covWord g g' W₁ W₂ (g * Z + g' * A) (-g' * Z + g * A) ((v + h : R) : ℍ[R])) =
      mW2 g v * (W₁ ^ 2 + W₂ ^ 2) + mZ2 g g' v * Z ^ 2
      + h * (hWW g v * (W₁ ^ 2 + W₂ ^ 2) + hZZ g g' v * Z ^ 2)
      + h ^ 2 * (hhWW g * (W₁ ^ 2 + W₂ ^ 2) + hhZZ g g' * Z ^ 2) := by
  rw [kinetic_word_on_vacuum]
  simp only [gaugeMassForm, mW2, hWW, hhWW, mZ2, hZZ, hhZZ]
  ring

/-! ### 5–6. `ρ = 1` -/

/-- **`ρ = 1` in ring form, from the vertex words.** With kinetic weights `kin_W = 1`,
`kin_Z = N`, and `cos²θ_W = g²/N`, `ρ = (m_W²/kin_W)/((m_Z²/kin_Z) cos²θ_W) = 1` reads
`m_W² · kin_Z · N = m_Z² · kin_W · g²`. The cubic and quartic vertex words obey the same
custodial law (`κ_W = κ_Z`), and the doublet relations `HVV² = 4 m_V² HHVV`. -/
theorem rho_eq_one_ring_form (g g' v : R) :
    mW2 g v * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) = mZ2 g g' v * 1 * g ^ 2 ∧
    hWW g v * mZ2 g g' v = hZZ g g' v * mW2 g v ∧
    hhWW g * mZ2 g g' v = hhZZ g g' * mW2 g v ∧
    hWW g v ^ 2 = 4 * mW2 g v * hhWW g ∧
    hZZ g g' v ^ 2 = 4 * mZ2 g g' v * hhZZ g g' := by
  simp only [mW2, hWW, hhWW, mZ2, hZZ, hhZZ]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- **`ρ = 1` with a unit rotation.** If `W₃ = c Z + s A`, `B = −s Z + c A` with `c² + s² = 1`
and the photon is massless, `g s = g' c` (a statement about couplings, not a mass ratio), then
the neutral letter is `(g c + g' s) Z`, its square is `N`, and `m_W² = m_Z² c²`. -/
theorem rho_eq_one_normalised (g g' c s v Z A : R) (hcs : c ^ 2 + s ^ 2 = 1)
    (hγ : g * s = g' * c) :
    g * (c * Z + s * A) - g' * (-s * Z + c * A) = (g * c + g' * s) * Z ∧
    (g * c + g' * s) ^ 2 = g ^ 2 + g' ^ 2 ∧
    v ^ 2 * g ^ 2 = v ^ 2 * (g ^ 2 + g' ^ 2) * c ^ 2 := by
  refine ⟨by linear_combination A * hγ, ?_, ?_⟩
  · linear_combination (g ^ 2 + g' ^ 2) * hcs - (g * s - g' * c) * hγ
  · linear_combination (-(v ^ 2 * g ^ 2)) * hcs + (v ^ 2 * (g * s + g' * c)) * hγ

/-! ### 7. Contrast: a non-custodial (`Y = 0` triplet) vacuum breaks `ρ = 1` -/

/-- Adjoint word on a real `Y = 0` triplet `Δ` (imaginary quaternion): `[L, Δ]`. -/
def tripletWord (L Δ : ℍ[R]) : ℍ[R] := L * Δ - Δ * L

/-- The triplet vacuum `v_T k` feeds only the charged `W`: `normSq [L, v_T k] = 4 g² v_T² (W₁² + W₂²)`. -/
theorem triplet_kinetic_word (g W₁ W₂ W₃ vT : R) :
    normSq (tripletWord (leftLetter g W₁ W₂ W₃) ⟨0, 0, 0, vT⟩) =
      4 * g ^ 2 * vT ^ 2 * (W₁ ^ 2 + W₂ ^ 2) := by
  simp only [tripletWord, leftLetter, normSq_def', re_sub, imI_sub, imJ_sub, imK_sub,
    re_mul, imI_mul, imJ_mul, imK_mul]
  ring

/-- `ρ`-defect with a triplet vev: `m_W² N² − m_Z² g² = 4 g² v_T² N²`. -/
theorem triplet_rho_defect (g g' v vT : R) :
    (mW2 g v + 4 * g ^ 2 * vT ^ 2) * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) - mZ2 g g' v * g ^ 2 =
      4 * g ^ 2 * vT ^ 2 * (g ^ 2 + g' ^ 2) ^ 2 := by
  simp only [mW2, mZ2]; ring

/-- Over a domain with `2 ≠ 0`, `g ≠ 0`, `N ≠ 0`: `ρ = 1` iff the triplet vev vanishes. -/
theorem triplet_rho_one_iff [IsDomain R] (g g' v vT : R) (h2 : (2 : R) ≠ 0) (hg : g ≠ 0)
    (hN : g ^ 2 + g' ^ 2 ≠ 0) :
    (mW2 g v + 4 * g ^ 2 * vT ^ 2) * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) = mZ2 g g' v * g ^ 2 ↔
      vT = 0 := by
  have hd := triplet_rho_defect g g' v vT
  constructor
  · intro h
    have h0 : 4 * g ^ 2 * vT ^ 2 * (g ^ 2 + g' ^ 2) ^ 2 = 0 := by rw [← hd, h, sub_self]
    have h4 : (4 : R) ≠ 0 := by
      have : (4 : R) = 2 * 2 := by norm_num
      rw [this]; exact mul_ne_zero h2 h2
    rcases mul_eq_zero.mp h0 with h1 | h1
    · rcases mul_eq_zero.mp h1 with h3 | h3
      · rcases mul_eq_zero.mp h3 with h5 | h5
        · exact absurd h5 h4
        · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h5) hg
      · exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h3
    · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h1) hN
  · intro h
    rw [h] at hd
    have : (mW2 g v + 4 * g ^ 2 * 0 ^ 2) * (g ^ 2 + g' ^ 2) * (g ^ 2 + g' ^ 2) -
        mZ2 g g' v * g ^ 2 = 0 := by rw [hd]; ring
    rw [h]; exact sub_eq_zero.mp this

/-! ### 8. Single multiplet: `ρ = 1 ↔ n² − 1 = 3 m²` -/

/-- For one multiplet (`n = 2T+1`, `m = 2|Y|`) the tree formula `ρ = (n² − 1 − m²)/(2 m²)`
(`4T(T+1) = n² − 1`, `4Y² = m²`) is `1`, cleared, iff `n² − 1 = 3 m²`. -/
theorem multiplet_rho_one_iff_pell (n m : R) :
    n ^ 2 - 1 - m ^ 2 = 2 * m ^ 2 ↔ n ^ 2 - 1 = 3 * m ^ 2 := by
  constructor <;> intro h <;> linear_combination h

/-- The doublet `(2, 1)` and septet `(7, 4)` give `ρ = 1`; the triplets `(3, 0)`, `(3, 2)` do not. -/
theorem multiplet_examples :
    ((2 : ℤ) ^ 2 - 1 = 3 * 1 ^ 2) ∧ ((7 : ℤ) ^ 2 - 1 = 3 * 4 ^ 2) ∧
    ((3 : ℤ) ^ 2 - 1 ≠ 3 * 0 ^ 2) ∧ ((3 : ℤ) ^ 2 - 1 ≠ 3 * 2 ^ 2) := by
  norm_num

/-- Non-vacuity of the vertex-word expansion and of `ρ = 1` on concrete integers. -/
theorem nonvacuous_integers :
    mW2 (3 : ℤ) 2 * (3 ^ 2 + 4 ^ 2) * (3 ^ 2 + 4 ^ 2) = mZ2 3 4 2 * 1 * 3 ^ 2 ∧
    mW2 (3 : ℤ) 2 = 36 ∧ mZ2 (3 : ℤ) 4 2 = 2500 := by
  simp only [mW2, mZ2]; norm_num

end Words

end QOU.StandardModel.HiggsGaugeVertexWordsCustodialRho
