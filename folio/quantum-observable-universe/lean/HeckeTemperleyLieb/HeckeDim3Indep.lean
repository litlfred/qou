import HeckeTemperleyLieb.HoefsmitRep
import HeckeTemperleyLieb.HeckeDim3
import HeckeTemperleyLieb.HeckeElementModel

/-!
# QOU.SchurWeyl.HeckeDim3Indep — the six T_w words are linearly independent (SW-7, dim ≥ 6)

The six words `{1,σ₀,σ₁,σ₀σ₁,σ₁σ₀,σ₀σ₁σ₀}` of `H_3(q)` are linearly independent over every
commutative ring `R` in which `q` is a unit (`sixFamily_indep`, `sixWords_indep`).  The general
`T_w` basis `heckeBasis` makes `H_3(q)` free of rank six, `HeckeDim3.span_sixWords_eq_top` says that
the six words span it, and a surjective endomorphism of a finite module is injective.

The **component core** `sixCoeffs_zero` is the finer statement behind the Wedderburn isomorphism
`H_3(q) ≅ R × R × M₂(R)`: when `q² + 1` and `q⁴ + q² + 1` are units as well, a combination of the
six words that vanishes in each of the three representations `rhoTriv, rhoSign, seminormalRep21`
has zero coefficients.

The inverse of `q` is an explicit `qi` with `q·qi = 1`.
-/

namespace QOU.SchurWeyl

open Hecke Matrix

section Indep

variable {R : Type*} [CommRing R] (q qi : R)

local notation3 "t₀" => σ R q qi 2 0
local notation3 "t₁" => σ R q qi 2 1

/-- **Component core.** Given that the three representations `rhoTriv, rhoSign,
seminormalRep21` each send `c₁·1 + c₂σ₀ + c₃σ₁ + c₄σ₀σ₁ + c₅σ₁σ₀ + c₆σ₀σ₁σ₀`
to zero, all six coefficients vanish, over any commutative ring in which `q`, `q² + 1` and
`q⁴ + q² + 1` are units (`[2]` and `[3]` up to powers of `q`).  This is the `6×6` solve behind
the injectivity of the product representation. -/
theorem sixCoeffs_zero (hq : q * qi = 1) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1))
    (c₁ c₂ c₃ c₄ c₅ c₆ : R)
    (hT : rhoTriv R q qi 2
        (c₁ • (1 : Hecke R q qi 2) + c₂ • t₀ + c₃ • t₁ + c₄ • (t₀ * t₁)
          + c₅ • (t₁ * t₀) + c₆ • (t₀ * t₁ * t₀)) = 0)
    (hS : rhoSign R q qi 2
        (c₁ • (1 : Hecke R q qi 2) + c₂ • t₀ + c₃ • t₁ + c₄ • (t₀ * t₁)
          + c₅ • (t₁ * t₀) + c₆ • (t₀ * t₁ * t₀)) = 0)
    (hM : seminormalRep21 q qi hq h2
        (c₁ • (1 : Hecke R q qi 2) + c₂ • t₀ + c₃ • t₁ + c₄ • (t₀ * t₁)
          + c₅ • (t₁ * t₀) + c₆ • (t₀ * t₁ * t₀)) = 0) :
    c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0 ∧ c₅ = 0 ∧ c₆ = 0 := by
  -- Trivial and sign representations (algebra homs to `R`).
  have et := hT
  have es := hS
  simp only [map_add, map_smul, map_mul, map_one, rhoTriv_σ, rhoSign_σ,
    smul_eq_mul] at et es
  -- The (2,1) seminormal representation: read off matrix entries.
  have hm := hM
  simp only [map_add, map_smul, map_mul, map_one, seminormalRep21_σ0,
    seminormalRep21_σ1] at hm
  replace hm := congrArg LinearMap.toMatrixAlgEquiv' hm
  simp only [map_add, map_smul, map_mul, map_one, map_zero, T0, T1,
    LinearMap.toMatrixAlgEquiv'_toLinAlgEquiv'] at hm
  have m01 := congrFun (congrFun hm 0) 1
  have m10 := congrFun (congrFun hm 1) 0
  have m00 := congrFun (congrFun hm 0) 0
  have m11 := congrFun (congrFun hm 1) 1
  simp only [S0, S1, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply,
    Matrix.mul_apply, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.of_apply, Matrix.zero_apply, smul_eq_mul,
    Fin.reduceEq, reduceIte, mul_zero, zero_mul, add_zero, zero_add,
    mul_one] at m01 m10 m00 m11
  clear hT hS hM hm
  have hv := Ring.mul_inverse_cancel _ h2
  have hqu : IsUnit q := IsUnit.of_mul_eq_one (a := _) _ hq
  have hs : IsUnit (q + qi) := by
    refine IsUnit.of_mul_eq_one (a := _) (q * Ring.inverse (q ^ 2 + 1)) ?_
    linear_combination hv + Ring.inverse (q ^ 2 + 1) * hq
  generalize Ring.inverse (q ^ 2 + 1) = v at *
  -- `m10 = K·(c₃ - c₄q⁻¹ + c₅q - c₆) = 0` with `K` a unit, so the bracket vanishes.
  have hD : c₃ - c₄ * qi + c₅ * q - c₆ = 0 := by
    have hfac : (q ^ 4 + q ^ 2 + 1) * (c₃ - c₄ * qi + c₅ * q - c₆) = 0 := by
      have h : (q ^ 4 + q ^ 2 + 1) * v ^ 2 * (c₃ - c₄ * qi + c₅ * q - c₆) = 0 := by
        linear_combination m10 + c₆ * ((q ^ 4 + q ^ 2 + 1) * v ^ 2) * hq
      linear_combination (q ^ 2 + 1) ^ 2 * h
        - (q ^ 4 + q ^ 2 + 1) * (c₃ - c₄ * qi + c₅ * q - c₆) * ((q ^ 2 + 1) * v + 1) * hv
    exact h3.mul_right_eq_zero.mp hfac
  -- `m01` with `q·q⁻¹ = 1`.
  have hC : c₃ + c₄ * q - c₅ * qi - c₆ = 0 := by linear_combination m01 + c₆ * hq
  -- Off-diagonals ⇒ `c₄ = c₅`.
  have h45 : c₄ = c₅ := by
    have hfac : (q + qi) * (c₄ - c₅) = 0 := by linear_combination hC - hD
    exact sub_eq_zero.mp (hs.mul_right_eq_zero.mp hfac)
  subst c₅
  have h36 : c₃ = c₆ - c₄ * (q - qi) := by linear_combination hC
  -- `et - m00` cancels `c₁, c₂` (both carry `c₁ + c₂ q`).
  have hPz : c₃ + q * (c₄ + c₄) + q ^ 2 * c₆ = 0 := by
    refine h3.mul_right_eq_zero.mp ?_
    linear_combination q * (q ^ 2 + 1) * (et - m00)
      - (c₃ + 2 * q * c₄ + q ^ 2 * c₆) * (q * qi * hv + hq)
  -- `es - m11` cancels `c₁, c₂` (both carry `c₁ - c₂ q⁻¹`).
  have hQz : c₃ * q ^ 2 - q * (c₄ + c₄) + c₆ = 0 := by
    refine h3.mul_right_eq_zero.mp ?_
    linear_combination q ^ 3 * (q ^ 2 + 1) * (m11 - es)
      - q ^ 2 * (c₃ - 2 * qi * c₄ + qi ^ 2 * c₆) * ((q ^ 2 + 1) * hq + q ^ 4 * hv)
      - (q ^ 4 + q ^ 2 + 1) * (c₆ * (q * qi + 1) - 2 * c₄ * q) * hq
  have hS' : c₃ + c₆ = 0 := by
    refine h2.mul_right_eq_zero.mp ?_
    linear_combination hPz + hQz
  -- `q⁻¹`-free relations with determinant `(q² + 1)²`.
  have hU : 2 * q * c₄ + c₆ * (q ^ 2 - 1) = 0 := by linear_combination hPz - hS'
  have hTt : c₄ * (q ^ 2 - 1) - 2 * c₆ * q = 0 := by
    linear_combination q * h36 - q * hS' + c₄ * hq
  have hc6 : c₆ = 0 := by
    refine (h2.pow 2).mul_right_eq_zero.mp ?_
    linear_combination (q ^ 2 - 1) * hU - 2 * q * hTt
  have hc4 : c₄ = 0 := by
    refine (h2.pow 2).mul_right_eq_zero.mp ?_
    linear_combination (q ^ 2 - 1) * hTt + 2 * q * hU
  have hc3 : c₃ = 0 := by linear_combination hS' - hc6
  subst hc3 hc4 hc6
  have hc2 : c₂ = 0 := by
    refine hs.mul_right_eq_zero.mp ?_
    linear_combination et - es
  subst hc2
  exact ⟨by linear_combination et, rfl, rfl, rfl, rfl, rfl⟩

/-- The six reduced words `{T_w : w ∈ S_3}` as an indexed family `Fin 6 → H_3(q)`. -/
noncomputable def sixFamily : Fin 6 → Hecke R q qi 2 :=
  ![1, t₀, t₁, t₀ * t₁, t₁ * t₀, t₀ * t₁ * t₀]

theorem sixFamily_span : ⊤ ≤ Submodule.span R (Set.range (sixFamily q qi)) := by
  rw [← HeckeDim3.span_sixWords_eq_top (q := q) (qi := qi)]
  apply Submodule.span_mono
  intro x hx
  simp only [HeckeDim3.sixWords, Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, by simp [sixFamily]⟩
  · exact ⟨1, by simp [sixFamily]⟩
  · exact ⟨2, by simp [sixFamily]⟩
  · exact ⟨3, by simp [sixFamily]⟩
  · exact ⟨4, by simp [sixFamily]⟩
  · exact ⟨5, by simp [sixFamily]⟩

variable {q qi} in
/-- **A basis of `H_3(q)` indexed by `Fin 6`**: the general `T_w` basis over any commutative ring
(`heckeBasis`), with the six permutations numbered. -/
noncomputable def permBasis (hq : q * qi = 1) : Module.Basis (Fin 6) R (Hecke R q qi 2) :=
  (QOU.HeckeAlgebra.HeckeElementModel.heckeBasis q
      (⟨qi, q, by rw [mul_comm]; exact hq, hq⟩ : Rˣ) 2).reindex
    (Fintype.equivFinOfCardEq (by simp [Fintype.card_perm, Nat.factorial]))

variable {q qi} in
/-- The six words are linearly independent over any commutative ring in which `q` is a unit.
`H_3(q)` is free of rank six, the six words span it, and a surjective endomorphism of a finite
module is injective. -/
theorem sixFamily_indep (hq : q * qi = 1) : LinearIndependent R (sixFamily q qi) := by
  set b := permBasis hq
  have hf : ⇑(b.constr R (sixFamily q qi)) ∘ b = sixFamily q qi := by
    funext i; simp
  have hsurj : Function.Surjective (b.constr R (sixFamily q qi)) := by
    rw [← LinearMap.range_eq_top, Module.Basis.constr_range]
    exact top_le_iff.mp (sixFamily_span q qi)
  haveI : Module.Finite R (Hecke R q qi 2) := Module.Finite.of_basis b
  have hinj := OrzechProperty.injective_of_surjective_endomorphism _ hsurj
  rw [← hf]
  exact b.linearIndependent.map' _ (LinearMap.ker_eq_bot.mpr hinj)

/-- **The six words `{1,σ₀,σ₁,σ₀σ₁,σ₁σ₀,σ₀σ₁σ₀}` are linearly independent** over any
commutative ring in which `q` is a unit. -/
theorem sixWords_indep (hq : q * qi = 1)
    (c₁ c₂ c₃ c₄ c₅ c₆ : R)
    (h : c₁ • (1 : Hecke R q qi 2) + c₂ • t₀ + c₃ • t₁ + c₄ • (t₀ * t₁)
        + c₅ • (t₁ * t₀) + c₆ • (t₀ * t₁ * t₀) = 0) :
    c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0 ∧ c₅ = 0 ∧ c₆ = 0 := by
  have key := Fintype.linearIndependent_iff.mp (sixFamily_indep hq) ![c₁, c₂, c₃, c₄, c₅, c₆]
    (by simpa [sixFamily, Fin.sum_univ_six] using h)
  exact ⟨key 0, key 1, key 2, key 3, key 4, key 5⟩

end Indep

end QOU.SchurWeyl
