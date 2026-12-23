import MathlibExt.KashaevJones.KashaevSums
import MathlibExt.KashaevJones.JonesEnhanced

/-!
# The mixed form of Proposition 4.2 of Murakami–Murakami

Let `r` be a root of `Φ_{4N}`, `s = r²`, `q = r⁴`, `N` invertible. `four z` is the Fourier operator
`e_a ↦ ∑_x q^{z a x} e_x`, and `D = wt (1 - N)` is diagonal.

* `fourU`: `P = N⁻¹ four (-1)`, with inverse `four 1`.
* `mixed_op`: `(1 ⊗ four 1) R_K (four (-1) ⊗ 1) = s^{-(N+1)(N-3)/2} (four (-1) ⊗ D) R_J (1 ⊗ D⁻¹ four 1)`. The matrix entries
  of the two sides are the sums compared in `mixed_entry`.

-- Ref: [murakami-murakami2001] Proposition 4.2, Lemma 4.7
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset
open Finsupp (single linearCombination linearCombination_single smul_single)

variable {R : Type*} [CommRing R]

/-! ### Matrix entries -/

theorem op_apply {J : Type*} [Fintype J] (f : Op R J) (v : J →₀ R) (j : J) : f v j = ∑ x, v x * f (single x 1) j := by
  conv_lhs => rw [← Finsupp.sum_single v]
  rw [map_finsuppSum, Finsupp.sum_fintype _ _ (by simp), Finsupp.finset_sum_apply]
  refine sum_congr rfl fun x _ => ?_
  rw [show single x (v x) = v x • single x (1 : R) by rw [smul_single, smul_eq_mul, mul_one], map_smul,
    Finsupp.smul_apply, smul_eq_mul]

theorem ampR_apply {J K : Type*} [DecidableEq J] [DecidableEq K] [Fintype K] (g : Op R K) (v : J × K →₀ R) (c : J) (j : K) :
    ampR g v (c, j) = ∑ d, v (c, d) * g (single d 1) j := by
  have h : ∀ (a c : J) (u : K →₀ R) (j : K), Finsupp.mapDomain (fun x => (a, x)) u (c, j) = single a (u j) c := by
    intro a c u j
    induction u using Finsupp.induction_linear with
    | zero => simp
    | add u w hu hw => rw [Finsupp.mapDomain_add, Finsupp.add_apply, hu, hw, Finsupp.add_apply, Finsupp.single_add,
        Finsupp.add_apply]
    | single x t =>
      rw [Finsupp.mapDomain_single, Finsupp.single_apply, Finsupp.single_apply, Finsupp.single_apply]
      by_cases h1 : a = c <;> by_cases h2 : x = j <;> simp [h1, h2]
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u w hu hw => rw [map_add, Finsupp.add_apply, hu, hw, ← sum_add_distrib]; simp [add_mul]
  | single p t =>
    obtain ⟨a, x⟩ := p
    rw [show single (a, x) t = t • single (a, x) (1 : R) by rw [smul_single, smul_eq_mul, mul_one], map_smul, ampR_single,
      Finsupp.smul_apply, h, sum_eq_single x]
    · by_cases h1 : a = c <;> simp [h1]
    · intro d _ hd; simp [Ne.symm hd]
    · simp

theorem tp_apply {J K : Type*} [DecidableEq J] [DecidableEq K] (u : J →₀ R) (v : K →₀ R) (c : J) (j : K) : tp u v (c, j) = u c * v j := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add u w hu hw => rw [map_add, LinearMap.add_apply, Finsupp.add_apply, hu, hw, Finsupp.add_apply, add_mul]
  | single a x =>
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add u w hu hw => rw [map_add, Finsupp.add_apply, hu, hw, Finsupp.add_apply, mul_add]
    | single b y =>
      rw [tp_single, Finsupp.single_apply, Finsupp.single_apply, Finsupp.single_apply]
      by_cases h1 : a = c <;> by_cases h2 : b = j <;> simp [h1, h2]

theorem e_apply (N k : ℕ) (j : Fin N) : e R N k j = if k = j then 1 else 0 := by
  by_cases h : k < N
  · rw [e, dif_pos h, Finsupp.single_apply]; simp [Fin.ext_iff]
  · rw [e_ge N (by omega), if_neg (by omega)]; rfl

/-! ### The Fourier operators -/

variable (r : Rˣ) (N : ℕ)

/-- `e_a ↦ ∑_x q^{z a x} e_x`. -/
noncomputable def four (z : ℤ) : Op R (Fin N) :=
  linearCombination R fun a => ∑ x : Fin N, single x (zp r (4 * z * (a : ℕ) * (x : ℕ)))

theorem four_apply (z : ℤ) (a x : Fin N) : four r N z (single a 1) x = zp r (4 * z * (a : ℕ) * (x : ℕ)) := by
  rw [four, linearCombination_single, one_smul, Finsupp.finset_sum_apply, sum_eq_single x]
  · simp
  · intro y _ hy; simp [hy]
  · simp

theorem kashaevOp_apply [Invertible (N : R)] (a b c d : Fin N) :
    kashaevOp r N (single (a, b) 1) (c, d) = kashaevCoef r N (a : ℕ) (b : ℕ) (c : ℕ) (d : ℕ) := by
  rw [kashaevOp, linearCombination_single, one_smul, Finsupp.finset_sum_apply, sum_eq_single c]
  · rw [Finsupp.finset_sum_apply, sum_eq_single d]
    · simp
    · intro y _ hy; simp [hy]
    · simp
  · intro y _ hy
    rw [Finsupp.finset_sum_apply]
    exact sum_eq_zero fun x _ => by simp [hy]
  · simp

variable {r N} [NeZero N] (hr : (cyclotomic (4 * N) R).IsRoot (r : R))

include hr in
theorem four_mul (z : ℤ) (hz : z = 1 ∨ z = -1) : four r N z * four r N (-z) = (N : R) • 1 := by
  refine op_ext fun a => ?_
  ext x
  rw [Module.End.mul_apply, op_apply]
  simp only [four_apply]
  have h1 : ∀ y : Fin N, zp r (4 * -z * (a : ℕ) * (y : ℕ)) * zp r (4 * z * (y : ℕ) * (x : ℕ)) =
      zp r (4 * (z * ((x : ℕ) - (a : ℕ))) * (y : ℕ)) := fun y => by rw [← zp_add]; congr 1; ring
  rw [sum_congr rfl fun y _ => h1 y, Fin.sum_univ_eq_sum_range (fun y : ℕ => zp r (4 * (z * ((x : ℕ) - (a : ℕ))) * (y : ℤ)))]
  rw [LinearMap.smul_apply, Finsupp.smul_apply, Module.End.one_apply, smul_eq_mul, Finsupp.single_apply]
  by_cases h : a = x
  · subst h; simp [zp_zero]
  · rw [if_neg h, mul_zero]
    refine sum_eq_zero_of_ne hr ?_
    intro h2
    have h3 : (N : ℤ) ∣ (x : ℕ) - (a : ℕ) := by
      rcases hz with rfl | rfl
      · simpa using h2
      · rw [neg_one_mul] at h2; exact (dvd_neg.mp h2)
    have h4 := Int.eq_zero_of_abs_lt_dvd h3 (by rw [abs_lt]; omega)
    exact h (Fin.ext (by omega))

variable [Invertible (N : R)]

/-- `P = N⁻¹ four (-1)`, with inverse `four 1`. -/
noncomputable def fourU : (Op R (Fin N))ˣ where
  val := ⅟(N : R) • four r N (-1)
  inv := four r N 1
  val_inv := by
    have h := four_mul hr (-1) (Or.inr rfl)
    rw [neg_neg] at h
    rw [smul_mul_assoc, h, smul_smul, invOf_mul_self, one_smul]
  inv_val := by rw [mul_smul_comm, four_mul hr 1 (Or.inl rfl), smul_smul, invOf_mul_self, one_smul]

include hr in
/-- The entries of both sides of the mixed form of Proposition 4.2. -/
theorem mixed_op : ampR (four r N 1) * kashaevOp r N * ampL (four r N (-1)) =
    zp r (-((N + 1) * (N - 3))) • (ampL (four r N (-1)) * ampR (wt r N (1 - N)) * jonesOp r N *
      (ampR (wt r N (N - 1)) * ampR (four r N 1))) := by
  refine op_ext fun ⟨k, b⟩ => ?_
  ext ⟨c, j⟩
  have hN := NeZero.pos N
  -- the left side
  have hL : (ampR (four r N 1) * kashaevOp r N * ampL (four r N (-1)) : Op R (Fin N × Fin N)) (single (k, b) 1) (c, j) =
      ∑ a ∈ range N, ∑ d ∈ range N, zp r (-4 * (k : ℕ) * a + 4 * d * (j : ℕ)) *
        kashaevCoef r N a (b : ℕ) (c : ℕ) d := by
    rw [mul_assoc, Module.End.mul_apply, ampR_apply, Module.End.mul_apply]
    have h1 : ∀ d : Fin N, kashaevOp r N (ampL (four r N (-1)) (single (k, b) 1)) (c, d) =
        ∑ a : Fin N, zp r (4 * -1 * (k : ℕ) * (a : ℕ)) * kashaevCoef r N (a : ℕ) (b : ℕ) (c : ℕ) (d : ℕ) := by
      intro d
      rw [op_apply, Fintype.sum_prod_type]
      refine sum_congr rfl fun a _ => ?_
      have h2 : single (k, b) (1 : R) = tp (single k 1) (single b 1) := by rw [tp_single, mul_one]
      rw [h2, ampL_tp, sum_eq_single b]
      · rw [tp_apply, four_apply, kashaevOp_apply, Finsupp.single_eq_same, mul_one]
      · intro y _ hy; rw [tp_apply, Finsupp.single_apply, if_neg (Ne.symm hy), mul_zero, zero_mul]
      · simp
    simp only [h1, four_apply, sum_mul]
    rw [sum_comm, ← Fin.sum_univ_eq_sum_range (fun a : ℕ => ∑ d ∈ range N, zp r (-4 * (k : ℕ) * a + 4 * d * (j : ℕ)) *
        kashaevCoef r N a (b : ℕ) (c : ℕ) d)]
    refine sum_congr rfl fun a _ => ?_
    rw [← Fin.sum_univ_eq_sum_range (fun d : ℕ => zp r (-4 * (k : ℕ) * (a : ℕ) + 4 * d * (j : ℕ)) *
        kashaevCoef r N (a : ℕ) (b : ℕ) (c : ℕ) d)]
    refine sum_congr rfl fun d _ => ?_
    rw [mul_right_comm, ← zp_add]
    congr 2
  -- the right side
  have hR : (ampL (four r N (-1)) * ampR (wt r N (1 - N)) * jonesOp r N *
        (ampR (wt r N (N - 1)) * ampR (four r N 1)) : Op R (Fin N × Fin N)) (single (k, b) 1) (c, j) =
      ∑ l ∈ range N, ∑ n ∈ range N, if (k : ℕ) + n = j ∧ n ≤ l then
        zp r (4 * (b : ℕ) * l - 4 * (c : ℕ) * ((l : ℤ) - n) + 2 * (N - 1) * ((l : ℤ) - n - (k : ℕ))) *
          jc r N k l n else 0 := by
    have h2 : single (k, b) (1 : R) = tp (e R N k) (single b 1) := by rw [e_fin, tp_single, mul_one]
    have h3 : four r N 1 (single b 1) = ∑ l : Fin N, zp r (4 * (b : ℕ) * (l : ℕ)) • e R N l := by
      rw [four, linearCombination_single, one_smul]
      refine sum_congr rfl fun l _ => ?_
      rw [e_fin, smul_single, smul_eq_mul, mul_one, mul_one]
    rw [Module.End.mul_apply, Module.End.mul_apply, h2, Module.End.mul_apply (ampR _), ampR_tp, h3, ampR_tp]
    simp only [map_sum]
    rw [Finsupp.finset_sum_apply, ← Fin.sum_univ_eq_sum_range (fun l : ℕ => ∑ n ∈ range N, if (k : ℕ) + n = j ∧ n ≤ l then
        zp r (4 * (b : ℕ) * l - 4 * (c : ℕ) * ((l : ℤ) - n) + 2 * (N - 1) * ((l : ℤ) - n - (k : ℕ))) *
          jc r N k l n else 0)]
    refine sum_congr rfl fun l _ => ?_
    simp only [map_smul, wt_e]
    rw [Module.End.mul_apply, jonesOp_tp r N l.2 l.2, map_sum, map_sum, Finsupp.smul_apply, Finsupp.smul_apply,
      Finsupp.finset_sum_apply, smul_eq_mul, smul_eq_mul, mul_sum, mul_sum]
    refine sum_congr rfl fun n _ => ?_
    rw [map_smul, map_smul, ampR_tp, wt_e, map_smul, map_smul, ampL_tp, Finsupp.smul_apply, Finsupp.smul_apply,
      tp_apply, e_apply, smul_eq_mul, smul_eq_mul]
    by_cases h4 : (k : ℕ) + n = j
    swap
    · rw [if_neg h4, if_neg (fun h => h4 h.1)]; ring
    by_cases h5 : n ≤ l
    swap
    · rw [jc_eq_zero r N (by omega)]
      simp only [zero_mul, mul_zero, ite_self]
    rw [if_pos h4, if_pos ⟨h4, h5⟩, show (l : ℕ) - n = ((⟨l - n, by omega⟩ : Fin N) : ℕ) from rfl, e_fin, four_apply]
    have h6 : zp r (4 * (b : ℕ) * (l : ℕ)) * (zp r ((N - 1) * wx N l) * (zp r ((1 - N) * wx N ((k : ℕ) + n)) *
          zp r (4 * -1 * ((l - n : ℕ) : ℤ) * (c : ℕ)))) =
        zp r (4 * (b : ℕ) * (l : ℕ) - 4 * (c : ℕ) * (((l : ℕ) : ℤ) - n) +
          2 * (N - 1) * (((l : ℕ) : ℤ) - n - (k : ℕ))) := by
      simp only [← zp_add]
      congr 1; simp only [wx]; push_cast [h5]; ring
    rw [← h6]
    ring
  rw [LinearMap.smul_apply, Finsupp.smul_apply, hL, hR, smul_eq_mul]
  -- `b = c + g + 1 + N z`
  obtain ⟨g, z, hg, hb⟩ : ∃ (g : ℕ) (z : ℤ), g < N ∧ ((b : ℕ) : ℤ) = (c : ℕ) + g + 1 + N * z := by
    have h0 : (0 : ℤ) < N := by exact_mod_cast hN
    refine ⟨(((b : ℕ) - (c : ℕ) - 1 : ℤ) % N).toNat, ((b : ℕ) - (c : ℕ) - 1 : ℤ) / N, ?_, ?_⟩
    · have := Int.emod_lt_of_pos ((b : ℕ) - (c : ℕ) - 1 : ℤ) h0; omega
    · rw [Int.toNat_of_nonneg (Int.emod_nonneg _ h0.ne')]
      linarith [Int.emod_add_mul_ediv ((b : ℕ) - (c : ℕ) - 1 : ℤ) N]
  rw [hb, mixed_entry hr (c : ℕ) z (by omega : g + (N - 1 - g) + 1 = N) k.2 j.2]
  congr 1
  rw [sum_comm]
  split_ifs with h
  · symm
    rw [sum_eq_single ((j : ℕ) - k)]
    · have h1 := sum_range_add (fun l : ℕ => if (k : ℕ) + ((j : ℕ) - k) = j ∧ (j : ℕ) - k ≤ l then
        zp r (4 * ((c : ℕ) + g + 1 + N * z) * l - 4 * (c : ℕ) * ((l : ℤ) - ((j : ℕ) - k : ℕ)) +
          2 * (N - 1) * ((l : ℤ) - ((j : ℕ) - k : ℕ) - (k : ℕ))) * jc r N k l ((j : ℕ) - k) else 0)
        ((j : ℕ) - k) (N - ((j : ℕ) - k))
      rw [show (j : ℕ) - k + (N - ((j : ℕ) - k)) = N by omega] at h1
      rw [h1, sum_eq_zero, zero_add]
      · refine sum_congr rfl fun i _ => ?_
        rw [if_pos ⟨by omega, by omega⟩, add_comm ((j : ℕ) - k) i]
        congr 2; push_cast; ring
      · intro l hl
        rw [mem_range] at hl
        exact if_neg (by omega)
    · intro n _ hn
      exact sum_eq_zero fun l _ => if_neg (by omega)
    · intro hn; exact absurd (mem_range.mpr (by omega)) hn
  · exact (sum_eq_zero fun n _ => sum_eq_zero fun l _ => if_neg (by omega)).symm

end MathlibExt.KashaevJones
