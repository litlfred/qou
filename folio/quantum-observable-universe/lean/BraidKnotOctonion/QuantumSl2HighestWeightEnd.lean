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

`Ř` keeps the grade `p + r` of `v_p ⊗ v_r` (`InG_rCheck`) and commutes with `Δ(E)`
(`rCheck_dE`), so `Ř w_j` is again a highest-weight vector of grade `j`. When `[m], …, [m−j+1]`
are units such a vector is a multiple of `w_j` (`hw_unique`), and reading off the `v_0 ⊗ v_j`
coefficient gives the eigenvalue (`rCheck_hwV`):

    b_0 · Ř w_j = s^{wt(j) wt(0)} b_j · w_j.

Vectors are indexed by natural numbers through `vbN m n` (`v_n` for `n ≤ m`, `0` above), so
that `E v_n = [m+1−n] v_{n−1}` and `K v_n = q^{m−n} qi^n v_n` hold for every `n`.

## Base ring (§7c)

`[CommRing R]`, `q * qi = 1`; no unit hypothesis is needed for `Δ(E) w_j = 0`. The eigenvalue
uses `s² − si²` and `[2m]!` units, as the rest of the End chain does.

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

/-! ### Powers of `E` and `F` on `vbN` -/

section Pow

variable (q qi : R) (m : ℕ)

theorem vbN_eq_wv (n : ℕ) : vbN (R := R) m n = wv m n := by
  by_cases h : n ≤ m
  · rw [vbN_of_le m h]; exact (wv_fin m ⟨n, by omega⟩).symm
  · rw [vbN_of_lt m (by omega), wv_of_gt m (by omega)]

theorem irrepF_vbN (r : ℕ) : irrepF q qi m (vbN m r) = qintOf q qi (r + 1) • vbN m (r + 1) := by
  rw [vbN_eq_wv, vbN_eq_wv, F_wv]

theorem irrepF_pow_vbN (n r : ℕ) : ∃ b : R, (irrepF q qi m ^ n) (vbN m r) = b • vbN m (r + n) := by
  induction n with
  | zero => exact ⟨1, by rw [pow_zero, Module.End.one_apply, one_smul, add_zero]⟩
  | succ n ih =>
    obtain ⟨b, hb⟩ := ih
    refine ⟨qintOf q qi (r + n + 1) * b, ?_⟩
    rw [pow_succ', Module.End.mul_apply, hb, LinearMap.map_smul, irrepF_vbN, smul_smul, mul_comm,
      ← add_assoc]

theorem irrepE_pow_vbN (n p : ℕ) :
    (n ≤ p → ∃ a : R, (irrepE q qi m ^ n) (vbN m p) = a • vbN m (p - n))
      ∧ (p < n → (irrepE q qi m ^ n) (vbN m p) = 0) := by
  induction n with
  | zero => exact ⟨fun _ => ⟨1, by rw [pow_zero, Module.End.one_apply, one_smul, Nat.sub_zero]⟩,
      fun h => absurd h (Nat.not_lt_zero _)⟩
  | succ n ih =>
    refine ⟨fun hn => ?_, fun hn => ?_⟩
    · obtain ⟨a, ha⟩ := ih.1 (by omega)
      refine ⟨qintOf q qi (m - (p - n - 1)) * a, ?_⟩
      rw [pow_succ', Module.End.mul_apply, ha, LinearMap.map_smul,
        show p - n = (p - n - 1) + 1 by omega, irrepE_vbN, smul_smul, mul_comm,
        show p - (n + 1) = p - n - 1 by omega, Nat.add_sub_cancel]
    · rw [pow_succ', Module.End.mul_apply]
      rcases Nat.lt_or_ge p n with h | h
      · rw [ih.2 h, LinearMap.map_zero]
      · obtain ⟨a, ha⟩ := ih.1 h
        rw [ha, LinearMap.map_smul, show p - n = 0 by omega, irrepE_vbN_zero, smul_zero]

end Pow

/-! ### `Ř` preserves the grade -/

section Grade

variable (m : ℕ)

/-- `y` lies in the grade-`j` span of `{v_p ⊗ v_{j−p}}`. -/
def InG (j : ℕ) (y : V R m ⊗[R] V R m) : Prop := ∃ c : ℕ → R, y = gv m c j

theorem InG_zero (j : ℕ) : InG m j (0 : V R m ⊗[R] V R m) :=
  ⟨fun _ => 0, by simp [gv]⟩

theorem InG_add {j : ℕ} {y z : V R m ⊗[R] V R m} (hy : InG m j y) (hz : InG m j z) :
    InG m j (y + z) := by
  obtain ⟨c, rfl⟩ := hy
  obtain ⟨d, rfl⟩ := hz
  exact ⟨fun p => c p + d p, by simp only [gv, add_smul, Finset.sum_add_distrib]⟩

theorem InG_smul {j : ℕ} (a : R) {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m j (a • y) := by
  obtain ⟨c, rfl⟩ := hy
  exact ⟨_, smul_gv m a c j⟩

theorem InG_sum {j : ℕ} {ι : Type*} (S : Finset ι) (f : ι → V R m ⊗[R] V R m)
    (h : ∀ i ∈ S, InG m j (f i)) : InG m j (∑ i ∈ S, f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact InG_zero m j
  | insert a S ha ih =>
    rw [Finset.sum_insert ha]
    exact InG_add m (h a (Finset.mem_insert_self _ _))
      (ih fun i hi => h i (Finset.mem_insert_of_mem hi))

theorem InG_tmul (p r : ℕ) : InG m (p + r) (vbN m p ⊗ₜ vbN m r : V R m ⊗[R] V R m) := by
  refine ⟨fun x => if x = p then 1 else 0, ?_⟩
  simp only [gv, ite_smul, one_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_range,
    show p < p + r + 1 by omega, if_true, Nat.add_sub_cancel_left]

theorem InG_of_eq {j j' : ℕ} (h : j = j') {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m j' y :=
  h ▸ hy

/-- A linear map sending each `v_p ⊗ v_r` into grade `p + r` preserves every grade. -/
theorem InG_map (f : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m)
    (hf : ∀ p r, InG m (p + r) (f (vbN m p ⊗ₜ vbN m r))) {j : ℕ} {y : V R m ⊗[R] V R m}
    (hy : InG m j y) : InG m j (f y) := by
  obtain ⟨c, rfl⟩ := hy
  unfold gv
  rw [map_sum]
  refine InG_sum m _ _ fun p hp => ?_
  rw [LinearMap.map_smul]
  exact InG_smul m _ (InG_of_eq m (by have := Finset.mem_range.mp hp; omega) (hf p (j - p)))

end Grade

section RCheck

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

theorem InG_rSum (p r : ℕ) : InG m (p + r)
    (emb m m (rSum s si (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m) m)
      (vbN m p ⊗ₜ vbN m r)) := by
  unfold rSum
  rw [map_sum, LinearMap.coeFn_sum, Finset.sum_apply]
  refine InG_sum m _ _ fun n _ => ?_
  rw [map_smul, LinearMap.smul_apply, emb_tmul_apply]
  refine InG_smul m _ ?_
  obtain ⟨b, hb⟩ := irrepF_pow_vbN (s ^ 2) (si ^ 2) m n r
  rw [hb, TensorProduct.tmul_smul]
  refine InG_smul m _ ?_
  rcases Nat.lt_or_ge p n with h | h
  · rw [(irrepE_pow_vbN (s ^ 2) (si ^ 2) m n p).2 h, TensorProduct.zero_tmul]
    exact InG_zero m _
  · obtain ⟨a, ha⟩ := (irrepE_pow_vbN (s ^ 2) (si ^ 2) m n p).1 h
    rw [ha, ← TensorProduct.smul_tmul']
    exact InG_smul m _ (InG_of_eq m (by omega) (InG_tmul m (p - n) (r + n)))

theorem InG_cartanTheta (p r : ℕ) :
    InG m (p + r) (cartanTheta s si hsi m m (vbN m p ⊗ₜ vbN m r)) := by
  by_cases h : p ≤ m ∧ r ≤ m
  · rw [vbN_of_le m h.1, vbN_of_le m h.2, cartanTheta_tb, ← vbN_of_le m h.1, ← vbN_of_le m h.2]
    exact InG_smul m _ (InG_tmul m p r)
  · rcases not_and_or.mp h with h | h
    · rw [vbN_of_lt m (by omega), TensorProduct.zero_tmul, LinearMap.map_zero]; exact InG_zero m _
    · rw [vbN_of_lt m (n := r) (by omega), TensorProduct.tmul_zero, LinearMap.map_zero]
      exact InG_zero m _

theorem InG_flip (p r : ℕ) :
    InG m (p + r) (flip m m (vbN m p ⊗ₜ vbN m r : V R m ⊗[R] V R m)) :=
  InG_of_eq m (Nat.add_comm r p) (InG_tmul m r p)

/-- **`Ř` preserves the grade** `p + r` of `v_p ⊗ v_r`. -/
theorem InG_rCheck {j : ℕ} {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m j (Ř y) := by
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply]
  exact InG_map m _ (InG_flip m) (InG_map m _ (InG_cartanTheta hsi m)
    (InG_map m _ (InG_rSum m) hy))

end RCheck


/-! ### The eigenvalue of `Ř` on `w_j` -/

section Eigen

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- **`Ř` commutes with `Δ(E)`.** -/
theorem rCheck_dE (hu : IsUnit (s ^ 2 - si ^ 2))
    (hint : ∀ k < rOrder m m, IsUnit (qfactOf (s ^ 2) (si ^ 2) (k + 1))) :
    Ř * dE (s ^ 2) (si ^ 2) m = dE (s ^ 2) (si ^ 2) m * Ř := by
  rw [dE, rCheck, mul_assoc, rMat_E hsi hu m m hint, ← mul_assoc, ← mul_assoc]
  congr 1
  refine ext_tb fun _ _ => ?_
  simp only [Module.End.mul_apply, emb_add, LinearMap.add_apply, emb_tmul_apply,
    Module.End.one_apply, LinearMap.map_add]
  rfl

theorem crd_tmul (x z : V R m) (a b : ℕ) :
    crd m (x ⊗ₜ z) a b = if h : a ≤ m ∧ b ≤ m then x ⟨a, by omega⟩ * z ⟨b, by omega⟩ else 0 := by
  unfold crd
  split_ifs
  · rw [tbasis_repr_tmul]
  · rfl

theorem crd_flip (y : V R m ⊗[R] V R m) (a b : ℕ) : crd m (flip m m y) a b = crd m y b a := by
  induction y using TensorProduct.induction_on with
  | zero => simp [crd]
  | tmul x z =>
    rw [flip, LinearEquiv.coe_coe, TensorProduct.comm_tmul, crd_tmul, crd_tmul]
    by_cases h : a ≤ m ∧ b ≤ m
    · rw [dif_pos h, dif_pos ⟨h.2, h.1⟩, mul_comm]
    · rw [dif_neg h, dif_neg fun h' => h ⟨h'.2, h'.1⟩]
  | add y z hy hz => rw [LinearMap.map_add, crd_add, crd_add, hy, hz]

theorem crd_cartanTheta (y : V R m ⊗[R] V R m) (a b : ℕ) :
    crd m (cartanTheta s si hsi m m y) a b = zpowOf s si hsi (wt m a * wt m b) * crd m y a b := by
  unfold crd
  split_ifs with h
  · set i : Fin (m + 1) × Fin (m + 1) := (⟨a, by omega⟩, ⟨b, by omega⟩)
    have key : (Finsupp.lapply i ∘ₗ (tbasis m m).repr.toLinearMap ∘ₗ cartanTheta s si hsi m m)
        = zpowOf s si hsi (wt m a * wt m b) • (Finsupp.lapply i ∘ₗ (tbasis m m).repr.toLinearMap) := by
      refine (tbasis m m).ext fun x => ?_
      obtain ⟨x1, x2⟩ := x
      simp only [LinearMap.comp_apply, LinearMap.smul_apply, LinearEquiv.coe_coe,
        Finsupp.lapply_apply, tbasis_apply, cartanTheta_tb, LinearEquiv.map_smul,
        Finsupp.smul_apply, smul_eq_mul]
      rw [← tbasis_apply m m (x1, x2), (tbasis m m).repr_self, Finsupp.single_apply]
      by_cases hx : (x1, x2) = i
      · rw [if_pos hx]
        simp only [i, Prod.mk.injEq] at hx
        rw [hx.1, hx.2]
      · rw [if_neg hx, mul_zero, mul_zero]
    exact LinearMap.congr_fun key y
  · rw [mul_zero]

theorem irrepF_apply_zero (q qi : R) (z : V R m) : irrepF q qi m z 0 = 0 := by
  have key : (LinearMap.proj (R := R) (φ := fun _ : Fin (m + 1) => R) 0 ∘ₗ irrepF q qi m) = 0 := by
    refine (Pi.basisFun R (Fin (m + 1))).ext fun k => ?_
    rw [Pi.basisFun_apply, LinearMap.comp_apply, LinearMap.zero_apply, LinearMap.proj_apply]
    have := irrepF_vb (q := q) (qi := qi) m k
    rw [vb] at this
    rw [this]
    split_ifs
    · rw [Pi.smul_apply, vb_apply, if_neg (fun h => absurd (congrArg Fin.val h) (by simp)),
        smul_zero]
    · rfl
  exact LinearMap.congr_fun key z

theorem irrepF_pow_apply_zero (q qi : R) (n : ℕ) (hn : 1 ≤ n) (z : V R m) :
    (irrepF q qi m ^ n) z 0 = 0 := by
  obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
  rw [pow_succ', Module.End.mul_apply, irrepF_apply_zero]

theorem crd_rSum_zero (y : V R m ⊗[R] V R m) (a : ℕ) :
    crd m (emb m m (rSum s si (irrepE (s ^ 2) (si ^ 2) m) (irrepF (s ^ 2) (si ^ 2) m) m) y) a 0
      = crd m y a 0 := by
  induction y using TensorProduct.induction_on with
  | zero => simp [crd]
  | tmul x z =>
    unfold rSum
    rw [map_sum, LinearMap.coeFn_sum, Finset.sum_apply, crd_sum, Finset.sum_range_succ']
    rw [Finset.sum_eq_zero, zero_add, rcoefOf_zero, one_smul, pow_zero, pow_zero, emb_tmul_apply,
      Module.End.one_apply, Module.End.one_apply]
    intro n _
    rw [map_smul, LinearMap.smul_apply, emb_tmul_apply, crd_smul, crd_tmul]
    split_ifs
    · have : (⟨0, by omega⟩ : Fin (m + 1)) = 0 := rfl
      rw [this, irrepF_pow_apply_zero m _ _ (n + 1) (by omega), mul_zero, mul_zero]
    · rw [mul_zero]
  | add y z hy hz => rw [LinearMap.map_add, crd_add, crd_add, hy, hz]

/-- The `(0, j)` coefficient of `Ř y` is `s^{wt j · wt 0}` times the `(j, 0)` coefficient of `y`. -/
theorem crd_rCheck (y : V R m ⊗[R] V R m) (j : ℕ) :
    crd m (Ř y) 0 j = zpowOf s si hsi (wt m j * wt m 0) * crd m y j 0 := by
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply, crd_flip,
    crd_cartanTheta, crd_rSum_zero]

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **`Ř` on the highest-weight vector**: `b_0 · Ř w_j = s^{wt j · wt 0} b_j · w_j`. -/
theorem rCheck_hwV (j : ℕ) (hj : j ≤ m) :
    hwB (s ^ 2) (si ^ 2) m j 0 • Ř (hwV (s ^ 2) (si ^ 2) m j)
      = (zpowOf s si hsi (wt m j * wt m 0) * hwB (s ^ 2) (si ^ 2) m j j)
          • hwV (s ^ 2) (si ^ 2) m j := by
  have hqi : s ^ 2 * si ^ 2 = 1 := by rw [← mul_pow, hsi, one_pow]
  obtain ⟨c, hc⟩ := InG_rCheck hsi m (j := j) (y := hwV (s ^ 2) (si ^ 2) m j) ⟨_, rfl⟩
  have hd : dE (s ^ 2) (si ^ 2) m (gv m c j) = 0 := by
    rw [← hc, ← Module.End.mul_apply, ← rCheck_dE hsi m hu (hint_of_hfact m hu hfact),
      Module.End.mul_apply, dE_hwV _ _ m hqi j hj, LinearMap.map_zero]
  have hint : ∀ p < j, IsUnit (qintOf (s ^ 2) (si ^ 2) (m - p)) := fun p hp => by
    have := hF_of_hfact m hu hfact (m - p - 1) (by omega)
    rwa [show m - p - 1 + 1 = m - p by omega] at this
  have h0 : c 0 = zpowOf s si hsi (wt m j * wt m 0) * hwB (s ^ 2) (si ^ 2) m j j := by
    have e := crd_rCheck hsi m (hwV (s ^ 2) (si ^ 2) m j) j
    rw [hc, crd_gv m c j hj, if_pos (by omega), hwV, crd_gv m _ j hj, if_pos (by omega)] at e
    exact e
  rw [hc, hw_unique _ _ m hqi j hj hint c hd, h0]

end Eigen


end QOU.Mass.QuantumSl2.Alg
