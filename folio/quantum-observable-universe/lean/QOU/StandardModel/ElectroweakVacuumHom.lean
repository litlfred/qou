import HeckeTemperleyLieb.KaroubiTLSemisimple
import HeckeTemperleyLieb.TLRectMonoidal
import HeckeTemperleyLieb.KaroubiTLBraided
import HeckeTemperleyLieb.KaroubiTLDecomp
import QOU.StandardModel.ElectroweakVacuumCount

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
  rw [hU, tensL_comp, hQ, Category.id_comp, map_zero]; rfl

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

/-! ### H2e: the carrier object's vacuum morphisms are spanned by two diagrams

`carrierObj hg = ((V₁ ⊗ V₃) ⊗ V₅) ⊗ V₇` in `Karoubi (TLCat K δ)`, with `V_{s+1} = pₛ` on `s + 1`
strands (`KaroubiTLDecomp.S`). A morphism `f : 𝟙 ⟶ carrierObj` is a combination of diagrams
`0 → 16` followed by the idempotent `p₀ ⊗ p₂ ⊗ p₄ ⊗ p₆`. A diagram with an arc inside a block has
an adjacent arc inside that block (H2a), which the block's projector kills (H2c); the diagrams
with no arc inside a block are the two of H2d. So `f` is a combination of the two. -/

open MonoidalCategory Idempotents
open QOU.HeckeTemperleyLieb.KaroubiBraided QOU.HeckeTemperleyLieb.KaroubiTLDecomp
open QOU.StandardModel.ElectroweakVacuumCount

section Carrier

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- The carrier object `V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` (16 strands). -/
noncomputable abbrev carrierObj : Karoubi (TLCat K δ) := ((S hg 1 ⊗ S hg 3) ⊗ S hg 5) ⊗ S hg 7

/-- The idempotent of the carrier object, as a morphism on 16 strands. -/
theorem carrierObj_p : (carrierObj hg).p =
    tensL δ (tensL δ (tensL δ (toEnd δ 0 (jw δ 0)) (toEnd δ 2 (jw δ 2))) (toEnd δ 4 (jw δ 4)))
      (toEnd δ 6 (jw δ 6)) := rfl

include hg in
/-- The generator on two neighbouring top points of one block of the carrier object is killed by
its idempotent. The blocks are the top points `{0}`, `[1, 4)`, `[4, 9)`, `[9, 16)`. -/
theorem carrier_U_zero {i : ℕ} (hi : i + 1 < 16)
    (hb : (1 ≤ i ∧ i < 3) ∨ (4 ≤ i ∧ i < 8) ∨ (9 ≤ i ∧ i < 15)) :
    Uh (δ := δ) 16 i hi ≫ (carrierObj hg).p = 0 := by
  rw [carrierObj_p]
  rcases hb with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · obtain ⟨j, rfl⟩ : ∃ j, i = 1 + j := ⟨i - 1, by omega⟩
    have e1 := U_jw_zero (δ := δ) (s := 2) (j := j) (hgB hg 2) (by omega)
    have e2 := U_tensL_left_zero (l := 1) (by omega) e1 (toEnd δ 0 (jw δ 0))
    have e3 := U_tensL_right_zero (r := 5) (by omega) e2 (toEnd δ 4 (jw δ 4))
    exact U_tensL_right_zero (r := 7) (by omega) e3 (toEnd δ 6 (jw δ 6))
  · obtain ⟨j, rfl⟩ : ∃ j, i = 4 + j := ⟨i - 4, by omega⟩
    have e1 := U_jw_zero (δ := δ) (s := 4) (j := j) (hgB hg 4) (by omega)
    have e2 := U_tensL_left_zero (l := 1 + 3) (by omega) e1
      (tensL δ (toEnd δ 0 (jw δ 0)) (toEnd δ 2 (jw δ 2)))
    exact U_tensL_right_zero (r := 7) (by omega) e2 (toEnd δ 6 (jw δ 6))
  · obtain ⟨j, rfl⟩ : ∃ j, i = 9 + j := ⟨i - 9, by omega⟩
    have e1 := U_jw_zero (δ := δ) (s := 6) (j := j) (hgB hg 6) (by omega)
    exact U_tensL_left_zero (l := 1 + 3 + 5) (by omega) e1
      (tensL δ (tensL δ (toEnd δ 0 (jw δ 0)) (toEnd δ 2 (jw δ 2))) (toEnd δ 4 (jw δ 4)))

/-- The two admissible diagrams `0 → 16` (H2d). -/
def carrierD1 : TLDiagram 0 16 := mkD 0 16 carrierPi1 carrierPi1_valid.1 carrierPi1_valid.2.1
/-- The second admissible diagram. -/
def carrierD2 : TLDiagram 0 16 := mkD 0 16 carrierPi2 carrierPi2_valid.1 carrierPi2_valid.2.1

theorem carrierD1_ne_D2 : carrierD1 ≠ carrierD2 := by
  intro h
  have h1 : partner carrierD1.w 0 = 13 := by rw [carrierD1, partner_mkD (by omega)]; rfl
  have h2 : partner carrierD2.w 0 = 15 := by rw [carrierD2, partner_mkD (by omega)]; rfl
  rw [h] at h1; omega

include hg in
/-- Every diagram `0 → 16` other than the two admissible ones is killed by the carrier
idempotent. -/
theorem carrier_dg_zero (d : TLDiagram 0 16) (h1 : d ≠ carrierD1) (h2 : d ≠ carrierD2) :
    dg (δ := δ) d ≫ (carrierObj hg).p = 0 := by
  have hI : IsInvol 16 (partner d.w) := QOU.HeckeTemperleyLieb.TLRect.isInvol_d d
  have hX : NonCross 16 (partner d.w) := QOU.HeckeTemperleyLieb.TLRect.nonCross_d d
  by_cases hadm : ∀ p < 16, carrierBlock (partner d.w p) ≠ carrierBlock p
  · exfalso
    rcases carrier_matching hI hX hadm with h | h
    · exact h1 (ext_partner fun p hp => by rw [h p hp, carrierD1, partner_mkD hp])
    · exact h2 (ext_partner fun p hp => by rw [h p hp, carrierD2, partner_mkD hp])
  push_neg at hadm
  obtain ⟨p0, hp0, hb0⟩ := hadm
  -- an arc `(p, π p)` with `p < π p` inside one block
  obtain ⟨p, hp, hlt, hb⟩ : ∃ p < 16, p < partner d.w p ∧
      carrierBlock (partner d.w p) = carrierBlock p := by
    obtain ⟨hq, hne, hqq⟩ := hI p0 hp0
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact ⟨partner d.w p0, hq, by rw [hqq]; exact h, by rw [hqq]; exact hb0.symm⟩
    · exact ⟨p0, hp0, h, hb0⟩
  have hq16 := (hI p hp).1
  have hδ : IsUnit δ := isUnit_delta δ (n := 1) (by omega) (hgB hg 1)
  -- the block as an interval, and an adjacent arc in it
  obtain ⟨lo, hi, hlo, hhi, hblk⟩ : ∃ lo hi, lo ≤ p ∧ partner d.w p < hi ∧
      ((lo = 0 ∧ hi = 7) ∨ (lo = 7 ∧ hi = 12) ∨ (lo = 12 ∧ hi = 15)) := by
    unfold carrierBlock at hb
    split_ifs at hb <;> first
      | exact ⟨0, 7, by omega, by omega, by omega⟩
      | exact ⟨7, 12, by omega, by omega, by omega⟩
      | exact ⟨12, 15, by omega, by omega, by omega⟩
      | omega
  obtain ⟨P, hP1, hP2, hP3⟩ := diagram_block_adj_of_arc d hp hlt hlo hhi
  have hP4 : partner d.w (P + 1) = P := by rw [← hP3]; exact (hI P (by omega)).2.2
  refine cup_comp_zero (i := 14 - P) hδ (by omega) (carrier_U_zero hg (by omega) (by omega)) d ?_
  rw [show 0 + 16 - 1 - (14 - P) = P + 1 by omega, show 0 + 16 - 2 - (14 - P) = P by omega]
  exact hP4

include hg in
/-- **H2e. Spanning.** Every morphism `𝟙 ⟶ V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` in `Karoubi (TLCat K δ)` is a
combination of the two admissible diagrams followed by the carrier idempotent. -/
theorem carrier_hom_span (f : 𝟙_ (Karoubi (TLCat K δ)) ⟶ carrierObj hg) :
    f.f = f.f carrierD1 • (dg (δ := δ) carrierD1 ≫ (carrierObj hg).p) +
      f.f carrierD2 • (dg (δ := δ) carrierD2 ≫ (carrierObj hg).p) := by
  have hc : f.f = f.f ≫ (carrierObj hg).p := by
    have := f.comm; exact this.symm.trans (Category.id_comp _)
  calc f.f = f.f ≫ (carrierObj hg).p := hc
    _ = (∑ d, f.f d • dg (δ := δ) d) ≫ (carrierObj hg).p :=
        congrArg (fun g => g ≫ (carrierObj hg).p) (eq_sum_dg δ f.f)
    _ = ∑ d, f.f d • (dg (δ := δ) d ≫ (carrierObj hg).p) := by
        rw [Preadditive.sum_comp]; simp only [Linear.smul_comp]
    _ = _ := Finset.sum_eq_add_of_mem carrierD1 carrierD2 (Finset.mem_univ _)
        (Finset.mem_univ _) carrierD1_ne_D2 fun d _ hd => by
          rw [carrier_dg_zero hg d hd.1 hd.2, smul_zero]

end Carrier

end QOU.StandardModel.ElectroweakVacuumHom
