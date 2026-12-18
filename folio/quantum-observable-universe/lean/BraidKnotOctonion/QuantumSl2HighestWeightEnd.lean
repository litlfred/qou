import BraidKnotOctonion.QuantumSl2CrossingEnd

/-!
# Highest-weight vectors in `V ⊗ V`, over a commutative ring

For `j ≤ m` the vector

    w_j = Σ_{p+r=j} b_p v_p ⊗ v_r,
    b_p = (−1)^p Π_{i<p} [m−j+i+1] Π_{i<p} κ'(j−1−i) Π_{p≤i<j} [m−i],

with `κ'(r) = qi^{m−r} q^r` the `K⁻¹`-eigenvalue of `v_r`, is annihilated by
`Δ(E) = E ⊗ K + 1 ⊗ E` (`dE_hwV`). The coefficients carry no division: the usual recursion
`b_{p+1} [m−p] κ(j−1−p) = −b_p [m−j+p+1]` (`hwB_rec`) holds identically, because the
denominators `[m−i]` are kept as the tail product. `w_j` spans the highest-weight line of the
summand `V_{2(m−j)+1}` of `V ⊗ V`.

Vectors are indexed by natural numbers through `vbN m n` (`v_n` for `n ≤ m`, `0` above), so
that `E v_n = [m+1−n] v_{n−1}` and `K v_n = q^{m−n} qi^n v_n` hold for every `n`.

## Base ring (§7c)

`[CommRing R]`, `q * qi = 1`; no unit hypothesis is needed for `Δ(E) w_j = 0`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII.7
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section NatIndex

variable (q qi : R) (m : ℕ)

/-- `v_n` for `n ≤ m`, and `0` for `n > m`. -/
noncomputable def vbN (n : ℕ) : V R m := if h : n ≤ m then vb m ⟨n, by omega⟩ else 0

theorem vbN_of_le {n : ℕ} (h : n ≤ m) : vbN m n = (vb m ⟨n, by omega⟩ : V R m) := dif_pos h

theorem vbN_of_lt {n : ℕ} (h : m < n) : vbN (R := R) m n = 0 := dif_neg (by omega)

theorem irrepE_vbN (n : ℕ) :
    irrepE q qi m (vbN m (n + 1)) = qintOf q qi (m - n) • vbN m n := by
  by_cases h : n + 1 ≤ m
  · rw [vbN_of_le m h, vbN_of_le m (by omega), irrepE_vb_succ]
  · rw [vbN_of_lt m (by omega), LinearMap.map_zero]
    by_cases h' : n ≤ m
    · rw [show m - n = 0 by omega, qintOf_zero, zero_smul]
    · rw [vbN_of_lt m (by omega), smul_zero]

theorem irrepE_vbN_zero : irrepE q qi m (vbN m 0) = 0 := by
  rw [vbN_of_le m (Nat.zero_le _), irrepE_vb_zero m _ rfl]

theorem irrepKp_vbN (n : ℕ) :
    irrepKp q qi m (vbN m n) = (q ^ (m - n) * qi ^ n) • vbN m n := by
  by_cases h : n ≤ m
  · rw [vbN_of_le m h, irrepKp_vb]
  · rw [vbN_of_lt m (by omega), LinearMap.map_zero, smul_zero]

end NatIndex

/-! ### The coefficients -/

section Coef

variable (q qi : R) (m j : ℕ)

/-- The `K`-eigenvalue `κ(r) = q^{m−r} qi^r`. -/
def kap (r : ℕ) : R := q ^ (m - r) * qi ^ r

/-- The `K⁻¹`-eigenvalue `κ'(r) = qi^{m−r} q^r`. -/
def kapInv (r : ℕ) : R := qi ^ (m - r) * q ^ r

theorem kap_mul_kapInv (hqi : q * qi = 1) (r : ℕ) : kap q qi m r * kapInv q qi m r = 1 := by
  rw [kap, kapInv, show q ^ (m - r) * qi ^ r * (qi ^ (m - r) * q ^ r)
    = (q * qi) ^ (m - r) * (q * qi) ^ r by ring, hqi, one_pow, one_pow, one_mul]

/-- The division-free highest-weight coefficient `b_p` of `w_j`. -/
def hwB (p : ℕ) : R :=
  (-1) ^ p * (∏ i ∈ Finset.range p, qintOf q qi (m - j + i + 1))
    * (∏ i ∈ Finset.range p, kapInv q qi m (j - 1 - i))
    * ∏ i ∈ Finset.Ico p j, qintOf q qi (m - i)

/-- **The highest-weight recursion**, with no division. -/
theorem hwB_rec (hqi : q * qi = 1) {p : ℕ} (hp : p < j) :
    hwB q qi m j (p + 1) * qintOf q qi (m - p) * kap q qi m (j - 1 - p)
      + hwB q qi m j p * qintOf q qi (m - j + p + 1) = 0 := by
  have hk := kap_mul_kapInv q qi m hqi (j - 1 - p)
  have hI : ∏ i ∈ Finset.Ico p j, qintOf q qi (m - i)
      = qintOf q qi (m - p) * ∏ i ∈ Finset.Ico (p + 1) j, qintOf q qi (m - i) :=
    Finset.prod_eq_prod_Ico_succ_bot hp _
  simp only [hwB, Finset.prod_range_succ, pow_succ, hI]
  linear_combination (-(-1) ^ p * (∏ i ∈ Finset.range p, qintOf q qi (m - j + i + 1))
    * qintOf q qi (m - j + p + 1) * (∏ i ∈ Finset.range p, kapInv q qi m (j - 1 - i))
    * qintOf q qi (m - p) * ∏ i ∈ Finset.Ico (p + 1) j, qintOf q qi (m - i)) * hk

end Coef

/-! ### The highest-weight vector -/

section HW

variable (q qi : R) (m : ℕ)

/-- `Δ(E) = E ⊗ K + 1 ⊗ E` on `V ⊗ V`. -/
noncomputable abbrev dE : Module.End R (V R m ⊗[R] V R m) :=
  emb m m (irrepE q qi m ⊗ₜ irrepKp q qi m + 1 ⊗ₜ irrepE q qi m)

theorem dE_tmul (x y : V R m) :
    dE q qi m (x ⊗ₜ y) = irrepE q qi m x ⊗ₜ irrepKp q qi m y + x ⊗ₜ irrepE q qi m y := by
  have e : emb m m (irrepE q qi m ⊗ₜ irrepKp q qi m + (1 : Module.End R (V R m)) ⊗ₜ irrepE q qi m)
      = emb m m (irrepE q qi m ⊗ₜ irrepKp q qi m) + emb m m (1 ⊗ₜ irrepE q qi m) :=
    (emb m m).toRingHom.map_add _ _
  rw [dE, e, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

/-- A grade-`j` vector `Σ_{p ≤ j} c_p v_p ⊗ v_{j−p}` with coefficients `c`. -/
noncomputable def gv (c : ℕ → R) (j : ℕ) : V R m ⊗[R] V R m :=
  ∑ p ∈ Finset.range (j + 1), c p • (vbN m p ⊗ₜ vbN m (j - p))

/-- `Δ(E)` on a grade-`j` vector, in coefficients. -/
theorem dE_gv (c : ℕ → R) (j : ℕ) (hj : j ≤ m) :
    dE q qi m (gv m c j) = ∑ p ∈ Finset.range j,
      (c (p + 1) * qintOf q qi (m - p) * kap q qi m (j - 1 - p) + c p * qintOf q qi (m - j + p + 1))
        • (vbN m p ⊗ₜ vbN m (j - 1 - p)) := by
  unfold gv
  simp only [map_sum, LinearMap.map_smul, dE_tmul, smul_add, Finset.sum_add_distrib]
  rw [Finset.sum_range_succ', Finset.sum_range_succ]
  simp only [irrepE_vbN_zero, TensorProduct.zero_tmul, smul_zero, add_zero, Nat.sub_self,
    TensorProduct.tmul_zero]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  have hp' := Finset.mem_range.mp hp
  rw [irrepE_vbN, irrepKp_vbN, show j - (p + 1) = j - 1 - p by omega,
    show j - p = (j - 1 - p) + 1 by omega, irrepE_vbN,
    ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, TensorProduct.tmul_smul,
    smul_smul, smul_smul, smul_smul, ← add_smul, kap, show m - (j - 1 - p) = m - j + p + 1 by omega]

/-- **The highest-weight vector** `w_j = Σ_{p ≤ j} b_p v_p ⊗ v_{j−p}`. -/
noncomputable def hwV (j : ℕ) : V R m ⊗[R] V R m := gv m (hwB q qi m j) j

/-- **`Δ(E) w_j = 0`**, over any commutative ring. -/
theorem dE_hwV (hqi : q * qi = 1) (j : ℕ) (hj : j ≤ m) : dE q qi m (hwV q qi m j) = 0 := by
  rw [hwV, dE_gv q qi m _ j hj]
  refine Finset.sum_eq_zero fun p hp => ?_
  rw [hwB_rec q qi m j hqi (Finset.mem_range.mp hp), zero_smul]

end HW


/-! ### Coefficients on the weight basis, and uniqueness -/

section Unique

variable (q qi : R) (m : ℕ)

/-- The coefficient of `v_a ⊗ v_b` in `y`. -/
noncomputable def crd (y : V R m ⊗[R] V R m) (a b : ℕ) : R :=
  if h : a ≤ m ∧ b ≤ m then (tbasis m m).repr y (⟨a, by omega⟩, ⟨b, by omega⟩) else 0

theorem crd_add (y z : V R m ⊗[R] V R m) (a b : ℕ) : crd m (y + z) a b = crd m y a b + crd m z a b := by
  unfold crd; split_ifs <;> simp

theorem crd_smul (c : R) (y : V R m ⊗[R] V R m) (a b : ℕ) : crd m (c • y) a b = c * crd m y a b := by
  unfold crd; split_ifs <;> simp

theorem crd_sum {ι : Type*} (S : Finset ι) (f : ι → V R m ⊗[R] V R m) (a b : ℕ) :
    crd m (∑ i ∈ S, f i) a b = ∑ i ∈ S, crd m (f i) a b := by
  unfold crd; split_ifs <;> simp

theorem crd_vbN (p r a b : ℕ) (hp : p ≤ m) (hr : r ≤ m) :
    crd m (vbN m p ⊗ₜ vbN m r : V R m ⊗[R] V R m) a b = if a = p ∧ b = r then 1 else 0 := by
  rw [vbN_of_le m hp, vbN_of_le m hr, crd, ← tbasis_apply m m (⟨p, by omega⟩, ⟨r, by omega⟩)]
  split_ifs with h1 h2 h2
  · rw [(tbasis m m).repr_self, Finsupp.single_apply, if_pos]
    obtain ⟨rfl, rfl⟩ := h2; rfl
  · rw [(tbasis m m).repr_self, Finsupp.single_apply, if_neg]
    intro e
    apply h2
    simp only [Prod.mk.injEq, Fin.mk.injEq] at e
    exact ⟨e.1.symm, e.2.symm⟩
  · exact absurd ⟨by omega, by omega⟩ h1
  · rfl

/-- The coefficients of a grade-`j` vector. -/
theorem crd_gv (c : ℕ → R) (j : ℕ) (hj : j ≤ m) (a b : ℕ) :
    crd m (gv m c j) a b = if a + b = j then c a else 0 := by
  unfold gv
  rw [crd_sum]
  simp only [crd_smul]
  have key : ∀ p ∈ Finset.range (j + 1), c p * crd m (vbN m p ⊗ₜ vbN m (j - p)) a b
      = if p = a then (if a + b = j then c a else 0) else 0 := by
    intro p hp
    have hp' := Finset.mem_range.mp hp
    rw [crd_vbN m p (j - p) a b (by omega) (by omega)]
    by_cases hpa : p = a
    · subst hpa
      rw [if_pos rfl]
      by_cases hb : p + b = j
      · rw [if_pos ⟨rfl, by omega⟩, if_pos hb, mul_one]
      · rw [if_neg (fun h => hb (by omega)), if_neg hb, mul_zero]
    · rw [if_neg (fun h => hpa h.1.symm), if_neg hpa, mul_zero]
  rw [Finset.sum_congr rfl key, Finset.sum_ite_eq']
  split_ifs with h1 h2 h2
  · rfl
  · rfl
  · exact absurd (Finset.mem_range.mpr (by omega)) h1
  · rfl

theorem smul_gv (a : R) (c : ℕ → R) (j : ℕ) : a • gv m c j = gv m (fun p => a * c p) j := by
  simp only [gv, Finset.smul_sum, smul_smul]

theorem gv_congr {c c' : ℕ → R} (j : ℕ) (h : ∀ p ≤ j, c p = c' p) : gv m c j = gv m c' j :=
  Finset.sum_congr rfl fun p hp => by rw [h p (by simpa [Nat.lt_succ_iff] using hp)]

/-- The coefficient recursion of a grade-`j` vector killed by `Δ(E)`. -/
theorem dE_gv_rec (c : ℕ → R) (j : ℕ) (hj : j ≤ m) (h : dE q qi m (gv m c j) = 0)
    (p : ℕ) (hp : p < j) :
    c (p + 1) * qintOf q qi (m - p) * kap q qi m (j - 1 - p) + c p * qintOf q qi (m - j + p + 1)
      = 0 := by
  obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  rw [dE_gv q qi m c _ hj] at h
  have h2 := congrArg (fun y => crd m y p (j' - p)) h
  simp only [Nat.add_sub_cancel] at h2
  have e : ∑ p ∈ Finset.range (j' + 1),
      (c (p + 1) * qintOf q qi (m - p) * kap q qi m (j' - p) + c p * qintOf q qi (m - (j' + 1) + p + 1))
        • (vbN m p ⊗ₜ vbN m (j' - p))
      = gv m (fun p => c (p + 1) * qintOf q qi (m - p) * kap q qi m (j' - p)
          + c p * qintOf q qi (m - (j' + 1) + p + 1)) j' := rfl
  simp only [Nat.add_sub_cancel] at e ⊢
  rw [e, crd_gv m _ j' (by omega), if_pos (by omega)] at h2
  simpa [crd] using h2

/-- **Uniqueness of the highest-weight vector.** A grade-`j` vector killed by `Δ(E)` is a
multiple of `w_j`, when `[m], …, [m−j+1]` are units: `b_0 u = u_0 w_j`. -/
theorem hw_unique (hqi : q * qi = 1) (j : ℕ) (hj : j ≤ m)
    (hint : ∀ p < j, IsUnit (qintOf q qi (m - p))) (c : ℕ → R)
    (h : dE q qi m (gv m c j) = 0) :
    hwB q qi m j 0 • gv m c j = c 0 • hwV q qi m j := by
  have key : ∀ p ≤ j, hwB q qi m j 0 * c p = c 0 * hwB q qi m j p := by
    intro p
    induction p with
    | zero => intro _; ring
    | succ p ih =>
      intro hp
      have IH := ih (by omega)
      have h1 := dE_gv_rec q qi m c j hj h p (by omega)
      have h2 := hwB_rec q qi m j hqi (p := p) (by omega)
      have hA : IsUnit (qintOf q qi (m - p) * kap q qi m (j - 1 - p)) :=
        (hint p (by omega)).mul (isUnit_of_mul_eq_one _ _ (kap_mul_kapInv q qi m hqi _))
      refine hA.mul_left_cancel ?_
      linear_combination hwB q qi m j 0 * h1 - c 0 * h2 - qintOf q qi (m - j + p + 1) * IH
  rw [smul_gv, hwV, smul_gv]
  exact gv_congr m j key

end Unique

end QOU.Mass.QuantumSl2.Alg
