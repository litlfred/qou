import BraidKnotOctonion.QuantumSl2BeltEnd

/-!
# The string decomposition of `V ⊗ V`, over a commutative ring

Stage G3 of the ring-first redo of van der Veen's Lemma 1. For `j ≤ m` let `N_j = 2(m−j)`; the
vectors `Δ(F)^i w_j`, `i ≤ N_j`, are the string of the summand `V_{N_j+1}` of `V ⊗ V`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VII
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section Tensor

variable {q qi : R} (hqi : q * qi = 1) (m : ℕ)

/-- `V ⊗ V` as representation data in `Module.End R (V ⊗ V)`. -/
noncomputable def rhoT : RepIn q qi (Module.End R (V R m ⊗[R] V R m)) :=
  (RepIn.tensor hqi (irrepEnd hqi m) (irrepEnd hqi m)).map (emb m m)

theorem rhoT_E : (rhoT hqi m).E = dE q qi m := rfl

theorem rhoT_F : (rhoT hqi m).F = dF q qi m := by
  change emb m m (irrepF q qi m ⊗ₜ 1 + irrepKm q qi m ⊗ₜ irrepF q qi m) = _
  exact congrArg _ (add_comm _ _)

theorem rhoT_Kp : (rhoT hqi m).Kp = emb m m (irrepKp q qi m ⊗ₜ irrepKp q qi m) := rfl

theorem rhoT_Km : (rhoT hqi m).Km = emb m m (irrepKm q qi m ⊗ₜ irrepKm q qi m) := rfl

end Tensor

section Weights

variable (q qi : R) (m : ℕ)

theorem irrepKm_vbN (n : ℕ) :
    irrepKm q qi m (vbN m n) = (qi ^ (m - n) * q ^ n) • vbN m n := by
  rw [vbN_eq_wv, Km_wv]

/-- `f` acts on each `v_p ⊗ v_{g−p}` by `c`, hence on every grade-`g` vector. -/
theorem eig_gv (f : Module.End R (V R m ⊗[R] V R m)) (g : ℕ) (c : R)
    (hf : ∀ p ≤ g, f (vbN m p ⊗ₜ vbN m (g - p)) = c • (vbN m p ⊗ₜ vbN m (g - p)))
    (d : ℕ → R) : f (gv m d g) = c • gv m d g := by
  unfold gv
  rw [map_sum, Finset.smul_sum]
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [LinearMap.map_smul, hf p (by have := Finset.mem_range.mp hp; omega), smul_comm]

/-- The `K ⊗ K` eigenvalue `q^{2m−g} qi^g` of grade `g`. -/
def kK (g : ℕ) : R := q ^ (2 * m - g) * qi ^ g

/-- The `K⁻¹ ⊗ K⁻¹` eigenvalue `qi^{2m−g} q^g` of grade `g`. -/
def kKm (g : ℕ) : R := qi ^ (2 * m - g) * q ^ g

theorem zero_or_tmul (p r : ℕ) (P : V R m ⊗[R] V R m → Prop) (h0 : P 0)
    (h : p ≤ m → r ≤ m → P (vbN m p ⊗ₜ vbN m r)) : P (vbN m p ⊗ₜ vbN m r) := by
  by_cases hp : p ≤ m
  · by_cases hr : r ≤ m
    · exact h hp hr
    · rw [vbN_of_lt m (n := r) (by omega), TensorProduct.tmul_zero]; exact h0
  · rw [vbN_of_lt m (n := p) (by omega), TensorProduct.zero_tmul]; exact h0

theorem kK_gv (g : ℕ) (d : ℕ → R) :
    emb m m (irrepKp q qi m ⊗ₜ irrepKp q qi m) (gv m d g) = kK q qi m g • gv m d g := by
  refine eig_gv m _ g _ (fun p hp => ?_) d
  refine zero_or_tmul m p (g - p) (fun y => emb m m (irrepKp q qi m ⊗ₜ irrepKp q qi m) y
    = kK q qi m g • y) (by beta_reduce; rw [LinearMap.map_zero, smul_zero]) fun h1 h2 => ?_
  beta_reduce
  rw [emb_tmul_apply, irrepKp_vbN, irrepKp_vbN, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, smul_smul, kK]
  congr 1
  rw [show q ^ (m - p) * qi ^ p * (q ^ (m - (g - p)) * qi ^ (g - p))
    = q ^ ((m - (g - p)) + (m - p)) * qi ^ ((g - p) + p) by ring]
  congr 2 <;> omega

theorem kKm_gv (g : ℕ) (d : ℕ → R) :
    emb m m (irrepKm q qi m ⊗ₜ irrepKm q qi m) (gv m d g) = kKm q qi m g • gv m d g := by
  refine eig_gv m _ g _ (fun p hp => ?_) d
  refine zero_or_tmul m p (g - p) (fun y => emb m m (irrepKm q qi m ⊗ₜ irrepKm q qi m) y
    = kKm q qi m g • y) (by beta_reduce; rw [LinearMap.map_zero, smul_zero]) fun h1 h2 => ?_
  beta_reduce
  rw [emb_tmul_apply, irrepKm_vbN, irrepKm_vbN, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, smul_smul, kKm]
  congr 1
  rw [show qi ^ (m - p) * q ^ p * (qi ^ (m - (g - p)) * q ^ (g - p))
    = qi ^ ((m - (g - p)) + (m - p)) * q ^ ((g - p) + p) by ring]
  congr 2 <;> omega

end Weights

/-! ### `Δ(E)` and `Δ(F)` shift the grade -/

section Shift

variable (q qi : R) (m : ℕ)

theorem InG_map_add (f : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m) (d : ℕ)
    (hf : ∀ p r, InG m (p + r + d) (f (vbN m p ⊗ₜ vbN m r))) {j : ℕ} {y : V R m ⊗[R] V R m}
    (hy : InG m j y) : InG m (j + d) (f y) := by
  obtain ⟨c, rfl⟩ := hy
  unfold gv
  rw [map_sum]
  refine InG_sum m _ _ fun p hp => ?_
  rw [LinearMap.map_smul]
  exact InG_smul m _ (InG_of_eq m (by have := Finset.mem_range.mp hp; omega) (hf p (j - p)))

theorem InG_map_sub (f : V R m ⊗[R] V R m →ₗ[R] V R m ⊗[R] V R m)
    (hf : ∀ p r, InG m (p + r - 1) (f (vbN m p ⊗ₜ vbN m r))) {j : ℕ} {y : V R m ⊗[R] V R m}
    (hy : InG m j y) : InG m (j - 1) (f y) := by
  obtain ⟨c, rfl⟩ := hy
  unfold gv
  rw [map_sum]
  refine InG_sum m _ _ fun p hp => ?_
  rw [LinearMap.map_smul]
  exact InG_smul m _ (InG_of_eq m (by have := Finset.mem_range.mp hp; omega) (hf p (j - p)))

theorem dF_tmul (x y : V R m) :
    dF q qi m (x ⊗ₜ y) = irrepKm q qi m x ⊗ₜ irrepF q qi m y + irrepF q qi m x ⊗ₜ y := by
  rw [dF, emb_add, LinearMap.add_apply, emb_tmul_apply, emb_tmul_apply, Module.End.one_apply]

theorem InG_dF {j : ℕ} {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m (j + 1) (dF q qi m y) := by
  refine InG_map_add m _ 1 (fun p r => ?_) hy
  rw [dF_tmul, irrepKm_vbN, irrepF_vbN, irrepF_vbN, ← TensorProduct.smul_tmul',
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  exact InG_add m (InG_smul m _ (InG_smul m _ (InG_tmul m p (r + 1))))
    (InG_smul m _ (InG_of_eq m (by omega) (InG_tmul m (p + 1) r)))

theorem InG_dE {j : ℕ} {y : V R m ⊗[R] V R m} (hy : InG m j y) : InG m (j - 1) (dE q qi m y) := by
  refine InG_map_sub m _ (fun p r => ?_) hy
  rw [dE_tmul]
  refine InG_add m ?_ ?_
  · rcases p with _ | p
    · rw [irrepE_vbN_zero, TensorProduct.zero_tmul]; exact InG_zero m _
    · rw [irrepE_vbN, irrepKp_vbN, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul]
      exact InG_smul m _ (InG_smul m _ (InG_of_eq m (by omega) (InG_tmul m p r)))
  · rcases r with _ | r
    · rw [irrepE_vbN_zero, TensorProduct.tmul_zero]; exact InG_zero m _
    · rw [irrepE_vbN, TensorProduct.tmul_smul]
      exact InG_smul m _ (InG_of_eq m (by omega) (InG_tmul m p r))

theorem InG_dF_pow (i : ℕ) {j : ℕ} {y : V R m ⊗[R] V R m} (hy : InG m j y) :
    InG m (j + i) ((dF q qi m ^ i) y) := by
  induction i with
  | zero => simpa using hy
  | succ i ih => rw [pow_succ', Module.End.mul_apply]; exact InG_dF q qi m ih

end Shift

/-! ### `Δ(E) Δ(F)^{n+1} w_j = [n+1][N_j − n] Δ(F)^n w_j` -/

section String

variable {q qi : R} (hqi : q * qi = 1) (hu : IsUnit (q - qi)) (m : ℕ)

include hqi hu in
theorem Dk_scalar (j n : ℕ) (hj : j ≤ m) (hn : n ≤ 2 * (m - j)) :
    Ring.inverse (q - qi) * (qi ^ n * kK q qi m j - q ^ n * kKm q qi m j)
      = qintOf q qi (2 * (m - j) - n) := by
  set a := 2 * (m - j) - n
  have hm := qintOf_mul_sub q qi a
  have hinv := Ring.inverse_mul_cancel _ hu
  have e1 : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hqi, one_pow]
  have e2 : q ^ j * qi ^ j = 1 := by rw [← mul_pow, hqi, one_pow]
  unfold kK kKm
  rw [show 2 * m - j = a + (n + j) by omega, pow_add, pow_add, pow_add, pow_add]
  linear_combination Ring.inverse (q - qi) * (q ^ a - qi ^ a) * (q ^ j * qi ^ j) * e1
    + Ring.inverse (q - qi) * (q ^ a - qi ^ a) * e2 - Ring.inverse (q - qi) * hm
    + qintOf q qi a * hinv

include hqi hu in
theorem dE_dF_pow_hwV (j n : ℕ) (hj : j ≤ m) (hn : n ≤ 2 * (m - j)) :
    dE q qi m ((dF q qi m ^ (n + 1)) (hwV q qi m j))
      = (qintOf q qi (n + 1) * qintOf q qi (2 * (m - j) - n))
          • (dF q qi m ^ n) (hwV q qi m j) := by
  have h := congrArg (fun T : Module.End R (V R m ⊗[R] V R m) => T (hwV q qi m j))
    (RepIn.E_F_pow hqi hu (rhoT hqi m) n)
  simp only [rhoT_E, rhoT_F, LinearMap.sub_apply, Module.End.mul_apply, dE_hwV q qi m hqi j hj,
    LinearMap.map_zero, sub_zero, LinearMap.smul_apply] at h
  rw [h, RepIn.Dk, rhoT_Kp, rhoT_Km]
  have hK : ∀ (a b : R), (Ring.inverse (q - qi) • (a • emb m m (irrepKp q qi m ⊗ₜ irrepKp q qi m)
      - b • emb m m (irrepKm q qi m ⊗ₜ irrepKm q qi m))) (hwV q qi m j)
      = (Ring.inverse (q - qi) * (a * kK q qi m j - b * kKm q qi m j)) • hwV q qi m j := by
    intro a b
    rw [LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      hwV, kK_gv, kKm_gv, smul_smul, smul_smul, ← sub_smul, smul_smul]
  rw [hK, Dk_scalar hqi hu m j n hj hn, LinearMap.map_smul, smul_smul]

end String

/-! ### Highest-weight vectors above grade `m` vanish -/

section Above

variable (q qi : R) (m : ℕ)

/-- `Δ(E)` on a grade-`j` vector, for every `j`. -/
theorem dE_gv' (c : ℕ → R) (j : ℕ) :
    dE q qi m (gv m c j) = ∑ p ∈ Finset.range j,
      (c (p + 1) * qintOf q qi (m - p) * kap q qi m (j - 1 - p)
        + c p * qintOf q qi (m - (j - 1 - p))) • (vbN m p ⊗ₜ vbN m (j - 1 - p)) := by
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
    smul_smul, smul_smul, smul_smul, ← add_smul, kap]

/-- The coefficients of a grade-`j` vector, for every `j`, at indices `a, b ≤ m`. -/
theorem crd_gv' (c : ℕ → R) (j a b : ℕ) (ha : a ≤ m) (hb : b ≤ m) :
    crd m (gv m c j) a b = if a + b = j then c a else 0 := by
  unfold gv
  rw [crd_sum]
  simp only [crd_smul]
  have key : ∀ p ∈ Finset.range (j + 1), c p * crd m (vbN m p ⊗ₜ vbN m (j - p)) a b
      = if p = a then (if a + b = j then c a else 0) else 0 := by
    intro p hp
    have hp' := Finset.mem_range.mp hp
    by_cases h : p ≤ m ∧ j - p ≤ m
    · rw [crd_vbN m p (j - p) a b h.1 h.2]
      by_cases hpa : p = a
      · subst hpa
        rw [if_pos rfl]
        by_cases hb' : p + b = j
        · rw [if_pos ⟨rfl, by omega⟩, if_pos hb', mul_one]
        · rw [if_neg (fun h => hb' (by omega)), if_neg hb', mul_zero]
      · rw [if_neg (fun h => hpa h.1.symm), if_neg hpa, mul_zero]
    · have hz : (vbN m p ⊗ₜ vbN m (j - p) : V R m ⊗[R] V R m) = 0 := by
        rcases not_and_or.mp h with h | h
        · rw [vbN_of_lt m (n := p) (by omega), TensorProduct.zero_tmul]
        · rw [vbN_of_lt m (n := j - p) (by omega), TensorProduct.tmul_zero]
      rw [hz, show crd m (0 : V R m ⊗[R] V R m) a b = 0 by simp [crd], mul_zero]
      by_cases hpa : p = a
      · subst hpa; rw [if_pos rfl, if_neg (by omega)]
      · rw [if_neg hpa]
  rw [Finset.sum_congr rfl key, Finset.sum_ite_eq']
  split_ifs with h1 h2 h2
  · rfl
  · rfl
  · exact absurd (Finset.mem_range.mpr (by omega)) h1
  · rfl

theorem gv_zero_of_gt (c : ℕ → R) (g : ℕ) (hg : 2 * m < g) : gv m c g = (0 : V R m ⊗[R] V R m) := by
  unfold gv
  refine Finset.sum_eq_zero fun p hp => ?_
  have hp' := Finset.mem_range.mp hp
  by_cases h : p ≤ m
  · rw [vbN_of_lt m (n := g - p) (by omega), TensorProduct.tmul_zero, smul_zero]
  · rw [vbN_of_lt m (n := p) (by omega), TensorProduct.zero_tmul, smul_zero]

/-- The coefficient recursion of a vector of any grade killed by `Δ(E)`. -/
theorem dE_gv_rec' (c : ℕ → R) (g : ℕ) (h : dE q qi m (gv m c g) = 0) (p : ℕ) (hp : p < g)
    (hpm : p ≤ m) (hqm : g - 1 - p ≤ m) :
    c (p + 1) * qintOf q qi (m - p) * kap q qi m (g - 1 - p)
      + c p * qintOf q qi (m - (g - 1 - p)) = 0 := by
  obtain ⟨g', rfl⟩ : ∃ g', g = g' + 1 := ⟨g - 1, by omega⟩
  rw [dE_gv' q qi m c _] at h
  have h2 := congrArg (fun y => crd m y p (g' - p)) h
  simp only [Nat.add_sub_cancel] at h2 hqm ⊢
  have e : ∑ p ∈ Finset.range (g' + 1),
      (c (p + 1) * qintOf q qi (m - p) * kap q qi m (g' - p) + c p * qintOf q qi (m - (g' - p)))
        • (vbN m p ⊗ₜ vbN m (g' - p))
      = gv m (fun p => c (p + 1) * qintOf q qi (m - p) * kap q qi m (g' - p)
          + c p * qintOf q qi (m - (g' - p))) g' := rfl
  rw [e, crd_gv' m _ g' p (g' - p) hpm hqm, if_pos (by omega)] at h2
  simpa [crd] using h2

/-- **No highest-weight vectors above grade `m`**: a vector of grade `m < g` killed by `Δ(E)` is
zero, when `[1], …, [m]` are units. -/
theorem hw_zero_above (hqi : q * qi = 1) (hint : ∀ k, 1 ≤ k → k ≤ m → IsUnit (qintOf q qi k))
    (c : ℕ → R) (g : ℕ) (hmg : m < g) (h : dE q qi m (gv m c g) = 0) : gv m c g = 0 := by
  rcases lt_or_ge (2 * m) g with hg | hg
  · exact gv_zero_of_gt m c g hg
  have hkap : ∀ r, IsUnit (kap q qi m r) := fun r =>
    isUnit_of_mul_eq_one _ _ (kap_mul_kapInv q qi m hqi r)
  have key : ∀ k, g - m + k ≤ m → c (g - m + k) = 0 := by
    intro k
    induction k with
    | zero =>
      intro hk
      have r := dE_gv_rec' q qi m c g h (g - m - 1) (by omega) (by omega) (by omega)
      rw [show g - m - 1 + 1 = g - m + 0 by omega, show m - (g - 1 - (g - m - 1)) = 0 by omega,
        qintOf_zero, mul_zero, add_zero] at r
      have hA : IsUnit (qintOf q qi (m - (g - m - 1)) * kap q qi m (g - 1 - (g - m - 1))) :=
        (hint _ (by omega) (by omega)).mul (hkap _)
      exact hA.mul_left_eq_zero.mp (by rw [← mul_assoc]; exact r)
    | succ k ih =>
      intro hk
      have r := dE_gv_rec' q qi m c g h (g - m + k) (by omega) (by omega) (by omega)
      rw [ih (by omega), zero_mul, add_zero, show g - m + k + 1 = g - m + (k + 1) by omega] at r
      have hA : IsUnit (qintOf q qi (m - (g - m + k)) * kap q qi m (g - 1 - (g - m + k))) :=
        (hint _ (by omega) (by omega)).mul (hkap _)
      exact hA.mul_left_eq_zero.mp (by rw [← mul_assoc]; exact r)
  unfold gv
  refine Finset.sum_eq_zero fun p hp => ?_
  have hp' := Finset.mem_range.mp hp
  by_cases h1 : p ≤ m
  · by_cases h2 : g - p ≤ m
    · rw [show p = g - m + (p - (g - m)) by omega, key _ (by omega), zero_smul]
    · rw [vbN_of_lt m (n := g - p) (by omega), TensorProduct.tmul_zero, smul_zero]
  · rw [vbN_of_lt m (n := p) (by omega), TensorProduct.zero_tmul, smul_zero]

end Above

/-! ### The flip-reverse symmetry `σ(v_p ⊗ v_r) = v_{m−r} ⊗ v_{m−p}` -/

section Sigma

variable (q qi : R) (m : ℕ)

/-- Reversal `v_p ↦ v_{m−p}` of `V`. -/
noncomputable def revV : V R m →ₗ[R] V R m := LinearMap.funLeft R R Fin.rev

theorem revV_vbN (p : ℕ) (hp : p ≤ m) : revV m (vbN (R := R) m p) = vbN m (m - p) := by
  funext c
  rw [revV, LinearMap.funLeft_apply, vbN_eq_wv, vbN_eq_wv, wv, wv, Fin.val_rev]
  have := c.isLt
  split_ifs <;> first | rfl | omega

theorem revV_revV (x : V R m) : revV m (revV m x) = x := by
  funext c; simp [revV, LinearMap.funLeft_apply, Fin.rev_rev]

theorem revV_E : revV m ∘ₗ irrepE q qi m = irrepF q qi m ∘ₗ revV m := by
  refine (Pi.basisFun R (Fin (m + 1))).ext fun k => ?_
  rw [Pi.basisFun_apply]
  change revV m (irrepE q qi m (vb m k)) = irrepF q qi m (revV m (vb m k))
  have hk : (vb m k : V R m) = vbN m k := (vbN_of_le m (Nat.lt_succ_iff.mp k.isLt)).symm
  rw [hk, revV_vbN m k (Nat.lt_succ_iff.mp k.isLt)]
  rcases Nat.eq_zero_or_pos (k : ℕ) with h0 | hpos
  · rw [h0, irrepE_vbN_zero, LinearMap.map_zero, Nat.sub_zero, irrepF_vbN,
      vbN_of_lt m (n := m + 1) (by omega), smul_zero]
  · obtain ⟨n, hn⟩ : ∃ n, (k : ℕ) = n + 1 := ⟨(k : ℕ) - 1, by omega⟩
    rw [hn, irrepE_vbN, LinearMap.map_smul, revV_vbN m n (by omega),
      show m - (n + 1) = (m - n - 1) by omega, irrepF_vbN, show m - n - 1 + 1 = m - n by omega]

theorem revV_Kp : revV m ∘ₗ irrepKp q qi m = irrepKm q qi m ∘ₗ revV m := by
  refine (Pi.basisFun R (Fin (m + 1))).ext fun k => ?_
  rw [Pi.basisFun_apply]
  change revV m (irrepKp q qi m (vb m k)) = irrepKm q qi m (revV m (vb m k))
  have hk' := Nat.lt_succ_iff.mp k.isLt
  have hk : (vb m k : V R m) = vbN m k := (vbN_of_le m hk').symm
  rw [hk, irrepKp_vbN, LinearMap.map_smul, revV_vbN m k hk', irrepKm_vbN,
    show m - (m - (k : ℕ)) = k by omega, mul_comm]

/-- `σ = τ ∘ (rev ⊗ rev)`: `σ(x ⊗ y) = rev y ⊗ rev x`. -/
noncomputable def sig : Module.End R (V R m ⊗[R] V R m) :=
  (TensorProduct.comm R (V R m) (V R m)).toLinearMap ∘ₗ TensorProduct.map (revV m) (revV m)

theorem sig_tmul (x y : V R m) : sig m (x ⊗ₜ y) = revV m y ⊗ₜ revV m x := rfl

theorem sig_sig (y : V R m ⊗[R] V R m) : sig m (sig m y) = y := by
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul x z => rw [sig_tmul, sig_tmul, revV_revV, revV_revV]
  | add y z hy hz => rw [LinearMap.map_add, LinearMap.map_add, hy, hz]

theorem revV_E_apply (x : V R m) : revV m (irrepE q qi m x) = irrepF q qi m (revV m x) :=
  LinearMap.congr_fun (revV_E q qi m) x

theorem revV_Kp_apply (x : V R m) : revV m (irrepKp q qi m x) = irrepKm q qi m (revV m x) :=
  LinearMap.congr_fun (revV_Kp q qi m) x

/-- **`σ Δ(E) = Δ(F) σ`.** -/
theorem sig_dE (y : V R m ⊗[R] V R m) : sig m (dE q qi m y) = dF q qi m (sig m y) := by
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul x z =>
    rw [dE_tmul, LinearMap.map_add, sig_tmul, sig_tmul, sig_tmul, dF_tmul, revV_E_apply,
      revV_Kp_apply, revV_E_apply]
  | add y z hy hz => rw [LinearMap.map_add, LinearMap.map_add, hy, hz, LinearMap.map_add,
      LinearMap.map_add]

/-- **`σ Δ(F) = Δ(E) σ`.** -/
theorem sig_dF (y : V R m ⊗[R] V R m) : sig m (dF q qi m y) = dE q qi m (sig m y) := by
  rw [← sig_sig m (dE q qi m (sig m y)), sig_dE, sig_sig]

theorem sig_dF_pow (i : ℕ) (y : V R m ⊗[R] V R m) :
    sig m ((dF q qi m ^ i) y) = (dE q qi m ^ i) (sig m y) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [pow_succ', Module.End.mul_apply, sig_dF, ih, pow_succ', Module.End.mul_apply]

/-- `σ` sends grade `g` to grade `2m − g`. -/
theorem InG_sig {g : ℕ} {y : V R m ⊗[R] V R m} (hy : InG m g y) : InG m (2 * m - g) (sig m y) := by
  obtain ⟨c, rfl⟩ := hy
  unfold gv
  rw [map_sum]
  refine InG_sum m _ _ fun p hp => ?_
  have hp' := Finset.mem_range.mp hp
  rw [LinearMap.map_smul]
  refine InG_smul m _ ?_
  refine zero_or_tmul m p (g - p) (fun y => InG m (2 * m - g) (sig m y))
    (by beta_reduce; rw [LinearMap.map_zero]; exact InG_zero m _) fun h1 h2 => ?_
  beta_reduce
  rw [sig_tmul, revV_vbN m _ h1, revV_vbN m _ h2]
  exact InG_of_eq m (by omega) (InG_tmul m _ _)

end Sigma

end QOU.Mass.QuantumSl2.Alg
