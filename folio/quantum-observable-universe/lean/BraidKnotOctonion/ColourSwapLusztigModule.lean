import BraidKnotOctonion.ColourSwapModule

/-!
# The explicit colour swap is Lusztig's operator of the quantum-group module

`tensRev 2 q 3` is the action of `U_q(𝔰𝔩₃)` on `(K³)^{⊗3}` that commutes with the braidings of the paper. `Tw q` is the explicit table of the colour swap `0 ↔ 1`.

* **`cur_lusztigT`**: in coordinates, Lusztig's operator `T₀` of `tensRev 2 q 3` is `Tw q`. The divided powers need `[2]_q` and `[3]_q` invertible.
* `cur_braid_zero`, `cur_braid_one`: in coordinates, the braidings that commute with this action are `Ř₁₂` and `Ř₂₃` of the paper.

*Proof.* On a vector of weight `n` for the simple root `0 ↔ 1`, Lusztig's operator is the sum of `(−q)^j q^{−ik} E^{(i)} F^{(j)} E^{(k)}` over `j = i + k + n`. The
divided powers are the tables `dE2`, `dE3`, `dF2`, `dF3` (`cur_divPow`), and the fourth powers vanish. So the sum is the list `lusztigWn` of the paper
(`tabWm3`, …, `tabW3`). On the weight `n` that list is the table `Tw` (`Tw_eq_lusztigWm3`, …, `Tw_eq_lusztigW3`). ∎

Base ring: any commutative ring in which `[2]_q` and `[3]_q` are invertible.
-/

set_option autoImplicit false

namespace QOU.Braiding.ColourSwapModule

open QOU.Mass.QuantumSl2 QuantumWeight QuantumWeight.QWt QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open QOU.Braiding.JimboGl3Singlet QOU.Braiding.QuantumWeylColourSwap QOU.Braiding.QuantumWeylColourSwapLusztig

variable {K : Type*} [CommRing K]

theorem tE_zero (q qi : K) : ∀ n, tE q qi n 0 = 0
  | 0 => rfl
  | 1 => by funext a b c; simp [tE, QuantumWeylColourSwapLusztig.DE]
  | 2 => by funext a b c; simp [tE, dE2]
  | 3 => by funext a b c; simp [tE, dE3]
  | _ + 4 => rfl

/-- Lusztig's sum on the weight `n`, with the tables for the divided powers. -/
def tSum (q qi : K) (n : ℤ) (w : T3 K) : T3 K := ∑ i ∈ Finset.range 4, ∑ k ∈ Finset.range 4, if 0 ≤ (i : ℤ) + k + n then
  ((-q) ^ ((i : ℤ) + k + n).toNat * qi ^ (i * k)) • tE q qi i (tF q qi ((i : ℤ) + k + n).toNat (tE q qi k w)) else 0

theorem tabWm3 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (-3) w = lusztigWm3 q qi w := by
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigWm3, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, zero_add, add_assoc]

theorem tabWm2 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (-2) w = lusztigWm2 q qi w := by
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigWm2, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, zero_add, add_zero, add_assoc, Pi.zero_apply, z3, smul_zero]

theorem tabWm1 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (-1) w = lusztigWm1 q qi w := by
  have z2 : dE2 q qi 0 = 0 := tE_zero q qi 2
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigWm1, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, zero_add, add_zero, add_assoc, Pi.zero_apply, z2, z3, smul_zero]

theorem tabW0 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (0) w = lusztigW0 q qi w := by
  have z1 : QuantumWeylColourSwapLusztig.DE q qi 0 = 0 := tE_zero q qi 1
  have z2 : dE2 q qi 0 = 0 := tE_zero q qi 2
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigW0, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, add_zero, add_assoc, Pi.zero_apply, z1, z2, z3, smul_zero]

theorem tabW1 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (1) w = lusztigW1 q qi w := by
  have z1 : QuantumWeylColourSwapLusztig.DE q qi 0 = 0 := tE_zero q qi 1
  have z2 : dE2 q qi 0 = 0 := tE_zero q qi 2
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigW1, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, add_zero, add_assoc, Pi.zero_apply, z1, z2, z3, smul_zero]

theorem tabW2 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (2) w = lusztigW2 q qi w := by
  have z1 : QuantumWeylColourSwapLusztig.DE q qi 0 = 0 := tE_zero q qi 1
  have z2 : dE2 q qi 0 = 0 := tE_zero q qi 2
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigW2, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, add_zero, add_assoc, Pi.zero_apply, z1, z2, z3, smul_zero]

theorem tabW3 (q qi : K) (hq : q * qi = 1) (w : T3 K) : tSum q qi (3) w = lusztigW3 q qi w := by
  have z1 : QuantumWeylColourSwapLusztig.DE q qi 0 = 0 := tE_zero q qi 1
  have z2 : dE2 q qi 0 = 0 := tE_zero q qi 2
  have z3 : dE3 q qi 0 = 0 := tE_zero q qi 3
  simp only [tSum, Finset.sum_range_succ, Finset.sum_range_zero, zero_add]
  norm_num only [Int.toNat, coeff q qi hq, tE, tF, lusztigW3, id, Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, if_true, if_false]
  simp only [one_mul, neg_one_mul, add_zero, Pi.zero_apply, z1, z2, z3, smul_zero]

/-- `E₀⁴ = 0` on three factors. -/
theorem tensRev_E_pow (q : Kˣ) : (tensRev (A := K) 2 q 3).E 0 ^ 4 = 0 := by
  have h4 : ∀ (X : Module.End K (Tensor K 3 3)) w, (X ^ 4) w = X (X (X (X w))) := fun _ _ => rfl
  exact LinearMap.ext fun w => cur.injective (by
    rw [h4, cur_E, cur_E, cur_E, cur_E, DE_pow_four, LinearMap.zero_apply, map_zero])

theorem tensUp_P_wt (q : Kˣ) {μ : Fin 2 → ℤ} {w : Tensor K 3 3} (hw : (tensRev 2 q 3).P μ w = w) (a b c : Fin 3) (h : wt1 a + wt1 b + wt1 c ≠ μ 0) :
    cur w a b c = 0 := by
  rw [cur_apply, ← hw, tensRev_P, tensUp_P, if_neg]
  intro e
  have h1 : ∀ a b c : Fin 3, slWt (r := 2) (content ![a, b, c]) 0 = -(wt1 a + wt1 b + wt1 c) := by decide
  exact h (by rw [← neg_inj, ← h1, e, Pi.neg_apply])

/-- **Lusztig's operator `T₀` of the module is the explicit colour swap.** -/
theorem cur_lusztigT (q : Kˣ) (h2 : IsUnit ((q : K) + ((q⁻¹ : Kˣ) : K))) (h3 : IsUnit ((q : K) ^ 2 + 1 + ((q⁻¹ : Kˣ) : K) ^ 2)) (w : Tensor K 3 3) :
    cur ((tensRev 2 q 3).lusztigT 4 0 w) = Tw (q : K) (cur w) := by
  have hq : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := q.mul_inv
  have hE : ∀ n w, cur (divPow (q : K) ((q⁻¹ : Kˣ) : K) ((tensRev 2 q 3).E 0) n w) = tE (q : K) ((q⁻¹ : Kˣ) : K) n (cur w) := fun n w =>
    cur_divPow (t := tE (q : K) ((q⁻¹ : Kˣ) : K)) (cur_E q) hq h2 h3 rfl rfl (two_dE2 _ _ hq) (six_dE3 _ _ hq) (fun _ => rfl) (DE_pow_four _ _) w n
  have hF : ∀ n w, cur (divPow (q : K) ((q⁻¹ : Kˣ) : K) ((tensRev 2 q 3).F 0) n w) = tF (q : K) ((q⁻¹ : Kˣ) : K) n (cur w) := fun n w =>
    cur_divPow (t := tF (q : K) ((q⁻¹ : Kˣ) : K)) (cur_F q) hq h2 h3 rfl rfl (two_dF2 _ _ hq) (six_dF3 _ _ hq) (fun _ => rfl) (DF_pow_four _ _) w n
  have key : ∀ μ w, (tensRev 2 q 3).P μ w = w → cur ((tensRev 2 q 3).lusztigT 4 0 w) = Tw (q : K) (cur w) := fun μ w hw => by
    rw [lusztigT_weight _ _ _ hw]
    simp only [pow_one]
    rw [show cur _ = tSum (q : K) ((q⁻¹ : Kˣ) : K) (μ 0) (cur w) from cur_wop hE hF (μ 0) w]
    have hp : wproj (μ 0) (cur w) = cur w := funext fun a => funext fun b => funext fun c => by
      rw [wproj]
      split_ifs with h
      · rfl
      · exact (tensUp_P_wt q hw a b c h).symm
    by_cases hm : ∃ a b c : Fin 3, wt1 a + wt1 b + wt1 c = μ 0
    · have hr : ∀ a b c : Fin 3, wt1 a + wt1 b + wt1 c = -3 ∨ wt1 a + wt1 b + wt1 c = -2 ∨ wt1 a + wt1 b + wt1 c = -1 ∨ wt1 a + wt1 b + wt1 c = 0 ∨
          wt1 a + wt1 b + wt1 c = 1 ∨ wt1 a + wt1 b + wt1 c = 2 ∨ wt1 a + wt1 b + wt1 c = 3 := by decide
      obtain ⟨a, b, c, e⟩ := hm
      have := hr a b c
      rw [e] at this
      rw [← hp]
      rcases this with e | e | e | e | e | e | e <;> rw [e]
      · rw [tabWm3 _ _ hq, Tw_eq_lusztigWm3 _ _ hq]
      · rw [tabWm2 _ _ hq, Tw_eq_lusztigWm2 _ _ hq]
      · rw [tabWm1 _ _ hq, Tw_eq_lusztigWm1 _ _ hq]
      · rw [tabW0 _ _ hq, Tw_eq_lusztigW0 _ _ hq]
      · rw [tabW1 _ _ hq, Tw_eq_lusztigW1 _ _ hq]
      · rw [tabW2 _ _ hq, Tw_eq_lusztigW2 _ _ hq]
      · rw [tabW3 _ _ hq, Tw_eq_lusztigW3 _ _ hq]
    · have h0 : cur w = 0 := funext fun a => funext fun b => funext fun c => tensUp_P_wt q hw a b c fun e => hm ⟨a, b, c, e⟩
      have hz := tE_zero (q : K) ((q⁻¹ : Kˣ) : K)
      have hf : ∀ n, tF (q : K) ((q⁻¹ : Kˣ) : K) n 0 = 0
        | 0 => rfl
        | 1 => by funext a b c; simp [tF, QuantumWeylColourSwapLusztig.DF]
        | 2 => by funext a b c; simp [tF, dF2]
        | 3 => by funext a b c; simp [tF, dF3]
        | _ + 4 => rfl
      rw [h0, tSum]
      simp only [hz, hf, smul_zero, ite_self, Finset.sum_const_zero]
      funext a b c
      simp [Tw]
  have hs : w = ∑ μ ∈ (tensRev 2 q 3).S, (tensRev 2 q 3).P μ w := by
    rw [← LinearMap.sum_apply, (tensRev 2 q 3).P_sum, Module.End.one_apply]
  have hT : ∀ (s : Finset (Fin 2 → ℤ)) (f : (Fin 2 → ℤ) → Tensor K 3 3), (∀ μ, cur ((tensRev 2 q 3).lusztigT 4 0 (f μ)) = Tw (q : K) (cur (f μ))) →
      cur ((tensRev 2 q 3).lusztigT 4 0 (∑ μ ∈ s, f μ)) = Tw (q : K) (cur (∑ μ ∈ s, f μ)) := fun s f hf => by
    refine Finset.cons_induction_on s ?_ fun μ s hs ih => ?_
    · rw [Finset.sum_empty, map_zero, map_zero]
      funext a b c
      simp [Tw]
    · rw [Finset.sum_cons, map_add, map_add, map_add, Tw_add, hf, ih]
  rw [hs]
  refine hT _ _ fun μ => key μ _ ?_
  rw [← Module.End.mul_apply, (tensRev 2 q 3).P_mul, if_pos rfl]

/-- The first braiding in coordinates. -/
theorem cur_braid_zero (q : Kˣ) (w : Tensor K 3 3) :
    cur (revL K 2 3 (braidEnd (q : K) ((q⁻¹ : Kˣ) : K) (0 : Fin 2) (revL K 2 3 w))) = R12 (q : K) (cur w) := funext fun a => funext fun b => funext fun c => by
  have hs : (![a.rev, b.rev, c.rev] : Fin 3 → Fin 3) ∘ Equiv.swap ((0 : Fin 2).castSucc) ((0 : Fin 2).succ) = ![b.rev, a.rev, c.rev] := funext fun x => by
    fin_cases x <;> rfl
  rw [cur_apply, revL_apply, SiteRMatrix.braidEnd_apply, rev_vec, hs, revL_apply, revL_apply, rev_vec, rev_vec, R12, R, Ring.inverse_unit]
  simp only [Fin.rev_rev, cur_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp <;> ring

/-- The second braiding in coordinates. -/
theorem cur_braid_one (q : Kˣ) (w : Tensor K 3 3) :
    cur (revL K 2 3 (braidEnd (q : K) ((q⁻¹ : Kˣ) : K) (1 : Fin 2) (revL K 2 3 w))) = R23 (q : K) (cur w) := funext fun a => funext fun b => funext fun c => by
  have hs : (![a.rev, b.rev, c.rev] : Fin 3 → Fin 3) ∘ Equiv.swap ((1 : Fin 2).castSucc) ((1 : Fin 2).succ) = ![a.rev, c.rev, b.rev] := funext fun x => by
    fin_cases x <;> rfl
  rw [cur_apply, revL_apply, SiteRMatrix.braidEnd_apply, rev_vec, hs, revL_apply, revL_apply, rev_vec, rev_vec, R23, R, Ring.inverse_unit]
  simp only [Fin.rev_rev, cur_apply]
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp <;> ring

end QOU.Braiding.ColourSwapModule
