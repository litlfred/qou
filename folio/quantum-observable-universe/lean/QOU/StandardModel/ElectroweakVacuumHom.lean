import HeckeTemperleyLieb.KaroubiTLSemisimple
import HeckeTemperleyLieb.TLRectMonoidal

/-!
# `QOU.StandardModel.ElectroweakVacuumHom` — a Jones–Wenzl block kills a cup inside it (H2c)

Towards `dim Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) = 2` in `Karoubi (TLCat K δ)` at generic `q` (owner card
2026-12-14, "Yes, as a separate PR"; plan `docs/audits/2026-12-14-vacuum-hom-plan.md`, step H2c).

The idempotent of a tensor product of Jones–Wenzl objects is the juxtaposition of the projectors.
If a diagram has a cup on two neighbouring top points that both lie in the block of one projector
`pₛ`, the diagram followed by the juxtaposition is zero. The reason is the one-block argument of
main's `cup_comp_jw`, carried into the block:

* the generator `U` on the two points is the block generator with identity strands on both sides
  (`tensD_id_U`, `tensD_U_id`, read off the boundary matchings);
* `U ≫ pₛ = 0` because `pₛ` kills every generator (`U_jw_zero`), and by the interchange law this
  survives juxtaposing anything on either side (`U_tensL_left_zero`, `U_tensL_right_zero`);
* `U` on the cup closes one loop, `d ≫ U = δ · d` (main's `comp_U_right_loop`), and `δ = [2]` is
  a unit (`cup_comp_zero`).

Ring-first: `K` a commutative ring, the genericity hypothesis is `IsUnit [k]`, no field. No
measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakVacuumHom

open CategoryTheory CategoryTheory.Limits RTL RTL.Assoc
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.KaroubiTLSemisimple

/-! ### A generator is the block generator with identity strands beside it -/

/-- `Uⱼ` on `a` strands, with `r` identity strands on its right, is `Uⱼ` on `a + r` strands. -/
theorem tensD_U_id (a j r : ℕ) (h : j + 1 < a) :
    tensD (U a j h) (TLDiagram.id r) = U (a + r) j (by omega) := by
  refine ext_partner fun p hp => ?_
  rw [partner_tensD _ _ hp]
  simp only [U]
  rw [partner_mkD hp]
  unfold tensPi
  split_ifs with h1 h2
  · rw [partner_mkD (by omega)]; unfold tsh sw4; split_ifs <;> omega
  · rw [partner_id (by omega)]; unfold sw4; split_ifs <;> omega
  · rw [partner_mkD (by omega)]; unfold tsh sw4; split_ifs <;> omega

/-- `Uⱼ` on `a` strands, with `l` identity strands on its left, is `U_{l+j}` on `l + a` strands. -/
theorem tensD_id_U (l a j : ℕ) (h : j + 1 < a) :
    tensD (TLDiagram.id l) (U a j h) = U (l + a) (l + j) (by omega) := by
  refine ext_partner fun p hp => ?_
  rw [partner_tensD _ _ hp]
  simp only [U]
  rw [partner_mkD hp]
  unfold tensPi
  split_ifs with h1 h2
  · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega
  · rw [partner_mkD (by omega)]; unfold sw4; split_ifs <;> omega
  · rw [partner_id (by omega)]; unfold tsh sw4; split_ifs <;> omega

variable {K : Type*} [CommRing K] {δ : K}

/-- The generator `U_{l+j}` on `l + a + r` strands is `𝟙_l ⊗ Uⱼ ⊗ 𝟙_r`. -/
theorem Uh_whisker (l a r j : ℕ) (h : j + 1 < a) :
    Uh (δ := δ) (l + a + r) (l + j) (by omega) =
      tensL δ (tensL δ (𝟙 (obj δ l)) (Uh a j h)) (𝟙 (obj δ r)) := by
  rw [id_eq_dg, id_eq_dg, tensL_dg_dg, tensL_dg_dg, tensD_id_U, tensD_U_id]

/-! ### The projector of a block kills a generator inside the block -/

/-- `pₛ` kills every generator on its own `s + 1` strands: `Uⱼ ≫ pₛ = toEnd(pₛ eⱼ) = 0`. -/
theorem U_jw_zero {s j : ℕ} (hg : ∀ k ≤ s, IsUnit (qint δ (k + 1))) (hj : j + 1 < s + 1) :
    Uh (δ := δ) (s + 1) j hj ≫ toEnd δ s (jw δ s) = 0 := by
  have h0 := (jw_spec_of_isUnit (δ := δ) s hg).1 ⟨j, by omega⟩
  rw [show Uh (δ := δ) (s + 1) j hj = toEnd δ s (e K δ adjFin ⟨j, by omega⟩) from
    (toEnd_e δ s ⟨j, by omega⟩).symm, ← toEnd_mul, h0, map_zero]

/-- A generator killed by `Q` stays killed when strands are put to the right: if `Uⱼ ≫ Q = 0` then
`Uⱼ ≫ (Q ⊗ g) = 0` on `a + r` strands. -/
theorem U_tensL_right_zero {a r m r' j : ℕ} (hj : j + 1 < a) {Q : obj δ a ⟶ obj δ m}
    (hQ : Uh (δ := δ) a j hj ≫ Q = 0) (g : obj δ r ⟶ obj δ r') :
    Uh (δ := δ) (a + r) j (by omega) ≫ tensL δ Q g = 0 := by
  have hU : Uh (δ := δ) (a + r) j (by omega) = tensL δ (Uh a j hj) (𝟙 (obj δ r)) := by
    rw [id_eq_dg, tensL_dg_dg, tensD_U_id]
  rw [hU, tensL_comp, hQ, Category.id_comp, map_zero, LinearMap.zero_apply]

/-- A generator killed by `Q` stays killed when strands are put to the left: if `Uⱼ ≫ Q = 0` then
`U_{l+j} ≫ (f ⊗ Q) = 0` on `l + a` strands. -/
theorem U_tensL_left_zero {l l' a m j : ℕ} (hj : j + 1 < a) {Q : obj δ a ⟶ obj δ m}
    (hQ : Uh (δ := δ) a j hj ≫ Q = 0) (f : obj δ l ⟶ obj δ l') :
    Uh (δ := δ) (l + a) (l + j) (by omega) ≫ tensL δ f Q = 0 := by
  have hU : Uh (δ := δ) (l + a) (l + j) (by omega) = tensL δ (𝟙 (obj δ l)) (Uh a j hj) := by
    rw [id_eq_dg, tensL_dg_dg, tensD_id_U]
  rw [hU, tensL_comp, hQ, Category.id_comp, map_zero]

/-- **H2c. A cup killed by a generator is killed.** If the diagram `d : n → M` joins the
neighbouring top points `i`, `i + 1`, and `Uᵢ ≫ Q = 0`, then `d ≫ Q = 0` (`δ` a unit): `d ≫ Uᵢ`
closes one loop, so `δ (d ≫ Q) = d ≫ Uᵢ ≫ Q = 0`. With `Q` a juxtaposition of Jones–Wenzl
projectors and `i, i + 1` in one block, `Uᵢ ≫ Q = 0` by `U_jw_zero`, `U_tensL_left_zero`,
`U_tensL_right_zero`. -/
theorem cup_comp_zero {n M m i : ℕ} (hδ : IsUnit δ) (hi : i + 1 < M) {Q : obj δ M ⟶ obj δ m}
    (hQ : Uh (δ := δ) M i hi ≫ Q = 0) (d : TLDiagram n M)
    (hcup : partner d.w (n + M - 1 - i) = n + M - 2 - i) :
    dg (δ := δ) d ≫ Q = 0 := by
  have hloop := dg_comp1 δ (comp_U_right_loop d hi hcup)
  have : δ • (dg (δ := δ) d ≫ Q) = 0 := by
    rw [← Linear.smul_comp, ← hloop, Category.assoc, hQ, comp_zero]
  have hinv := Ring.inverse_mul_cancel δ hδ
  rw [← one_smul K (dg (δ := δ) d ≫ Q), ← hinv, mul_smul, this, smul_zero]

end QOU.StandardModel.ElectroweakVacuumHom
