/-
  `gr H₃` is the quadratic algebra on the photons, over any commutative ring.

  Write `a, b, v` for `σ₀, σ₁` and the vertex `V = σ₀σ₁⁻¹`, and `F₁ = span{1, σ₀, σ₁, V}`
  for the first step of the photon filtration of `H₃(q)` (audit
  `docs/audits/2026-11-25-photon-jet-and-hearing-the-shape.md`, §10 row "gr H₃ quadratic,
  dim R = 7", and the preregistered probe `computations/probes/photon_quadratic_presentation/`).
  In the concrete model `QOU.HeckeH3Model` (left regular representation, any commutative ring,
  `h = q − q⁻¹`):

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
import QOU.StandardModel.HeckeH3Model

namespace QOU.PhotonQuadraticPresentation

open QOU.HeckeH3Model QOU.Mass.BorromeanPhotonFactorisation

variable {R : Type*} [CommRing R]

/-- The element `c₀ + c₁σ₀ + c₂σ₁ + c₃V` of `F₁` in the model. -/
abbrev f1 (h c₀ c₁ c₂ c₃ : R) : M6 R :=
  c₀ • (1 : M6 R) + c₁ • heckeL0 h + c₂ • heckeL1 h + c₃ • modelV h

section Model

variable (h : R)

local notation "a" => heckeL0 h
local notation "b" => heckeL1 h
local notation "v" => modelV h

theorem rel_aa : a * a = f1 h 1 h 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_ab : a * b = f1 h 0 h 0 1 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_av : a * v = f1 h (-h) 0 1 h := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_bb : b * b = f1 h 1 0 h 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_vb : v * b = f1 h 0 1 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply]

theorem rel_va : v * a = b * v + h • (b * a) + f1 h (-h) (-h ^ 2) 0 0 := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

theorem rel_vv : v * v = b * a + f1 h (h ^ 2) 0 (-h) (-h ^ 2) := by
  ext w i; fin_cases i <;> simp [vertex, Module.End.mul_apply] <;> ring

/-- **`gr₂` is free on `ba`, `bv`**: no nonzero combination of them lies in `F₁`. -/
theorem ba_bv_independent_mod_F1 {c₁ c₂ d₀ d₁ d₂ d₃ : R}
    (hc : c₁ • (b * a) + c₂ • (b * v) = f1 h d₀ d₁ d₂ d₃) : c₁ = 0 ∧ c₂ = 0 := by
  have e4 := congrFun (congrArg coord hc) 4
  have e5 := congrFun (congrArg coord hc) 5
  simp [coord, te, vertex, Module.End.mul_apply] at e4 e5
  refine ⟨?_, ?_⟩
  · linear_combination e4 + h * e5
  · linear_combination e5

end Model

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
