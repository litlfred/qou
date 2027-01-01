import BraidKnotOctonion.RotatedCrossing

/-!
# The coloured Jones polynomials of a closed braid for the knot `5₂`

The closure of the 3-braid `σ₂σ₁⁻¹σ₂σ₁³` is the knot `5₂`. Here its coloured state sum is identified with that of the twist knot diagram
`twistKnot 2`, with `s ↦ s⁻¹` (the mirror image), for every colour.

**Why.** Close the third strand first (`value_word52`). What is left is the trace of the hook `X(Ř⁻¹)` and `Ř³`. The loop lemma turns the hook into the
mirror clasp `X̄`, and `Ř³` into its quarter turn. The slide relation `rCheck_mul_rotL_pow` replaces the rotated `Ř³` by a rotated clasp, and turning
back gives `X̄ Ř⁻⁴`: a clasp with two full twists (`trace_word52`).

-- Ref: [masbaum2003] Theorem 5.1
-/

set_option autoImplicit false

namespace QOU.Mass.QuantumSl2.FigureEightClosure

open Finset PLDiagram
open scoped TensorProduct
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing QOU.Mass.QuantumSl2.TwistKnot

/-- The braid word `σ₂σ₁⁻¹σ₂σ₁³` on three strands. -/
def word52 : List (Fin 2 × Bool) := [(1, true), (0, false), (1, true), (0, true), (0, true), (0, true)]

section Trace

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

/-- **The third strand closed.** -/
theorem trace_closed (Y F : Module.End R (V R m ⊗[R] V R m)) :
    ∑ a : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1), (Kw a.1.1) * (Kw a.1.2) * (Kw a.2) * ent3 (on23 Ř * on12 Y * on23 Ř * on12 F) a a
      = LinearMap.trace R _ (kk s si m * hookE hsi m Y * F) := by
  rw [trace_eq_sum_ent, Fintype.sum_prod_type]
  refine sum_congr rfl fun y _ => ?_
  rw [mul_assoc (kk s si m), ent_kk_mul hsi m, ent_mul]
  simp only [hookE, ent_endOf, hookK, ent3_mul, ent3_on12, ent3_on23, Fintype.sum_prod_type, mul_ite, ite_mul, zero_mul, mul_zero, sum_ite_eq, sum_ite_eq',
      sum_ite_irrel, sum_const_zero, mem_univ, if_true, sum_mul, mul_sum]
  refine sum_comm.trans (sum_congr rfl fun a _ => sum_comm.trans (sum_congr rfl fun b _ => sum_congr rfl fun r _ => ?_))
  refine (sum_congr rfl fun v _ => sum_comm).trans (sum_comm.trans (sum_congr rfl fun u _ => sum_comm.trans (sum_congr rfl fun w _ => sum_congr rfl fun v _ => ?_)))
  ring

theorem value_word52 :
    value (rModelOf s si hsi m) (braidClosure word52)
      = LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř) * Ř ^ 3) := by
  have hK : ∀ a : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1),
      ∏ p, (((rModelOf s si hsi m).K (fun3 a p) : Rˣ) : R) = (Kw a.1.1) * (Kw a.1.2) * (Kw a.2) := fun a => by
    rw [Fin.prod_univ_three]; rfl
  rw [← trace_closed, value_braidClosure, ← fun3.sum_comp]
  refine sum_congr rfl fun a _ => ?_
  rw [hK, ← ent3_word]
  congr 2
  rw [pow_succ, pow_two, on12_mul, on12_mul]
  simp only [word52, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one, mul_assoc]
  rfl

include hsi in
/-- `K ⊗ K` commutes with graded operators. -/
theorem kk_comm {Z : Module.End R (V R m ⊗[R] V R m)} (hZ : GradeP m Z) : kk s si m * Z = Z * kk s si m := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  rw [ent_kk_mul hsi m, ent_mul]
  simp only [ent_kk hsi m, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true, kU2, Units.val_mul, coe_kU]
  by_cases hg : (y1 : ℕ) + y2 = x1 + x2
  · rw [Kw_mul_eq hsi m hg]; ring
  · rw [GradeP.ent_eq_zero m hZ _ _ hg]; ring

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem rotL_rotL_rCheckInv : (rotL hsi m (rotL hsi m (Ring.inverse Ř)) : Module.End R (V R m ⊗[R] V R m)) = Ring.inverse Ř := by
  rw [rotL_rCheckInv hsi m hu hfact, rotL_rCheck_eq_inv hsi m hu hfact]

/-- **The trace of the closed braid**: `tr((K⊗K) X(Ř⁻¹) Ř³) = (-1)ᵐ θ⁻² tr((K⊗K) X̄ Ř⁻⁴)`. -/
theorem trace_word52 :
    LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř) * Ř ^ 3)
      = (-1) ^ m * zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2)))
        * LinearMap.trace R _ (kk s si m * (claspXbar hsi m * (Ring.inverse Ř * Ring.inverse Ř) ^ 2)) := by
  have hUR := isUnit_rCheck (s := s) (si := si) (hsi := hsi) m
  have hR := isUnit_twist_hom hsi m hu hfact
  have hm := hm_of_hfact m hu hfact
  have gR := gradeP_rCheck hsi m
  have gI := gradeP_rCheckInv hsi m hu hfact
  have gB := gradeP_claspXbar hsi m hu hfact
  have gX := gradeP_claspX hsi m
  have hB : FK.Hom (fkVV s si m) (fkVV s si m) (claspXbar hsi m) := rotL_hom hsi m hm (hR.2.comp hR.2)
  have hX : FK.Hom (fkVV s si m) (fkVV s si m) (claspX hsi m) := rotL_hom hsi m hm (hR.1.comp hR.1)
  have hR3 : FK.Hom (fkVV s si m) (fkVV s si m) (Ř ^ 3) := by
    rw [pow_succ, pow_two]; exact (hR.1.comp hR.1).comp hR.1
  have gR3 : GradeP m (Ř ^ 3) := by rw [pow_succ, pow_two]; exact (gR.mul m gR).mul m gR
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = rotL hsi m (Ř ^ 3) := ⟨_, rfl⟩
  have gρ : GradeP m ρ := hρ ▸ gradeP_rotL hsi m gR3
  have hρH : FK.Hom (fkVV s si m) (fkVV s si m) ρ := hρ ▸ rotL_hom hsi m hm hR3
  have comm : ∀ {P Q : Module.End R (V R m ⊗[R] V R m)} {p q : ℕ → R}, OnStr (s := s) (si := si) m P p → OnStr (s := s) (si := si) m Q q →
      P * Q = Q * P := fun hP hQ => OnStr.eq hsi m hu hfact (hP.mul m hQ) fun j i hj => by rw [(hQ.mul m hP) j i hj, mul_comm]
  have cRX := comm (rCheck_onStr hsi m hu hfact) (claspX_onStr hsi m hu hfact)
  have cIX : Ring.inverse Ř * claspX hsi m = claspX hsi m * Ring.inverse Ř := by
    calc _ = Ring.inverse Ř * claspX hsi m * (Ř * Ring.inverse Ř) := by rw [Ring.mul_inverse_cancel _ hUR, mul_one]
      _ = Ring.inverse Ř * (claspX hsi m * Ř) * Ring.inverse Ř := by simp only [mul_assoc]
      _ = (Ring.inverse Ř * Ř) * claspX hsi m * Ring.inverse Ř := by rw [← cRX]; simp only [mul_assoc]
      _ = _ := by rw [Ring.inverse_mul_cancel _ hUR, one_mul]
  -- the first rotation
  have h1 : LinearMap.trace R _ (kk s si m * hookE hsi m (Ring.inverse Ř) * Ř ^ 3)
      = (-1) ^ m * LinearMap.trace R _ (kk s si m * (ρ * claspXbar hsi m * Ř)) := by
    rw [← trace_kInvK hsi m hu hfact ((gρ.mul m gB).mul m gR) ((hρH.comp hB).comp hR.1)]
    conv_lhs => rw [← rotL_rotL_pow hsi m hu hfact 3 (by norm_num), ← hρ, trace_mul_rotL, natE_kk_hookE hsi m hu hfact,
      natE_kk_graded hsi m hu hfact gI, rotL_rCheckInv hsi m hu hfact, smul_mul_assoc, LinearMap.map_smul, smul_eq_mul]
    congr 1
    rw [show claspXbar hsi m * (Ř * kInvK hsi m) * ρ = (claspXbar hsi m * Ř) * (kInvK hsi m * ρ) by simp only [mul_assoc], LinearMap.trace_mul_comm]
    simp only [mul_assoc]
  -- the slide
  have h2 : Ř * ρ = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) • rotL hsi m (Ring.inverse Ř * claspX hsi m) := by
    rw [hρ, rCheck_mul_rotL_pow hsi m hu hfact 2 (by norm_num), pow_two]; rfl
  have h3 : LinearMap.trace R _ (kk s si m * (ρ * claspXbar hsi m * Ř))
      = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) * LinearMap.trace R _ (kk s si m * claspXbar hsi m * rotL hsi m (Ring.inverse Ř * claspX hsi m)) := by
    rw [show kk s si m * (ρ * claspXbar hsi m * Ř) = (kk s si m * ρ * claspXbar hsi m) * Ř by simp only [mul_assoc], LinearMap.trace_mul_comm,
      show Ř * (kk s si m * ρ * claspXbar hsi m) = (Ř * kk s si m) * ρ * claspXbar hsi m by simp only [mul_assoc], ← kk_comm hsi m gR,
      show kk s si m * Ř * ρ * claspXbar hsi m = (kk s si m * (Ř * ρ)) * claspXbar hsi m by simp only [mul_assoc], LinearMap.trace_mul_comm, h2,
      mul_smul_comm, mul_smul_comm, LinearMap.map_smul, smul_eq_mul, ← mul_assoc (claspXbar hsi m), ← kk_comm hsi m gB]
  -- the second rotation
  have h4 : LinearMap.trace R _ (kk s si m * claspXbar hsi m * rotL hsi m (Ring.inverse Ř * claspX hsi m))
      = LinearMap.trace R _ (kk s si m * (Ring.inverse Ř * claspX hsi m * (Ring.inverse Ř * Ring.inverse Ř))) := by
    have e : rotL hsi m (claspXbar hsi m) = Ring.inverse Ř * Ring.inverse Ř :=
      rotL_rotL_mul hsi m hu hfact (rotL_rotL_rCheckInv hsi m hu hfact) (rotL_rotL_rCheckInv hsi m hu hfact)
    rw [trace_mul_rotL, natE_kk_graded hsi m hu hfact gB, e, ← trace_kInvK hsi m hu hfact ((gI.mul m gX).mul m (gI.mul m gI))
      ((hR.2.comp hX).comp (hR.2.comp hR.2)), mul_assoc, LinearMap.trace_mul_comm, mul_assoc]
  have hz : zpowOf s si hsi ((m : ℤ) * (m + 2)) * zpowOf s si hsi (-((m : ℤ) * (m + 2))) = 1 := zpowOf_mul_neg hsi _
  have h5 : claspX hsi m = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) • (Ring.inverse Ř * claspXbar hsi m) := by
    rw [claspXbar_eq_rCheck_mul_claspX hsi m hu hfact, mul_smul_comm, smul_smul, ← mul_assoc (Ring.inverse Ř), Ring.inverse_mul_cancel _ hUR, one_mul]
    rw [show ((-1 : R) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) * ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2))) = 1 by
      linear_combination ((-1 : R) ^ m) ^ 2 * hz + neg_one_pow_sq (R := R) m, one_smul]
  have cIB : Ring.inverse Ř * claspXbar hsi m = claspXbar hsi m * Ring.inverse Ř := by
    rw [claspXbar_eq_rCheck_mul_claspX hsi m hu hfact, mul_smul_comm, smul_mul_assoc, mul_assoc Ř, ← cIX, ← mul_assoc, ← mul_assoc,
      Ring.inverse_mul_cancel _ hUR, Ring.mul_inverse_cancel _ hUR]
  rw [h1, h3, h4]
  have h6 : Ring.inverse Ř * claspX hsi m * (Ring.inverse Ř * Ring.inverse Ř)
      = ((-1) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2)))) • (claspXbar hsi m * (Ring.inverse Ř * Ring.inverse Ř) ^ 2) := by
    have h7 : Ring.inverse Ř * (Ring.inverse Ř * claspXbar hsi m) = claspXbar hsi m * (Ring.inverse Ř * Ring.inverse Ř) := by
      rw [cIB, ← mul_assoc, cIB, mul_assoc]
    rw [h5, mul_smul_comm, smul_mul_assoc, h7, pow_two, mul_assoc]
  rw [h6, mul_smul_comm, LinearMap.map_smul, smul_eq_mul, show -(2 * (m : ℤ) * (m + 2)) = -((m : ℤ) * (m + 2)) + -((m : ℤ) * (m + 2)) by ring, zpowOf_add]
  linear_combination ((-1 : R) ^ m * zpowOf s si hsi (-((m : ℤ) * (m + 2))) ^ 2
    * LinearMap.trace R _ (kk s si m * (claspXbar hsi m * (Ring.inverse Ř * Ring.inverse Ř) ^ 2))) * neg_one_pow_sq (R := R) m

/-- **The mirror image**: the state sum of the closed braid at `s` is that of `twistKnot 2` at `s⁻¹`. -/
theorem normValue_word52 (hsi' : si * s = 1) (hfact' : IsUnit (qfactOf (si ^ 2) (s ^ 2) (2 * m))) :
    normValue (rModelOf s si hsi m) (thetaUOf s si hsi m) ⟨_, braidClosure word52⟩
      = normValue (rModelOf si s hsi' m) (thetaUOf si s hsi' m) (twistKnot 2) := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  have hu' : IsUnit (si ^ 2 - s ^ 2) := by simpa using hu.neg
  have hz : ∀ z : ℤ, zpowOf si s hsi' z = zpowOf s si hsi (-z) := fun z => by rw [zpowOf_swap hsi hsi']
  have hw : writhe (braidClosure word52) = 4 := by
    rw [QOU.SchurWeyl.JonesPolynomialClosure.writhe_braidClosure]; rfl
  have hθ : (((thetaUOf s si hsi m)⁻¹ ^ (4 : ℤ) : Rˣ) : R) = zpowOf s si hsi (-((m : ℤ) * (m + 2)) * 4) := by
    rw [thetaUOf, ← zpow_neg, ← zpow_mul]; rfl
  have hT : (Ring.inverse Ř * Ring.inverse Ř : Module.End R (V R m ⊗[R] V R m)) = zpowOf s si hsi (2 * (m : ℤ) * (m + 2)) • twist0Inv hsi m := by
    rw [twist0Inv, smul_smul, zpowOf_mul_neg, one_smul]
  have h : LinearMap.trace R _ (kk s si m * (claspXbar hsi m * (Ring.inverse Ř * Ring.inverse Ř) ^ 2)) = _ :=
    trace_kK_of_string hqi hu m (hint_2m m hu hfact) _ _ fun j i hj _ =>
      ((claspXbar_onStr hsi m hu hfact).mul m ((hT ▸ (twist0Inv_onStr hsi m hu hfact).smul m _ :
        OnStr (s := s) (si := si) m (Ring.inverse Ř * Ring.inverse Ř) _).pow m 2)) j i hj
  rw [normValue, hw, hθ, value_word52, trace_word52 hsi m hu hfact, h, normValue_twistKnot hsi' m hu' hfact', hz, mul_sum, mul_sum, mul_sum]
  refine sum_congr rfl fun j hj => ?_
  have hj' : j ≤ m := Nat.lt_succ_iff.1 (mem_range.1 hj)
  have e1 : claspBarEig hsi m j = claspEig hsi' m j := by
    rw [claspBarEig_eq hsi m hu hfact hsi' j hj', claspEig_eq hsi' m hu' hfact' j hj', ← sum_range_reflect]
    refine sum_congr rfl fun c hc => ?_
    have := mem_range.1 hc
    rw [show j + 1 - 1 - c = j - c by omega, show j - (j - c) = c by omega]
  beta_reduce
  rw [e1, twP, hz, qintOf_comm, mul_pow, zpowOf_pow, zpowOf_pow]
  have e2 : zpowOf s si hsi (-((m : ℤ) * (m + 2)) * 4) * zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2))) * zpowOf s si hsi (2 * (m : ℤ) * (m + 2) * (2 : ℕ))
      = zpowOf s si hsi (-(2 * (m : ℤ) * (m + 2))) := by
    rw [← zpowOf_add, ← zpowOf_add]; congr 1; push_cast; ring
  rw [show -(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1) * 2) = -(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)) * (2 : ℕ) by push_cast; ring]
  linear_combination ((-1) ^ m * claspEig hsi' m j * zpowOf s si hsi (-(4 * ((m : ℤ) - j) * ((m : ℤ) - j + 1)) * (2 : ℕ))
    * qintOf (si ^ 2) (s ^ 2) (2 * (m - j) + 1)) * e2

end Trace

end QOU.Mass.QuantumSl2.FigureEightClosure
