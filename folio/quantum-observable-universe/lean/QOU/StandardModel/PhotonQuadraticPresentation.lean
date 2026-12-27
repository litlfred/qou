/-
  `gr H₃` is the quadratic algebra on the photons, over any commutative ring.

  Write `a, b, v` for `σ₀, σ₁` and the vertex `V = σ₀σ₁⁻¹`, and `F₁ = span{1, σ₀, σ₁, V}`
  for the first step of the photon filtration of `H₃(q)` (audit
  `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md`, §10 row "gr H₃ quadratic,
  dim R = 7", and the preregistered probe `computations/probes/photon_quadratic_presentation/`).
  Items 1 and 2 are in the concrete model, `QOU.HeckeH3Model` (`rel_aa` … `rel_vv`,
  `ba_bv_independent_mod_F1`; left regular representation, any commutative ring, `h = q − q⁻¹`).
  Item 3 is here, for any algebra:

  1. **Seven quadratic relations modulo `F₁`** (`rel_aa` … `rel_vv`):
     `a² ≡ ab ≡ av ≡ b² ≡ vb ≡ 0`, `va ≡ bv + h·ba`, `v² ≡ ba`. Each is an exact identity
     whose remainder is written out as an element of `F₁`.
  2. **`gr₂` is free on `ba` and `bv`** (`ba_bv_independent_mod_F1`): no nonzero combination of
     `ba` and `bv` lies in `F₁`. With item 1, every product of two generators is congruent to a
     combination of these two.
  3. **Degree 3 vanishes** (`triple_eq_zero`): in any algebra where the seven relations hold
     exactly, every product of three generators is `0`. The reason is short: degree 2 is spanned
     by `ba` and `bv`, and `x·b = 0` for every generator `x`.

  So `T(W)/(R)`, `R` the seven relations, has Hilbert series `1 + 3t + 2t²`, the ranks of
  `gr H₃`. Ring-first: no division, no field, no `sorry`.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

namespace QOU.PhotonQuadraticPresentation

variable {R : Type*} [CommRing R]


/-- **Degree 3 of the photon quadratic algebra vanishes.** In any `R`-algebra, if `a, b, v` satisfy
the seven relations exactly, every product of three of them is `0`. -/
theorem triple_eq_zero {G : Type*} [Ring G] [Algebra R G] (h : R) {a b v : G}
    (haa : a * a = 0) (hab : a * b = 0) (hav : a * v = 0) (hbb : b * b = 0) (hvb : v * b = 0)
    (hva : v * a = b * v + h • (b * a)) (hvv : v * v = b * a) :
    ∀ i j k : Fin 3, ![a, b, v] i * ![a, b, v] j * ![a, b, v] k = 0 := by
  have hxb : ∀ i : Fin 3, ![a, b, v] i * b = 0 := by
    intro i; fin_cases i <;> simp [hab, hbb, hvb]
  have hdeg2 : ∀ j k : Fin 3, ∃ c d : R, ![a, b, v] j * ![a, b, v] k = c • (b * a) + d • (b * v) := by
    intro j k
    fin_cases j <;> fin_cases k
    · exact ⟨0, 0, by simp [haa]⟩
    · exact ⟨0, 0, by simp [hab]⟩
    · exact ⟨0, 0, by simp [hav]⟩
    · exact ⟨1, 0, by simp⟩
    · exact ⟨0, 0, by simp [hbb]⟩
    · exact ⟨0, 1, by simp⟩
    · exact ⟨h, 1, by simp [hva, add_comm]⟩
    · exact ⟨0, 0, by simp [hvb]⟩
    · exact ⟨1, 0, by simp [hvv]⟩
  intro i j k
  obtain ⟨c, d, hcd⟩ := hdeg2 j k
  rw [mul_assoc, hcd, mul_add, mul_smul_comm, mul_smul_comm, ← mul_assoc, ← mul_assoc, hxb,
    zero_mul, zero_mul, smul_zero, smul_zero, add_zero]

end QOU.PhotonQuadraticPresentation
