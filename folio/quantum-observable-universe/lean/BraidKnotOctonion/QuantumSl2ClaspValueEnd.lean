import BraidKnotOctonion.QuantumSl2ClaspEnd

/-!
# The clasp scalars, explicitly, over a commutative ring

Stage G5a of the ring-first redo of van der Veen's Lemma 1. `QuantumSl2ClaspEnd` shows that the
clasp `X = rot(Ř²)` and the mirror clasp `X̄ = rot(Ř⁻²)` act on the string through `w_j` by
scalars `ζ_j`, `ζ̄_j`. Here they are computed.

* `crd_rCheck_gen`: each coefficient of `Ř (v_p ⊗ v_r)` is a single term of `Σ c_n Eⁿ ⊗ Fⁿ`.
* `claspEig_formula`: reading `X w_j` at `v_j ⊗ v_0`, only the monodromy entry
  `Ř²(v_{j−c} ⊗ v_m)` at `v_{m−c} ⊗ v_j` enters, and it is one term.
  `claspBarEig_formula`: reading `X̄ w_j` at `v_0 ⊗ v_j`, again one term per `c`.
* `claspEig_eq`: `ζ_j = Σ_{k ≤ j} vdvRing k (j−k) (m−j)`, where
  `vdvRing k a n = (−1)^{k+a} (q − q⁻¹)ⁿ [n+k]! [a+n]! s^{2a(a+n+1) − 2k(k+n+1) − n(n+1)} / ([n]! [k]! [a]!)`
  is van der Veen's summand of `C(n, t)` (up to the sign `(−1)^{N−1}` of the cup and cap, see
  `QuantumSl2ZhengFormula`), written with `Ring.inverse` of unit `q`-factorials.
* `claspBarEig_eq`: `ζ̄_j` is the same sum at `(s⁻¹, s)`, with `k ↔ j − k`.

Hypotheses: `s · si = 1`, `s² − si²` a unit, `[2m]!` a unit. No field, no division.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and its proof
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. XIV
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 200000

variable {R : Type*} [CommRing R]

section Pow

variable (q qi : R) (m : ℕ)

/-- `E^n v_m = [n]! v_{m−n}`. -/
theorem irrepE_pow_vbN_top (n : ℕ) (hn : n ≤ m) :
    (irrepE q qi m ^ n) (vbN m m) = qfactOf q qi n • vbN m (m - n) := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply, qfactOf, Finset.prod_range_zero, one_smul,
      Nat.sub_zero]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih (by omega), LinearMap.map_smul,
      show m - n = (m - (n + 1)) + 1 by omega, irrepE_vbN, smul_smul,
      show m - (m - (n + 1)) = n + 1 by omega, qfactOf_succ, mul_comm]

/-- `F^n v_r = (Π_{t<n} [r+t+1]) v_{r+n}`. -/
theorem irrepF_pow_vbN' (n r : ℕ) :
    (irrepF q qi m ^ n) (vbN m r) = (∏ t ∈ Finset.range n, qintOf q qi (r + t + 1)) • vbN m (r + n) := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply, Finset.prod_range_zero, one_smul, add_zero]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, LinearMap.map_smul, irrepF_vbN, smul_smul,
      Finset.prod_range_succ, mul_comm, ← add_assoc]


/-- `E^n v_p = (Π_{t<n} [m−p+t+1]) v_{p−n}` for `n ≤ p ≤ m`. -/
theorem irrepE_pow_vbN' (n p : ℕ) (hn : n ≤ p) (hp : p ≤ m) :
    (irrepE q qi m ^ n) (vbN m p)
      = (∏ t ∈ Finset.range n, qintOf q qi (m - p + t + 1)) • vbN m (p - n) := by
  induction n with
  | zero => rw [pow_zero, Module.End.one_apply, Finset.prod_range_zero, one_smul, Nat.sub_zero]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih (by omega), LinearMap.map_smul,
      show p - n = (p - (n + 1)) + 1 by omega, irrepE_vbN, smul_smul,
      show m - (p - (n + 1)) = m - p + n + 1 by omega, Finset.prod_range_succ, mul_comm]

theorem crd_vbN' (p r a b : ℕ) (ha : a ≤ m) (hb : b ≤ m) :
    crd m (vbN m p ⊗ₜ vbN m r : V R m ⊗[R] V R m) a b = if a = p ∧ b = r then 1 else 0 := by
  by_cases hp : p ≤ m
  · by_cases hr : r ≤ m
    · exact crd_vbN m p r a b hp hr
    · rw [vbN_of_lt m (by omega : m < r), TensorProduct.tmul_zero, if_neg (by omega)]
      simp [crd]
  · rw [vbN_of_lt m (by omega : m < p), TensorProduct.zero_tmul, if_neg (by omega)]
    simp [crd]

end Pow

section Top

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

/-- The coefficient of `Ř (v_m ⊗ v_b)` at `v_a ⊗ v_j`: one term of `Σ c_n Eⁿ ⊗ Fⁿ`, `n = m − j`. -/
theorem crd_rCheck_top (b a j : ℕ) (ha : a ≤ m) (hj : j ≤ m) :
    crd m (Ř (vbN m m ⊗ₜ vbN m b)) a j
      = if a = b + (m - j) then zpowOf s si hsi (wt m j * wt m a) * rcoefOf s si (m - j)
          * qfactOf (s ^ 2) (si ^ 2) (m - j)
          * ∏ t ∈ Finset.range (m - j), qintOf (s ^ 2) (si ^ 2) (b + t + 1) else 0 := by
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply, crd_flip,
    crd_cartanTheta]
  unfold rSum
  rw [map_sum, LinearMap.coe_sum, Finset.sum_apply, crd_sum,
    Finset.sum_eq_single (m - j)]
  · rw [map_smul, LinearMap.smul_apply, emb_tmul_apply, crd_smul,
      irrepE_pow_vbN_top _ _ m _ (Nat.sub_le m j), irrepF_pow_vbN', TensorProduct.smul_tmul_smul,
      crd_smul, crd_vbN' m _ _ _ _ hj ha, show m - (m - j) = j by omega]
    simp only [true_and]
    split_ifs <;> ring
  · intro n _ hn
    rw [map_smul, LinearMap.smul_apply, emb_tmul_apply, crd_smul]
    rcases Nat.lt_or_ge m n with h | h
    · rw [(irrepE_pow_vbN _ _ m n m).2 h, TensorProduct.zero_tmul]; simp [crd]
    · rw [irrepE_pow_vbN_top _ _ m _ h, irrepF_pow_vbN', TensorProduct.smul_tmul_smul,
        crd_smul, crd_vbN' m _ _ _ _ hj ha, if_neg (by omega)]
      ring
  · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h



/-- **One coefficient of `Ř`**: `Ř (v_p ⊗ v_r)` at `v_a ⊗ v_b` is the single term `n = p − b`
of `Σ c_n Eⁿ ⊗ Fⁿ`. -/
theorem crd_rCheck_gen (p r a b : ℕ) (hp : p ≤ m) (ha : a ≤ m) (hb : b ≤ m) :
    crd m (Ř (vbN m p ⊗ₜ vbN m r)) a b
      = if b ≤ p ∧ a = r + (p - b) then zpowOf s si hsi (wt m b * wt m a) * rcoefOf s si (p - b)
          * (∏ t ∈ Finset.range (p - b), qintOf (s ^ 2) (si ^ 2) (m - p + t + 1))
          * ∏ t ∈ Finset.range (p - b), qintOf (s ^ 2) (si ^ 2) (r + t + 1) else 0 := by
  rw [rCheck, Module.End.mul_apply, rMat_eq hsi m, Module.End.mul_apply, crd_flip,
    crd_cartanTheta]
  unfold rSum
  rw [map_sum, LinearMap.coe_sum, Finset.sum_apply, crd_sum,
    Finset.sum_eq_single (p - b)]
  · rw [map_smul, LinearMap.smul_apply, emb_tmul_apply, crd_smul,
      irrepE_pow_vbN' _ _ m _ _ (Nat.sub_le p b) hp, irrepF_pow_vbN', TensorProduct.smul_tmul_smul,
      crd_smul, crd_vbN' m _ _ _ _ hb ha]
    by_cases h : b ≤ p
    · rw [show p - (p - b) = b by omega]
      simp only [true_and, h]
      split_ifs <;> ring
    · rw [if_neg (by omega), if_neg (by omega)]; ring
  · intro n _ hn
    rw [map_smul, LinearMap.smul_apply, emb_tmul_apply, crd_smul]
    rcases Nat.lt_or_ge p n with h | h
    · rw [(irrepE_pow_vbN _ _ m n p).2 h, TensorProduct.zero_tmul]; simp [crd]
    · rw [irrepE_pow_vbN' _ _ m _ _ h hp, irrepF_pow_vbN', TensorProduct.smul_tmul_smul,
        crd_smul, crd_vbN' m _ _ _ _ hb ha, if_neg (by omega)]
      ring
  · intro h; exact absurd (Finset.mem_range.mpr (by omega)) h

theorem rCheck_vbN_last (k : ℕ) (hk : k ≤ m) :
    Ř (vbN m k ⊗ₜ vbN m m) = zpowOf s si hsi (wt m k * wt m m) • (vbN m m ⊗ₜ vbN m k) := by
  rw [vbN_of_le m hk, vbN_of_le m le_rfl]
  exact rCheck_vbLast hsi m ⟨k, by omega⟩


/-- The monodromy entry behind the clasp: `Ř²(v_{j−c} ⊗ v_m)` at `v_{m−c} ⊗ v_j`. -/
theorem crd_mono_top (c j : ℕ) (hc : c ≤ j) (hj : j ≤ m) :
    crd m ((Ř * Ř) (vbN m (j - c) ⊗ₜ vbN m m)) (m - c) j
      = zpowOf s si hsi (wt m (j - c) * wt m m) * (zpowOf s si hsi (wt m j * wt m (m - c))
          * rcoefOf s si (m - j) * qfactOf (s ^ 2) (si ^ 2) (m - j)
          * ∏ t ∈ Finset.range (m - j), qintOf (s ^ 2) (si ^ 2) (j - c + t + 1)) := by
  have e : Ř (vbN m (j - c) ⊗ₜ vbN m m)
      = zpowOf s si hsi (wt m (j - c) * wt m m) • (vbN m m ⊗ₜ vbN m (j - c)) := by
    rw [vbN_of_le m (by omega : j - c ≤ m), vbN_of_le m le_rfl]
    exact rCheck_vbLast hsi m ⟨j - c, by omega⟩
  rw [Module.End.mul_apply, e, LinearMap.map_smul, crd_smul,
    crd_rCheck_top hsi m _ _ _ (Nat.sub_le m c) hj, if_pos (by omega)]

/-- The coefficient of the clasp on `v_c ⊗ v_{j−c}` at `v_j ⊗ v_0`. -/
noncomputable def claspTerm (j c : ℕ) : R :=
  capB hsi m c * cupA hsi m m * (zpowOf s si hsi (wt m (j - c) * wt m m)
    * (zpowOf s si hsi (wt m j * wt m (m - c)) * rcoefOf s si (m - j)
      * qfactOf (s ^ 2) (si ^ 2) (m - j)
      * ∏ t ∈ Finset.range (m - j), qintOf (s ^ 2) (si ^ 2) (j - c + t + 1)))

theorem crd_claspX_tmul (c j : ℕ) (hc : c ≤ j) (hj : j ≤ m) :
    crd m (claspX hsi m (vbN m c ⊗ₜ vbN m (j - c))) j 0 = claspTerm hsi m j c := by
  have h := ent_eq_crd m (claspX hsi m) (⟨j, by omega⟩, 0) (⟨c, by omega⟩, ⟨j - c, by omega⟩)
  simp only [Fin.val_zero] at h
  rw [← h, claspX, ent_rotL, ent_eq_crd]
  simp only [Fin.val_rev, Fin.val_zero]
  rw [show m + 1 - (c + 1) = m - c by omega, show m + 1 - (0 + 1) = m by omega,
    crd_mono_top hsi m c j hc hj, claspTerm]

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The clasp scalar, explicitly:** `ζ_j b_j = Σ_{c ≤ j} b_c · claspTerm j c`, with
`b_c` the coefficients of `w_j`. -/
theorem claspEig_formula (j : ℕ) (hj : j ≤ m) :
    claspEig hsi m j * hwB (s ^ 2) (si ^ 2) m j j
      = ∑ c ∈ Finset.range (j + 1), hwB (s ^ 2) (si ^ 2) m j c * claspTerm hsi m j c := by
  have h := congrArg (fun y => crd m y j 0) (claspX_str hsi m hu hfact j 0 hj)
  simp only [str_zero, crd_smul] at h
  rw [hwV, crd_gv m _ j hj, if_pos (by omega)] at h
  rw [← h]
  rw [gv, map_sum, crd_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  rw [LinearMap.map_smul, crd_smul, crd_claspX_tmul hsi m c j (by
    have := Finset.mem_range.mp hc; omega) hj]

/-- The row `v_{m−c} ⊗ v_0` of `Ř⁻¹` has one entry. -/
theorem ent_rCheckInv_rowTop (c : ℕ) (hc : c ≤ m) (z : Fin (m + 1) × Fin (m + 1)) :
    ent (Ring.inverse Ř) (⟨m - c, by omega⟩, 0) z
      = if z = (0, ⟨m - c, by omega⟩) then
          capB hsi m 0 * cupA hsi m m * zpowOf s si hsi (wt m (m - c) * wt m m) else 0 := by
  obtain ⟨z1, z2⟩ := z
  rw [ent_rCheckInv hsi m hu hfact, ent_eq_crd]
  simp only [Fin.val_rev, Fin.val_zero]
  rw [show m + 1 - (0 + 1) = m by omega, rCheck_vbN_last hsi m _ (Nat.lt_succ_iff.mp z2.isLt),
    crd_smul, crd_vbN m _ _ _ _ le_rfl (Nat.lt_succ_iff.mp z2.isLt)]
  have := z1.isLt; have := z2.isLt
  by_cases h : z1 = 0 ∧ (z2 : ℕ) = m - c
  · obtain ⟨h1, h2⟩ := h
    subst h1
    rw [if_pos (by simp only [Fin.val_zero]; omega), if_pos (by ext <;> simp [h2]), h2, Fin.val_zero]
    ring
  · have hA : ¬(m + 1 - ((z1 : ℕ) + 1) = m ∧ m - c = (z2 : ℕ)) := fun hh =>
      h ⟨Fin.ext (by simp only [Fin.val_zero]; omega), by omega⟩
    have hB : ¬((z1, z2) = ((0 : Fin (m + 1)), (⟨m - c, by omega⟩ : Fin (m + 1)))) := by
      intro he; apply h; simp only [Prod.mk.injEq, Fin.ext_iff, Fin.val_zero] at he
      exact ⟨Fin.ext he.1, he.2⟩
    rw [if_neg hA, if_neg hB, mul_zero, mul_zero]

/-- The coefficient of the mirror clasp on `v_c ⊗ v_{j−c}` at `v_0 ⊗ v_j`. -/
noncomputable def claspBarTerm (j c : ℕ) : R :=
  capB hsi m c * cupA hsi m (m - j)
    * ((capB hsi m 0 * cupA hsi m m * zpowOf s si hsi (wt m (m - c) * wt m m))
      * (capB hsi m (j - c) * cupA hsi m c
        * (zpowOf s si hsi (wt m 0 * wt m (m - j + c)) * rcoefOf s si (m - j)
          * (∏ t ∈ Finset.range (m - j), qintOf (s ^ 2) (si ^ 2) (j + t + 1))
          * ∏ t ∈ Finset.range (m - j), qintOf (s ^ 2) (si ^ 2) (c + t + 1))))

theorem crd_claspXbar_tmul (c j : ℕ) (hc : c ≤ j) (hj : j ≤ m) :
    crd m (claspXbar hsi m (vbN m c ⊗ₜ vbN m (j - c))) 0 j = claspBarTerm hsi m j c := by
  have h := ent_eq_crd m (claspXbar hsi m) (0, ⟨j, by omega⟩) (⟨c, by omega⟩, ⟨j - c, by omega⟩)
  simp only [Fin.val_zero] at h
  rw [← h, claspXbar, ent_rotL, ent_mul, Finset.sum_eq_single (0, ⟨m - c, by omega⟩)]
  · have e1 : (Fin.rev (⟨c, by omega⟩ : Fin (m + 1))) = ⟨m - c, by omega⟩ := by
      ext; simp only [Fin.val_rev]; omega
    have e2 : (Fin.rev (⟨j, by omega⟩ : Fin (m + 1))) = ⟨m - j, by omega⟩ := by
      ext; simp only [Fin.val_rev]; omega
    rw [e1, e2, ent_rCheckInv_rowTop hsi m hu hfact c (by omega), if_pos rfl,
      ent_rCheckInv hsi m hu hfact, ent_eq_crd]
    simp only [Fin.val_rev, Fin.val_zero]
    rw [show m + 1 - (j - c + 1) = m - j + c by omega, show m + 1 - (m - c + 1) = c by omega,
      crd_rCheck_gen hsi m _ _ _ _ (Nat.sub_le m j) (by omega) (Nat.zero_le m),
      if_pos ⟨Nat.zero_le _, by omega⟩, show m - (m - j) = j by omega, Nat.sub_zero,
      claspBarTerm]
  · intro z _ hz
    have e1 : (Fin.rev (⟨c, by omega⟩ : Fin (m + 1))) = ⟨m - c, by omega⟩ := by
      ext; simp only [Fin.val_rev]; omega
    rw [e1, ent_rCheckInv_rowTop hsi m hu hfact c (by omega), if_neg hz, zero_mul]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **The mirror clasp scalar, explicitly:** `ζ̄_j b_0 = Σ_{c ≤ j} b_c · claspBarTerm j c`. -/
theorem claspBarEig_formula (j : ℕ) (hj : j ≤ m) :
    claspBarEig hsi m j * hwB (s ^ 2) (si ^ 2) m j 0
      = ∑ c ∈ Finset.range (j + 1), hwB (s ^ 2) (si ^ 2) m j c * claspBarTerm hsi m j c := by
  have h := congrArg (fun y => crd m y 0 j) (claspXbar_str hsi m hu hfact j 0 hj)
  simp only [str_zero, crd_smul] at h
  rw [hwV, crd_gv m _ j hj, if_pos (by omega)] at h
  rw [← h, gv, map_sum, crd_sum]
  refine Finset.sum_congr rfl fun c hc => ?_
  rw [LinearMap.map_smul, crd_smul, crd_claspXbar_tmul hsi m hu hfact c j (by
    have := Finset.mem_range.mp hc; omega) hj]

end Top

section QF

variable (q qi : R)

theorem qfact_mul_prod_up (n c : ℕ) :
    qfactOf q qi n * ∏ i ∈ Finset.range c, qintOf q qi (n + i + 1) = qfactOf q qi (n + c) := by
  induction c with
  | zero => rw [Finset.prod_range_zero, mul_one, add_zero]
  | succ c ih => rw [Finset.prod_range_succ, ← mul_assoc, ih, ← add_assoc, qfactOf_succ]

theorem prod_Ico_down (c a n : ℕ) :
    ∏ i ∈ Finset.Ico c (c + a), qintOf q qi (c + a + n - i)
      = ∏ i ∈ Finset.range a, qintOf q qi (n + i + 1) := by
  rw [Finset.prod_Ico_eq_prod_range, Nat.add_sub_cancel_left,
    ← Finset.prod_range_reflect (fun i => qintOf q qi (n + i + 1)) a]
  exact Finset.prod_congr rfl fun t ht => by
    have := Finset.mem_range.mp ht; congr 1; omega

end QF

section Vdv

variable {s si : R} (hsi : s * si = 1)

/-- `(−1)^{N−1}` times van der Veen's `k`-th summand of `C(n, t)` (`m = k + a + n`), in ring form:
`(−1)^{k+a} (q − q⁻¹)ⁿ [n+k]! [a+n]! s^{2a(a+n+1) − 2k(k+n+1) − n(n+1)} / ([n]! [k]! [a]!)`. -/
noncomputable def vdvRing (k a n : ℕ) : R :=
  (-1) ^ (k + a) * (s ^ 2 - si ^ 2) ^ n * qfactOf (s ^ 2) (si ^ 2) (n + k)
    * qfactOf (s ^ 2) (si ^ 2) (a + n)
    * zpowOf s si hsi (2 * a * (a + n + 1) - 2 * k * (k + n + 1) - n * (n + 1))
    * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) n) * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) k)
    * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) a)

theorem kapInv_zpow (m r : ℕ) :
    kapInv (s ^ 2) (si ^ 2) m r = zpowOf s si hsi (2 * r - 2 * (m - r : ℕ)) := by
  rw [kapInv, sq_pow_zpowOf hsi, sqi_pow_zpowOf hsi, ← zpowOf_add]
  congr 1; ring

theorem prod_kapInv_range (m a : ℕ) (ha : a ≤ m + 1) :
    ∏ t ∈ Finset.range a, kapInv (s ^ 2) (si ^ 2) m t
      = zpowOf s si hsi (2 * a * (a - 1) - 2 * a * m) := by
  induction a with
  | zero => simp [zpowOf]
  | succ a ih =>
    rw [Finset.prod_range_succ, ih (by omega), kapInv_zpow hsi m a, ← zpowOf_add]
    congr 1; push_cast [Nat.cast_sub (by omega : a ≤ m)]; ring

theorem prod_up_eq {q qi : R} (n c : ℕ) (hn : IsUnit (qfactOf q qi n)) :
    ∏ i ∈ Finset.range c, qintOf q qi (n + i + 1)
      = qfactOf q qi (n + c) * Ring.inverse (qfactOf q qi n) := by
  rw [← qfact_mul_prod_up q qi n c, mul_comm (qfactOf q qi n), mul_assoc,
    Ring.mul_inverse_cancel _ hn, mul_one]


theorem capB_eq (m x : ℕ) (hx : x ≤ m) (h1 : IsUnit (qfactOf (s ^ 2) (si ^ 2) (m - x)))
    (h2 : IsUnit (qfactOf (s ^ 2) (si ^ 2) x)) :
    capB hsi m x = (-1) ^ (m - x)
      * zpowOf s si hsi (-(2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1))))
      * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) (m - x)) * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x) := by
  have hX : IsUnit (cupA hsi m (m - x)) := by
    unfold cupA
    rw [show m - (m - x) = x by omega]
    exact (((isUnit_neg_one.pow _).mul (Units.isUnit _)).mul h1).mul h2
  have hxy : cupA hsi m (m - x) * ((-1) ^ (m - x)
      * zpowOf s si hsi (-(2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1))))
      * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) (m - x))
      * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x)) = 1 := by
    have e1 := Ring.mul_inverse_cancel _ h1
    have e2 := Ring.mul_inverse_cancel _ h2
    have e3 := zpowOf_mul_neg hsi (2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1)))
    have e4 : ((-1 : R) ^ (m - x)) * (-1) ^ (m - x) = 1 := by
      rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]
    unfold cupA
    rw [show m - (m - x) = x by omega]
    linear_combination (zpowOf s si hsi (2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1)))
      * zpowOf s si hsi (-(2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1))))
      * qfactOf (s ^ 2) (si ^ 2) (m - x) * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) (m - x))
      * qfactOf (s ^ 2) (si ^ 2) x * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x)) * e4
      + (qfactOf (s ^ 2) (si ^ 2) (m - x) * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) (m - x))
        * qfactOf (s ^ 2) (si ^ 2) x * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x)) * e3
      + (qfactOf (s ^ 2) (si ^ 2) x * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x)) * e1 + e2
  unfold capB
  calc Ring.inverse (cupA hsi m (m - x))
      = Ring.inverse (cupA hsi m (m - x)) * (cupA hsi m (m - x) * ((-1) ^ (m - x)
        * zpowOf s si hsi (-(2 * (((m - x : ℕ) : ℤ) * ((m : ℤ) - ((m - x : ℕ) : ℤ) - 1))))
        * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) (m - x))
        * Ring.inverse (qfactOf (s ^ 2) (si ^ 2) x))) := by rw [hxy, mul_one]
    _ = _ := Ring.inverse_mul_cancel_left _ _ hX

theorem capB_zero_mul (m : ℕ) (h : IsUnit (qfactOf (s ^ 2) (si ^ 2) m)) :
    capB hsi m 0 * cupA hsi m m = 1 := by
  unfold capB
  rw [Nat.sub_zero]
  exact Ring.inverse_mul_cancel _ (isUnit_cupA hsi m h m le_rfl)

theorem prod_kapInv_shift (m c a : ℕ) (h : c + a ≤ m) :
    (∏ i ∈ Finset.range c, kapInv (s ^ 2) (si ^ 2) m (c + a - 1 - i))
      * zpowOf s si hsi (2 * a * (a - 1) - 2 * a * m)
      = zpowOf s si hsi (2 * ((c + a : ℕ) : ℤ) * (((c + a : ℕ) : ℤ) - 1) - 2 * ((c + a : ℕ) : ℤ) * m) := by
  rw [← prod_kapInv_range hsi m a (by omega), ← prod_kapInv_range hsi m (c + a) (by omega),
    add_comm c a, ← Finset.prod_range_mul_prod_Ico _ (Nat.le_add_right a c),
    Finset.prod_Ico_eq_prod_range, Nat.add_sub_cancel_left, mul_comm,
    ← Finset.prod_range_reflect (fun i => kapInv (s ^ 2) (si ^ 2) m (a + i)) c]
  congr 1
  exact Finset.prod_congr rfl fun t ht => by
    have := Finset.mem_range.mp ht; congr 1; omega

theorem zpowOf_swap (hsi' : si * s = 1) (e : ℤ) : zpowOf si s hsi' e = zpowOf s si hsi (-e) := by
  have h1 : zpowOf si s hsi' e * zpowOf si s hsi' (-e) = 1 := zpowOf_mul_neg hsi' e
  have h2 : zpowOf si s hsi' (-e) = zpowOf s si hsi e := by
    unfold zpowOf; congr 1
    rw [zpow_neg, ← inv_zpow]; congr 1
  rw [h2] at h1
  have h3 := zpowOf_mul_neg hsi e
  linear_combination zpowOf s si hsi (-e) * h1 - zpowOf si s hsi' e * h3

theorem qfactOf_swap (n : ℕ) : qfactOf (si ^ 2) (s ^ 2) n = qfactOf (s ^ 2) (si ^ 2) n := by
  unfold qfactOf; exact Finset.prod_congr rfl fun k _ => qintOf_comm _ _ _

theorem hwB_claspTerm (m j c : ℕ) (hc : c ≤ j) (hj : j ≤ m)
    (hF : ∀ x ≤ m, IsUnit (qfactOf (s ^ 2) (si ^ 2) x)) :
    hwB (s ^ 2) (si ^ 2) m j c * claspTerm hsi m j c
      = hwB (s ^ 2) (si ^ 2) m j j * vdvRing hsi c (j - c) (m - j) := by
  obtain ⟨a, rfl⟩ : ∃ a, j = c + a := ⟨j - c, by omega⟩
  obtain ⟨n, rfl⟩ : ∃ n, m = c + a + n := ⟨m - (c + a), by omega⟩
  set F := qfactOf (s ^ 2) (si ^ 2) with hFdef
  have uN := hF n (by omega)
  have uC := hF c (by omega)
  have uA := hF a (by omega)
  have uAN := hF (a + n) (by omega)
  -- the cap coefficient, inverted
  have hcap : capB hsi (c + a + n) c = (-1) ^ (a + n)
      * zpowOf s si hsi (-(2 * ((a + n : ℕ) * ((c + a + n : ℕ) - (a + n : ℕ) - 1) : ℤ)))
      * Ring.inverse (F (a + n)) * Ring.inverse (F c) := by
    have hX := isUnit_cupA hsi (c + a + n) (hF _ le_rfl) (c + a + n - c) (by omega)
    have hxy : cupA hsi (c + a + n) (c + a + n - c) * ((-1) ^ (a + n)
        * zpowOf s si hsi (-(2 * ((a + n : ℕ) * ((c + a + n : ℕ) - (a + n : ℕ) - 1) : ℤ)))
        * Ring.inverse (F (a + n)) * Ring.inverse (F c)) = 1 := by
      have e1 := Ring.mul_inverse_cancel _ uAN
      have e2 := Ring.mul_inverse_cancel _ uC
      have e3 := zpowOf_mul_neg hsi (2 * ((a + n : ℕ) * ((c + a + n : ℕ) - (a + n : ℕ) - 1) : ℤ))
      have e4 : ((-1 : R) ^ (a + n)) * (-1) ^ (a + n) = 1 := by
        rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]
      unfold cupA
      rw [show c + a + n - c = a + n by omega, show c + a + n - (a + n) = c by omega]
      push_cast
      push_cast at e3
      linear_combination (zpowOf s si hsi (2 * ((a + n) * (c + a + n - (a + n) - 1)))
        * zpowOf s si hsi (-(2 * ((a + n) * (c + a + n - (a + n) - 1)))) * F (a + n)
        * Ring.inverse (F (a + n)) * F c * Ring.inverse (F c)) * e4
        + (F (a + n) * Ring.inverse (F (a + n)) * F c * Ring.inverse (F c)) * e3
        + (F c * Ring.inverse (F c)) * e1 + e2
    unfold capB
    calc Ring.inverse (cupA hsi (c + a + n) (c + a + n - c))
        = Ring.inverse (cupA hsi (c + a + n) (c + a + n - c))
          * (cupA hsi (c + a + n) (c + a + n - c) * ((-1) ^ (a + n)
            * zpowOf s si hsi (-(2 * ((a + n : ℕ) * ((c + a + n : ℕ) - (a + n : ℕ) - 1) : ℤ)))
            * Ring.inverse (F (a + n)) * Ring.inverse (F c))) := by rw [hxy, mul_one]
      _ = _ := Ring.inverse_mul_cancel_left _ _ hX
  have hK : ∏ i ∈ Finset.range (c + a), kapInv (s ^ 2) (si ^ 2) (c + a + n) (c + a - 1 - i)
      = (∏ i ∈ Finset.range c, kapInv (s ^ 2) (si ^ 2) (c + a + n) (c + a - 1 - i))
        * zpowOf s si hsi (2 * a * (a - 1) - 2 * a * (c + a + n : ℕ)) := by
    rw [← Finset.prod_range_mul_prod_Ico _ (Nat.le_add_right c a), Finset.prod_Ico_eq_prod_range,
      Nat.add_sub_cancel_left, ← prod_kapInv_range hsi (c + a + n) a (by omega),
      ← Finset.prod_range_reflect (fun t => kapInv (s ^ 2) (si ^ 2) (c + a + n) t) a]
    congr 1
    exact Finset.prod_congr rfl fun t ht => by
      have := Finset.mem_range.mp ht; congr 1; omega
  unfold hwB claspTerm vdvRing rcoefOf
  rw [hcap, hK]
  unfold cupA
  simp only [show c + a + n - (c + a) = n by omega, show c + a - c = a by omega,
    show c + a + n - (c + a + n) = 0 by omega, Finset.Ico_self, Finset.prod_empty, mul_one,
    prod_Ico_down, prod_up_eq _ _ uN, prod_up_eq _ _ uA, ← hFdef]
  rw [show n + (c + a) = c + a + n by omega, show n + a = a + n by omega,
    ← zpowOf_natCast s si hsi (n * (n - 1)), show c + a + n - c = a + n by omega]
  have hF0 : F 0 = 1 := by rw [hFdef, qfactOf, Finset.prod_range_zero]
  rw [hF0, mul_one]
  have eAN := Ring.mul_inverse_cancel _ uAN
  have eN := Ring.mul_inverse_cancel _ uN
  have hnn : ((n * (n - 1) : ℕ) : ℤ) = (n : ℤ) * ((n : ℤ) - 1) := by
    rcases n with _ | n
    · simp
    · push_cast [Nat.add_sub_cancel]; ring
  have hz : zpowOf s si hsi (-(2 * (((a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((a + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * (((c + a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((c + a + n : ℕ) : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) a * wt (c + a + n) (c + a + n))
      * zpowOf s si hsi (wt (c + a + n) (c + a) * wt (c + a + n) (a + n))
      * zpowOf s si hsi ((n * (n - 1) : ℕ) : ℤ)
      = zpowOf s si hsi (2 * (a : ℤ) * ((a : ℤ) - 1) - 2 * (a : ℤ) * ((c + a + n : ℕ) : ℤ))
        * zpowOf s si hsi (2 * (a : ℤ) * ((a : ℤ) + (n : ℤ) + 1) - 2 * (c : ℤ) * ((c : ℤ) + (n : ℤ) + 1)
          - (n : ℤ) * ((n : ℤ) + 1)) := by
    simp only [← zpowOf_add]
    congr 1
    rw [hnn]; unfold wt; push_cast; ring
  have hsg : ((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ (c + a + n))
      = (-1) ^ (c + a) * (-1) ^ (c + a) := by
    rw [← pow_add, ← pow_add, ← pow_add, show c + (a + n) + (c + a + n) = 2 * (c + a + n) by ring,
      ← two_mul, pow_mul, pow_mul, neg_one_sq, one_pow, one_pow]
  linear_combination
    ((∏ i ∈ Finset.range c, kapInv (s ^ 2) (si ^ 2) (c + a + n) (c + a - 1 - i))
      * (s ^ 2 - si ^ 2) ^ n * F (n + c) * F (a + n) * F (c + a + n) * Ring.inverse (F n)
      * Ring.inverse (F n) * Ring.inverse (F c) * Ring.inverse (F a)) *
    (((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ (c + a + n))
      * (zpowOf s si hsi (-(2 * (((a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((a + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * (((c + a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((c + a + n : ℕ) : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) a * wt (c + a + n) (c + a + n))
      * zpowOf s si hsi (wt (c + a + n) (c + a) * wt (c + a + n) (a + n))
      * zpowOf s si hsi ((n * (n - 1) : ℕ) : ℤ))
      * (F n * Ring.inverse (F n) * eAN + eN)
      + ((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ (c + a + n)) * hz
      + (zpowOf s si hsi (2 * (a : ℤ) * ((a : ℤ) - 1) - 2 * (a : ℤ) * ((c + a + n : ℕ) : ℤ))
        * zpowOf s si hsi (2 * (a : ℤ) * ((a : ℤ) + (n : ℤ) + 1) - 2 * (c : ℤ) * ((c : ℤ) + (n : ℤ) + 1)
          - (n : ℤ) * ((n : ℤ) + 1))) * hsg)

theorem hwB_claspBarTerm (m j c : ℕ) (hc : c ≤ j) (hj : j ≤ m)
    (hF : ∀ x ≤ m, IsUnit (qfactOf (s ^ 2) (si ^ 2) x)) (hsi' : si * s = 1) :
    hwB (s ^ 2) (si ^ 2) m j c * claspBarTerm hsi m j c
      = hwB (s ^ 2) (si ^ 2) m j 0 * vdvRing hsi' (j - c) c (m - j) := by
  obtain ⟨a, rfl⟩ : ∃ a, j = c + a := ⟨j - c, by omega⟩
  obtain ⟨n, rfl⟩ : ∃ n, m = c + a + n := ⟨m - (c + a), by omega⟩
  set F := qfactOf (s ^ 2) (si ^ 2) with hFdef
  have uN := hF n (by omega)
  have uC := hF c (by omega)
  have uA := hF a (by omega)
  have uAN := hF (a + n) (by omega)
  have uCN := hF (c + n) (by omega)
  have uCA := hF (c + a) (by omega)
  have hP0 : ∏ i ∈ Finset.Ico 0 (c + a), qintOf (s ^ 2) (si ^ 2) (c + a + n - i)
      = F (c + a + n) * Ring.inverse (F n) := by
    have := prod_Ico_down (s ^ 2) (si ^ 2) 0 (c + a) n
    simp only [zero_add] at this
    rw [this, prod_up_eq _ _ uN, show n + (c + a) = c + a + n by omega]
  have hKs := prod_kapInv_shift hsi (c + a + n) c a (by omega)
  unfold hwB claspBarTerm vdvRing rcoefOf
  rw [capB_zero_mul hsi _ (hF _ le_rfl), one_mul,
    capB_eq hsi (c + a + n) c (by omega) (by rw [show c + a + n - c = a + n by omega]; exact uAN) uC,
    capB_eq hsi (c + a + n) (c + a - c) (by omega)
      (by rw [show c + a + n - (c + a - c) = c + n by omega]; exact uCN)
      (by rw [show c + a - c = a by omega]; exact uA)]
  unfold cupA
  simp only [show c + a + n - (c + a) = n by omega, show c + a - c = a by omega,
    show c + a + n - c = a + n by omega, show c + a + n - a = c + n by omega,
    show c + a + n - n = c + a by omega, Finset.prod_empty, mul_one,
    Finset.range_zero, pow_zero, one_mul, hP0,
    prod_Ico_down, prod_up_eq _ _ uN, prod_up_eq _ _ uC, prod_up_eq _ _ uCA, qfactOf_swap,
    zpowOf_swap hsi hsi', ← hFdef]
  have hK' : ∏ i ∈ Finset.range c, kapInv (s ^ 2) (si ^ 2) (c + a + n) (c + a - 1 - i)
      = zpowOf s si hsi (2 * ((c + a : ℕ) : ℤ) * (((c + a : ℕ) : ℤ) - 1)
          - 2 * ((c + a : ℕ) : ℤ) * ((c + a + n : ℕ) : ℤ))
        * zpowOf s si hsi (-(2 * (a : ℤ) * ((a : ℤ) - 1) - 2 * (a : ℤ) * ((c + a + n : ℕ) : ℤ))) := by
    rw [← hKs, mul_assoc, zpowOf_mul_neg, mul_one]
  rw [hK', ← zpowOf_natCast s si hsi (n * (n - 1)), show n + c = c + n by omega,
    show n + a = a + n by omega, show si ^ 2 - s ^ 2 = (-1) * (s ^ 2 - si ^ 2) by ring, mul_pow]
  have e1 := Ring.mul_inverse_cancel _ uAN
  have e2 := Ring.mul_inverse_cancel _ uN
  have e3 := Ring.mul_inverse_cancel _ uCA
  have e4 := Ring.mul_inverse_cancel _ uCN
  have e5 := Ring.mul_inverse_cancel _ uC
  have hnn : ((n * (n - 1) : ℕ) : ℤ) = (n : ℤ) * ((n : ℤ) - 1) := by
    rcases n with _ | n
    · simp
    · push_cast [Nat.add_sub_cancel]; ring
  have hz : (zpowOf s si hsi (2 * ((c + a : ℕ) : ℤ) * (((c + a : ℕ) : ℤ) - 1)
          - 2 * ((c + a : ℕ) : ℤ) * ((c + a + n : ℕ) : ℤ))
        * zpowOf s si hsi (-(2 * (a : ℤ) * ((a : ℤ) - 1) - 2 * (a : ℤ) * ((c + a + n : ℕ) : ℤ)))
      * zpowOf s si hsi (-(2 * (((a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((a + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * ((n : ℤ) * (((c + a + n : ℕ) : ℤ) - (n : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) (a + n) * wt (c + a + n) (c + a + n))
      * zpowOf s si hsi (-(2 * (((c + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((c + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * ((c : ℤ) * (((c + a + n : ℕ) : ℤ) - (c : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) 0 * wt (c + a + n) (c + n))
      * zpowOf s si hsi ((n * (n - 1) : ℕ) : ℤ)) = (zpowOf s si hsi (-(2 * (c : ℤ) * ((c : ℤ) + (n : ℤ) + 1)
      - 2 * (a : ℤ) * ((a : ℤ) + (n : ℤ) + 1) - (n : ℤ) * ((n : ℤ) + 1)))) := by
    simp only [← zpowOf_add]
    congr 1
    rw [hnn]; unfold wt; push_cast; ring
  have hsg : ((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ n * (-1) ^ (c + n) * (-1) ^ c) = (-1) ^ (a + c) * (-1) ^ n := by
    rw [← pow_add, ← pow_add, ← pow_add, ← pow_add, ← pow_add,
      show c + (a + n) + n + (c + n) + c = (a + c + n) + 2 * (c + n) by ring, pow_add, pow_mul,
      neg_one_sq, one_pow, mul_one, pow_add]
  linear_combination ((F (c + n) * F (a + n) * F (c + a + n) * Ring.inverse (F n) * Ring.inverse (F n)
    * Ring.inverse (F a) * Ring.inverse (F c) * (s ^ 2 - si ^ 2) ^ n) * ((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ n * (-1) ^ (c + n) * (-1) ^ c) * (zpowOf s si hsi (2 * ((c + a : ℕ) : ℤ) * (((c + a : ℕ) : ℤ) - 1)
          - 2 * ((c + a : ℕ) : ℤ) * ((c + a + n : ℕ) : ℤ))
        * zpowOf s si hsi (-(2 * (a : ℤ) * ((a : ℤ) - 1) - 2 * (a : ℤ) * ((c + a + n : ℕ) : ℤ)))
      * zpowOf s si hsi (-(2 * (((a + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((a + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * ((n : ℤ) * (((c + a + n : ℕ) : ℤ) - (n : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) (a + n) * wt (c + a + n) (c + a + n))
      * zpowOf s si hsi (-(2 * (((c + n : ℕ) : ℤ) * (((c + a + n : ℕ) : ℤ) - ((c + n : ℕ) : ℤ) - 1))))
      * zpowOf s si hsi (2 * ((c : ℤ) * (((c + a + n : ℕ) : ℤ) - (c : ℤ) - 1)))
      * zpowOf s si hsi (wt (c + a + n) 0 * wt (c + a + n) (c + n))
      * zpowOf s si hsi ((n * (n - 1) : ℕ) : ℤ))) * (e1 + (F (a + n) * Ring.inverse (F (a + n))) * e2 + (F (a + n) * Ring.inverse (F (a + n))) * (F n * Ring.inverse (F n)) * e3
      + (F (a + n) * Ring.inverse (F (a + n))) * (F n * Ring.inverse (F n)) * (F (c + a) * Ring.inverse (F (c + a))) * e4 + (F (a + n) * Ring.inverse (F (a + n))) * (F n * Ring.inverse (F n)) * (F (c + a) * Ring.inverse (F (c + a))) * (F (c + n) * Ring.inverse (F (c + n))) * e5)
    + ((F (c + n) * F (a + n) * F (c + a + n) * Ring.inverse (F n) * Ring.inverse (F n)
    * Ring.inverse (F a) * Ring.inverse (F c) * (s ^ 2 - si ^ 2) ^ n) * ((-1 : R) ^ c * (-1) ^ (a + n) * (-1) ^ n * (-1) ^ (c + n) * (-1) ^ c)) * hz + ((F (c + n) * F (a + n) * F (c + a + n) * Ring.inverse (F n) * Ring.inverse (F n)
    * Ring.inverse (F a) * Ring.inverse (F c) * (s ^ 2 - si ^ 2) ^ n) * (zpowOf s si hsi (-(2 * (c : ℤ) * ((c : ℤ) + (n : ℤ) + 1)
      - 2 * (a : ℤ) * ((a : ℤ) + (n : ℤ) + 1) - (n : ℤ) * ((n : ℤ) + 1))))) * hsg

end Vdv

section ClaspValue

variable {s si : R} (hsi : s * si = 1) (m : ℕ)
  (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hsi hu hfact

theorem isUnit_hwB_last (j : ℕ) (hj : j ≤ m) : IsUnit (hwB (s ^ 2) (si ^ 2) m j j) := by
  have hs : IsUnit s := IsUnit.of_mul_eq_one (a := s) si hsi
  have hsi' : IsUnit si := IsUnit.of_mul_eq_one (a := si) s (by rw [mul_comm]; exact hsi)
  rw [hwB_last _ _ m j hj]
  refine ((isUnit_neg_one.pow j).mul (isUnit_hwB_zero _ _ m j (hint_hw m hu hfact j hj))).mul ?_
  exact IsUnit.prod_iff.mpr fun i _ => ((hsi'.pow 2).pow _).mul ((hs.pow 2).pow _)

/-- **The clasp scalar is van der Veen's sum**: `ζ_j = Σ_{k ≤ j} C_k(j − k, m − j)`
(`vdvRing`), over any commutative ring. -/
theorem claspEig_eq (j : ℕ) (hj : j ≤ m) :
    claspEig hsi m j = ∑ c ∈ Finset.range (j + 1), vdvRing hsi c (j - c) (m - j) := by
  have hb := isUnit_hwB_last hsi m hu hfact j hj
  have h := claspEig_formula hsi m hu hfact j hj
  rw [Finset.sum_congr rfl (fun c hc => hwB_claspTerm hsi m j c
    (by have := Finset.mem_range.mp hc; omega) hj
    (fun x hx => isUnit_qfactOf_of_le (by omega) hfact)), ← Finset.mul_sum, mul_comm] at h
  exact hb.mul_right_inj.mp h

/-- **The mirror clasp scalar is van der Veen's sum at `s⁻¹`**:
`ζ̄_j = Σ_{k ≤ j} C_{j−k}(k, m − j)` evaluated at `(si, s)`. -/
theorem claspBarEig_eq (hsi' : si * s = 1) (j : ℕ) (hj : j ≤ m) :
    claspBarEig hsi m j = ∑ c ∈ Finset.range (j + 1), vdvRing hsi' (j - c) c (m - j) := by
  have hb := isUnit_hwB_zero _ _ m j (hint_hw m hu hfact j hj)
  have h := claspBarEig_formula hsi m hu hfact j hj
  rw [Finset.sum_congr rfl (fun c hc => hwB_claspBarTerm hsi m j c
    (by have := Finset.mem_range.mp hc; omega) hj
    (fun x hx => isUnit_qfactOf_of_le (by omega) hfact) hsi'), ← Finset.mul_sum, mul_comm] at h
  exact hb.mul_right_inj.mp h

end ClaspValue

end QOU.Mass.QuantumSl2.Alg
