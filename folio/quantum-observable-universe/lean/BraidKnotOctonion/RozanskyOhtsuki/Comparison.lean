/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Phase

/-!
# The Gauss sum of the coloured Jones polynomial and the loop series

For an odd prime `p` that divides none of the framings, the normalised Gauss sum of the coloured
Jones polynomial at a root of unity of order `p`, and the loop series as a power series in
`x = q - 1`, are congruent to one polynomial with `p`-integral coefficients, up to order
`(p + 1) / 2`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison

variable {F : Type*} [CommRing F] [Algebra ℚ F]

/-- The functional with moments `m`, applied after the substitution `X ↦ X - v`. -/
noncomputable def shiftLin (m : ℕ → F) (v : ℚ) : Polynomial ℚ →ₗ[ℚ] F where
  toFun f := lin m (f.comp (Polynomial.X - Polynomial.C v))
  map_add' f g := by rw [Polynomial.add_comp, lin_add]
  map_smul' r f := by
    rw [Polynomial.smul_comp, Polynomial.smul_eq_C_mul, lin_C_mul, RingHom.id_apply,
      Algebra.smul_def]

theorem shiftLin_apply (m : ℕ → F) (v : ℚ) (f : Polynomial ℚ) :
    shiftLin m v f = lin m (f.comp (Polynomial.X - Polynomial.C v)) := rfl

theorem shiftLin_binP (m : ℕ → F) (v : ℚ) (k : ℕ) :
    shiftLin m v (binP k 0) = lin m (binP k v) := by
  rw [shiftLin_apply]
  congr 1
  refine mul_left_cancel₀ (C_factorial_ne_zero k) ?_
  rw [factorial_mul_binP, ← Polynomial.C_comp (p := Polynomial.X - Polynomial.C v),
    ← Polynomial.mul_comp, factorial_mul_binP, Polynomial.prod_comp]
  refine prod_congr rfl fun i _ => ?_
  rw [Polynomial.sub_comp, Polynomial.X_comp, Polynomial.C_comp, zero_add, Polynomial.C_add]
  ring

variable {p : ℕ} [hp : Fact p.Prime]

theorem mem_ratAt_of (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f) :
    (f : ℚ)⁻¹ ∈ ratAt p ∧ (2 : ℚ)⁻¹ ∈ ratAt p := by
  refine ⟨inv_intCast_mem hf, ?_⟩
  have := inv_natCast_mem (p := p) (n := 2) fun h =>
    h2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).1 h)
  exact_mod_cast this

theorem coe_two : ((2 : ratAt p) : ℚ) = 2 := rfl

theorem coe_three : ((3 : ratAt p) : ℚ) = 3 := rfl

/-- `1 / f` as a `p`-integral number. -/
noncomputable def invR (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f) : ratAt p :=
  ⟨(f : ℚ)⁻¹, (mem_ratAt_of h2 hf).1⟩

/-- `1 / 2` as a `p`-integral number. -/
noncomputable def halfR (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f) : ratAt p :=
  ⟨(2 : ℚ)⁻¹, (mem_ratAt_of h2 hf).2⟩

section

variable (h2 : p ≠ 2) {f : ℤ} (hf : ¬ (p : ℤ) ∣ f)

theorem intCast_mul_invR : (f : ratAt p) * invR h2 hf = 1 := by
  have hf' : (f : ℚ) ≠ 0 := by
    rintro h; exact hf ((Int.cast_eq_zero.1 h) ▸ dvd_zero _)
  refine Subtype.ext ?_
  push_cast [invR]
  exact mul_inv_cancel₀ hf'

theorem two_mul_halfR : (2 : ratAt p) * halfR h2 hf = 1 := by
  refine Subtype.ext ?_
  push_cast [halfR, coe_two]
  norm_num

/-- The variance `-1 / (4 f)`. -/
noncomputable def rhoR : ratAt p := -(halfR h2 hf ^ 2 * invR h2 hf)

/-- The shift `(1 - 1 / f) / 2`, which completes the square. -/
noncomputable def shiftR : ratAt p := halfR h2 hf * (1 - invR h2 hf)

/-- The exponent `(3 sign f - f - 1 / f) / 4` of the phase. -/
noncomputable def phaseR : ratAt p := halfR h2 hf ^ 2 * (3 * f.sign - f - invR h2 hf)

theorem coe_rhoR : ((rhoR h2 hf : ratAt p) : ℚ) = -(4 * f : ℚ)⁻¹ := by
  push_cast [rhoR, halfR, invR]
  rw [mul_inv]; ring

theorem coe_shiftR : ((shiftR h2 hf : ratAt p) : ℚ) = (1 - (f : ℚ)⁻¹) / 2 := by
  push_cast [shiftR, halfR, invR]
  ring

theorem coe_phaseR : ((phaseR h2 hf : ratAt p) : ℚ) =
    (3 * (f.sign : ℚ) - f - (f : ℚ)⁻¹) / 4 := by
  push_cast [phaseR, halfR, invR, coe_three]
  ring

theorem red_f_mul : (f : ZMod p) * red p (invR h2 hf) = 1 := by
  have := congrArg (red p) (intCast_mul_invR h2 hf)
  rwa [map_mul, map_intCast, map_one] at this

theorem red_two_mul : (2 : ZMod p) * red p (halfR h2 hf) = 1 := by
  have := congrArg (red p) (two_mul_halfR h2 hf)
  rwa [map_mul, map_ofNat, map_one] at this

theorem red_rhoR : 4 * (f : ZMod p) * red p (rhoR h2 hf) = -1 := by
  have h3 := red_f_mul h2 hf
  have h4 := red_two_mul h2 hf
  rw [rhoR, map_neg, map_mul, map_pow]
  linear_combination (-(2 * red p (halfR h2 hf)) ^ 2) * h3 - (2 * red p (halfR h2 hf) + 1) * h4

omit hf in
theorem intCast_ne_zero' (hf : ¬ (p : ℤ) ∣ f) : (f : ZMod p) ≠ 0 := fun h =>
  hf ((ZMod.intCast_zmod_eq_zero_iff_dvd f p).1 h)

end

/-- The colours at which the arithmetic sum is evaluated. -/
noncomputable def colour (h2 : p ≠ 2) {ι : Type*} {f : ι → ℤ} (hf : ∀ j, ¬ (p : ℤ) ∣ f j)
    (a : ι → ZMod p) (j : ι) : ℤ :=
  (a j).valMinAbs - (red p (shiftR h2 (hf j))).valMinAbs

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

/-- The normalised Gauss sum of the coloured Jones polynomial, after completing the squares. -/
noncomputable def arithSum (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) : R :=
  ∑ a : ι → ZMod p, (∏ j, chr hζ (f j * a j ^ 2) * quadInv hζ (f j)) *
    atRoot hζ (L.J (colour h2 hf a))

/-- The exact sum and the sum over the orders in `ζ - 1` agree to the required order. -/
theorem arith_sum_mem (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {h M : ℕ} (hh : p = 2 * h + 1)
    (hM : Fintype.card ι * h + h + 1 ≤ M) :
    arithSum hζ h2 L hf - ∑ n ∈ range M, (ζ - 1) ^ n *
      ∑ m ∈ Fintype.piFinset fun _ => range (n + 1), algebraMap ℚ R (coeffX L m n) *
        ∏ j, shiftLin (momA hζ (f j)) (((red p (shiftR h2 (hf j))).valMinAbs : ℤ) : ℚ)
          ((2 * Polynomial.X + 1) ^ (2 * m j + 1)) ∈
      mult (disk p (ζ - 1)) (ζ - 1) (h + 1) := by
  set π := ζ - 1
  set V := disk p π
  have hπ : π ∈ V := self_mem_disk _
  have e0 : ∀ y : ℚ, Polynomial.eval y 2 = 2 := fun y => by simp
  -- the functional is a sum over residues
  have e1 : ∀ (j : ι) (e : ℕ),
      shiftLin (momA hζ (f j)) (((red p (shiftR h2 (hf j))).valMinAbs : ℤ) : ℚ)
        ((2 * Polynomial.X + 1) ^ e) = ∑ x : ZMod p, chr hζ (f j * x ^ 2) * quadInv hζ (f j) *
          algebraMap ℚ R ((2 * ((x.valMinAbs - (red p (shiftR h2 (hf j))).valMinAbs : ℤ) : ℚ) + 1)
            ^ e) := by
    intro j e
    rw [shiftLin_apply, lin_momA, sum_mul]
    refine sum_congr rfl fun x _ => ?_
    simp only [Polynomial.pow_comp, Polynomial.add_comp, Polynomial.mul_comp, Polynomial.X_comp,
      Polynomial.one_comp, Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, Polynomial.eval_one,
      Polynomial.ofNat_comp, Nat.cast_ofNat, e0]
    push_cast
    ring
  have e2 : ∀ n, ∑ m ∈ Fintype.piFinset fun _ : ι => range (n + 1), algebraMap ℚ R (coeffX L m n) *
        ∏ j, shiftLin (momA hζ (f j)) (((red p (shiftR h2 (hf j))).valMinAbs : ℤ) : ℚ)
          ((2 * Polynomial.X + 1) ^ (2 * m j + 1)) =
      ∑ a : ι → ZMod p, (∏ j, chr hζ (f j * a j ^ 2) * quadInv hζ (f j)) *
        algebraMap ℚ R (coeff n (toX (atExp (L.J (colour h2 hf a))))) := by
    intro n
    simp_rw [e1, prod_univ_sum, Fintype.piFinset_univ, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun a _ => ?_
    rw [coeff_J, map_sum, mul_sum]
    refine sum_congr rfl fun m _ => ?_
    rw [prod_mul_distrib, map_mul, map_prod]
    simp only [colour]
    ring
  simp_rw [e2, mul_sum]
  rw [sum_comm, arithSum, ← sum_sub_distrib]
  refine AddSubgroup.sum_mem _ fun a _ => ?_
  obtain ⟨d, hd, e⟩ := atRoot_sub_sum_mem hζ M (L.J (colour h2 hf a))
  have h3 : π ^ (Fintype.card ι * h) * ∏ j, quadInv hζ (f j : ZMod p) ∈ V := by
    have : π ^ (Fintype.card ι * h) * ∏ j, quadInv hζ (f j : ZMod p) =
        ∏ j, (π ^ h * quadInv hζ (f j : ZMod p)) := by
      rw [prod_mul_distrib, prod_const, card_univ, ← pow_mul, mul_comm h]
    rw [this]
    exact Subring.prod_mem _ fun j _ => pow_mul_quadInv hζ hh (intCast_ne_zero' (hf j))
  refine ⟨π ^ (M - Fintype.card ι * h - (h + 1)) * ((∏ j, chr hζ (f j * a j ^ 2)) *
    (π ^ (Fintype.card ι * h) * ∏ j, quadInv hζ (f j : ZMod p))) * d,
    Subring.mul_mem _ (Subring.mul_mem _ (Subring.pow_mem _ hπ _) (Subring.mul_mem _
      (Subring.prod_mem _ fun j _ => chr_mem_disk hζ _) h3)) hd, ?_⟩
  have e3 : π ^ (h + 1) * π ^ (M - Fintype.card ι * h - (h + 1)) * π ^ (Fintype.card ι * h) =
      π ^ M := by
    rw [← pow_add, ← pow_add]; congr 1; omega
  have e4 : ∑ n ∈ range M, π ^ n * ((∏ j, chr hζ (f j * a j ^ 2) * quadInv hζ (f j : ZMod p)) *
        algebraMap ℚ R (coeff n (toX (atExp (L.J (colour h2 hf a)))))) =
      (∏ j, chr hζ (f j * a j ^ 2) * quadInv hζ (f j : ZMod p)) *
        ∑ n ∈ range M, algebraMap ℚ R (coeff n (toX (atExp (L.J (colour h2 hf a))))) * π ^ n := by
    rw [mul_sum]; exact sum_congr rfl fun n _ => by ring
  rw [e4, ← mul_sub, e, prod_mul_distrib, ← e3]
  ring

variable {E : Type*} [CommRing E] [Algebra ℚ E] [Algebra ℚ⟦X⟧ E] [IsScalarTower ℚ ℚ⟦X⟧ E]

/-- **The comparison.** One polynomial with `p`-integral coefficients approximates the normalised
Gauss sum of the coloured Jones polynomial at `ζ`, and the formal Gaussian integral as a power
series in `x = q - 1`. -/
theorem exists_common_sum (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {h : ℕ} (hh : p = 2 * h + 1) {u : E}
    (hu : u * algebraMap ℚ⟦X⟧ E lnS = 1) :
    ∃ G : Polynomial (ratAt p),
      Near (psr E) (xE E) (h + 1) G (algebraMap ℚ⟦X⟧ E (toX (gaussianIntegral L f))) ∧
      Near (disk p (ζ - 1)) (ζ - 1) (h + 1) G (arithSum hζ h2 L hf) := by
  set M := Fintype.card ι * h + h + 1 with hM
  let N : ι → Polynomial ℚ →ₗ[ℚ] E := fun j =>
    shiftLin (momF u (rhoR h2 (hf j) : ratAt p)) (shiftR h2 (hf j) : ratAt p)
  let N' : ι → Polynomial ℚ →ₗ[ℚ] R := fun j =>
    shiftLin (momA hζ (f j)) (((red p (shiftR h2 (hf j))).valMinAbs : ℤ) : ℚ)
  have hlayer := fun n => exists_near_layer (V := psr E) (t := xE E) (V' := disk p (ζ - 1))
    (t' := ζ - 1) ev_mem_psr (ev_mem_disk _) hh
    (g := fun j k => cmp h (rhoR h2 (hf j)) (shiftR h2 (hf j)) k) N N'
    (fun j k hk => by
      simp only [N, shiftLin_binP]; exact formal_near hu hh _ _ hk)
    (fun j k _ => by
      simp only [N, shiftLin_binP]; exact formal_mem hu _ (natDegree_binP_le _ _))
    (fun j k hk => by
      simp only [N', shiftLin_binP]
      exact arith_near hζ hh (intCast_ne_zero' (hf j)) (red_rhoR h2 (hf j)) hk
        (ZMod.coe_valMinAbs _).symm)
    (fun j k hk => by
      simp only [N', shiftLin_binP]; exact arith_mem hζ hh (intCast_ne_zero' (hf j)) hk _)
    (n := n) (Fintype.piFinset fun _ => range (n + 1)) (fun m => coeffX L m n)
    (fun b => by
      have := coeff_mem_ratAt hζ (L.J fun j => (b j : ℤ)) n
      rw [coeff_J] at this
      simpa only [Int.cast_natCast] using this)
    (fun m _ hm => coeffX_sum_le hm) (fun m _ hm i => coeffX_ne_zero hm i)
  choose G hG hG' using hlayer
  refine ⟨∑ n ∈ range M, G n, ?_, ?_⟩
  · have h3 := near_sum (range M) fun n _ => hG n
    have hw : ∀ m : ι → ℕ, (∏ j, N j ((2 * Polynomial.X + 1) ^ (2 * m j + 1))) *
        algebraMap ℚ⟦X⟧ E halfLog ^ (∑ j, m j) =
          algebraMap ℚ⟦X⟧ E (toX (∏ j, shiftedMoment (f j) (m j))) := by
      intro m
      rw [← prod_pow_eq_pow_sum, ← prod_mul_distrib, ← toXHom_apply, map_prod, map_prod]
      refine prod_congr rfl fun j _ => ?_
      have hfj : f j ≠ 0 := fun h0 => hf j (h0 ▸ dvd_zero _)
      rw [toXHom_apply, ← lin_momF_pow hu hfj]
      congr 1
      simp only [N, shiftLin_apply]
      rw [coe_rhoR, coe_shiftR]
      congr 1
      simp only [Polynomial.pow_comp, Polynomial.add_comp, Polynomial.mul_comp, Polynomial.X_comp,
        Polynomial.one_comp, Polynomial.ofNat_comp]
      congr 1
      have : (2 : Polynomial ℚ) * Polynomial.C ((1 - (f j : ℚ)⁻¹) / 2) =
          1 - Polynomial.C ((f j : ℚ)⁻¹) := by
        rw [show (2 : Polynomial ℚ) = Polynomial.C 2 from rfl, ← Polynomial.C_mul,
          mul_div_cancel₀ _ two_ne_zero, Polynomial.C_sub, Polynomial.C_1]
      linear_combination -this
    have h4 := formal_sum L f hu (w := fun m => ∏ j, N j ((2 * Polynomial.X + 1) ^ (2 * m j + 1)))
      hw (h := h) hM.ge
    rw [near_iff] at h3 ⊢
    convert AddSubgroup.sub_mem _ h3 h4 using 1
    ring
  · have h3 := near_sum (range M) fun n _ => hG' n
    rw [near_iff] at h3 ⊢
    convert AddSubgroup.add_mem _ (arith_sum_mem hζ h2 L hf hh hM.ge) h3 using 1
    ring

/-- The comparison, with the prefactors of the surgery formula. -/
theorem exists_common (h2 : p ≠ 2) (L : ColouredJones ι) {f : ι → ℤ}
    (hf : ∀ j, ¬ (p : ℤ) ∣ f j) {h : ℕ} (hh : p = 2 * h + 1) {u : E}
    (hu : u * algebraMap ℚ⟦X⟧ E lnS = 1) :
    ∃ G : Polynomial (ratAt p),
      Near (psr E) (xE E) (h + 1) G (algebraMap ℚ⟦X⟧ E (toX (loopSeries L f))) ∧
      Near (disk p (ζ - 1)) (ζ - 1) (h + 1) G
        ((∏ j, (f j : R) * chr hζ (red p (phaseR h2 (hf j)))) * arithSum hζ h2 L hf) := by
  have h1' : 1 ≤ h := by have := hp.out.two_le; omega
  obtain ⟨G, hG, hG'⟩ := exists_common_sum (E := E) hζ h2 L hf hh hu
  refine ⟨(∏ j, Polynomial.C (f j : ratAt p) * pw (phaseR h2 (hf j))) * G, ?_, ?_⟩
  · have h3 := (near_prod (p := p) (V := psr E) ev_mem_psr univ fun j _ =>
      (near_phase_formal (E := E) (n := h + 1) (by omega) (phaseR h2 (hf j))).C_mul ev_mem_psr
        (f j : ratAt p)).mul ev_mem_psr hG
    convert h3 using 1
    rw [loopSeries, toX_mul, map_mul]
    congr 1
    rw [← toXHom_apply, map_prod, map_prod]
    refine prod_congr rfl fun j _ => ?_
    rw [map_mul, map_mul, toXHom_apply, toXHom_apply, toX_C, algebraMap_C, coe_phaseR]
    congr 5
    ring
  · have h3 := (near_prod (p := p) (V := disk p (ζ - 1)) (ev_mem_disk _) univ fun j _ =>
      (near_phase_arith hζ (n := h + 1) (by omega) (phaseR h2 (hf j))).C_mul (ev_mem_disk _)
        (f j : ratAt p)).mul (ev_mem_disk _) hG'
    convert h3 using 1
    congr 1
    refine prod_congr rfl fun j _ => ?_
    simp

end BraidKnotOctonion.RozanskyOhtsuki
