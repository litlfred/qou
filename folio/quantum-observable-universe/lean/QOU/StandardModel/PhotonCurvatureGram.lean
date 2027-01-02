import QOU.StandardModel.HeckeH3Model

/-!
# Exact Star-Reversal Curvature Gram Trace and Determinant on the Photon Jet

Formalizes Lead A2 of `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md`
(`docs/audits/scripts/fsc_lead_a_photon_jet_koszul.py` §2) directly on the concrete
left-regular model `QOU.HeckeH3Model` of `H₃(q)` over any commutative ring `R`.

On the photon jet `W = span{σ₀, σ₁, V}` (`V = σ₀ σ₁⁻¹ = σ₀ (σ₁ - h)`), the three
commutators generating the curvature 2-form image `[W, W]` are

    F₀ = [σ₀, σ₁],   F₁ = [σ₀, V],   F₂ = [σ₁, V].

Using the word-reversal anti-automorphism `starRev` (`T_w ↦ T_{w⁻¹}`, fixing `1, σ₀, σ₁, e⁻`
and swapping `σ₀σ₁ ↔ σ₁σ₀`) and the Markov trace `markovTrace h z` (`1 ↦ 1`, `σ_i ↦ z`,
`σ₀σ₁, σ₁σ₀ ↦ z²`, `σ₀σ₁σ₀ ↦ h z² + z`), the curvature Gram pairing is
`K_rev(i, j) = tr_M(F_i^rev · F_j)`.

## Main results

* `markov_trace_curv_eq_zero`: `tr_M(F_i) = 0` for all `i ∈ {0, 1, 2}` and all `h, z`.
* `curv_gram_trace_general`: over any `[CommRing R]` with `q * qi = 1` and `h = q - qi`,
  for ANY Markov parameter `z`:
  `tr(K_rev) = -2 (z - q)(z + qi)(q² + 1 + qi²)`.
* `curv_gram_trace_convD_bracket`: at Convention D (`(q² + 1) z = q³`),
  `(q + qi)² · tr(K_rev) = 2 · (q² + 1 + qi²)²` (i.e. `[2]_q² · tr(K_rev) = 2 [3]_q²`).
* `curv_gram_trace_convD_cleared`: polynomial-cleared form
  `q² (q² + 1)² · tr(K_rev) = 2 (q⁴ + q² + 1)²`.
* `curv_gram_det_convD_bracket` & `curv_gram_det_convD_cleared`: exact determinant identities
  `(q + qi)⁶ · det(K_rev) = 2 (q² + 1 + qi²)⁴` and
  `q² (q² + 1)⁶ · det(K_rev) = 2 (q⁴ + q² + 1)⁴`.
* `curv_gram_trace_classical` & `curv_gram_det_classical`: at `q = qi = 1, 2 z = 1`,
  `2 · tr(K_rev) = 9` (`tr = 9/2`) and `32 · det(K_rev) = 81` (`det = 81/32`).

## Base ring (§7c)

Generic `[CommRing R]` throughout; zero `Matrix`, zero `Field`, zero `sorry`, zero empirical values.

-- Ref: [iwahori1964] https://doi.org/10.15083/00039809; `docs/audits/2027-01-02-fsc-derivation-all-leads-synthesis.md` §1.2
-/

namespace QOU.StandardModel.PhotonCurvatureGram

open QOU.HeckeH3Model
open QOU.Mass.BorromeanPhotonFactorisation (vertex)

variable {R : Type*} [CommRing R]

/-- Word-reversal anti-automorphism `T_w ↦ T_{w⁻¹}` on `H₃(q)` in the regular model:
fixes `1, σ₀, σ₁, σ₀σ₁σ₀` and swaps `σ₀σ₁ ↔ σ₁σ₀`. -/
def starRev (h : R) (X : M6 R) : M6 R :=
  let c := coord X
  elem h ![c 0, c 1, c 2, c 4, c 3, c 5]

/-- The Markov trace on `H₃(q)` with parameter `z`:
`1 ↦ 1`, `σ₀, σ₁ ↦ z`, `σ₀σ₁, σ₁σ₀ ↦ z²`, `σ₀σ₁σ₀ ↦ h z² + z`. -/
def markovTrace (h z : R) (X : M6 R) : R :=
  let c := coord X
  c 0 + z * c 1 + z * c 2 + z ^ 2 * c 3 + z ^ 2 * c 4 + (h * z ^ 2 + z) * c 5

/-- The three curvature 2-form basis elements on `W = span{σ₀, σ₁, V}`:
`F 0 = [σ₀, σ₁]`, `F 1 = [σ₀, V]`, `F 2 = [σ₁, V]`. -/
def curvBasis (h : R) : Fin 3 → M6 R
  | 0 => heckeL0 h * heckeL1 h - heckeL1 h * heckeL0 h
  | 1 => heckeL0 h * modelV h - modelV h * heckeL0 h
  | 2 => heckeL1 h * modelV h - modelV h * heckeL1 h

/-- Star-reversal curvature Gram entry `K_rev(i, j) = tr_M(F_i^rev · F_j)`. -/
def curvGramEntry (h z : R) (i j : Fin 3) : R :=
  markovTrace h z (starRev h (curvBasis h i) * curvBasis h j)

/-- Trace of the 3×3 curvature star-reversal Gram form `K_rev`. -/
def curvGramTrace (h z : R) : R :=
  curvGramEntry h z 0 0 + curvGramEntry h z 1 1 + curvGramEntry h z 2 2

/-- Determinant of the 3×3 curvature star-reversal Gram form `K_rev` (explicit Leibniz formula,
matrix-free). -/
def curvGramDet (h z : R) : R :=
  curvGramEntry h z 0 0 *
      (curvGramEntry h z 1 1 * curvGramEntry h z 2 2 -
        curvGramEntry h z 1 2 * curvGramEntry h z 2 1)
    - curvGramEntry h z 0 1 *
        (curvGramEntry h z 1 0 * curvGramEntry h z 2 2 -
          curvGramEntry h z 1 2 * curvGramEntry h z 2 0)
    + curvGramEntry h z 0 2 *
        (curvGramEntry h z 1 0 * curvGramEntry h z 2 1 -
          curvGramEntry h z 1 1 * curvGramEntry h z 2 0)

/-- Every curvature basis element `[W, W]` is identically traceless under `markovTrace`. -/
theorem markov_trace_curv_eq_zero (h z : R) (i : Fin 3) :
    markovTrace h z (curvBasis h i) = 0 := by
  fin_cases i <;>
    simp [markovTrace, curvBasis, coord, te, vertex, Module.End.mul_apply] <;> ring

/-- Exact closed forms for the diagonal entries of `K_rev` at arbitrary `(h, z)`. -/
theorem curv_gram_diag_entries (h z : R) :
    curvGramEntry h z 0 0 = -2 * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 1 1 = -(h ^ 2 + 2) * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 2 2 = -(h ^ 2 + 2) * (z ^ 2 - h * z - 1) := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [curvGramEntry, markovTrace, starRev, curvBasis, elem, coord, te, vertex,
      Module.End.mul_apply] <;> ring

/-- Exact closed forms for the off-diagonal entries of `K_rev` at arbitrary `(h, z)`. -/
theorem curv_gram_offdiag_entries (h z : R) :
    curvGramEntry h z 0 1 = -h * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 1 0 = -h * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 0 2 = -h * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 2 0 = -h * (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 1 2 = (z ^ 2 - h * z - 1) ∧
    curvGramEntry h z 2 1 = (z ^ 2 - h * z - 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp [curvGramEntry, markovTrace, starRev, curvBasis, elem, coord, te, vertex,
      Module.End.mul_apply] <;> ring

/-- Exact trace of `K_rev` in terms of `(h, z)`:
`tr(K_rev) = -2 (h² + 3) (z² - h z - 1)`. -/
theorem curv_gram_trace_h_z (h z : R) :
    curvGramTrace h z = -2 * (h ^ 2 + 3) * (z ^ 2 - h * z - 1) := by
  obtain ⟨d0, d1, d2⟩ := curv_gram_diag_entries h z
  rw [curvGramTrace, d0, d1, d2]
  ring

/-- Exact determinant of `K_rev` in terms of `(h, z)`:
`det(K_rev) = -2 (h² + 3) (z² - h z - 1)³`. -/
theorem curv_gram_det_h_z (h z : R) :
    curvGramDet h z = -2 * (h ^ 2 + 3) * (z ^ 2 - h * z - 1) ^ 3 := by
  obtain ⟨d0, d1, d2⟩ := curv_gram_diag_entries h z
  obtain ⟨o01, o10, o02, o20, o12, o21⟩ := curv_gram_offdiag_entries h z
  rw [curvGramDet, d0, d1, d2, o01, o10, o02, o20, o12, o21]
  ring

/-- **General-`z` curvature Gram trace over `[CommRing R]`** with `q · qi = 1` and `h = q - qi`:
`tr(K_rev) = -2 (z - q)(z + qi)(q² + 1 + qi²)`.
In particular `tr(K_rev)` vanishes at the two 1D characters `z = q, -qi` and at `[3]_q = 0`. -/
theorem curv_gram_trace_general {q qi z : R} (hqi : q * qi = 1) :
    curvGramTrace (q - qi) z = -2 * (z - q) * (z + qi) * (q ^ 2 + 1 + qi ^ 2) := by
  rw [curv_gram_trace_h_z]
  have h1 : (q - qi) ^ 2 + 3 = q ^ 2 + 1 + qi ^ 2 := by linear_combination -2 * hqi
  have h2 : z ^ 2 - (q - qi) * z - 1 = (z - q) * (z + qi) := by linear_combination hqi
  rw [h1, h2]
  ring

/-- At Convention D (`(q² + 1) z = q³`), the key factor satisfies
`(q + qi)² · (-(z - q)(z + qi)) = q² + 1 + qi²` (i.e. `[2]_q² · (-(z-q)(z+q⁻¹)) = [3]_q`). -/
theorem convD_factor_identity {q qi z : R} (hqi : q * qi = 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q + qi) ^ 2 * (-(z ^ 2 - (q - qi) * z - 1)) = q ^ 2 + 1 + qi ^ 2 := by
  have hz' : (q + qi) * z = q ^ 2 := by
    linear_combination qi * hz + (q ^ 2 - q * z) * hqi
  calc (q + qi) ^ 2 * (-(z ^ 2 - (q - qi) * z - 1))
      = -((q + qi) * z) ^ 2 + (q ^ 2 - qi ^ 2) * ((q + qi) * z) + (q + qi) ^ 2 := by ring
    _ = -(q ^ 2) ^ 2 + (q ^ 2 - qi ^ 2) * q ^ 2 + (q + qi) ^ 2 := by rw [hz']
    _ = q ^ 2 + 1 + qi ^ 2 := by linear_combination (1 - q * qi) * hqi

/-- **Lead A2 Headline Identity (quantum-bracket form):**
At Convention D (`(q² + 1) z = q³`, `q · qi = 1`),
`[2]_q² · tr(K_rev) = 2 · [3]_q²`, where `[2]_q = q + qi` and `[3]_q = q² + 1 + qi²`. -/
theorem curv_gram_trace_convD_bracket {q qi z : R} (hqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q + qi) ^ 2 * curvGramTrace (q - qi) z = 2 * (q ^ 2 + 1 + qi ^ 2) ^ 2 := by
  rw [curv_gram_trace_h_z]
  have h1 : (q - qi) ^ 2 + 3 = q ^ 2 + 1 + qi ^ 2 := by linear_combination -2 * hqi
  have hfac := convD_factor_identity hqi hz
  rw [h1]
  linear_combination 2 * (q ^ 2 + 1 + qi ^ 2) * hfac

/-- **Lead A2 Headline Identity (polynomial-cleared form):**
`q² (q² + 1)² · tr(K_rev) = 2 (q⁴ + q² + 1)²`
(equivalently `2 (q² + q + 1)² (q² - q + 1)²`). -/
theorem curv_gram_trace_convD_cleared {q qi z : R} (hqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) ^ 2 * curvGramTrace (q - qi) z = 2 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by
  have hbr := curv_gram_trace_convD_bracket hqi hz
  have h2 : q * (q + qi) = q ^ 2 + 1 := by linear_combination hqi
  have h3 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    linear_combination (q * qi + 1) * hqi
  calc q ^ 2 * (q ^ 2 + 1) ^ 2 * curvGramTrace (q - qi) z
      = q ^ 4 * ((q + qi) ^ 2 * curvGramTrace (q - qi) z) := by rw [← h2]; ring
    _ = 2 * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) ^ 2 := by rw [hbr]; ring
    _ = 2 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by rw [h3]

/-- **Lead A2 Determinant Identity (quantum-bracket form):**
`[2]_q⁶ · det(K_rev) = 2 · [3]_q⁴`. -/
theorem curv_gram_det_convD_bracket {q qi z : R} (hqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    (q + qi) ^ 6 * curvGramDet (q - qi) z = 2 * (q ^ 2 + 1 + qi ^ 2) ^ 4 := by
  rw [curv_gram_det_h_z]
  have h1 : (q - qi) ^ 2 + 3 = q ^ 2 + 1 + qi ^ 2 := by linear_combination -2 * hqi
  have hfac := convD_factor_identity hqi hz
  rw [h1]
  calc (q + qi) ^ 6 * (-2 * (q ^ 2 + 1 + qi ^ 2) * (z ^ 2 - (q - qi) * z - 1) ^ 3)
      = 2 * (q ^ 2 + 1 + qi ^ 2) * ((q + qi) ^ 2 * (-(z ^ 2 - (q - qi) * z - 1))) ^ 3 := by ring
    _ = 2 * (q ^ 2 + 1 + qi ^ 2) ^ 4 := by rw [hfac]; ring

/-- **Lead A2 Determinant Identity (polynomial-cleared form):**
`q² (q² + 1)⁶ · det(K_rev) = 2 (q⁴ + q² + 1)⁴`. -/
theorem curv_gram_det_convD_cleared {q qi z : R} (hqi : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) ^ 6 * curvGramDet (q - qi) z = 2 * (q ^ 4 + q ^ 2 + 1) ^ 4 := by
  have hbr := curv_gram_det_convD_bracket hqi hz
  have h2 : q * (q + qi) = q ^ 2 + 1 := by linear_combination hqi
  have h3 : q ^ 2 * (q ^ 2 + 1 + qi ^ 2) = q ^ 4 + q ^ 2 + 1 := by
    linear_combination (q * qi + 1) * hqi
  calc q ^ 2 * (q ^ 2 + 1) ^ 6 * curvGramDet (q - qi) z
      = q ^ 8 * ((q + qi) ^ 6 * curvGramDet (q - qi) z) := by rw [← h2]; ring
    _ = 2 * (q ^ 2 * (q ^ 2 + 1 + qi ^ 2)) ^ 4 := by rw [hbr]; ring
    _ = 2 * (q ^ 4 + q ^ 2 + 1) ^ 4 := by rw [h3]

/-- **Classical limit (`q = qi = 1`, `2 z = 1`, i.e. `z = 1/2`):**
`2 · tr(K_rev) = 9` (i.e. `tr(K_rev) = 9/2`) and `32 · det(K_rev) = 81` (`det = 81/32`). -/
theorem curv_gram_classical_limit {z : R} (hz : 2 * z = 1) :
    2 * curvGramTrace (0 : R) z = 9 ∧ 32 * curvGramDet (0 : R) z = 81 := by
  have h4z : 4 * (z ^ 2 - 1) = -3 := by linear_combination (2 * z + 1) * hz
  constructor
  · rw [curv_gram_trace_h_z]
    calc 2 * (-2 * ((0 : R) ^ 2 + 3) * (z ^ 2 - 0 * z - 1))
        = -3 * (4 * (z ^ 2 - 1)) := by ring
      _ = -3 * (-3) := by rw [h4z]
      _ = 9 := by ring
  · rw [curv_gram_det_h_z]
    calc 32 * (-2 * ((0 : R) ^ 2 + 3) * (z ^ 2 - 0 * z - 1) ^ 3)
        = -3 * (4 * (z ^ 2 - 1)) ^ 3 := by ring
      _ = -3 * (-3) ^ 3 := by rw [h4z]
      _ = 81 := by ring

end QOU.StandardModel.PhotonCurvatureGram
