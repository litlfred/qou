import HeckeTemperleyLieb.KaroubiTLSemisimple
import HeckeTemperleyLieb.TLRectMonoidal
import HeckeTemperleyLieb.KaroubiTLBraided
import HeckeTemperleyLieb.KaroubiTLDecomp
import QOU.StandardModel.ElectroweakVacuumCount

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `QOU.StandardModel.ElectroweakVacuumHom` — `Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) ≅ K²`

Main result: `carrier_vacuum_bijective`. At generic `q` (every quantum integer `[k]` a unit in
the commutative ring `K`), a morphism `𝟙 ⟶ V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇` in `Karoubi (TLCat K δ)` is
determined by its two coefficients on the admissible diagrams, and every pair occurs. So the
vacuum multiplicity of the carrier object is 2. Spanning is `carrier_hom_span` (H2), independence
`carrierVac_coeff` (H3: the projector is the identity plus terms ending in a generator inside a
block, `carrier_p_expand`, and those terms never reach an admissible diagram, `carrier_p_coeff`).

## H2c: a Jones–Wenzl block kills a cup inside it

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
    Uh (δ := δ) (s + 1) j hj ≫ (toEnd δ s (jw δ s)).asHom = 0 := by
  have h0 := (jw_spec_of_isUnit (δ := δ) s hg).1 ⟨j, by omega⟩
  rw [show Uh (δ := δ) (s + 1) j hj = (toEnd δ s (e K δ adjFin ⟨j, by omega⟩)).asHom from
    congrArg End.asHom (toEnd_e δ s ⟨j, by omega⟩).symm, ← toEnd_mul, h0, map_zero]
  rfl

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


/-! ### H3 tools: the projector is the identity plus terms ending in a generator

Every `x ∈ TL` is `ε(x) + ∑ⱼ eⱼ yⱼ` (`aug_expand`, induction over the free algebra), so
`pₛ = 1 + ∑ⱼ eⱼ yⱼ` since `ε(pₛ) = 1`. In the category the term `eⱼ yⱼ` is `yⱼ ≫ Uⱼ`: it ends in a
generator. `EndsInU N I h` records that `h` is a sum of such terms with generator index in `I`. -/

/-- **Augmentation expansion.** Every element of `TL_{n+1}` is its augmentation plus a sum of
terms each beginning with a generator. -/
theorem aug_expand {n : ℕ} (x : TLFin K δ n) : ∃ ys : Fin n → TLFin K δ n,
    x = algebraMap K _ (augmentation K δ adjFin x) + ∑ j, e K δ adjFin j * ys j := by
  let mk : FreeAlgebra K (Fin n) →ₐ[K] TLFin K δ n := RingQuot.mkAlgHom K (Rel K δ adjFin)
  obtain ⟨y, rfl⟩ : ∃ y, mk y = x := RingQuot.mkAlgHom_surjective K (Rel K δ adjFin) x
  induction y using FreeAlgebra.induction with
  | grade0 r =>
    refine ⟨0, ?_⟩
    simp only [AlgHom.commutes, Algebra.algebraMap_self_apply, Pi.zero_apply, mul_zero,
      Finset.sum_const_zero, add_zero]
  | grade1 i =>
    refine ⟨Pi.single i 1, ?_⟩
    change e K δ adjFin i = algebraMap K _ (augmentation K δ adjFin (e K δ adjFin i)) + _
    rw [augmentation_e, map_zero, zero_add, Finset.sum_eq_single i]
    · simp
    · intro j _ hj; simp [hj]
    · simp
  | mul a b ha hb =>
    obtain ⟨X, hX⟩ := ha
    obtain ⟨Y, hY⟩ := hb
    refine ⟨fun j => augmentation K δ adjFin (mk a) • Y j + X j * mk b, ?_⟩
    rw [map_mul, map_mul, map_mul]
    generalize mk a = A at hX ⊢
    generalize mk b = B at hY ⊢
    conv_lhs => rw [hX]
    rw [add_mul, Finset.sum_mul]
    conv_lhs => arg 1; rw [hY]
    simp only [mul_add, Finset.mul_sum, Finset.sum_add_distrib, mul_assoc, Algebra.smul_def]
    rw [add_assoc]
    congr 2
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← mul_assoc, ← mul_assoc, Algebra.commutes]
  | add a b ha hb =>
    obtain ⟨X, hX⟩ := ha
    obtain ⟨Y, hY⟩ := hb
    refine ⟨X + Y, ?_⟩
    rw [map_add, map_add, map_add]
    generalize mk a = A at hX ⊢
    generalize mk b = B at hY ⊢
    conv_lhs => rw [hX, hY]
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
    abel

/-- `h` is a finite sum of morphisms `Y ≫ Uᵢ` with `I i`. -/
inductive EndsInU (N : ℕ) (I : ℕ → Prop) : (obj δ N ⟶ obj δ N) → Prop
  | zero : EndsInU N I 0
  | add {h h' : obj δ N ⟶ obj δ N} : EndsInU N I h → EndsInU N I h' → EndsInU N I (h + h')
  | gen (Y : obj δ N ⟶ obj δ N) {i : ℕ} (hi : i + 1 < N) (hI : I i) : EndsInU N I (Y ≫ Uh N i hi)

theorem EndsInU.mono {N : ℕ} {I I' : ℕ → Prop} (hII : ∀ i, I i → I' i) {h : obj δ N ⟶ obj δ N}
    (H : EndsInU N I h) : EndsInU N I' h := by
  induction H with
  | zero => exact .zero
  | add _ _ ih ih' => exact .add ih ih'
  | gen Y hi hI => exact .gen Y hi (hII _ hI)

theorem EndsInU.sum {N : ℕ} {I : ℕ → Prop} {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (h : ι → (obj δ N ⟶ obj δ N)) (H : ∀ k ∈ s, EndsInU N I (h k)) :
    EndsInU N I (∑ k ∈ s, h k) := by
  induction s using Finset.induction_on with
  | empty => simpa using (EndsInU.zero : EndsInU (δ := δ) N I 0)
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact .add (H a (Finset.mem_insert_self _ _)) (ih fun k hk => H k (Finset.mem_insert_of_mem hk))

/-- Juxtaposing anything on the right keeps the generator indices. -/
theorem EndsInU.tens_right {a r : ℕ} {I : ℕ → Prop} {h : obj δ a ⟶ obj δ a}
    (H : EndsInU a I h) (g : obj δ r ⟶ obj δ r) : EndsInU (a + r) I (tensL δ h g) := by
  induction H with
  | zero => simpa using (EndsInU.zero : EndsInU (δ := δ) (a + r) I 0)
  | add _ _ ih ih' => rw [map_add]; exact .add ih ih'
  | gen Y hi hI =>
    rename_i i
    have hU : Uh (δ := δ) (a + r) i (by omega) = tensL δ (Uh a i hi) (𝟙 (obj δ r)) := by
      rw [id_eq_dg, tensL_dg_dg, tensD_U_id]
    have : tensL δ (Y ≫ Uh a i hi) g = tensL δ Y g ≫ Uh (δ := δ) (a + r) i (by omega) := by
      rw [hU, tensL_comp, Category.comp_id]
    rw [this]; exact .gen _ _ hI

/-- Juxtaposing anything on the left shifts the generator indices. -/
theorem EndsInU.tens_left {l a : ℕ} {I : ℕ → Prop} {h : obj δ a ⟶ obj δ a}
    (H : EndsInU a I h) (f : obj δ l ⟶ obj δ l) :
    EndsInU (l + a) (fun i => l ≤ i ∧ I (i - l)) (tensL δ f h) := by
  induction H with
  | zero => simpa using (EndsInU.zero : EndsInU (δ := δ) (l + a) _ 0)
  | add _ _ ih ih' => rw [map_add]; exact .add ih ih'
  | gen Y hi hI =>
    rename_i i
    have hU : Uh (δ := δ) (l + a) (l + i) (by omega) = tensL δ (𝟙 (obj δ l)) (Uh a i hi) := by
      rw [id_eq_dg, tensL_dg_dg, tensD_id_U]
    have : tensL δ f (Y ≫ Uh a i hi) = tensL δ f Y ≫ Uh (δ := δ) (l + a) (l + i) (by omega) := by
      rw [hU, tensL_comp, Category.comp_id]
    rw [this]; exact .gen _ _ ⟨by omega, by simpa using hI⟩

/-- **The projector is the identity plus terms ending in a generator.** -/
theorem jw_eq_id_add {s : ℕ} (hg : ∀ k ≤ s, IsUnit (qint δ (k + 1))) :
    ∃ R, EndsInU (s + 1) (fun i => i + 1 < s + 1) R ∧
      (toEnd δ s (jw δ s)).asHom = 𝟙 (obj δ (s + 1)) + R := by
  obtain ⟨ys, hys⟩ := aug_expand (δ := δ) (jw δ s)
  refine ⟨∑ j : Fin s, (toEnd δ s (ys j)).asHom ≫ Uh (s + 1) j.val (by omega),
    EndsInU.sum Finset.univ (fun j : Fin s => (toEnd δ s (ys j)).asHom ≫ Uh (s + 1) j.val (by omega))
      fun j _ => .gen _ _ (by omega), ?_⟩
  conv_lhs => rw [hys]
  rw [QOU.HeckeTemperleyLieb.KaroubiTLJW.augmentation_jw s hg, map_one, map_add, map_one, map_sum,
    End.add_asHom, End.one_asHom, End.sum_asHom]
  refine congrArg₂ (· + ·) rfl (Finset.sum_congr rfl fun j _ => ?_)
  rw [toEnd_mul, toEnd_e]

/-- The identity-plus-generator form is kept by juxtaposition. -/
theorem tens_id_add {a b : ℕ} {I J : ℕ → Prop} {X : obj δ a ⟶ obj δ a} {Y : obj δ b ⟶ obj δ b}
    (hX : ∃ R, EndsInU a I R ∧ X = 𝟙 (obj δ a) + R)
    (hY : ∃ R, EndsInU b J R ∧ Y = 𝟙 (obj δ b) + R) :
    ∃ R, EndsInU (a + b) (fun i => I i ∨ (a ≤ i ∧ J (i - a))) R ∧
      tensL δ X Y = 𝟙 (obj δ (a + b)) + R := by
  obtain ⟨R, hR, rfl⟩ := hX
  obtain ⟨R', hR', rfl⟩ := hY
  refine ⟨tensL δ R (𝟙 (obj δ b) + R') + tensL δ (𝟙 (obj δ a)) R',
    .add ((hR.tens_right _).mono fun i h => Or.inl h)
      ((hR'.tens_left _).mono fun i h => Or.inr h), ?_⟩
  have hadd : ∀ (f f' : obj δ a ⟶ obj δ a) (g : obj δ b ⟶ obj δ b),
      tensL δ (f + f') g = tensL δ f g + tensL δ f' g := fun f f' g => by rw [map_add]; rfl
  rw [hadd, map_add (tensL δ (𝟙 (obj δ a))), tensL_id]
  abel

/-- **An element ending in a generator does not reach a diagram without that cup.** If `e : 0 → N`
has no cup on the top points `i, i + 1` for every `i ∈ I`, then `(g ≫ h)(e) = 0` for every `g`. -/
theorem EndsInU.apply_eq_zero {N : ℕ} {I : ℕ → Prop} {h : obj δ N ⟶ obj δ N}
    (H : EndsInU N I h) (e' : TLDiagram 0 N)
    (he : ∀ i, I i → i + 1 < N → partner e'.w (0 + N - 1 - i) ≠ 0 + N - 2 - i)
    (g : obj δ 0 ⟶ obj δ N) : (g ≫ h) e' = 0 := by
  induction H with
  | zero => rw [comp_zero]; rfl
  | add _ _ ih ih' => rw [Preadditive.comp_add]; show (g ≫ _) e' + (g ≫ _) e' = 0; rw [ih, ih', add_zero]
  | gen Y hi hI =>
    rename_i i
    rw [← Category.assoc, eq_sum_dg δ (g ≫ Y), Preadditive.sum_comp]
    show (∑ d, ((g ≫ Y) d • dg (δ := δ) d) ≫ Uh N i hi) e' = 0
    rw [hom_sum_apply]
    refine Finset.sum_eq_zero fun d _ => ?_
    rw [Linear.smul_comp, hom_smul_apply]
    by_cases hj : partner d.w (0 + N - 1 - i) = 0 + N - 2 - i
    · rw [dg_comp (comp_U_right_loop d hi hj), hom_smul_apply, dg_apply, if_neg, mul_zero,
        mul_zero]
      rintro rfl; exact he i hI hi hj
    · obtain ⟨c, hc, hcp⟩ := comp_U_right d hi hj
      rw [dg_comp hc, hom_smul_apply, dg_apply, if_neg, mul_zero, mul_zero]
      rintro rfl
      apply he i hI hi
      rw [hcp (0 + N - 1 - i) (by show 0 + N - 1 - i < 0 + N; omega), swapF_a]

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
    tensL δ (tensL δ (tensL δ ((toEnd δ 0 (jw δ 0)).asHom) ((toEnd δ 2 (jw δ 2)).asHom)) ((toEnd δ 4 (jw δ 4)).asHom))
      ((toEnd δ 6 (jw δ 6)).asHom) := rfl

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
    have e2 := U_tensL_left_zero (l := 1) (by omega) e1 ((toEnd δ 0 (jw δ 0)).asHom)
    have e3 := U_tensL_right_zero (r := 5) (by omega) e2 ((toEnd δ 4 (jw δ 4)).asHom)
    exact U_tensL_right_zero (r := 7) (by omega) e3 ((toEnd δ 6 (jw δ 6)).asHom)
  · obtain ⟨j, rfl⟩ : ∃ j, i = 4 + j := ⟨i - 4, by omega⟩
    have e1 := U_jw_zero (δ := δ) (s := 4) (j := j) (hgB hg 4) (by omega)
    have e2 := U_tensL_left_zero (l := 1 + 3) (by omega) e1
      (tensL δ ((toEnd δ 0 (jw δ 0)).asHom) ((toEnd δ 2 (jw δ 2)).asHom))
    exact U_tensL_right_zero (r := 7) (by omega) e2 ((toEnd δ 6 (jw δ 6)).asHom)
  · obtain ⟨j, rfl⟩ : ∃ j, i = 9 + j := ⟨i - 9, by omega⟩
    have e1 := U_jw_zero (δ := δ) (s := 6) (j := j) (hgB hg 6) (by omega)
    exact U_tensL_left_zero (l := 1 + 3 + 5) (by omega) e1
      (tensL δ (tensL δ ((toEnd δ 0 (jw δ 0)).asHom) ((toEnd δ 2 (jw δ 2)).asHom)) ((toEnd δ 4 (jw δ 4)).asHom))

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

/-! ### H3: independence, and H4: the vacuum space is `K²` -/

/-- The carrier idempotent is the identity plus terms ending in a generator inside a block. -/
theorem carrier_p_expand : ∃ R, EndsInU 16
    (fun i => (((i + 1 < 0 + 1 ∨ (1 ≤ i ∧ i - 1 + 1 < 2 + 1)) ∨ (1 + 3 ≤ i ∧ i - (1 + 3) + 1 < 4 + 1))
      ∨ (1 + 3 + 5 ≤ i ∧ i - (1 + 3 + 5) + 1 < 6 + 1))) R ∧
    (carrierObj hg).p = 𝟙 (obj δ 16) + R :=
  tens_id_add (tens_id_add (tens_id_add (jw_eq_id_add (hgB hg 0)) (jw_eq_id_add (hgB hg 2)))
    (jw_eq_id_add (hgB hg 4))) (jw_eq_id_add (hgB hg 6))

include hg in
/-- **The carrier idempotent does not move the two admissible coefficients.** For every
`g : 0 → 16`, `(g ≫ P)(dᵢ) = g(dᵢ)`: the non-identity terms of `P` end in a generator inside a
block, and `dᵢ` has no cup inside a block. -/
theorem carrier_p_coeff (g : obj δ 0 ⟶ obj δ 16) :
    (g ≫ (carrierObj hg).p) carrierD1 = g carrierD1 ∧
      (g ≫ (carrierObj hg).p) carrierD2 = g carrierD2 := by
  obtain ⟨R, hR, hP⟩ := carrier_p_expand hg
  rw [hP, Preadditive.comp_add, Category.comp_id]
  refine ⟨?_, ?_⟩
  · rw [hom_add_apply, hR.apply_eq_zero carrierD1 (fun i hi hi16 => ?_) g, add_zero]
    rw [carrierD1, partner_mkD (by omega)]
    unfold carrierPi1; split_ifs <;> omega
  · rw [hom_add_apply, hR.apply_eq_zero carrierD2 (fun i hi hi16 => ?_) g, add_zero]
    rw [carrierD2, partner_mkD (by omega)]
    unfold carrierPi2; split_ifs <;> omega

omit hg in
/-- The combination `c₁ d₁ + c₂ d₂` of the two admissible diagrams. -/
noncomputable def carrierZ (c₁ c₂ : K) : obj δ 0 ⟶ obj δ 16 :=
  c₁ • dg (δ := δ) carrierD1 + c₂ • dg (δ := δ) carrierD2

omit hg in
theorem carrierZ_coeff (c₁ c₂ : K) :
    carrierZ (δ := δ) c₁ c₂ carrierD1 = c₁ ∧ carrierZ (δ := δ) c₁ c₂ carrierD2 = c₂ := by
  have hne := carrierD1_ne_D2
  unfold carrierZ
  refine ⟨?_, ?_⟩ <;> simp [hom_add_apply, hom_smul_apply, dg_apply, hne, Ne.symm hne]

/-- The vacuum morphism `(c₁ d₁ + c₂ d₂) ≫ P : 𝟙 ⟶ V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇`, as the morphism
`c₁ d₁ + c₂ d₂` of `TLCat` followed by the projection onto the summand. -/
noncomputable def carrierVac (c₁ c₂ : K) : 𝟙_ (Karoubi (TLCat K δ)) ⟶ carrierObj hg :=
  (toKaroubi (TLCat K δ)).map (carrierZ (δ := δ) c₁ c₂) ≫ (carrierObj hg).decompId_p

theorem carrierVac_f (c₁ c₂ : K) :
    (carrierVac hg c₁ c₂).f = carrierZ (δ := δ) c₁ c₂ ≫ (carrierObj hg).p := rfl

include hg in
/-- **H3. The two vacuum morphisms are independent:** the coefficients of `carrierVac c₁ c₂` on
the two admissible diagrams are `c₁` and `c₂`. -/
theorem carrierVac_coeff (c₁ c₂ : K) :
    (carrierVac hg c₁ c₂).f carrierD1 = c₁ ∧ (carrierVac hg c₁ c₂).f carrierD2 = c₂ := by
  have h := carrier_p_coeff hg (carrierZ (δ := δ) c₁ c₂)
  have z := carrierZ_coeff (δ := δ) c₁ c₂
  rw [carrierVac_f]
  exact ⟨h.1.trans z.1, h.2.trans z.2⟩

include hg in
/-- **H4. `Hom(𝟙, V₁ ⊗ V₃ ⊗ V₅ ⊗ V₇) ≅ K²`** in `Karoubi (TLCat K δ)` at generic `q`: a vacuum
morphism is determined by its two coefficients on the admissible diagrams, and every pair of
coefficients occurs (`carrierVac`). So the vacuum multiplicity is 2. -/
theorem carrier_vacuum_bijective :
    Function.Bijective (fun f : 𝟙_ (Karoubi (TLCat K δ)) ⟶ carrierObj hg =>
      (f.f carrierD1, f.f carrierD2)) := by
  refine ⟨fun f f' h => ?_, fun c => ⟨carrierVac hg c.1 c.2, ?_⟩⟩
  · simp only [Prod.mk.injEq] at h
    apply Karoubi.hom_ext
    rw [carrier_hom_span hg f, carrier_hom_span hg f', h.1, h.2]
  · obtain ⟨h1, h2⟩ := carrierVac_coeff hg c.1 c.2
    exact Prod.ext h1 h2

end Carrier

end QOU.StandardModel.ElectroweakVacuumHom
