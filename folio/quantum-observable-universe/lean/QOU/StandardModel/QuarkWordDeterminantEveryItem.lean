import QOU.StandardModel.QuarkWordMassDeterminant

/-!
# The determinant of the quark mass words: every item in one theorem

`quark_word_determinant_every_item` states together the five items of the page, for the diagonal
matrices of the up line with entries `mₖ xₖ` and of the down line with entries `mₖ xₖ⁻¹`.
-/

namespace QOU.StandardModel.QuarkWords

open Finset

/-- **The determinant of the quark mass words.** -/
theorem quark_word_determinant_every_item :
    (∀ {R : Type*} [CommRing R] {n : ℕ} (m : Fin n → R) (x : Fin n → Rˣ),
      (∀ i j, massUpGen m x i j = if i = j then m i * x i else 0) ∧
      (∀ i j, massDownGen m x i j = if i = j then m i * ((x i)⁻¹ : Rˣ) else 0) ∧
      (massUpGen m x).det * (massDownGen m x).det = (∏ k, m k) ^ 2) ∧
    (∀ {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] {n : ℕ} (m : Fin n → S)
      (x : Fin n → Sˣ), 0 ≤ (massUpGen m x).det * (massDownGen m x).det ∧
      ((massUpGen m x).det * (massDownGen m x).det ≠ 0 →
        0 < (massUpGen m x).det * (massDownGen m x).det)) ∧
    (∀ {R : Type*} [CommRing R] (m : Fin 3 → R) (x : Fin 3 → Rˣ),
      massUpGen m x 1 1 * massDownGen m x 1 1 = m 1 ^ 2 ∧
      massUpGen m x 1 1 = (x 1 : R) ^ 2 * massDownGen m x 1 1) ∧
    (∀ {R : Type*} [CommRing R] {n : ℕ} (m : Fin n → R),
      (∀ wp wm : R, (massUp m wp).det * (massDown m wm).det =
        (∏ k, m k) ^ 2 * (wp * wm) ^ n) ∧
      ∀ q : Rˣ, massUp m ((q⁻¹ : Rˣ) : R) = massUpGen m (fun _ => q⁻¹) ∧
        massDown m (q : R) = massDownGen m (fun _ => q⁻¹)) ∧
    (∀ {R : Type*} [CommRing R] (m : Fin 3 → R) (wp wm : R),
      (massUp (fun k : Fin 2 => m k.castSucc) wp).det * (massDown m wm).det =
        (m 0 * m 1) ^ 2 * m 2 * (wp ^ 2 * wm ^ 3)) ∧
    ∃ (m : Fin 3 → ℤ) (wp wm : ℤ),
      (massUp (fun k : Fin 2 => m k.castSucc) wp).det * (massDown m wm).det = -1 := by
  refine ⟨fun m x => ⟨fun i j => ?_, fun i j => ?_, det_square_of_generation_weights m x⟩,
    fun m x => ⟨det_product_nonneg_of_generation_weights m x,
      det_product_pos_of_generation_weights m x⟩,
    fun m x => ⟨charm_mul_strange_of_generation_weights m x, charm_eq_sq_mul_strange m x⟩,
    fun m => ⟨det_up_mul_det_down m, fun q => ⟨massUp_eq_massUpGen_const m q⁻¹, ?_⟩⟩,
    det_missing_top, ![1, 1, -1], 1, 1, det_missing_top_can_be_negative⟩
  · by_cases h : i = j <;> simp [massUpGen, massUp, h]
  · by_cases h : i = j <;> simp [massDownGen, massDown, h]
  · have := massDown_eq_massDownGen_const m q⁻¹
    rwa [inv_inv] at this

end QOU.StandardModel.QuarkWords
