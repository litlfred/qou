/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.AnnulusPlane
import BraidKnotOctonion.OS.AnnulusModel
import BraidKnotOctonion.AnnulusSeparate

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Hadji–Morton: the elements `Q_{λ,μ}` are linearly independent

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus,
Theorem 3.4
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.RibbonTrace _root_.MathlibExt.BalancedCategory _root_.MathlibExt.MurphySeries
  _root_.MathlibExt.MeridianDeterminant
  QOU.SchurWeyl QOU.OrientedSkein.Morton QOU.OrientedSkein.AnnulusRow QOU.OrientedSkein.GLn

noncomputable section

universe r u

variable {R : Type r} [CommRing R] {s v : Rˣ} {δ : R}
  (hδ : ((s : R) - ((s⁻¹ : Rˣ) : R)) * δ = ((v⁻¹ : Rˣ) : R) - v)
  {k : Type u} [CommRing k]

/-- `T - T⁻¹` is a unit -/
theorem T_sub_unit : IsUnit ((svar k : Laurent k) - (((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) := by
  have h : IsUnit (PowerSeries.X ^ 2 - 1 : PowerSeries k) := by
    rw [PowerSeries.isUnit_iff_constantCoeff]; simp
  have h2 := (h.map (ps k)).mul ((svar k)⁻¹).isUnit
  convert h2 using 1
  rw [map_sub, map_pow, ps_X, map_one]
  linear_combination (-(svar k : Laurent k)) * (svar k).mul_inv

/-- the hypotheses of the model for `v = s ^ (2 m)` -/
structure Model (s v : Rˣ) (m : ℕ) (ψ : R →+* Laurent k) : Prop where
  hs : ψ s = svar k
  hv : ψ v = (svar k : Laurent k) ^ (2 * m)

variable {m : ℕ} {ψ : R →+* Laurent k}

theorem Model.units (M : Model s v m ψ) : Units.map ψ.toMonoidHom s = svar k ∧
    Units.map ψ.toMonoidHom v = (svar k) ^ (2 * m) := ⟨Units.ext M.hs, Units.ext (by
  rw [Units.val_pow_eq_pow_val]; exact M.hv)⟩

theorem Model.hs' (M : Model s v m ψ) : ψ ((s⁻¹ : Rˣ) : R) = (((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k) := by
  rw [← M.units.1, ← map_inv]; rfl

theorem Model.hv' (M : Model s v m ψ) :
    ψ ((v⁻¹ : Rˣ) : R) = ((((svar k) ^ (2 * m))⁻¹ : (Laurent k)ˣ) : Laurent k) := by
  rw [← M.units.2, ← map_inv]; rfl

include hδ

theorem Model.hd (M : Model s v m ψ) : ψ δ =
    -((((svar k) ^ (1 - ((2 * m : ℕ) : ℤ)) : (Laurent k)ˣ) : Laurent k) * cc (svar k : Laurent k) (2 * m)) := by
  refine (T_sub_unit (k := k)).mul_left_cancel ?_
  have h := congrArg ψ hδ
  rw [map_mul, map_sub, map_sub, M.hs, M.hs', M.hv, M.hv'] at h
  rw [h, zpow_sub, zpow_one, zpow_natCast, Units.val_mul]
  have h1 := cc_mul (svar k).inv_mul (2 * m)
  have h2 : (((svar k) ^ (2 * m))⁻¹ : (Laurent k)ˣ) * (svar k : Laurent k) ^ (2 * (2 * m)) =
      (svar k : Laurent k) ^ (2 * m) := by
    rw [two_mul (2 * m), pow_add, ← mul_assoc, ← Units.val_pow_eq_pow_val, Units.inv_mul, one_mul]
  linear_combination (-((((svar k) ^ (2 * m))⁻¹ : (Laurent k)ˣ) : Laurent k)) * h1 + h2

theorem Model.sum_wt (M : Model s v m ψ) :
    ψ δ = ∑ i, wt (2 * m) (-(((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) (-(svar k : Laurent k)) i := by
  refine (T_sub_unit (k := k)).mul_left_cancel ?_
  have h := congrArg ψ hδ
  rw [map_mul, map_sub, map_sub, M.hs, M.hs', M.hv, M.hv'] at h
  have h1 := loop_mul (n := 2 * m) (-(((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) (-(svar k : Laurent k))
    (by rw [neg_mul_neg, Units.inv_mul])
  rw [show (leftTrace (n := 2 * m) (-(((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) (-(svar k : Laurent k))
    (by rw [neg_mul_neg, Units.inv_mul])).d =
      ∑ i, wt (2 * m) (-(((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) (-(svar k : Laurent k)) i from rfl,
    (even_two_mul m).neg_pow,
    (even_two_mul m).neg_pow] at h1
  rw [h, ← inv_pow, Units.val_pow_eq_pow_val, ← h1]; ring

omit hδ in
theorem Model.h0 (_ : Model s v m ψ) : ψ ((s : R) * ((s⁻¹ : Rˣ) : R)) = 1 := by rw [s.mul_inv, map_one]

/-- the value of a picture in the plane in the model -/
def Model.val (M : Model s v m ψ) : End (𝟙_ (T s v δ)) →+* Laurent k :=
  OS.value ψ (m := 2 * m) (Q := -(((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) (Qi := -(svar k : Laurent k))
    (by rw [neg_mul_neg, Units.inv_mul]) M.h0 (by rw [M.hs, M.hs']; ring)
    (by rw [M.hv', (even_two_mul m).neg_pow, ← inv_pow, Units.val_pow_eq_pow_val])
    (M.sum_wt hδ)

/-- **The value of a picture in the annulus** in the model -/
def Model.eval (M : Model s v m ψ) : Annulus hδ →+* Laurent k :=
  letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
  (M.val hδ).comp (plane R (T s v δ)).toRingHom

theorem Model.eval_congr (M : Model s v m ψ) {x y : Annulus hδ}
    (h : letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
      plane R (T s v δ) x = plane R (T s v δ) y) : M.eval hδ x = M.eval hδ y := by
  letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
  exact congrArg (M.val hδ) h

theorem Model.eval_smul (M : Model s v m ψ) (a : R) (x : Annulus hδ) :
    M.eval hδ (a • x) = ψ a * M.eval hδ x := by
  letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
  exact (congrArg _ (map_smul (plane R (T s v δ)) a x)).trans (value_smul ψ _ _ _ _ _ a _)

variable {H : ∀ n, Hecke R (s : R) ((s⁻¹ : Rˣ) : R) n}
  (hH : RowIdempotents R (s : R) ((s⁻¹ : Rˣ) : R) s.mul_inv H)

include hH

/-- the recursion for the values of the closed row idempotents, on strands of one direction -/
theorem Model.eval_row (M : Model s v m ψ) {E : T s v δ}
    (hE : letI := Letters.braided (good hδ); Skein (s : R) ((s⁻¹ : Rˣ) : R) E)
    (ht : letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ);
      letI := Letters.ribbon (good hδ); twist E = ((v⁻¹ : Rˣ) : R) • 𝟙 E)
    (hd : letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ);
      letI := Letters.ribbon (good hδ); dimR E = δ • 𝟙 _) (n : ℕ) :
    letI := Letters.braided (good hδ)
    (∏ i ∈ Finset.range n, cc (svar k : Laurent k) (i + 1)) * M.eval hδ (End.of (hh R (rowM hE H) n)) =
      ∏ i ∈ Finset.range n, (ψ δ + svar k * (((svar k) ^ (2 * m))⁻¹ : (Laurent k)ˣ) *
        cc (svar k : Laurent k) i) := by
  letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
  obtain ⟨T⟩ := Tower.ofPos hE hH
  have h1 := trR_row_prod (rowM_zero hE) T ht hd n
  have h2 : plane R (OS.T s v δ) (End.of (hh R (rowM hE H) n)) = End.of (trR (rowM hE H n)) := plane_clos _
  have h4 := M.eval_smul hδ (∏ i ∈ Finset.range n, cc (s : R) (i + 1)) (End.of (hh R (rowM hE H) n))
  rw [map_prod] at h4
  simp only [map_cc, M.hs] at h4
  have h5 : plane R (OS.T s v δ) ((∏ i ∈ Finset.range n, cc (s : R) (i + 1)) • End.of (hh R (rowM hE H) n)) =
      plane R (OS.T s v δ) ((∏ i ∈ Finset.range n, (δ + s * ((v⁻¹ : Rˣ) : R) * cc (s : R) i)) • 1) := by
    rw [map_smul, map_smul, map_one, h2]; exact End.ext h1
  have h6 := M.eval_smul hδ (∏ i ∈ Finset.range n, (δ + s * ((v⁻¹ : Rˣ) : R) * cc (s : R) i)) 1
  rw [map_one, mul_one, map_prod] at h6
  simp only [map_add, map_mul, map_cc, M.hs, M.hv'] at h6
  rw [← h4, ← h6]
  exact M.eval_congr hδ h5

/-- **The determinants of Hadji and Morton have a leading term** in every model with large `m`. -/
theorem Model.eval_A (M : Model s v m ψ) (lam mu : YoungDiagram) (k' l : ℕ)
    (hm : lam.rowLen 0 + mu.rowLen 0 + k' ≤ 2 * m) :
    ∃ (E : ℤ) (x : PowerSeries k) (a : ℕ), PowerSeries.constantCoeff x = (-1) ^ a ∧
      M.eval hδ (A hδ H (stars k' l) (index lam mu k' l)) =
        (((svar k) ^ E : (Laurent k)ˣ) : Laurent k) * ps k x := by
  letI := Letters.braided (good hδ); letI := Letters.rigid (good hδ); letI := Letters.ribbon (good hδ)
  have hc := M.eval_row hδ hH (skein_E (good hδ)) (twist_E (good hδ)) (dim_E (good hδ))
  have hc' := M.eval_row hδ hH (skein_F (good hδ)) (Letters.th_single (good hδ) false) (dim_F (good hδ))
  have he : (fun n => M.eval hδ (End.of (hh R (rowM (skein_F (good hδ)) H) n))) =
      fun n => M.eval hδ (End.of (hh R (rowM (skein_E (good hδ)) H) n)) :=
    funext fun n => (unit_cc n).mul_left_cancel ((hc' n).trans (hc n).symm)
  obtain ⟨g, hg, hg'⟩ := plane_value (2 * m) (M.hd hδ) hc
  obtain ⟨E, x, a, ha, hx⟩ := index_leading lam mu k' l (2 * m) hm hg hg'
  refine ⟨E, x, a, ha, Eq.trans ?_ hx⟩
  have hz : ∀ (f : ℕ → Annulus hδ) (n : ℤ), M.eval hδ (ext0 f n) = ext0 (fun n => M.eval hδ (f n)) n :=
    fun f n => by unfold ext0; split_ifs <;> simp
  refine (map_D (M.eval hδ) _).trans (D_congr fun j _ => funext fun i => ?_)
  simp only [entry]
  split_ifs
  · exact (hz _ _).trans (congrFun (congrArg ext0 he) _)
  · exact hz _ _

omit hH

omit hδ in
theorem Model.zpow (M : Model s v m ψ) (n : ℤ) : ψ ((s ^ n : Rˣ) : R) = (((svar k) ^ n : (Laurent k)ˣ) : Laurent k) := by
  rw [← M.units.1, ← map_zpow]; rfl

omit hδ in
theorem svar_nat (n : ℤ) (hn : 0 ≤ n) :
    (((svar k) ^ n : (Laurent k)ˣ) : Laurent k) = ps k (PowerSeries.X ^ n.toNat) := by
  obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hn
  rw [map_pow, ps_X, zpow_natCast, Units.val_pow_eq_pow_val]; rfl

omit hδ in
/-- the eigenvalue in the model -/
theorem Model.content (M : Model s v m ψ) {N : ℕ} {lam mu : YoungDiagram}
    (h1 : Bounded N lam) (h2 : Bounded N mu) : ψ (contentValue s v δ lam mu) =
      ((svar k : Laurent k) - (((svar k)⁻¹ : (Laurent k)ˣ) : Laurent k)) *
        ((((svar k) ^ (-(2 * (m : ℤ) + 2 * N)) : (Laurent k)ˣ) : Laurent k) * ps k (AnnulusRow.ev k N m lam mu)) + ψ δ := by
  have e1 : ∀ c ∈ lam.cells, ψ ((v⁻¹ : Rˣ) : R) * ψ ((s ^ (2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) =
      (((svar k) ^ (-(2 * (m : ℤ) + 2 * N)) : (Laurent k)ˣ) : Laurent k) *
        ps k (PowerSeries.X ^ (2 * N + 2 * ((c.2 : ℤ) - c.1)).toNat) := fun c hc => by
    have := abs_le.1 (h1 c hc)
    rw [← svar_nat _ (by omega), M.hv', M.zpow, ← zpow_natCast, ← zpow_neg, ← Units.val_mul, ← Units.val_mul,
      ← zpow_add, ← zpow_add]
    congr 2; push_cast; ring
  have e2 : ∀ c ∈ mu.cells, ψ v * ψ ((s ^ (-2 * ((c.2 : ℤ) - c.1)) : Rˣ) : R) =
      (((svar k) ^ (-(2 * (m : ℤ) + 2 * N)) : (Laurent k)ˣ) : Laurent k) *
        ps k (PowerSeries.X ^ (4 * m + 2 * N - 2 * ((c.2 : ℤ) - c.1)).toNat) := fun c hc => by
    have := abs_le.1 (h2 c hc)
    rw [← svar_nat _ (by omega), M.hv, M.zpow, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← Units.val_mul,
      ← Units.val_mul, ← zpow_add, ← zpow_add]
    congr 2; push_cast; ring
  simp only [contentValue, map_add, map_mul, map_sub, map_sum, M.hs, M.hs', AnnulusRow.ev]
  rw [Finset.mul_sum, Finset.mul_sum, Finset.sum_congr rfl e1, Finset.sum_congr rfl e2, ← Finset.mul_sum,
    ← Finset.mul_sum]
  ring

variable (H) in
/-- **The element `Q_{λ,μ}`** of Hadji and Morton -/
def Q (lam mu : YoungDiagram) : Annulus hδ :=
  A hδ H (stars (mu.colLen 0) (lam.colLen 0)) (index lam mu (mu.colLen 0) (lam.colLen 0))

omit hδ in
theorem rowLen_zero (lam : YoungDiagram) (i : ℕ) (hi : lam.colLen 0 ≤ i) : lam.rowLen i = 0 := by
  by_contra h
  have h1 : (i, 0) ∈ lam := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero h)
  exact absurd (YoungDiagram.mem_iff_lt_colLen.1 h1) (not_lt.2 hi)

include hH

/-- **Hadji–Morton, Theorem 3.4**: `Q_{λ,μ}` is an eigenvector of `φ`. -/
theorem merF_Q (lam mu : YoungDiagram) :
    merF hδ (Q hδ H lam mu) = contentValue s v δ lam mu • Q hδ H lam mu := by
  have h1 := merF_A hδ hH (stars (mu.colLen 0) (lam.colLen 0)) (index lam mu (mu.colLen 0) (lam.colLen 0))
  have hδ' : (((s⁻¹ : Rˣ) : R) - (((s⁻¹)⁻¹ : Rˣ) : R)) * δ = (((v⁻¹)⁻¹ : Rˣ) : R) - ((v⁻¹ : Rˣ) : R) := by
    rw [inv_inv, inv_inv]; linear_combination -hδ
  rwa [value_index s⁻¹ v⁻¹ hδ' lam mu (rowLen_zero lam) (rowLen_zero mu), contentValue_inv] at h1

/-- **Hadji–Morton, Theorem 3.4**: `Q_{λ,μ}` is an eigenvector of `φ̄`. -/
theorem merE_Q (lam mu : YoungDiagram) :
    merE hδ (Q hδ H lam mu) = contentValue s v δ mu lam • Q hδ H lam mu := by
  have h1 := merE_A hδ hH (stars (mu.colLen 0) (lam.colLen 0)) (index lam mu (mu.colLen 0) (lam.colLen 0))
  rwa [value_index s v hδ lam mu (rowLen_zero lam) (rowLen_zero mu)] at h1

instance [IsDomain k] : IsDomain (Laurent k) :=
  IsLocalization.isDomain_localization (Submonoid.powers_le.2 (mem_nonZeroDivisors_of_ne_zero PowerSeries.X_ne_zero))

/-- `Q_{λ,μ}` has a non-zero value in every model with large `m`. -/
theorem Model.eval_Q_ne_zero [Nontrivial k] (M : Model s v m ψ) (lam mu : YoungDiagram)
    (hm : lam.rowLen 0 + mu.rowLen 0 + mu.colLen 0 ≤ 2 * m) : M.eval hδ (Q hδ H lam mu) ≠ 0 := by
  obtain ⟨E, x, a, ha, hx⟩ := M.eval_A hδ hH lam mu (mu.colLen 0) (lam.colLen 0) hm
  refine fun h => ?_
  have h1 := (((svar k) ^ E : (Laurent k)ˣ).isUnit.mul_right_eq_zero).1 (hx.symm.trans h)
  have h2 : x = 0 := ps_injective (h1.trans (map_zero _).symm)
  rw [h2, map_zero] at ha
  exact (isUnit_one.neg.pow a : IsUnit ((-1 : k) ^ a)).ne_zero ha.symm

/-- In a model with large `m` the coefficients of a linear relation vanish. -/
theorem Model.coeff_eq_zero [CharZero k] [IsDomain k] (M : Model s v m ψ) {N : ℕ} (hN : N < m)
    {a : YoungDiagram × YoungDiagram} (ha : Bounded N a.1 ∧ Bounded N a.2)
    (hm : a.1.rowLen 0 + a.2.rowLen 0 + a.2.colLen 0 ≤ 2 * m) (S : Finset (YoungDiagram × YoungDiagram)) :
    ∀ (c : R) (g : YoungDiagram × YoungDiagram → R), a ∉ S → (∀ p ∈ S, Bounded N p.1 ∧ Bounded N p.2) →
      c • Q hδ H a.1 a.2 + ∑ p ∈ S, g p • Q hδ H p.1 p.2 = 0 → ψ c = 0 := by
  induction S using Finset.cons_induction with
  | empty =>
    intro c g _ _ h
    rw [Finset.sum_empty, add_zero] at h
    have := M.eval_smul hδ c (Q hδ H a.1 a.2)
    rw [h, map_zero] at this
    exact (mul_eq_zero.1 this.symm).resolve_right (M.eval_Q_ne_zero hδ hH _ _ hm)
  | cons b S hb ih =>
    intro c g has hS h
    have hab : a ≠ b := fun e => has (e ▸ Finset.mem_cons_self b S)
    have hbb := hS b (Finset.mem_cons_self b S)
    have h1 := congrArg (merF hδ) h
    rw [map_add, map_smul, map_zero, map_sum, Finset.sum_cons, merF_Q hδ hH, map_smul, merF_Q hδ hH] at h1
    rw [Finset.sum_cons] at h
    have h2 := ih (c * (contentValue s v δ a.1 a.2 - contentValue s v δ b.1 b.2))
      (fun p => g p * (contentValue s v δ p.1 p.2 - contentValue s v δ b.1 b.2))
      (fun h => has (Finset.mem_cons_of_mem h)) (fun p hp => hS p (Finset.mem_cons_of_mem hp)) (by
        have h3 : ∑ p ∈ S, (g p * (contentValue s v δ p.1 p.2 - contentValue s v δ b.1 b.2)) • Q hδ H p.1 p.2 =
            ∑ p ∈ S, merF hδ (g p • Q hδ H p.1 p.2) -
              contentValue s v δ b.1 b.2 • ∑ p ∈ S, g p • Q hδ H p.1 p.2 := by
          rw [Finset.smul_sum, ← Finset.sum_sub_distrib]
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [map_smul, merF_Q hδ hH]; module
        rw [h3]
        have h4 := congrArg (contentValue s v δ b.1 b.2 • ·) h
        beta_reduce at h4
        rw [smul_zero] at h4
        rw [← sub_eq_zero.2 (h1.trans h4.symm)]
        module)
    rw [map_mul] at h2
    refine (mul_eq_zero.1 h2).resolve_right fun h5 => hab ?_
    rw [map_sub, M.content ha.1 ha.2, M.content hbb.1 hbb.2, add_sub_add_right_eq_sub, sub_eq_zero] at h5
    have h6 := ps_injective (Units.isUnit _ |>.mul_left_cancel ((T_sub_unit (k := k)).mul_left_cancel h5))
    have h7 := ev_injective hN ha.1 ha.2 hbb.1 hbb.2 h6
    exact Prod.ext h7.1 h7.2

omit hδ hH in
theorem exists_bounded (S : Finset (YoungDiagram × YoungDiagram)) :
    ∃ N : ℕ, ∀ p ∈ S, Bounded N p.1 ∧ Bounded N p.2 := by
  refine ⟨∑ p ∈ S, (∑ c ∈ p.1.cells, (c.1 + c.2) + ∑ c ∈ p.2.cells, (c.1 + c.2)), fun p hp => ?_⟩
  have h1 := Finset.single_le_sum (f := fun p : YoungDiagram × YoungDiagram =>
    ∑ c ∈ p.1.cells, (c.1 + c.2) + ∑ c ∈ p.2.cells, (c.1 + c.2)) (fun _ _ => Nat.zero_le _) hp
  beta_reduce at h1
  constructor <;> intro c hc <;> rw [abs_le]
  · have := Finset.single_le_sum (f := fun c : ℕ × ℕ => c.1 + c.2) (fun _ _ => Nat.zero_le _) hc
    beta_reduce at this
    constructor <;> omega
  · have := Finset.single_le_sum (f := fun c : ℕ × ℕ => c.1 + c.2) (fun _ _ => Nat.zero_le _) hc
    beta_reduce at this
    constructor <;> omega

variable (k) in
/-- **Hadji–Morton, Theorem 3.4: the elements `Q_{λ,μ}` are linearly independent**, if non-zero scalars stay
non-zero in models `s ↦ s`, `v ↦ s ^ (2 m)` for arbitrarily large `m`. -/
theorem Q_linearIndependent [CharZero k] [IsDomain k]
    (hR : ∀ r : R, r ≠ 0 → ∀ M₀ : ℕ, ∃ m ≥ M₀, ∃ ψ : R →+* Laurent k, Model s v m ψ ∧ ψ r ≠ 0) :
    LinearIndependent R fun p : YoungDiagram × YoungDiagram => Q hδ H p.1 p.2 := by
  refine linearIndependent_iff'.2 fun S g h a ha => ?_
  by_contra hg
  obtain ⟨N, hN⟩ := exists_bounded S
  obtain ⟨m, hm, ψ, M, hψ⟩ := hR _ hg (N + 1 + (a.1.rowLen 0 + a.2.rowLen 0 + a.2.colLen 0))
  refine hψ (M.coeff_eq_zero hδ hH (by omega) (hN a ha) (by omega) (S.erase a) (g a) g
    (Finset.notMem_erase a S) (fun p hp => hN p (Finset.mem_of_mem_erase hp)) ?_)
  rw [Finset.add_sum_erase S (fun p => g p • Q hδ H p.1 p.2) ha]; exact h

end

end QOU.OrientedSkein.OS
