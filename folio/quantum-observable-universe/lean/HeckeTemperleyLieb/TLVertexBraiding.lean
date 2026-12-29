import HeckeTemperleyLieb.TLPathFrobenius
import HeckeTemperleyLieb.TLGluedTypeD
import MathlibExt.CategoryTheory.Monoidal.BraidedVertex

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The braiding on the fusion channels of `V_i ⊗ V_i`

At level `k` the module `Hom (V_{2m}, V_i ⊗ V_i)` is free of rank one for `m ≤ i` and `i + m ≤ k`,
so the braiding of `V_i` with itself acts on it by a scalar. This file computes the scalar over any
commutative ring: with `B = ι A` it is `(-1)^(i-m) B^(2m(m+1) - i(i+2))` (`braiding_channel`).

The proof goes from `V_i` to `V_{i+1}` by inserting one cup. The new vertex generates its module
because closing the cup again multiplies the old vertex by `[i+2+m] [i+1-m] / [i+1]²`, a unit.

* `qint_theta`: the identity of quantum integers behind that recursion;
* `exists_tower`: the inclusions `V_{i+1} ⟶ V_i ⊗ V` with the recursion of the idempotents;
* `top_vertex`: the vertex `V_{2m} ⟶ V_m ⊗ V_m`, with braiding eigenvalue `B^(m²)`;
* `braiding_channel`: the eigenvalue on every channel.

-- Ref: [kirillov-ostrik2002] §6; [kauffman-lins1994] Chapter 9
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open QOU.HeckeTemperleyLieb.TLGluedAssoc QOU.HeckeTemperleyLieb.TLQuotientTensor
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace
open CategoryTheory.BraidedVertex

section Qint

variable {K : Type*} [CommRing K]

/-- `[n+2+m] [n+1-m] - [n+1+m] [n-m] = [n+1] ([n+2] - [n])`, written with `n = m + d`. -/
theorem qint_theta {u w : K} (h : u * w = 1) (hd : IsUnit (u - w)) (m d : ℕ) :
    qint (u + w) (2 * m + d + 2) * qint (u + w) (d + 1) =
      qint (u + w) (2 * m + d + 1) * qint (u + w) d +
        qint (u + w) (m + d + 1) * (qint (u + w) (m + d + 2) - qint (u + w) (m + d)) := by
  refine (hd.mul hd).mul_left_cancel ?_
  have e := sub_mul_qint h
  have key : ∀ a b : ℕ, (u - w) * (u - w) * (qint (u + w) a * qint (u + w) b) =
      (u ^ a - w ^ a) * (u ^ b - w ^ b) := fun a b => by rw [← e, ← e]; ring
  have h2 : ∀ a b : ℕ, u ^ a * w ^ (a + b) = w ^ b := fun a b => by
    rw [pow_add, ← mul_assoc, ← mul_pow, h, one_pow, one_mul]
  have h3 : ∀ a b : ℕ, w ^ a * u ^ (a + b) = u ^ b := fun a b => by
    rw [pow_add, ← mul_assoc, ← mul_pow, mul_comm w u, h, one_pow, one_mul]
  have a1 := h2 (d + 1) (2 * m + 1)
  have a2 := h3 (d + 1) (2 * m + 1)
  have a3 := h2 d (2 * m + 1)
  have a4 := h3 d (2 * m + 1)
  have a5 := h2 (m + d + 1) 1
  have a6 := h3 (m + d + 1) 1
  have a7 := h2 (m + d) 1
  have a8 := h3 (m + d) 1
  rw [show d + 1 + (2 * m + 1) = 2 * m + d + 2 by omega] at a1 a2
  rw [show d + (2 * m + 1) = 2 * m + d + 1 by omega] at a3 a4
  rw [show m + d + 1 + 1 = m + d + 2 by omega] at a5 a6
  linear_combination key (2 * m + d + 2) (d + 1) - key (2 * m + d + 1) d -
    key (m + d + 1) (m + d + 2) + key (m + d + 1) (m + d) - a1 - a2 + a3 + a4 + a5 + a6 - a7 - a8

end Qint

/-! ### The cup and the cap of the strand -/

section Strand

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

/-- The loop of the strand is `δ`. -/
theorem strand_loop : η_ (strand T hε) (strand T hε) ≫ ε_ (strand T hε) (strand T hε) =
    δ • 𝟙 (𝟙_ (TLMonObj T hε)) := by
  apply TLMonHom.ext
  show vacIdem ≫ evG = δ • vacIdem
  rw [evG_eq_smul_vacIdem, Linear.comp_smul, vacIdem_idem]

variable {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ

theorem cross_evG : βG hε A ι (GObj.mk 0) (GObj.mk 0) ≫ evG (T := T) (hε := hε) =
    (-(ι * Ring.inverse A ^ 3)) • evG := by
  unfold βG evG
  erw [gl_comp 1]
  rw [← gl_smul]
  refine gl_congr 1 _ _ _ _ _ _ ?_
  have hg : gen δ 1 0 * gen δ 1 0 = δ • gen δ 1 0 := gen_sq (by norm_num)
  have hC : TLCableBraiding.C δ A 1 0 0 0 = A • 1 - Ring.inverse A • gen δ 1 0 :=
    TLCableBraiding.X_eq (δ := δ) (A := A) (N := 1) (i := 0) (by norm_num)
  have hAu : Ring.inverse A * A = 1 := Ring.inverse_mul_cancel A hA
  have key : gen δ 1 0 * ((ι ^ ((0 + 1) * (0 + 1)) • TLCableBraiding.C δ A 1 0 0 0 :
      TLFin K δ 1)) = (-(ι * Ring.inverse A ^ 3)) • gen δ 1 0 := by
    rw [hC]
    simp only [mul_sub, mul_smul_comm, mul_one, hg, smul_smul]
    rw [← sub_smul, smul_smul]
    congr 1
    linear_combination -ι * A * hAu - ι * Ring.inverse A * hδ
  simp only [capQ0, brQ]
  rw [← RingCon.coe_mul, key]
  rfl

theorem evG_cross : evG (T := T) (hε := hε) ≫ βG hε A ι (GObj.mk 0) (GObj.mk 0) =
    (-(ι * Ring.inverse A ^ 3)) • evG := by
  unfold βG evG
  erw [gl_comp 1]
  rw [← gl_smul]
  refine gl_congr 1 _ _ _ _ _ _ ?_
  have hg : gen δ 1 0 * gen δ 1 0 = δ • gen δ 1 0 := gen_sq (by norm_num)
  have hC : TLCableBraiding.C δ A 1 0 0 0 = A • 1 - Ring.inverse A • gen δ 1 0 :=
    TLCableBraiding.X_eq (δ := δ) (A := A) (N := 1) (i := 0) (by norm_num)
  have hAu : Ring.inverse A * A = 1 := Ring.inverse_mul_cancel A hA
  have key : ((ι ^ ((0 + 1) * (0 + 1)) • TLCableBraiding.C δ A 1 0 0 0 :
      TLFin K δ 1)) * gen δ 1 0 = (-(ι * Ring.inverse A ^ 3)) • gen δ 1 0 := by
    rw [hC]
    simp only [sub_mul, smul_mul_assoc, one_mul, hg, smul_smul]
    rw [← sub_smul, smul_smul]
    congr 1
    linear_combination -ι * A * hAu - ι * Ring.inverse A * hδ
  simp only [capQ0, brQ]
  rw [← RingCon.coe_mul, key]
  rfl

include hι in
/-- The braiding of the strand on the cap. -/
theorem braiding_cap :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (β_ (strand T hε) (strand T hε)).hom ≫ ε_ (strand T hε) (strand T hε) =
      (-(ι * Ring.inverse A ^ 3)) • ε_ (strand T hε) (strand T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  apply TLMonHom.ext
  show (tensHom (𝟙 _) (𝟙 _) ≫ βG hε A ι (GObj.mk 0) (GObj.mk 0)) ≫ evG = _ • evG
  rw [tensHom_id, Category.id_comp, cross_evG hA hδ]

theorem vacIdem_cross : vacIdem (T := T) (hε := hε) ≫ βG hε A ι (GObj.mk 0) (GObj.mk 0) =
    (-(ι * Ring.inverse A ^ 3)) • vacIdem := by
  have hu : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  have h : vacIdem (T := T) (hε := hε) = Ring.inverse δ • evG := by
    rw [evG_eq_smul_vacIdem, smul_smul, Ring.inverse_mul_cancel _ hu, one_smul]
  rw [h, Linear.smul_comp, evG_cross hA hδ, smul_comm]

include hι in
/-- The braiding of the strand on the cup. -/
theorem cup_braiding :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    η_ (strand T hε) (strand T hε) ≫ (β_ (strand T hε) (strand T hε)).hom =
      (-(ι * Ring.inverse A ^ 3)) • η_ (strand T hε) (strand T hε) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  apply TLMonHom.ext
  rw [comp_f, smul_f,
    show (β_ (strand T hε) (strand T hε)).hom.f = _ from mBraid_hom_f hA hδ hι _ _,
    show (η_ (strand T hε) (strand T hε)).f = vacIdem (T := T) (hε := hε) from rfl, strand_p]
  erw [tensHom_id, Category.id_comp]
  exact vacIdem_cross hA hδ

end Strand

/-! ### Generators of modules of rank one -/

section Gen

variable {K M N : Type*} [CommRing K] [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]

/-- `z` is a basis of `M`. -/
def IsGen (K : Type*) {M : Type*} [CommRing K] [AddCommGroup M] [Module K M] (z : M) : Prop :=
  (∀ g : M, ∃ c : K, g = c • z) ∧ ∀ c d : K, c • z = d • z → c = d

theorem exists_isGen (e : M ≃ₗ[K] (Fin 1 → K)) : ∃ z : M, IsGen K z := by
  refine ⟨e.symm 1, fun g => ⟨e g 0, e.injective ?_⟩, fun c d h => ?_⟩
  · funext i
    rw [map_smul, e.apply_symm_apply, Subsingleton.elim i 0]
    simp
  · have := congrFun (congrArg e h) 0
    simpa using this

/-- A vector that a linear map sends to a unit multiple of a basis is a basis. -/
theorem isGen_of_map (e : M ≃ₗ[K] (Fin 1 → K)) (L : M →ₗ[K] N) {y : M} {z : N} (hz : IsGen K z)
    {u : K} (hu : IsUnit u) (h : L y = u • z) : IsGen K y := by
  obtain ⟨b, hb⟩ := exists_isGen e
  obtain ⟨c, rfl⟩ := hb.1 y
  obtain ⟨d, hd⟩ := hz.1 (L b)
  have h1 : c * d = u := hz.2 _ _ (by rw [← h, map_smul, hd, smul_smul])
  have hc : IsUnit c := isUnit_of_mul_isUnit_left (h1 ▸ hu)
  refine ⟨fun g => ?_, fun x x' hx => ?_⟩
  · obtain ⟨g', rfl⟩ := hb.1 g
    exact ⟨g' * Ring.inverse c, by rw [smul_smul, mul_assoc, Ring.inverse_mul_cancel c hc, mul_one]⟩
  · rw [smul_smul, smul_smul] at hx
    exact hc.mul_right_cancel (hb.2 _ _ hx)

end Gen

/-! ### The tower of the simple objects -/

section Tower

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}
  (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
variable {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
  (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
include hA hδ hι h0 hz hℓ

theorem obj_hom_zero {i j : ℕ} (hi : i ≤ k) (hj : j ≤ k) (hij : i ≠ j)
    (f : obj T hε hU i (by omega) ⟶ obj T hε hU j (by omega)) : f = 0 := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  exact (isModularFamily (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ).hom_eq_zero
    (i := ⟨i, by omega⟩) (j := ⟨j, by omega⟩) (fun h => hij (congrArg Fin.val h)) f

/-- The data of one step of the tower: `V_{i+1}` as a summand of `V_i ⊗ V`, with the scalar
`[i+2] / [i+1]` of the two halves of the cup. -/
def IsStep (i : ℕ) (hi : i + 1 ≤ k + 1)
    (ι₁ : obj T hε hU (i + 1) hi ⟶ obj T hε hU i (by omega) ⊗ strand T hε)
    (P₁ : obj T hε hU i (by omega) ⊗ strand T hε ⟶ obj T hε hU (i + 1) hi) : Prop :=
  ι₁ ≫ P₁ = 𝟙 _ ∧ ∃ t : K, t * qint δ (i + 1) = qint δ (i + 2) ∧ cupHalf P₁ ≫ capHalf ι₁ = t • 𝟙 _

/-- **One step up the tower**: the idempotent of `V_{i+2}` and the next step. -/
theorem IsStep.succ {i : ℕ} (hi : i + 2 ≤ k)
    {ι₁ : obj T hε hU (i + 1) (by omega) ⟶ obj T hε hU i (by omega) ⊗ strand T hε}
    {P₁ : obj T hε hU i (by omega) ⊗ strand T hε ⟶ obj T hε hU (i + 1) _}
    (h : IsStep hU i _ ι₁ P₁) :
    ∃ (ι₂ : obj T hε hU (i + 1 + 1) (by omega) ⟶ obj T hε hU (i + 1) _ ⊗ strand T hε)
      (P₂ : obj T hε hU (i + 1) _ ⊗ strand T hε ⟶ obj T hε hU (i + 1 + 1) (by omega))
      (a : K), IsStep hU (i + 1) _ ι₂ P₂ ∧ a * qint δ (i + 2) = qint δ (i + 1) ∧
        P₂ ≫ ι₂ = 𝟙 _ - a • (capHalf ι₁ ≫ cupHalf P₁) := by
  obtain ⟨hr, t, ht, htt⟩ := h
  obtain ⟨ι₂, P₂, i₂, r₂, h1, h2, h3⟩ := isSplit_obj (T := T) (hε := hε) hU i (by omega)
  have hu1 : IsUnit (qint δ (i + 1)) := hU i (by omega)
  have hu2 : IsUnit (qint δ (i + 2)) := hU (i + 1) (by omega)
  have e1 := Ring.inverse_mul_cancel _ hu1
  have e2 := Ring.inverse_mul_cancel _ hu2
  have hE := end_obj (T := T) (hε := hε) hU i (by omega)
  have ha : Ring.inverse (qint δ (i + 2)) * qint δ (i + 1) * t = 1 := by
    rw [mul_assoc, mul_comm (qint δ (i + 1)), ht, e2]
  have key := idem_eq ι₁ P₁ ι₂ P₂ i₂ r₂ h2 h3
    (obj_hom_zero hU hA hδ hι h0 hz hℓ (by omega) (by omega) (by omega))
    (obj_hom_zero hU hA hδ hι h0 hz hℓ (by omega) (by omega) (by omega))
    (fun f => (hE.2 f).imp fun _ h => h.symm) hE.1 ha htt
  refine ⟨ι₂, P₂, _, ⟨h1, _, ?_, cupHalf_capHalf ι₁ P₁ hr ι₂ P₂ key strand_loop⟩, ?_, key⟩
  · show (δ - _) * qint δ (i + 2) = δ * qint δ (i + 2) - qint δ (i + 1)
    linear_combination -qint δ (i + 1) * e2
  · linear_combination qint δ (i + 1) * e2

omit hA hδ hι h0 hz hℓ in
/-- The bottom of the tower. -/
theorem isStep_zero : IsStep (T := T) (hε := hε) hU 0 (by omega)
    ((eqToHom (obj_one hU (by omega))) ≫ (λ_ (strand T hε)).inv)
    ((λ_ (strand T hε)).hom ≫ eqToHom (obj_one hU (by omega)).symm) := by
  refine ⟨by simp, δ, by rw [qint_one, mul_one, qint_two], ?_⟩
  have h : ∀ (Y : TLMonObj T hε) (e : Y = strand T hε),
      cupHalf ((λ_ (strand T hε)).hom ≫ eqToHom e.symm) ≫
        capHalf (eqToHom e ≫ (λ_ (strand T hε)).inv) = δ • 𝟙 (𝟙_ (TLMonObj T hε)) := by
    rintro _ rfl
    simp only [eqToHom_refl, Category.comp_id, Category.id_comp]
    exact cupHalf_capHalf_unit strand_loop
  exact h _ (obj_one hU (by omega))

theorem exists_isStep : ∀ (i : ℕ) (hi : i + 1 ≤ k), ∃ ι₁, ∃ P₁,
    IsStep (T := T) (hε := hε) hU i (Nat.le_succ_of_le hi) ι₁ P₁
  | 0, _ => ⟨_, _, isStep_zero hU⟩
  | i + 1, hi => by
    obtain ⟨ι₁, P₁, h⟩ := exists_isStep i (by omega)
    obtain ⟨ι₂, P₂, _, h2, _⟩ := h.succ hU hA hδ hι h0 hz hℓ (by omega)
    exact ⟨ι₂, P₂, h2⟩

/-! ### The top vertex -/

omit hA hδ hι h0 hz hℓ in
theorem tensHom_glE (n m : ℕ) (x : TLFin K δ n) (y : TLFin K δ m) :
    tensHom (glE T hε n x) (glE T hε m y) = glE T hε (n + m + 1) (tens δ x y) := by
  unfold glE
  rw [tensHom_gl]
  refine gl_congr (n + m + 1) _ _ _ _ _ _ ?_
  rw [tensLvl_base T _ (mem_top m _), tensQ_coe]

omit hA hδ hι h0 hz hℓ in
theorem aug_tens_jw {n m : ℕ} (hn : ∀ j ≤ n, IsUnit (qint δ (j + 1)))
    (hm : ∀ j ≤ m, IsUnit (qint δ (j + 1))) :
    KaroubiTLJW.aug (n + m + 1) (tens δ (jw δ n) (jw δ m)) = 1 := by
  have h : ∀ (N t M : ℕ) (ht : t + M ≤ N) (x : TLFin K δ M),
      KaroubiTLJW.aug N (TLCableBraiding.pl δ t M ht x) = KaroubiTLJW.aug M x := by
    intro N t M ht x
    have : (KaroubiTLJW.aug N).comp (TLCableBraiding.pl δ t M ht) = KaroubiTLJW.aug M := by
      have ht : Algebra.adjoin K (Set.range (e K δ (adjFin (n := M)))) = ⊤ := adjoin_e_eq_top
      refine AlgHom.ext_of_adjoin_eq_top ht ?_
      rintro _ ⟨i, rfl⟩
      rw [AlgHom.comp_apply, TLCableBraiding.pl_e]
      rw [TLCableBraiding.E_of_lt (by omega)]
      exact (augmentation_e K δ adjFin _).trans (augmentation_e K δ adjFin _).symm
    exact DFunLike.congr_fun this x
  rw [TLQuotientBraiding.tens_eq_pl, map_mul, h, h, KaroubiTLJW.augmentation_jw n hn,
    KaroubiTLJW.augmentation_jw m hm, mul_one]

omit h0 hz hℓ in
/-- **The top vertex.** `V_{2m}` is a summand of `V_m ⊗ V_m`, and the braiding acts on it by
`(ι A)^(m²)`. Here `m = n + 1`. -/
theorem top_vertex (n : ℕ) (hn : n + n + 1 + 1 ≤ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    ∃ (z : obj T hε hU (n + n + 1 + 1) (by omega) ⟶
        obj T hε hU (n + 1) (by omega) ⊗ obj T hε hU (n + 1) (by omega))
      (r : obj T hε hU (n + 1) (by omega) ⊗ obj T hε hU (n + 1) (by omega) ⟶
        obj T hε hU (n + n + 1 + 1) (by omega)), z ≫ r = 𝟙 _ ∧
      (β_ (obj T hε hU (n + 1) (by omega)) (obj T hε hU (n + 1) (by omega))).hom ≫ r =
        (ι * A) ^ ((n + 1) * (n + 1)) • r := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  have hn1 : ∀ j ≤ n, IsUnit (qint δ (j + 1)) := fun j hj => hU j (by omega)
  have hN : ∀ j ≤ n + n + 1, IsUnit (qint δ (j + 1)) := fun j hj => hU j (by omega)
  have hS := jw_spec_of_isUnit δ (n + n + 1) hN
  have hi := KaroubiTLJW.jw_idem (n + n + 1) hN
  set J := jw δ (n + n + 1)
  set W := tens δ (jw δ n) (jw δ n) with hW
  have hWa := aug_tens_jw (δ := δ) hn1 hn1
  have h1 : J * W = J := by
    rw [mul_eq_aug_smul hS.1, hWa, one_smul]
  have h2 : W * J = J := by
    rw [TLCable.mul_eq_aug_smul_left hS.2.1, hWa, one_smul]
  have hp : tensHom (glE T hε n (jw δ n)) (glE T hε n (jw δ n)) = glE T hε (n + n + 1) W :=
    tensHom_glE n n _ _
  have hβ : βG hε A ι (GObj.mk n) (GObj.mk n) ≫ glE T hε (n + n + 1) J =
      (ι * A) ^ ((n + 1) * (n + 1)) • glE T hε (n + n + 1) J := by
    unfold βG glE
    erw [gl_comp (n + n + 1)]
    rw [← gl_smul]
    refine gl_congr _ _ _ _ _ _ _ ?_
    rw [brQ, ← RingCon.coe_mul, mul_smul_comm, TLCableBraiding.jw_mul_C hS 0 n n (by omega),
      smul_smul, ← mul_pow]
    rfl
  refine ⟨⟨glE T hε (n + n + 1) J, ?_⟩, ⟨glE T hε (n + n + 1) J, ?_⟩, TLMonHom.ext ?_,
    TLMonHom.ext ?_⟩
  · show glE T hε (n + n + 1) J ≫ glE T hε (n + n + 1) J ≫ tensHom _ _ = _
    erw [hp]
    rw [glE_comp, glE_comp, h2, hi]
  · show tensHom (glE T hε n (jw δ n)) (glE T hε n (jw δ n)) ≫ glE T hε (n + n + 1) J ≫
      glE T hε (n + n + 1) J = _
    erw [hp]
    rw [glE_comp, hi]
    erw [glE_comp]
    rw [h1]
  · show glE T hε (n + n + 1) J ≫ glE T hε (n + n + 1) J = glE T hε (n + n + 1) J
    rw [glE_comp, hi]
  · show (tensHom (glE T hε n (jw δ n)) (glE T hε n (jw δ n)) ≫ βG hε A ι (GObj.mk n) (GObj.mk n)) ≫
      glE T hε (n + n + 1) J = _ • glE T hε (n + n + 1) J
    rw [Category.assoc, hβ, Linear.comp_smul]
    erw [hp, glE_comp]
    rw [h1]

/-! ### The eigenvalue on every channel -/

omit h0 hz hℓ in
/-- The monodromy of `V_i` and the strand on `V_{i+1}`. -/
theorem monodromy (i : ℕ) (hi : i + 1 ≤ k)
    (P : obj T hε hU i (by omega) ⊗ strand T hε ⟶ obj T hε hU (i + 1) (by omega)) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (β_ (obj T hε hU i (by omega)) (strand T hε)).hom ≫
      (β_ (strand T hε) (obj T hε hU i (by omega))).hom ≫ P = ((ι * A) ^ 2) ^ i • P := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have h1 := BalancedCategory.twist_naturality P
  have hs : BalancedCategory.twist (strand T hε) = (ι * A ^ 3) • 𝟙 (strand T hε) :=
    mTwist_strand hA hδ hι
  rw [BalancedCategory.twist_tensor, twist_obj hA hδ hι hU i (by omega),
    twist_obj hA hδ hι hU (i + 1) hi, hs, tensorHom_def, MonoidalLinear.smul_whiskerRight,
    MonoidalLinear.whiskerLeft_smul, id_whiskerRight, MonoidalCategory.whiskerLeft_id]
    at h1
  simp only [Linear.smul_comp, Linear.comp_smul, Category.comp_id, Category.assoc, smul_smul] at h1
  have hι' : IsUnit ι := IsUnit.of_mul_eq_one (a := ι) (-ι) (by linear_combination -hι)
  have hu : IsUnit (ι ^ (i * i) * A ^ (i * (i + 2)) * (ι * A ^ 3)) :=
    ((hι'.pow _).mul (hA.pow _)).mul (hι'.mul (hA.pow _))
  have h2 : ι ^ ((i + 1) * (i + 1)) * A ^ ((i + 1) * (i + 1 + 2)) =
      ι ^ (i * i) * A ^ (i * (i + 2)) * (ι * A ^ 3) * ((ι * A) ^ 2) ^ i := by ring
  rw [h2] at h1
  refine hu.smul_left_cancel.1 (Eq.trans ?_ (h1.trans (mul_smul _ _ _)))
  rw [mul_comm]

/-- **The channels.** Suppose that `V_{2m}` occurs in `V_{i+1} ⊗ V_{i+1}`. There is a step of the
tower and a basis `z` of `Hom (V_{2m}, V_{i+1} ⊗ V_{i+1})` with known braiding eigenvalue, such
that closing and inserting the cup of the step multiplies `z` by a known scalar. -/
def IsChannel (m l i : ℕ) (hl : l ≤ k + 1) (hi : i + 1 ≤ k) : Prop :=
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  ∃ (ι₁ : obj T hε hU (i + 1) (by omega) ⟶ obj T hε hU i (by omega) ⊗ strand T hε)
    (P₁ : obj T hε hU i (by omega) ⊗ strand T hε ⟶ obj T hε hU (i + 1) (by omega))
    (z : obj T hε hU l hl ⟶ obj T hε hU (i + 1) (by omega) ⊗ obj T hε hU (i + 1) (by omega)),
    IsStep hU i (by omega) ι₁ P₁ ∧ IsGen K z ∧
    (∃ u : K, u * (qint δ (i + 1) * qint δ (i + 1)) = qint δ (i + 2 + m) * qint δ (i + 1 - m) ∧
      insertCup (closeCup ι₁ z) (η_ (strand T hε) (strand T hε)) P₁ = u • z) ∧
    ∃ ρ : K, ρ * (ι * A) ^ ((i + 1) * (i + 3)) = (-1) ^ (i + 1 - m) * (ι * A) ^ (2 * m * (m + 1)) ∧
      z ≫ (β_ (obj T hε hU (i + 1) (by omega)) (obj T hε hU (i + 1) (by omega))).hom = ρ • z

/-- **The bottom channel** `V_{2m} ⟶ V_m ⊗ V_m` for `m ≥ 1`. -/
theorem isChannel_top (n : ℕ) (hn : n + n + 1 + 1 ≤ k) :
    IsChannel (T := T) (hε := hε) hU hA hδ hι (n + 1) (n + n + 1 + 1) n (by omega) (by omega) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨ι₁, P₁, hs⟩ := exists_isStep (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ n (by omega)
  obtain ⟨z, r, hzr, hβ⟩ := top_vertex (T := T) (hε := hε) hU hA hδ hι n hn
  obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ (n + 1) (by omega)
    (n + 1) (by omega) (n + n + 1 + 1) (by omega)
  have hf : fusionN k (n + 1) (n + 1) (n + n + 1 + 1) = 1 := by
    unfold fusionN; rw [if_pos (by omega)]
  rw [hf] at e
  have hE := end_obj (T := T) (hε := hε) hU (n + n + 1 + 1) hn
  have hG : IsGen K z := isGen_of_map e (Linear.rightComp K _ r) (z := 𝟙 _)
    ⟨fun g => (hE.2 g).imp fun _ h => h.symm, fun c d h => hE.1 h⟩ isUnit_one
    (by rw [one_smul]; exact hzr)
  refine ⟨ι₁, P₁, z, hs, hG, ⟨0, by simp, ?_⟩, (ι * A) ^ ((n + 1) * (n + 1)), ?_, ?_⟩
  · obtain ⟨e'⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ n (by omega)
      n (by omega) (n + n + 1 + 1) (by omega)
    have hf' : fusionN k n n (n + n + 1 + 1) = 0 := by
      unfold fusionN; rw [if_neg (by omega)]
    rw [hf'] at e'
    have h1 : closeCup ι₁ z = 0 := e'.injective (Subsingleton.elim _ _)
    rw [h1, zero_smul]
    simp [insertCup]
  · rw [Nat.sub_self, pow_zero, one_mul, ← pow_add]
    congr 1; ring
  · obtain ⟨c, hc⟩ := hG.1 (z ≫ (β_ (obj T hε hU (n + 1) (by omega))
      (obj T hε hU (n + 1) (by omega))).hom)
    have h1 := congrArg (· ≫ r) hc
    simp only [Category.assoc, hβ, Linear.comp_smul, Linear.smul_comp, hzr] at h1
    rw [hc, hE.1 h1]

omit hδ h0 hz hℓ in
/-- `ι A` and the curl of the strand. -/
theorem curl_mul : IsUnit (ι * A) ∧ -(ι * Ring.inverse A ^ 3) * (ι * A) ^ 3 = -1 := by
  have hι' : IsUnit ι := IsUnit.of_mul_eq_one (a := ι) (-ι) (by linear_combination -hι)
  have hAu : Ring.inverse A * A = 1 := Ring.inverse_mul_cancel A hA
  refine ⟨hι'.mul hA, ?_⟩
  linear_combination (-(ι ^ 2 - 1) * (Ring.inverse A * A) ^ 3) * hι -
    ((Ring.inverse A * A) ^ 2 + Ring.inverse A * A + 1) * hAu

/-- **The channel of the unit object**, at `i = 0`: the cup of the strand. -/
theorem isChannel_unit (hk : 2 ≤ k) :
    IsChannel (T := T) (hε := hε) hU hA hδ hι 0 0 0 (by omega) (by omega) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  have hδu : IsUnit δ := IsUnit.of_mul_eq_one (a := δ) ε hε
  obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ 1 (by omega)
    1 (by omega) 0 (by omega)
  have hf : fusionN k 1 1 0 = 1 := by unfold fusionN; rw [if_pos (by omega)]
  rw [hf] at e
  have key : ∀ (Y : TLMonObj T hε) (hY : Y = strand T hε),
      ((𝟙_ (TLMonObj T hε) ⟶ Y ⊗ Y) ≃ₗ[K] (Fin 1 → K)) →
      ∃ z : 𝟙_ (TLMonObj T hε) ⟶ Y ⊗ Y, IsGen K z ∧
        insertCup (closeCup (eqToHom hY ≫ (λ_ (strand T hε)).inv) z)
          (η_ (strand T hε) (strand T hε)) ((λ_ (strand T hε)).hom ≫ eqToHom hY.symm) = δ • z ∧
        z ≫ (β_ Y Y).hom = (-(ι * Ring.inverse A ^ 3)) • z := by
    rintro _ rfl e
    simp only [eqToHom_refl, Category.comp_id, Category.id_comp]
    have hE := end_obj (T := T) (hε := hε) hU 0 (by omega)
    have hz0 : IsGen K (λ_ (𝟙_ (TLMonObj T hε))).inv := by
      refine ⟨fun g => ?_, fun c d h => hE.1 ?_⟩
      · obtain ⟨c, hc⟩ := end_unit (g ≫ (λ_ (𝟙_ (TLMonObj T hε))).hom)
        exact ⟨c, by rw [← cancel_mono (λ_ (𝟙_ (TLMonObj T hε))).hom, hc, Linear.smul_comp,
          Iso.inv_hom_id]⟩
      · have := congrArg (· ≫ (λ_ (𝟙_ (TLMonObj T hε))).hom) h
        simp only [Linear.smul_comp, Iso.inv_hom_id] at this
        exact this
    have hc := closeCup_insertCup_unit (K := K) (λ_ (𝟙_ (TLMonObj T hε))).inv
      (strand_loop (T := T) (hε := hε))
    let L : (𝟙_ (TLMonObj T hε) ⟶ strand T hε ⊗ strand T hε) →ₗ[K]
        (𝟙_ (TLMonObj T hε) ⟶ 𝟙_ (TLMonObj T hε) ⊗ 𝟙_ (TLMonObj T hε)) :=
      { toFun := closeCup (λ_ (strand T hε)).inv
        map_add' := fun x y => by simp only [closeCup, monoidalComp, Preadditive.add_comp]
        map_smul' := fun c y => closeCup_smul _ c y }
    refine ⟨insertCup (λ_ (𝟙_ (TLMonObj T hε))).inv (η_ (strand T hε) (strand T hε))
      (λ_ (strand T hε)).hom, isGen_of_map e L hz0 hδu hc, by rw [hc, insertCup_smul], ?_⟩
    have hb := insertCup_braiding (K := K) (z := (λ_ (𝟙_ (TLMonObj T hε))).inv) (s := 1) (κ := 1)
      (P := (λ_ (strand T hε)).hom) (by simp [unitors_inv_equal]) (cup_braiding hA hδ hι) (by simp)
    rwa [one_smul, one_mul] at hb
  obtain ⟨z, h1, h2, h3⟩ := key _ (obj_one hU (by omega)) e
  refine ⟨_, _, z, isStep_zero hU, h1, ⟨δ, ?_, h2⟩, _, ?_, h3⟩
  · simp [qint_one, qint_two]
  · simpa using (curl_mul hA hι).2

/-- **From one channel to the next.** -/
theorem IsChannel.succ {m l i : ℕ} {hl : l ≤ k + 1} (hi : i + 2 ≤ k) (hm : m ≤ i + 1)
    (hlm : l = 2 * m) (him : i + 2 + m ≤ k)
    (h : IsChannel (T := T) (hε := hε) hU hA hδ hι m l i hl (by omega)) :
    IsChannel (T := T) (hε := hε) hU hA hδ hι m l (i + 1) hl hi := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨ι₁, P₁, z, hs, hG, ⟨u, hu, hzu⟩, ρ, hρ, hβ⟩ := h
  obtain ⟨ι₂, P₂, a, hs2, ha, hid⟩ := hs.succ hU hA hδ hι h0 hz hℓ hi
  have hclose := closeCup_insertCup z ι₁ P₁ hs.1 ι₂ P₂ hid strand_loop
    (braiding_cap hA hδ hι) (cup_braiding hA hδ hι)
  rw [hzu, smul_smul, ← add_smul] at hclose
  set v := δ - 2 * a + a ^ 2 * u with hv
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have hd : IsUnit (A ^ 2 - Ring.inverse A ^ 2) := isUnit_sub huw (hδ ▸ h0) hℓ
  have hv' : v * (qint δ (i + 2) * qint δ (i + 2)) = qint δ (i + 3 + m) * qint δ (i + 2 - m) := by
    have h1 := qint_theta huw hd m (i + 1 - m)
    rw [← hδ, show 2 * m + (i + 1 - m) + 2 = i + 3 + m by omega,
      show i + 1 - m + 1 = i + 2 - m by omega, show 2 * m + (i + 1 - m) + 1 = i + 2 + m by omega,
      show m + (i + 1 - m) + 1 = i + 2 by omega, show m + (i + 1 - m) + 2 = i + 3 by omega,
      show m + (i + 1 - m) = i + 1 by omega,
      show qint δ (i + 3) = δ * qint δ (i + 2) - qint δ (i + 1) from rfl] at h1
    linear_combination -h1 + hu + (u * (a * qint δ (i + 2) + qint δ (i + 1)) -
      2 * qint δ (i + 2)) * ha
  have hvu : IsUnit v := by
    have : IsUnit (v * (qint δ (i + 2) * qint δ (i + 2))) := by
      rw [hv']
      obtain ⟨c, hc⟩ : ∃ c, i + 2 - m = c + 1 := ⟨i + 1 - m, by omega⟩
      rw [hc, show i + 3 + m = i + 2 + m + 1 by omega]
      exact (hU _ him).mul (hU c (by omega))
    exact isUnit_of_mul_isUnit_left this
  obtain ⟨e⟩ := nonempty_hom_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ (i + 1 + 1) hi
    (i + 1 + 1) (by omega) l hl
  have hf : fusionN k (i + 1 + 1) (i + 1 + 1) l = 1 := by
    unfold fusionN; rw [if_pos (by omega)]
  rw [hf] at e
  let L : (obj T hε hU l hl ⟶
      obj T hε hU (i + 1 + 1) (by omega) ⊗ obj T hε hU (i + 1 + 1) (by omega))
      →ₗ[K] (obj T hε hU l hl ⟶ obj T hε hU (i + 1) (by omega) ⊗ obj T hε hU (i + 1) (by omega)) :=
    { toFun := closeCup ι₂
      map_add' := fun x y => by simp only [closeCup, monoidalComp, Preadditive.add_comp]
      map_smul' := fun c y => closeCup_smul ι₂ c y }
  refine ⟨ι₂, P₂, insertCup z (η_ (strand T hε) (strand T hε)) P₂, hs2,
    isGen_of_map e L hG hvu hclose, ⟨v, hv', ?_⟩, ?_⟩
  · rw [hclose, insertCup_smul]
  · have hκ := insertCup_braiding hβ (cup_braiding hA hδ hι)
      (monodromy (T := T) (hε := hε) hU hA hδ hι (i + 1) hi P₂)
    obtain ⟨hB, hc⟩ := curl_mul hA hι
    have hκu : IsUnit (((ι * A) ^ 2) ^ (i + 1)) := (hB.pow _).pow _
    refine ⟨Ring.inverse (((ι * A) ^ 2) ^ (i + 1)) * (ρ * -(ι * Ring.inverse A ^ 3)), ?_, ?_⟩
    · have h1 := Ring.inverse_mul_cancel _ hκu
      rw [show i + 1 + 1 - m = i + 1 - m + 1 by omega]
      generalize Ring.inverse (((ι * A) ^ 2) ^ (i + 1)) = c at h1 ⊢
      linear_combination (ρ * -(ι * Ring.inverse A ^ 3) * (ι * A) ^ ((i + 1) * (i + 3)) *
        (ι * A) ^ 3) * h1 + ρ * (ι * A) ^ ((i + 1) * (i + 3)) * hc - hρ
    · rw [mul_smul, ← hκ, smul_smul, Ring.inverse_mul_cancel _ hκu, one_smul]

theorem isChannel (m : ℕ) : ∀ (i : ℕ) (hl : 2 * m ≤ k + 1) (hi : i + 1 ≤ k) (_ : m ≤ i + 1)
    (_ : i + 1 + m ≤ k) (_ : 2 ≤ k),
    IsChannel (T := T) (hε := hε) hU hA hδ hι m (2 * m) i hl hi := by
  intro i
  induction i with
  | zero =>
    intro hl hi hm him hk
    obtain rfl | rfl : m = 0 ∨ m = 1 := by omega
    · exact isChannel_unit hU hA hδ hι h0 hz hℓ hk
    · exact isChannel_top hU hA hδ hι h0 hz hℓ 0 hk
  | succ i ih =>
    intro hl hi hm him hk
    obtain hm' | rfl : m ≤ i + 1 ∨ m = i + 1 + 1 := by omega
    · exact (ih hl (by omega) hm' (by omega) hk).succ hU hA hδ hι h0 hz hℓ hi hm' rfl him
    · have h : ∀ l (hl : l ≤ k + 1), l = i + 1 + (i + 1) + 1 + 1 →
          IsChannel (T := T) (hε := hε) hU hA hδ hι (i + 1 + 1) l (i + 1) hl hi := by
        rintro _ hl rfl
        exact isChannel_top hU hA hδ hι h0 hz hℓ (i + 1) (by omega)
      exact h _ hl (by omega)

/-- **The braiding on the channels of `V_i ⊗ V_i`.** Over any commutative ring, at level `k ≥ 2`,
the braiding of `V_i` with itself acts on every morphism `V_{2m} ⟶ V_i ⊗ V_i` by the scalar `ρ`
with `ρ B^(i(i+2)) = (-1)^(i-m) B^(2m(m+1))`, where `B = ι A`. -/
theorem braiding_channel {m i : ℕ} (hk : 2 ≤ k) (hi : 1 ≤ i) (hm : m ≤ i) (him : i + m ≤ k)
    (f : obj T hε hU (2 * m) (by omega) ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU i (by omega)) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    (ι * A) ^ (i * (i + 2)) • (f ≫ (β_ (obj T hε hU i (by omega)) (obj T hε hU i (by omega))).hom) =
      ((-1) ^ (i - m) * (ι * A) ^ (2 * m * (m + 1))) • f := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  obtain ⟨_, _, z, _, hG, _, ρ, hρ, hz⟩ := isChannel (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ m i
    (by omega) (by omega) hm him hk
  obtain ⟨c, rfl⟩ := hG.1 f
  rw [Linear.smul_comp, hz, ← hρ, smul_smul, smul_smul, smul_smul]
  congr 1
  ring

end Tower

end QOU.HeckeTemperleyLieb.TLGluedBraided
