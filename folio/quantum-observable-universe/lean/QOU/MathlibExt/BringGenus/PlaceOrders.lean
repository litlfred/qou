import QOU.MathlibExt.BringGenus.Genus
import QOU.MathlibExt.FunctionFieldGenus.Automorphisms

/-! # The degree of the poles of `x`, and the four branch points of Bring's curve

`deg_poles_le`: from an adapted basis with `n` elements, the poles of `x` have degree at most `n`.

`branch_points`: on the model `t⁵ x² (x - 1) = -(x + 1)` there is exactly one place over each of
`x = -1, 0, 1, ∞`, of degree 1, and there `x + 1`, `x`, `x - 1`, `1 / x` have order 5. -/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial IsDedekindDomain nonZeroDivisors

namespace RiemannRoch

/-- Finitely many choices. -/
theorem fin_choice {n : ℕ} {α : Type*} {p : Fin n → α → Prop} (h : ∀ i, ∃ a, p i a) :
    ∃ f : Fin n → α, ∀ i, p i (f i) := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨a, ha⟩ := h 0
    obtain ⟨f, hf⟩ := ih fun i => h i.succ
    exact ⟨Fin.cons a f, Fin.cases ha hf⟩

section degree

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem dcoeff_pdiv (f : F) (p : Place (chart₁ k F) (chart₂ k F)) :
    dcoeff (pdiv (chart₁ k F) (chart₂ k F) f) p = -pord p f := by
  rcases p with v | v <;> exact divOf_apply _ v

variable {ι : Type*} [Fintype ι] {b : Module.Basis ι (RatFunc k) F} {N : ι → ℤ}

theorem coordEquiv_mul (a : RatFunc k) (f : F) (i : ι) :
    coordEquiv b (algebraMap (RatFunc k) F a * f) i = a * coordEquiv b f i := by
  rw [← Algebra.smul_def]
  change b.equivFun (a • f) i = a * b.equivFun f i
  rw [LinearEquiv.map_smul]; rfl

variable (k F) in
/-- `m` times the poles of `x`. -/
noncomputable def poleDiv (m : ℕ) : Divisor (chart₁ k F) (chart₂ k F) :=
  (0, (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X ^ m)).2)

theorem mem_U₂_poleDiv
    (h₂ : ∀ c : ι → RatFunc k,
      IsIntegral (RatFunc.inftyRing k) (∑ i, c i • b i) ↔ ∀ i, c i ∈ degSub k (N i)) (m : ℕ)
    (g : F) : g ∈ U₂ k F (poleDiv k F m) ↔ ∀ i, coordEquiv b g i ∈ degSub k (N i + m) := by
  set x := algebraMap k[X] F X with hx
  have hx0 : x ≠ 0 := algebraMap_poly_ne_zero X_ne_zero
  have hxr : x = algebraMap (RatFunc k) F RatFunc.X := by
    rw [hx, ← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply]
  have u2 : U₂ k F (poleDiv k F m) = (U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).map
      (mulEquiv' (k := k) (pow_ne_zero m hx0) : F →ₗ[k] F) := by
    rw [← U₂_pdiv, zero_add]; rfl
  have h3 := U₂_diagonal h₂
  have h4 : ∀ g : F, g ∈ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔
      ∀ i, coordEquiv b g i ∈ degSub k (N i) := fun g => by
    have h5 : g ∈ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔
        coordEquiv b g ∈ (U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F))).map
          (coordEquiv b).toLinearMap := by
      rw [Submodule.mem_map_equiv, LinearEquiv.symm_apply_apply]
    rw [h5, h3, Submodule.mem_pi]
    simp only [Set.mem_univ, true_implies]
  rw [u2, Submodule.mem_map_equiv, h4]
  refine forall_congr' fun i => ?_
  have h6 : (mulEquiv' (k := k) (pow_ne_zero m hx0)).symm g =
      algebraMap (RatFunc k) F (RatFunc.X ^ m)⁻¹ * g := by
    rw [map_inv₀, map_pow, ← hxr]; rfl
  rw [h6, coordEquiv_mul]
  have h7 := mul_X_pow_mem_degSub (k := k) (N := N i + m)
    (c := (RatFunc.X ^ m)⁻¹ * coordEquiv b g i) m
  rw [add_sub_cancel_right] at h7
  rw [← h7, mul_right_comm, inv_mul_cancel₀ (pow_ne_zero _ RatFunc.X_ne_zero), one_mul]

theorem finrank_poleDiv
    (h₁ : ∀ c : ι → RatFunc k, IsIntegral k[X] (∑ i, c i • b i) ↔ ∀ i, c i ∈ polySub k)
    (h₂ : ∀ c : ι → RatFunc k,
      IsIntegral (RatFunc.inftyRing k) (∑ i, c i • b i) ↔ ∀ i, c i ∈ degSub k (N i)) (m : ℕ) :
    Module.finrank k (L k F (poleDiv k F m)) = ∑ i, (N i + m + 1).toNat := by
  have e0 : (L k F (poleDiv k F m)).map (coordEquiv b).toLinearMap =
      Submodule.pi Set.univ fun i => polySub k ⊓ degSub k (N i + m) := by
    have u1 : U₁ k F (poleDiv k F m) = U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := rfl
    rw [L, Submodule.map_inf (coordEquiv b).toLinearMap (coordEquiv b).injective, u1,
      U₁_diagonal h₁]
    ext c
    rw [Submodule.mem_inf, Submodule.mem_map_equiv, mem_U₂_poleDiv h₂]
    simp only [LinearEquiv.apply_symm_apply, Submodule.mem_inf, Submodule.mem_pi, Set.mem_univ,
      true_implies, forall_and]
  have e1 : (Submodule.pi Set.univ fun i => polySub k ⊓ degSub k (N i + m) :
      Submodule k (ι → RatFunc k)) ≃ₗ[k]
        ∀ i, (polySub k ⊓ degSub k (N i + m) : Submodule k _) :=
    { toFun := fun c i => ⟨c.1 i, c.2 i trivial⟩
      invFun := fun c => ⟨fun i => c i, fun i _ => (c i).2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  rw [((coordEquiv b).submoduleMap _).finrank_eq, e0, e1.finrank_eq]
  haveI := fun i => (finrank_poly_inf_deg k (N i + m)).2
  rw [Module.finrank_pi_fintype]
  exact Finset.sum_congr rfl fun i _ => (finrank_poly_inf_deg k (N i + m)).1

theorem deg_poleDiv (m : ℕ) : deg k (poleDiv k F m) = m * deg k (poleDiv k F 1) := by
  have hx0 : algebraMap k[X] F X ≠ 0 := algebraMap_poly_ne_zero X_ne_zero
  have h1 : ∀ (n : ℕ) v, (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X ^ n)).2 v =
      n * -pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F)) (algebraMap k[X] F X) := fun n v => by
    have e1 := dcoeff_pdiv (k := k) (algebraMap k[X] F X ^ n) (Sum.inr v)
    rw [(isNormVal_pord _).pow hx0] at e1
    exact e1.trans (by ring)
  have h2 : ∀ n : ℕ, poleDiv k F n = n • poleDiv k F 1 := fun n => by
    refine Prod.ext (by simp [poleDiv]) (Finsupp.ext fun v => ?_)
    have e := h1 1 v
    rw [pow_one] at e
    simp [poleDiv, h1, e]
  have h3 : ∀ (n : ℕ) (D : Divisor (chart₁ k F) (chart₂ k F)), deg k (n • D) = n * deg k D := by
    intro n D
    induction n with
    | zero => simp [deg]
    | succ n ih => rw [succ_nsmul, deg_add, ih]; push_cast; ring
  rw [h2, h3]

/-- **The poles of `x` have degree at most the number of elements of an adapted basis.** -/
theorem deg_poles_le
    (h₁ : ∀ c : ι → RatFunc k, IsIntegral k[X] (∑ i, c i • b i) ↔ ∀ i, c i ∈ polySub k)
    (h₂ : ∀ c : ι → RatFunc k,
      IsIntegral (RatFunc.inftyRing k) (∑ i, c i • b i) ↔ ∀ i, c i ∈ degSub k (N i)) :
    deg k ((0, (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X)).2) :
      Divisor (chart₁ k F) (chart₂ k F)) ≤ Fintype.card ι := by
  have he : ((0, (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X)).2) :
      Divisor (chart₁ k F) (chart₂ k F)) = poleDiv k F 1 := by rw [poleDiv, pow_one]
  rw [he]
  set e := deg k (poleDiv k F 1) with hedef
  -- compare the growth of the two sides
  obtain ⟨c, hc⟩ : ∃ c : ℤ, ∀ m : ℕ, (m : ℤ) * e + c ≤ Module.finrank k (L k F (poleDiv k F m))
      := by
    refine ⟨(Module.finrank k (L k F (0 : Divisor (chart₁ k F) (chart₂ k F))) : ℤ) -
      Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))), fun m => ?_⟩
    obtain ⟨_, _, h⟩ := riemann k F (poleDiv k F m)
    rw [deg_poleDiv] at h
    exact le_of_eq_of_le h.symm (sub_le_self _ (Int.natCast_nonneg _))
  by_contra hlt
  push_neg at hlt
  set C : ℤ := ∑ i, (|N i| + 1) with hC
  have hub : ∀ m : ℕ, (Module.finrank k (L k F (poleDiv k F m)) : ℤ) ≤ Fintype.card ι * m + C := by
    intro m
    rw [finrank_poleDiv h₁ h₂, hC]
    push_cast
    have h1 : ∀ i, ((N i + m + 1).toNat : ℤ) ≤ (m : ℤ) + (|N i| + 1) := fun i => by
      have := le_abs_self (N i)
      have := abs_nonneg (N i)
      omega
    refine (Finset.sum_le_sum fun i _ => h1 i).trans ?_
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have h1 := hc (C - c + 1).toNat
  have h2 := hub (C - c + 1).toNat
  have h3 : C - c + 1 ≤ ((C - c + 1).toNat : ℤ) := Int.self_le_toNat _
  have h4 : (0 : ℤ) ≤ ((C - c + 1).toNat : ℤ) := Int.natCast_nonneg _
  nlinarith

end degree

section branch

/-- An integral function with values `0` or at least 5 and weighted sum at most 5 has one nonzero
value. -/
theorem single_of_sum_le {ι : Type*} (f : ι →₀ ℤ) (d : ι → ℕ) (hd : ∀ v, 1 ≤ d v)
    (hf : ∀ v, f v = 0 ∨ 5 ≤ f v) (hs : (f.sum fun v n => n * (d v : ℤ)) ≤ 5) {v : ι}
    (hv : f v ≠ 0) : f = Finsupp.single v 5 ∧ d v = 1 := by
  have h0 : ∀ w, 0 ≤ f w := fun w => by rcases hf w with h | h <;> omega
  have hd' : ∀ w, (1 : ℤ) ≤ d w := fun w => by exact_mod_cast hd w
  have h5 : 5 ≤ f v := (hf v).resolve_left hv
  have hnn : ∀ w ∈ f.support, 0 ≤ f w * (d w : ℤ) := fun w _ =>
    mul_nonneg (h0 w) (Int.natCast_nonneg _)
  have h1 : f v * (d v : ℤ) ≤ 5 :=
    (Finset.single_le_sum hnn (Finsupp.mem_support_iff.2 hv)).trans hs
  have hdv : (d v : ℤ) = 1 := by nlinarith [hd' v]
  have hfv : f v = 5 := by rw [hdv, mul_one] at h1; omega
  refine ⟨Finsupp.ext fun w => ?_, by exact_mod_cast hdv⟩
  by_cases hw : v = w
  · subst hw; simp [hfv]
  rw [Finsupp.single_eq_of_ne (Ne.symm hw)]
  by_contra hw0
  have h2 : f v * (d v : ℤ) + f w * (d w : ℤ) ≤ 5 :=
    (Finset.add_le_sum hnn (Finsupp.mem_support_iff.2 hv) (Finsupp.mem_support_iff.2 hw0)
        hw).trans hs
  have h3 : 5 ≤ f w := (hf w).resolve_left hw0
  nlinarith [hd' w]

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F]

/-- The orders of `x + 1`, `x`, `x - 1`, `t` at a valuation of the model. -/
theorem model_orders {ν : F → ℤ} (h : IsNormVal ν)
    (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0) {x t : F} (hm : IsBringModel k x t)
    (h2 : (2 : k) ≠ 0) (hx : x ≠ 0) (hx₁ : x + 1 ≠ 0) (hx₂ : x - 1 ≠ 0) (ht : t ≠ 0) :
    (ν x < 0 ∧ ν (x + 1) = ν x ∧ ν (x - 1) = ν x ∧ 5 * ν t = -2 * ν x) ∨
      (0 < ν x ∧ ν (x + 1) = 0 ∧ ν (x - 1) = 0 ∧ 5 * ν t = -2 * ν x) ∨
      (ν x = 0 ∧ 0 ≤ ν (x + 1) ∧ 0 ≤ ν (x - 1) ∧ (ν (x + 1) = 0 ∨ ν (x - 1) = 0) ∧
        5 * ν t = ν (x + 1) - ν (x - 1)) := by
  have hrel : 5 * ν t + 2 * ν x + ν (x - 1) = ν (x + 1) := by
    have e := congrArg ν hm.rel
    rw [h.neg hx₁, h.mul _ _ (pow_ne_zero _ ht) (mul_ne_zero (pow_ne_zero _ hx) hx₂),
      h.mul _ _ (pow_ne_zero _ hx) hx₂, h.pow ht, h.pow hx] at e
    push_cast at e
    linarith
  have h1 := h.one
  have hm1 : ν (-1) = 0 := by rw [h.neg one_ne_zero, h1]
  have hn1 : (-1 : F) ≠ 0 := neg_ne_zero.2 one_ne_zero
  rcases lt_trichotomy (ν x) 0 with hlt | he | hgt
  · left
    have e1 := (h.add_eq hx one_ne_zero (by rw [h1]; exact hlt)).2
    have e2 := (h.add_eq hx hn1 (by rw [hm1]; exact hlt)).2
    rw [← sub_eq_add_neg] at e2
    exact ⟨hlt, e1, e2, by omega⟩
  · right; right
    have e1 := h.add x 1 hx one_ne_zero hx₁
    have e2 := h.add x (-1) hx hn1 (by rwa [← sub_eq_add_neg])
    rw [← sub_eq_add_neg] at e2
    rw [he, h1, min_self] at e1
    rw [he, hm1, min_self] at e2
    refine ⟨he, e1, e2, ?_, by omega⟩
    by_contra hc
    push_neg at hc
    have h2F : algebraMap k F 2 ≠ 0 := (_root_.map_ne_zero _).2 h2
    have e3 := h.add (x + 1) (-(x - 1)) hx₁ (neg_ne_zero.2 hx₂) (by
      rw [map_ofNat] at h2F
      intro h0; exact h2F (by linear_combination h0))
    have e4 : x + 1 + -(x - 1) = algebraMap k F 2 := by rw [map_ofNat]; ring
    rw [e4, hk _ h2, h.neg hx₂] at e3
    have := lt_min (lt_of_le_of_ne e1 (Ne.symm hc.1)) (lt_of_le_of_ne e2 (Ne.symm hc.2))
    omega
  · right; left
    have e1 := (h.add_eq one_ne_zero hx (by rw [h1]; exact hgt)).2
    have e2 := (h.add_eq hn1 hx (by rw [hm1]; exact hgt)).2
    rw [add_comm, h1] at e1
    rw [neg_add_eq_sub, hm1] at e2
    exact ⟨hgt, e1, e2, by omega⟩

theorem IsBringModel.ne_zero {x t : F} (hm : IsBringModel k x t) (h2 : (2 : k) ≠ 0) :
    x ≠ 0 ∧ x + 1 ≠ 0 ∧ x - 1 ≠ 0 ∧ t ≠ 0 := by
  have h2F : (2 : F) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap k F)).2 h2; rwa [map_ofNat] at this
  have hx : ∀ c : k, x ≠ algebraMap k F c := fun c h =>
    hm.trans (h ▸ isAlgebraic_algebraMap c)
  have h0 := hx 0
  have h1 := hx 1
  have h3 := hx (-1)
  rw [map_zero] at h0
  rw [map_one] at h1
  rw [map_neg, map_one] at h3
  have h4 : x + 1 ≠ 0 := fun h => h3 (by linear_combination h)
  refine ⟨h0, h4, sub_ne_zero.2 h1, fun ht => h4 ?_⟩
  have := hm.rel
  rw [ht] at this
  linear_combination this

variable [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]

theorem pord_const' (p : Place (chart₁ k F) (chart₂ k F)) (c : k) (hc : c ≠ 0) :
    pord p (algebraMap k F c) = 0 :=
  pord_const p ((_root_.map_ne_zero _).2 hc) (isAlgebraic_algebraMap c)

/-- **There is one place at infinity**, of degree 1, and `x` has a pole of order 5 there. -/
theorem model_infinity {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ v : HeightOneSpectrum (chart₂ k F), primeDeg k v = 1 ∧ (∀ w, w = v) ∧
      (pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X)).2 = Finsupp.single v 5 := by
  obtain ⟨hx, hx₁, hx₂, ht⟩ := hm.ne_zero h2
  obtain ⟨pb, hgen, hdim⟩ := model_powerBasis hm
  have hf : pb.gen ^ 5 = algebraMap (RatFunc k) F (kummerFun (-1) (bringPoly k) bringExp) := by
    rw [hgen]; exact model_pow hm
  have h5' : ((5 : ℕ) : k) ≠ 0 := by exact_mod_cast h5
  have hdeg := deg_poles_le (kummer_integral₁ hζ h5' (neg_ne_zero.2 one_ne_zero)
      (bringPoly_irreducible k) (bringPoly_monic k) (bringPoly_injective h2) pb hdim hf)
    (kummer_integral₂ hζ h5' (neg_ne_zero.2 one_ne_zero) (bringPoly_irreducible k) pb hdim hf)
  rw [Fintype.card_fin] at hdeg
  set D := pdiv (chart₁ k F) (chart₂ k F) (algebraMap k[X] F X) with hD
  have hcoef : ∀ v, D.2 v = -pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F))
      (algebraMap k[X] F X) := fun v => dcoeff_pdiv _ (Sum.inr v)
  have hge : ∀ v, 5 ≤ D.2 v := fun v => by
    have h1 := pord_x_neg v
    rcases model_orders (isNormVal_pord (Sum.inr v)) (pord_const' _) hm h2 hx hx₁ hx₂ ht with
      h | h | h
    · rw [hcoef]; omega
    · omega
    · omega
  have hne : ∃ v : HeightOneSpectrum (chart₂ k F), True := by
    by_contra hno
    push_neg at hno
    have h0 : D = 0 := by
      have h1 : -D = 0 := by
        refine eq_zero_of_deg_eq_zero (k := k) ⟨fun v => ?_, fun v => (hno v).elim⟩ ?_
        · have e1 := dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inl v)
          have e2 := pord_x_nonneg v
          change D.1 v = _ at e1
          change 0 ≤ -(D.1 v)
          omega
        · rw [deg_neg, hD, deg_pdiv k F hx, neg_zero]
      exact neg_eq_zero.1 h1
    refine hm.trans ((mem_L_zero_iff k F _).1 ((mem_L_iff_pord hx).2 fun p => ?_))
    have e1 := dcoeff_pdiv (k := k) (algebraMap k[X] F X) p
    rw [← hD, h0] at e1
    omega
  obtain ⟨v, -⟩ := hne
  have hsum : (D.2.sum fun v n => n * (primeDeg k v : ℤ)) ≤ 5 := by
    have : deg k ((0, D.2) : Divisor (chart₁ k F) (chart₂ k F)) =
        D.2.sum fun v n => n * (primeDeg k v : ℤ) := by simp [deg]
    rw [← this]; exact_mod_cast hdeg
  obtain ⟨e1, e2⟩ := single_of_sum_le D.2 (primeDeg k) (fun v => one_le_primeDeg k v)
    (fun w => .inr (hge w)) hsum (v := v) (by have := hge v; omega)
  refine ⟨v, e2, fun w => ?_, e1⟩
  by_contra hw
  have := hge w
  rw [e1, Finsupp.single_eq_of_ne hw] at this
  omega

/-- A function with the poles of `x` whose zeros have order at least 5 has one zero. -/
theorem model_zero {t : F} (hm : IsBringModel k (algebraMap k[X] F X) t) {ζ : k}
    (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) {f : F} (hf : f ≠ 0)
    (hinf : ∀ v : HeightOneSpectrum (chart₂ k F),
      pord (Sum.inr v : Place (chart₁ k F) (chart₂ k F)) f = pord (Sum.inr v) (algebraMap k[X] F X))
    (hfin : ∀ v : HeightOneSpectrum (chart₁ k F),
      pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) f = 0 ∨ 5 ≤ pord (Sum.inl v) f) :
    ∃ v : HeightOneSpectrum (chart₁ k F), primeDeg k v = 1 ∧
      pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) f = 5 ∧
      ∀ w, w ≠ v → pord (Sum.inl w : Place (chart₁ k F) (chart₂ k F)) f = 0 := by
  obtain ⟨u, hu1, -, hu⟩ := model_infinity hm hζ h2 h5
  set D := pdiv (chart₁ k F) (chart₂ k F) f with hD
  have hcoef : ∀ v, D.1 v = -pord (Sum.inl v : Place (chart₁ k F) (chart₂ k F)) f :=
    fun v => dcoeff_pdiv _ (Sum.inl v)
  have h2' : D.2 = Finsupp.single u 5 := by
    rw [← hu]
    ext v
    have e1 := dcoeff_pdiv (k := k) f (Sum.inr v)
    have e2 := dcoeff_pdiv (k := k) (algebraMap k[X] F X) (Sum.inr v)
    rw [hinf] at e1
    exact e1.trans e2.symm
  have hdeg : deg k D = 0 := deg_pdiv k F hf
  have hsum : ((-D.1).sum fun v n => n * (primeDeg k v : ℤ)) = 5 := by
    have e : (D.1.sum fun v n => n * (primeDeg k v : ℤ)) +
        D.2.sum (fun v n => n * (primeDeg k v : ℤ)) = 0 := hdeg
    rw [h2', Finsupp.sum_single_index (by simp), hu1] at e
    rw [Finsupp.sum_neg_index (by simp)]
    simp only [neg_mul, Finsupp.sum_neg]
    push_cast at e
    linarith
  have hne : ∃ v, (-D.1) v ≠ 0 := by
    by_contra hno
    push_neg at hno
    have : -D.1 = 0 := Finsupp.ext hno
    rw [this, Finsupp.sum_zero_index] at hsum
    omega
  obtain ⟨v, hv⟩ := hne
  have hval : ∀ w, (-D.1) w = pord (Sum.inl w : Place (chart₁ k F) (chart₂ k F)) f := fun w => by
    rw [Finsupp.neg_apply, hcoef, neg_neg]
  obtain ⟨e1, e2⟩ := single_of_sum_le (-D.1) (primeDeg k) (fun v => one_le_primeDeg k v)
    (fun w => by rw [hval]; exact hfin w) hsum.le hv
  refine ⟨v, e2, by rw [← hval, e1, Finsupp.single_eq_same], fun w hw => ?_⟩
  rw [← hval, e1, Finsupp.single_eq_of_ne hw]

end branch

end RiemannRoch
