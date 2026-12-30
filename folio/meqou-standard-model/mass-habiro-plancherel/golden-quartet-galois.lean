import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import MathlibExt.GoldenRing.Quartet


/-!
# QOU.Archimedean.golden_quartet_galois — Golden quartet as G-orbit

The four golden values {1/φ, -φ, φ, -1/φ} are the roots of
P(x) = x⁴ − 3x² + 1 = (x² − x − 1)(x² + x − 1) over ℚ. Under the
Galois × bar action they form a single orbit.

LaTeX label: `prop:golden-quartet-galois`

## References

- [leitner2026] §6/golden-quartet-galois
- [leitner2026] §6/golden-skew-dual-node
- [leitner2026] §5/baryon-integration-limit
-/

namespace QOU.Archimedean.GoldenQuartetGalois

open MathlibExt.GoldenRing (Golden Quartet phiU conj golden_quartet_symmetry golden_ring_embeds
  golden_rat_isDomain)

/-- φ = (1 + √5)/2. -/
noncomputable def phi : ℝ := (1 + Real.sqrt 5) / 2

/-- 1/φ = (√5 − 1)/2. -/
noncomputable def phiInv : ℝ := (Real.sqrt 5 - 1) / 2

/-- The quartic factorisation P(x) = (x² − x − 1)(x² + x − 1)
    = x⁴ − 3x² + 1. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem quartic_factorisation (x : ℝ) :
    (x ^ 2 - x - 1) * (x ^ 2 + x - 1) = x ^ 4 - 3 * x ^ 2 + 1 := by
  ring

private theorem sqrt5_sq : Real.sqrt 5 ^ 2 = 5 :=
  Real.sq_sqrt (by norm_num : (5 : ℝ) ≥ 0)

/-- φ is a root of x² − x − 1. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem phi_root_pos_sign : phi ^ 2 - phi - 1 = 0 := by
  unfold phi
  field_simp
  nlinarith [sqrt5_sq]

/-- 1/φ is a root of x² + x − 1. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem phiInv_root_neg_sign : phiInv ^ 2 + phiInv - 1 = 0 := by
  unfold phiInv
  field_simp
  nlinarith [sqrt5_sq]

/-- −φ is a root of x² + x − 1 (the same minimal polynomial as 1/φ). -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem neg_phi_root_neg_sign : (-phi) ^ 2 + (-phi) - 1 = 0 := by
  have h := phi_root_pos_sign
  nlinarith [h]

/-- −1/φ is a root of x² − x − 1 (the same minimal polynomial as φ). -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem neg_phiInv_root_pos_sign : (-phiInv) ^ 2 - (-phiInv) - 1 = 0 := by
  have h := phiInv_root_neg_sign
  nlinarith [h]

/-- All four golden quartet values satisfy P(x) = x⁴ − 3x² + 1 = 0. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem phi_quartic : phi ^ 4 - 3 * phi ^ 2 + 1 = 0 := by
  rw [← quartic_factorisation phi]
  have h := phi_root_pos_sign
  -- phi² − phi − 1 = 0 ⇒ (phi² − phi − 1)(phi² + phi − 1) = 0
  have : phi ^ 2 - phi - 1 = 0 := h
  rw [this]
  ring

/-- 1/φ satisfies P(x) = 0. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem phiInv_quartic : phiInv ^ 4 - 3 * phiInv ^ 2 + 1 = 0 := by
  rw [← quartic_factorisation phiInv]
  have : phiInv ^ 2 + phiInv - 1 = 0 := phiInv_root_neg_sign
  -- The factor (x² + x − 1) vanishes at 1/φ.
  have hh : phiInv ^ 2 - phiInv - 1 = -2 * phiInv := by linarith
  rw [hh, this]
  ring

/-- −φ satisfies P(x) = 0. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem neg_phi_quartic : (-phi) ^ 4 - 3 * (-phi) ^ 2 + 1 = 0 := by
  have h := phi_quartic
  -- (−phi)⁴ = phi⁴, (−phi)² = phi².
  nlinarith [h, sq_nonneg phi, sq_nonneg (phi ^ 2)]

/-- −1/φ satisfies P(x) = 0. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem neg_phiInv_quartic : (-phiInv) ^ 4 - 3 * (-phiInv) ^ 2 + 1 = 0 := by
  have h := phiInv_quartic
  nlinarith [h, sq_nonneg phiInv, sq_nonneg (phiInv ^ 2)]

/-- φ · (1/φ) = 1 (bar pairing). -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem phi_mul_phiInv : phi * phiInv = 1 := by
  unfold phi phiInv
  field_simp
  nlinarith [sqrt5_sq]

/-- The Galois conjugate of φ in ℚ(√5)/ℚ is −1/φ.
    Specifically, replacing √5 with −√5 in the formula for φ
    gives −1/φ. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem galois_phi_eq_neg_phiInv :
    (1 + (-Real.sqrt 5)) / 2 = -phiInv := by
  unfold phiInv
  ring

/-- The Galois conjugate of 1/φ in ℚ(√5)/ℚ is −φ. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem galois_phiInv_eq_neg_phi :
    ((-Real.sqrt 5) - 1) / 2 = -phi := by
  unfold phi
  ring

/-- **Golden quartet as Galois × bar orbit** (Proposition):

    The four values {1/φ, −φ, φ, −1/φ} are the complete root set of
    P(x) = x⁴ − 3x² + 1, with Galois action (√5 ↔ −√5) producing the
    sign flips on each minimal polynomial, and bar (x ↔ x⁻¹) exchanging
    the two minimal polynomials.

    The conjunction below records the four roots and the bar pairing. -/
-- Ref: [leitner2026] §6/golden-quartet-galois
theorem golden_quartet_galois :
    phi ^ 4 - 3 * phi ^ 2 + 1 = 0 ∧
    phiInv ^ 4 - 3 * phiInv ^ 2 + 1 = 0 ∧
    (-phi) ^ 4 - 3 * (-phi) ^ 2 + 1 = 0 ∧
    (-phiInv) ^ 4 - 3 * (-phiInv) ^ 2 + 1 = 0 ∧
    phi * phiInv = 1 :=
  ⟨phi_quartic, phiInv_quartic, neg_phi_quartic, neg_phiInv_quartic,
   phi_mul_phiInv⟩

/-- φ − φ⁻¹ = 1. -/
theorem phi_sub_phiInv : phi - phiInv = 1 := by
  unfold phi phiInv
  ring

/-- The quartic splits over the four golden values:
    `x⁴ − 3x² + 1 = (x − φ⁻¹)(x + φ)(x − φ)(x + φ⁻¹)`. -/
theorem quartic_eq_prod_golden (x : ℝ) :
    x ^ 4 - 3 * x ^ 2 + 1 =
      (x - phiInv) * (x - -phi) * (x - phi) * (x - -phiInv) := by
  have h1 := phi_mul_phiInv
  have h2 := phi_sub_phiInv
  have e : (x - phiInv) * (x - -phi) * (x - phi) * (x - -phiInv) =
      (x ^ 2 - (phi - phiInv) * x - phi * phiInv) *
        (x ^ 2 + (phi - phiInv) * x - phi * phiInv) := by ring
  rw [e, h1, h2]
  ring

/-- **Complete root set.** A real `x` is a root of `x⁴ − 3x² + 1` exactly when it is one of
    `1/φ, −φ, φ, −1/φ`. -/
theorem golden_quartet_complete_root_set (x : ℝ) :
    x ^ 4 - 3 * x ^ 2 + 1 = 0 ↔
      x = phiInv ∨ x = -phi ∨ x = phi ∨ x = -phiInv := by
  rw [quartic_eq_prod_golden]
  simp only [mul_eq_zero, sub_eq_zero]
  tauto

/-- **Full statement of `prop:golden-quartet-galois`.** The golden quartet
    `Q = {1/φ, −φ, φ, −1/φ}` is the complete root set of `P(x) = x⁴ − 3x² + 1`, the
    factorisation `P(x) = (x² − x − 1)(x² + x − 1)` holds, `φ · (1/φ) = 1`, and replacing
    `√5` by `−√5` in `φ = (1 + √5)/2` gives `−1/φ` and in `1/φ = (√5 − 1)/2` gives `−φ`.
    The orbits and the group action are in `golden_quartet_galois_every_item`. -/
theorem golden_quartet_galois_statement :
    {x : ℝ | x ^ 4 - 3 * x ^ 2 + 1 = 0} = ({phiInv, -phi, phi, -phiInv} : Set ℝ) ∧
    (∀ x : ℝ, x ^ 4 - 3 * x ^ 2 + 1 = (x ^ 2 - x - 1) * (x ^ 2 + x - 1)) ∧
    phi * phiInv = 1 ∧
    (1 + (-Real.sqrt 5)) / 2 = -phiInv ∧
    ((-Real.sqrt 5) - 1) / 2 = -phi := by
  refine ⟨?_, fun x => (quartic_factorisation x).symm, phi_mul_phiInv,
    galois_phi_eq_neg_phiInv, galois_phiInv_eq_neg_phi⟩
  ext x
  simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  exact golden_quartet_complete_root_set x

/-- **`prop:golden-quartet-galois`, every item.** The first five clauses are
    `golden_quartet_galois_statement`. The next clauses identify `ℚ(√5) ⊂ ℝ` with the golden ring
    `ℚ[φ]`, `φ² = φ + 1`: the map `f` is injective, its range is the subalgebra generated by `√5`,
    it sends the abstract `φ` and `φ⁻¹` to the real numbers `φ` and `1/φ`, and the conjugation `τ`
    to `√5 ↦ −√5`. The last clauses are the symmetry: the automorphisms are `1` and `τ ≠ 1`, the
    orbits of `φ` and `1/φ` are `{φ, −1/φ}` and `{1/φ, −φ}`, inversion exchanges them, and the
    group `Gal × {±1}` of order four acts faithfully and simply transitively on the four roots. -/
theorem golden_quartet_galois_every_item :
    ({x : ℝ | x ^ 4 - 3 * x ^ 2 + 1 = 0} = ({phiInv, -phi, phi, -phiInv} : Set ℝ) ∧
      (∀ x : ℝ, x ^ 4 - 3 * x ^ 2 + 1 = (x ^ 2 - x - 1) * (x ^ 2 + x - 1)) ∧
      phi * phiInv = 1 ∧
      (1 + (-Real.sqrt 5)) / 2 = -phiInv ∧ ((-Real.sqrt 5) - 1) / 2 = -phi) ∧
    (∃ f : Golden ℚ →ₐ[ℚ] ℝ, Function.Injective f ∧
      f.range = Algebra.adjoin ℚ {Real.sqrt 5} ∧
      f (phiU : (Golden ℚ)ˣ) = phi ∧ f (phiU⁻¹ : (Golden ℚ)ˣ) = phiInv ∧
      (∀ z, f z = Real.sqrt 5 → f (conj z) = -Real.sqrt 5) ∧
      f (conj (phiU : (Golden ℚ)ˣ)) = -phiInv ∧ f (conj (phiU⁻¹ : (Golden ℚ)ˣ)) = -phi) ∧
    ((∀ e : Golden ℚ ≃ₐ[ℚ] Golden ℚ, e = 1 ∨ e = conj) ∧
      (conj : Golden ℚ ≃ₐ[ℚ] Golden ℚ) ≠ 1) ∧
    ((∀ x : Golden ℚ,
        (∃ e : Golden ℚ ≃ₐ[ℚ] Golden ℚ, e ((phiU : (Golden ℚ)ˣ) : Golden ℚ) = x) ↔
          x = ((phiU : (Golden ℚ)ˣ) : Golden ℚ) ∨ x = ((-phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ)) ∧
      (∀ x : Golden ℚ,
        (∃ e : Golden ℚ ≃ₐ[ℚ] Golden ℚ, e ((phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ) = x) ↔
          x = ((phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ) ∨ x = ((-phiU : (Golden ℚ)ˣ) : Golden ℚ)) ∧
      ∀ u : (Golden ℚ)ˣ,
        (∃ e : Golden ℚ ≃ₐ[ℚ] Golden ℚ, e ((phiU : (Golden ℚ)ˣ) : Golden ℚ) = u) ↔
          ∃ e : Golden ℚ ≃ₐ[ℚ] Golden ℚ,
            e ((phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ) = ((u⁻¹ : (Golden ℚ)ˣ) : Golden ℚ)) ∧
    ((∀ x : Golden ℚ, x ^ 4 - 3 * x ^ 2 + 1 = 0 ↔
        x = ((phiU : (Golden ℚ)ˣ) : Golden ℚ) ∨ x = ((-phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ) ∨
          x = ((phiU⁻¹ : (Golden ℚ)ˣ) : Golden ℚ) ∨ x = ((-phiU : (Golden ℚ)ˣ) : Golden ℚ)) ∧
      [(phiU : (Golden ℚ)ˣ), -phiU⁻¹, phiU⁻¹, -phiU].Nodup) ∧
    ∃ ρ : (Golden ℚ ≃ₐ[ℚ] Golden ℚ) × ℤˣ →* Equiv.Perm (Quartet ℚ),
      (∀ e u, ((ρ (e, 1) u).1 : Golden ℚ) = e (u.1 : Golden ℚ)) ∧
      (∀ u, (ρ (1, -1) u).1 = u.1⁻¹) ∧ Function.Injective ρ ∧ ∀ u v, ∃! g, ρ g u = v := by
  haveI := golden_rat_isDomain
  obtain ⟨h1, h2, ⟨h3, h4, -, -⟩, h5, h6⟩ :=
    golden_quartet_symmetry (R := ℚ) (by norm_num)
  obtain ⟨f, f1, f2, f3, f4, f5, f6, f7⟩ :=
    golden_ring_embeds (S := ℝ) (s := Real.sqrt 5) (by rw [← pow_two]; exact sqrt5_sq)
  refine ⟨golden_quartet_galois_statement, ⟨f, f1, f2, ?_, ?_, f5, ?_, ?_⟩, ⟨h3, h4⟩, h5,
    ⟨h1, h2⟩, h6⟩
  · rw [f3, phi, Rat.smul_def]; push_cast; ring
  · rw [f4, phiInv, Rat.smul_def]; push_cast; ring
  · rw [f6, phiInv, Rat.smul_def]; push_cast; ring
  · rw [f7, phi, Rat.smul_def]; push_cast; ring

end QOU.Archimedean.GoldenQuartetGalois
