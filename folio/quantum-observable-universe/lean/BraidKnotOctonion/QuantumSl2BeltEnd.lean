import BraidKnotOctonion.QuantumSl2HighestWeightEnd
import MathlibExt.RangeEqIco

/-!
# The twist and the belt, over a commutative ring

Stage G2 of the ring-first redo of van der Veen's Lemma 1 (Zheng's tangle functions) on the
`Module.End` chain.

* **The twist.** The division-free coefficients of `w_j` satisfy
  `b_j = (−1)^j b_0 Π_{i<j} κ'(j−1−i)` (`hwB_last`), so the eigenvalue of `Ř` on `w_j`
  (`rCheck_hwV`) is `λ_j = (−1)^j s^{wt j · wt 0} Π_{i<j} κ'(j−1−i)` once `b_0 = [m]⋯[m−j+1]` is
  a unit (`rCheck_hwV_eig`). As `Ř` commutes with `Δ(F)`, the same holds on every `Δ(F)^i w_j`
  (`rCheck_dF_pow_hwV`), and the monodromy `Ř²` acts there by `λ_j²` (`mono_dF_pow_hwV`).
* **The belt.** The right partial quantum trace of the monodromy is the scalar
  `β = Σ_i s^{2(m+1) wt i}` (`belt_kink`): it is an intertwiner of `V`, hence a scalar, read off
  at `v_0`, where only the top column of `Ř` and the grade of `Ř (v_i ⊗ v_0)` enter.
  Its value is `[(m+1)²]/[m+1]`, stated with no division as `[m+1] β = [(m+1)²]`
  (`belt_value`, by telescoping).

## Base ring (§7c)

`[CommRing R]`, `s * si = 1`, `s² − si²` and `[2m]!` units, as in the rest of the End chain.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, proof of Lemma 1
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section Last

variable (q qi : R) (m : ℕ)

/-- `b_j = (−1)^j b_0 Π_{i<j} κ'(j−1−i)`: the `[m−i]` factors of `b_0` reappear reflected. -/
theorem hwB_last (j : ℕ) (hj : j ≤ m) :
    hwB q qi m j j = (-1) ^ j * hwB q qi m j 0 * ∏ i ∈ Finset.range j, kapInv q qi m (j - 1 - i) := by
  have hr : ∏ i ∈ Finset.range j, qintOf q qi (m - j + i + 1)
      = ∏ i ∈ Finset.Ico 0 j, qintOf q qi (m - i) := by
    rw [← Finset.range_eq_Ico_fun, ← Finset.prod_range_reflect (fun i => qintOf q qi (m - i)) j]
    refine Finset.prod_congr rfl fun i hi => ?_
    have := Finset.mem_range.mp hi
    congr 1; omega
  simp only [hwB, Finset.Ico_self, Finset.prod_empty, mul_one, pow_zero, Finset.range_zero,
    one_mul, hr]

theorem isUnit_hwB_zero (j : ℕ) (hint : ∀ p < j, IsUnit (qintOf q qi (m - p))) :
    IsUnit (hwB q qi m j 0) := by
  simp only [hwB, pow_zero, Finset.range_zero, Finset.prod_empty, one_mul]
  exact IsUnit.prod_iff.mpr fun p hp => hint p (Finset.mem_Ico.mp hp).2

end Last

section Twist

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- The eigenvalue `λ_j = (−1)^j s^{wt j · wt 0} Π_{i<j} κ'(j−1−i)` of `Ř` on `w_j`. -/
noncomputable def twEig (j : ℕ) : R :=
  (-1) ^ j * zpowOf s si hsi (wt m j * wt m 0)
    * ∏ i ∈ Finset.range j, kapInv (s ^ 2) (si ^ 2) m (j - 1 - i)

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

theorem hint_hw (j : ℕ) (hj : j ≤ m) : ∀ p < j, IsUnit (qintOf (s ^ 2) (si ^ 2) (m - p)) :=
  fun p hp => by
    have := hF_of_hfact m hu hfact (m - p - 1) (by omega)
    rwa [show m - p - 1 + 1 = m - p by omega] at this

/-- **`Ř w_j = λ_j w_j`.** -/
theorem rCheck_hwV_eig (j : ℕ) (hj : j ≤ m) :
    Ř (hwV (s ^ 2) (si ^ 2) m j) = twEig hsi m j • hwV (s ^ 2) (si ^ 2) m j := by
  have h := rCheck_hwV hsi m hu hfact j hj
  rw [hwB_last _ _ m j hj] at h
  refine ((isUnit_hwB_zero _ _ m j (hint_hw m hu hfact j hj)).smul_left_cancel).mp ?_
  rw [h, smul_smul, twEig]
  congr 1
  ring

/-- `Ř` commutes with `Δ(F)`. -/
theorem rCheck_dF : Ř * dF (s ^ 2) (si ^ 2) m = dF (s ^ 2) (si ^ 2) m * Ř := by
  have h := (rCheck_hom m hsi hu (hint_of_hfact m hu hfact)).1
  rw [fkVV_F] at h
  exact h

/-- **The twist on the string `Δ(F)^i w_j`**: `Ř` acts by `λ_j`. -/
theorem rCheck_dF_pow_hwV (j i : ℕ) (hj : j ≤ m) :
    Ř ((dF (s ^ 2) (si ^ 2) m ^ i) (hwV (s ^ 2) (si ^ 2) m j))
      = twEig hsi m j • (dF (s ^ 2) (si ^ 2) m ^ i) (hwV (s ^ 2) (si ^ 2) m j) := by
  rw [← Module.End.mul_apply, ((Commute.pow_right (rCheck_dF hsi m hu hfact) i).eq),
    Module.End.mul_apply, rCheck_hwV_eig hsi m hu hfact j hj, LinearMap.map_smul]

/-- **The monodromy `Ř²` on `Δ(F)^i w_j`** acts by `λ_j²`. -/
theorem mono_dF_pow_hwV (j i : ℕ) (hj : j ≤ m) :
    (Ř * Ř) ((dF (s ^ 2) (si ^ 2) m ^ i) (hwV (s ^ 2) (si ^ 2) m j))
      = twEig hsi m j ^ 2 • (dF (s ^ 2) (si ^ 2) m ^ i) (hwV (s ^ 2) (si ^ 2) m j) := by
  rw [Module.End.mul_apply, rCheck_dF_pow_hwV hsi m hu hfact j i hj, LinearMap.map_smul,
    rCheck_dF_pow_hwV hsi m hu hfact j i hj, smul_smul, ← sq]

end Twist

section Belt

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

theorem crd_fin (y : V R m ⊗[R] V R m) (a b : Fin (m + 1)) :
    crd m y a b = (tbasis m m).repr y (a, b) := by
  unfold crd; rw [dif_pos ⟨Nat.lt_succ_iff.mp a.isLt, Nat.lt_succ_iff.mp b.isLt⟩]

/-- The column of `Ř` at `v_i ⊗ v_0` meets the row `(x, i)` only at `x = 0`. -/
theorem crd_rCheck_vbk0 (x i : Fin (m + 1)) :
    crd m (Ř (vb m i ⊗ₜ vb m 0)) x i
      = if x = 0 then zpowOf s si hsi (wt m i * wt m 0) else 0 := by
  have e : (vb m i ⊗ₜ vb m 0 : V R m ⊗[R] V R m) = vbN m i ⊗ₜ vbN m 0 := by
    rw [vbN_of_le m (Nat.lt_succ_iff.mp i.isLt), vbN_of_le m (Nat.zero_le m)]; rfl
  obtain ⟨c, hc⟩ := InG_rCheck hsi m (InG_of_eq m (Nat.add_zero (i : ℕ)) (InG_tmul m i 0))
  have h0 := crd_rCheck hsi m (vbN m i ⊗ₜ vbN m 0) i
  rw [crd_vbN m i 0 i 0 (Nat.lt_succ_iff.mp i.isLt) (Nat.zero_le m), if_pos ⟨rfl, rfl⟩, mul_one,
    hc, crd_gv m c i (Nat.lt_succ_iff.mp i.isLt), if_pos (Nat.zero_add _)] at h0
  rw [e, hc, crd_gv m c i (Nat.lt_succ_iff.mp i.isLt)]
  by_cases hx : x = 0
  · subst hx; rw [if_pos (by simp), if_pos rfl]; exact h0
  · rw [if_neg (fun h => hx (Fin.ext (by rw [Fin.val_zero]; omega))), if_neg hx]

theorem ent_mono_col0 (x i : Fin (m + 1)) :
    ent (Ř * Ř) (x, i) (0, i)
      = if x = 0 then zpowOf s si hsi (wt m 0 * wt m i) * zpowOf s si hsi (wt m i * wt m 0) else 0 := by
  unfold ent
  rw [tbasis_apply, Module.End.mul_apply, rCheck_vb0, LinearMap.map_smul, LinearEquiv.map_smul,
    Finsupp.smul_apply, smul_eq_mul, ← crd_fin, crd_rCheck_vbk0]
  split_ifs <;> simp

/-- The belt value `β = Σ_i s^{2(m+1) wt i}`. -/
noncomputable def beltVal : R := ∑ i : Fin (m + 1), zpowOf s si hsi (2 * (((m : ℤ) + 1) * wt m i))

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The belt**: the right partial quantum trace of the monodromy `Ř²` is the scalar `β`,
`Σ_i (Ř²)_{(x,i),(y,i)} K_i = β δ_{xy}`. -/
theorem belt_kink (x y : Fin (m + 1)) :
    ∑ i, ent (Ř * Ř) (x, i) (y, i) * zpowOf s si hsi (2 * wt m i)
      = beltVal hsi m * if x = y then 1 else 0 := by
  have hR := (isUnit_twist_hom hsi m hu hfact).1
  have hP := trR_hom hsi m (hm_of_hfact m hu hfact) (Z := Ř * Ř) (hR.comp hR)
  refine sum_eq_of_neg_one_pow m hu hfact ?_
  rw [← trR_vb' hsi m hu hfact]
  refine apply_vb_of_hom hsi m hu (hF_of_hfact m hu hfact) hP 0 _ (fun x => ?_) x y
  rw [trR_vb' hsi m hu hfact]
  by_cases hx : x = 0
  · subst hx
    rw [if_pos rfl, mul_one, beltVal]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [ent_mono_col0, if_pos rfl, ← zpowOf_add, ← zpowOf_add]
    congr 1
    unfold wt; push_cast; ring
  · simp [ent_mono_col0, hx]

end Belt

section BeltValue

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

theorem sq_pow_zpowOf (k : ℕ) : (s ^ 2) ^ k = zpowOf s si hsi (2 * (k : ℤ)) := by
  rw [← pow_mul, ← zpowOf_natCast s si hsi]; push_cast; rfl

theorem sqi_pow_zpowOf (k : ℕ) : (si ^ 2) ^ k = zpowOf s si hsi (-(2 * (k : ℤ))) := by
  rw [← pow_mul, ← zpowOf_neg_natCast s si hsi]; push_cast; rfl

/-- The telescoping identity `(x − x⁻¹) Σ_{i ≤ m} x^{m−2i} = x^{m+1} − x^{−(m+1)}`,
`x = s^{2(m+1)}`. -/
theorem belt_telescope :
    (zpowOf s si hsi (2 * ((m : ℤ) + 1)) - zpowOf s si hsi (-(2 * ((m : ℤ) + 1)))) * beltVal hsi m
      = zpowOf s si hsi (2 * (((m : ℤ) + 1) * ((m : ℤ) + 1)))
        - zpowOf s si hsi (-(2 * (((m : ℤ) + 1) * ((m : ℤ) + 1)))) := by
  set f : ℕ → R := fun i => zpowOf s si hsi (2 * (((m : ℤ) + 1) * ((m : ℤ) - 2 * i + 1)))
  have key : ∀ i ∈ Finset.range (m + 1),
      (zpowOf s si hsi (2 * ((m : ℤ) + 1)) - zpowOf s si hsi (-(2 * ((m : ℤ) + 1))))
        * zpowOf s si hsi (2 * (((m : ℤ) + 1) * wt m i)) = f i - f (i + 1) := by
    intro i _
    simp only [f, sub_mul, ← zpowOf_add]
    congr 2 <;> (unfold wt; push_cast; ring)
  rw [beltVal, Fin.sum_univ_eq_sum_range (fun i => zpowOf s si hsi (2 * (((m : ℤ) + 1) * wt m i))),
    Finset.mul_sum, Finset.sum_congr rfl key, Finset.sum_range_sub']
  simp only [f]
  congr 2
  push_cast
  ring

/-- **The belt value** `[m+1] β = [(m+1)²]`: the belt is `[(m+1)²]/[m+1]`, with no division. -/
theorem belt_value (hu : IsUnit (s ^ 2 - si ^ 2)) :
    qintOf (s ^ 2) (si ^ 2) (m + 1) * beltVal hsi m = qintOf (s ^ 2) (si ^ 2) ((m + 1) * (m + 1)) := by
  refine (hu.mul_left_inj).mp ?_
  rw [qintOf_mul_sub, mul_right_comm, qintOf_mul_sub, sq_pow_zpowOf hsi, sqi_pow_zpowOf hsi,
    sq_pow_zpowOf hsi, sqi_pow_zpowOf hsi]
  push_cast
  exact belt_telescope hsi m

end BeltValue

end QOU.Mass.QuantumSl2.Alg
