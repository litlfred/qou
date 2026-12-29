import BraidKnotOctonion.TensorColourReversal
import BraidKnotOctonion.QuantumWeylColourSwapLusztig
import BraidKnotOctonion.GhostWeightModule

/-!
# The operators on three factors in coordinates
-/

set_option autoImplicit false

namespace QOU.Braiding.ColourSwapModule

open QOU.Mass.QuantumSl2 QuantumWeight QuantumWeight.QWt QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.QuantumWeylColourSwapLusztig

variable {K : Type*} [CommRing K]

/-- The coordinates `w_{abc}` of a tensor in `(K³)^{⊗3}`. -/
def cur : Tensor K 3 3 ≃ₗ[K] T3 K where
  toFun w a b c := w ![a, b, c]
  invFun u a := u (a 0) (a 1) (a 2)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv w := funext fun a => congrArg w (funext fun x => by fin_cases x <;> rfl)
  right_inv _ := rfl

theorem cur_apply (w : Tensor K 3 3) (a b c : Fin 3) : cur w a b c = w ![a, b, c] := rfl

theorem vec_eq (a b c : Fin 3) : (![a, b, c] : Fin 3 → Fin 3) = Fin.snoc (Fin.snoc (Fin.snoc (fun x : Fin 0 => x.elim0) a : Fin 1 → Fin 3) b : Fin 2 → Fin 3) c :=
  funext fun x => by fin_cases x <;> rfl

theorem raise_zero (q qi : K) (i j : Fin 3) (v : Tensor K 3 0) (a) : raiseEnd q qi 0 i j v a = 0 := by
  refine (endOf_apply _ _ _).trans ?_
  simp only [raiseOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
  exact Finset.sum_eq_zero fun b _ => zero_mul _

theorem lower_zero (q qi : K) (i j : Fin 3) (v : Tensor K 3 0) (a) : lowerEnd q qi 0 i j v a = 0 := by
  refine (endOf_apply _ _ _).trans ?_
  simp only [lowerOp, siteOp, Finset.univ_eq_empty, Finset.sum_empty]
  exact Finset.sum_eq_zero fun b _ => zero_mul _

variable (q : Kˣ)

theorem rev_vec (a b c : Fin 3) : (fun x => ((![a, b, c] : Fin 3 → Fin 3) x).rev) = ![a.rev, b.rev, c.rev] := funext fun x => by fin_cases x <;> rfl

theorem slWt_vec : ∀ a b c : Fin 3, slWt (r := 2) (content ![a, b, c]) 1 = wt1 a.rev + wt1 b.rev + wt1 c.rev := by decide

theorem zpow_wt1 (x : Fin 3) : ((q ^ (-wt1 x) : Kˣ) : K) = kdi (q : K) ((q⁻¹ : Kˣ) : K) x := by
  fin_cases x <;> simp [wt1, kdi]

theorem zpow_wt (a b c : Fin 3) : ((q ^ ((-1) * slWt (r := 2) (content ![a, b, c]) 1) : Kˣ) : K) =
    kdi (q : K) ((q⁻¹ : Kˣ) : K) a.rev * kdi (q : K) ((q⁻¹ : Kˣ) : K) b.rev * kdi (q : K) ((q⁻¹ : Kˣ) : K) c.rev := by
  rw [slWt_vec, neg_one_mul, neg_add, neg_add, zpow_add, zpow_add, Units.val_mul, Units.val_mul, zpow_wt1, zpow_wt1, zpow_wt1]

theorem cur_E (w : Tensor K 3 3) : cur ((tensRev 2 q 3).E 0 w) = QuantumWeylColourSwapLusztig.DE (q : K) ((q⁻¹ : Kˣ) : K) (cur w) := funext fun a => funext fun b => funext fun c => by
  change (tens 2 q 3).E 1 (revL K 2 3 w) (fun x => ((![a, b, c] : Fin 3 → Fin 3) x).rev) = _
  rw [tens_E, show (fun x => ((![a, b, c] : Fin 3 → Fin 3) x).rev) = ![a.rev, b.rev, c.rev] from funext fun x => by fin_cases x <;> rfl, vec_eq,
    raiseEnd_snoc, raiseEnd_snoc, raiseEnd_snoc, raise_zero]
  simp only [QuantumGL.slice, ← vec_eq, revL_apply, QuantumWeylColourSwapLusztig.DE, cur_apply, QuantumGL.kap, kdr]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [rev_vec, mul_add, mul_assoc]

theorem cur_F (w : Tensor K 3 3) : cur ((tensRev 2 q 3).F 0 w) = QuantumWeylColourSwapLusztig.DF (q : K) ((q⁻¹ : Kˣ) : K) (cur w) := funext fun a => funext fun b => funext fun c => by
  change (tens 2 q 3).F 1 (revL K 2 3 w) (fun x => ((![a, b, c] : Fin 3 → Fin 3) x).rev) = _
  rw [tens_F, LinearMap.smul_apply, Pi.smul_apply, Module.End.mul_apply,
    show (fun x => ((![a, b, c] : Fin 3 → Fin 3) x).rev) = ![a.rev, b.rev, c.rev] from funext fun x => by fin_cases x <;> rfl, vec_eq,
    lowerEnd_snoc, lowerEnd_snoc, lowerEnd_snoc, lower_zero]
  simp only [QuantumGL.slice, ← vec_eq, tens_Kz, revL_apply, QuantumWeylColourSwapLusztig.DF, cur_apply, QuantumGL.kap, kdi]
  simp only [rev_vec, Fin.rev_rev, zpow_wt]
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  generalize ((q⁻¹ : Kˣ) : K) = qi at hq
  have h1 : ∀ x, (q : K) * (qi * x) = x := fun x => by rw [← mul_assoc, hq, one_mul]
  have h2 : ∀ x, qi * ((q : K) * x) = x := fun x => by rw [← mul_assoc, mul_comm qi, hq, one_mul]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [kdi, mul_add, mul_assoc, h1, h2, add_assoc]

/-- The divided powers of `E₀` on three factors: the tables of the paper. -/
def tE (q qi : K) : ℕ → T3 K → T3 K
  | 0 => id
  | 1 => QuantumWeylColourSwapLusztig.DE q qi
  | 2 => dE2 q qi
  | 3 => dE3 q qi
  | _ => 0

/-- The divided powers of `F₀` on three factors: the tables of the paper. -/
def tF (q qi : K) : ℕ → T3 K → T3 K
  | 0 => id
  | 1 => QuantumWeylColourSwapLusztig.DF q qi
  | 2 => dF2 q qi
  | 3 => dF3 q qi
  | _ => 0

theorem qfact_two (q qi : K) : qfactOf q qi 2 = q + qi := by
  simp [qfactOf, qintOf, Finset.prod_range_succ, Finset.sum_range_succ, add_comm]

theorem qfact_three (q qi : K) (hq : q * qi = 1) : qfactOf q qi 3 = (q + qi) * (q ^ 2 + 1 + qi ^ 2) := by
  rw [qfactOf_succ, qfact_two]
  simp only [qintOf, Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  linear_combination (q + qi) * hq

variable {q}

theorem cur_divPow {X : Module.End K (Tensor K 3 3)} {D : T3 K → T3 K} (hX : ∀ w, cur (X w) = D (cur w)) {t : ℕ → T3 K → T3 K} {q qi : K}
    (hq : q * qi = 1) (h2 : IsUnit (q + qi)) (h3 : IsUnit (q ^ 2 + 1 + qi ^ 2)) (t0 : t 0 = id) (t1 : t 1 = D) (t2 : ∀ w, (q + qi) • t 2 w = D (D w))
    (t3 : ∀ w, ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) • t 3 w = D (D (D w))) (ht : ∀ n, t (n + 4) = 0) (hD : ∀ w, D (D (D (D w))) = 0) (w : Tensor K 3 3) :
    ∀ n, cur (divPow q qi X n w) = t n (cur w)
  | 0 => by simp [divPow, qfactOf, t0]
  | 1 => by simp [divPow, qfactOf, t1, hX]
  | 2 => by
      rw [divPow, LinearMap.smul_apply, map_smul, qfact_two, show (X ^ 2) w = X (X w) from rfl, hX, hX, ← t2, smul_smul, Ring.inverse_mul_cancel _ h2, one_smul]
  | 3 => by
      rw [divPow, LinearMap.smul_apply, map_smul, qfact_three _ _ hq, show (X ^ 3) w = X (X (X w)) from rfl, hX, hX, hX, ← t3, smul_smul,
        Ring.inverse_mul_cancel _ (h2.mul h3), one_smul]
  | n + 4 => by
      have h : (X ^ 4) w = 0 := cur.injective (by
        rw [show (X ^ 4) w = X (X (X (X w))) from rfl, hX, hX, hX, hX, hD, map_zero])
      rw [divPow, LinearMap.smul_apply, pow_add, Module.End.mul_apply, h, map_zero, smul_zero, map_zero, ht, Pi.zero_apply]

theorem coeff (q qi : K) (hq : q * qi = 1) (j m : ℕ) : (-q) ^ j * qi ^ m = if m ≤ j then (-1) ^ j * q ^ (j - m) else (-1) ^ j * qi ^ (m - j) := by
  have h : ∀ n, q ^ n * qi ^ n = 1 := fun n => by rw [← mul_pow, hq, one_pow]
  rw [neg_pow]
  split_ifs with hm
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    rw [Nat.add_sub_cancel_left]
    linear_combination (-1) ^ (m + k) * q ^ k * h m
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (not_le.1 hm).le
    rw [Nat.add_sub_cancel_left]
    linear_combination (-1) ^ j * qi ^ k * h j

/-- Lusztig's sum in the tables. -/
theorem cur_wop {E F : Module.End K (Tensor K 3 3)} {q qi : K} (hE : ∀ n w, cur (divPow q qi E n w) = tE q qi n (cur w))
    (hF : ∀ n w, cur (divPow q qi F n w) = tF q qi n (cur w)) (n : ℤ) (w : Tensor K 3 3) :
    cur (wop q qi E F 4 n w) = ∑ i ∈ Finset.range 4, ∑ k ∈ Finset.range 4, if 0 ≤ (i : ℤ) + k + n then
      ((-q) ^ ((i : ℤ) + k + n).toNat * qi ^ (i * k)) • tE q qi i (tF q qi ((i : ℤ) + k + n).toNat (tE q qi k (cur w))) else 0 := by
  rw [wop, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  split_ifs
  · rw [LinearMap.smul_apply, map_smul, Module.End.mul_apply, Module.End.mul_apply, hE, hF, hE]
  · rw [LinearMap.zero_apply, map_zero]

end QOU.Braiding.ColourSwapModule
