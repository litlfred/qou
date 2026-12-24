import HeckeTemperleyLieb.TemperleyLiebAlgebra
import HeckeTemperleyLieb.TLRootOfUnitySMatrixNondegenerate

/-!
# The Kazhdan–Wenzl sign for `sl₂`: what the fusion rules cannot see, and what fixes it

Literature: Kazhdan–Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. 16 (1993)
111–136; Tuba–Wenzl, *On braided tensor categories of type BCD*, J. reine angew. Math. 581 (2005)
31–69 (arXiv math/0301142). For `sl_N` fusion rules the monoidal category is `Rep U_q(sl_N)` up to
a twist by an `N`-th root of unity; for `N = 2` the twist is one sign. Diagrammatically it is
`δ ↦ −δ` on the loop value (equivalently `q ↦ −q`). Müger, *Galois theory for braided tensor
categories and the modular closure*, Adv. Math. 150 (2000) 151–201, and Bruguières, Math. Ann. 316
(2000) 215–236, give the transparent-object criterion used in §4.

## What is proved (all over a commutative ring or domain, no analysis)

1. `signTwistEquiv`: `e_i ↦ −e_i` is an `R`-algebra isomorphism `TL(δ) ≃ TL(−δ)` for every index
   type and adjacency. So every invariant of the algebra tower (Bratteli diagram, branching,
   generic fusion multiplicities) is the same for both signs. **The fusion rules cannot fix the
   sign.**
2. `qIntBal_neg`: `[n]_{−ζ} = (−1)^{n+1}·[n]_ζ`. Hence `qdim_neg`: the quantum dimension of the
   simple `f_j` changes by `(−1)^j`, the Frobenius–Schur sign of spin `j/2`; and `sMatrix_neg`:
   `S_{ij}(−ζ) = (−1)^{(i+1)(j+1)+1}·S_{ij}(ζ)`. **Traces do see the sign.** But
   `colourWeight_sign_blind`: the colour weights `w_k = [k+1]/[2]^k` (N13 trace of `P_k`) do not, and
   `electronUnit_sign_blind`: neither does the electron ring mass `[4]/q³`.
3. `neg_isPrimitiveRoot_of_even`: if `ℓ = k + 2` is even, `−ζ = ζ^{ℓ+1}` is again a primitive
   `2ℓ`-th root, so the twisted matrix is the `S`-matrix at a Galois conjugate root and is
   nondegenerate (`sMatrix_neg_det_ne_zero_of_even`). At even level both signs are modular and
   differ by a Galois automorphism (the Ng–Schauenburg / Dong–Lin–Ng Galois action).
4. `twisted_last_transparent_of_odd`: if `ℓ` is odd, in the twisted data the invertible simple
   `f_k` is **transparent**: `S_{ik}(−ζ) = d_i(−ζ)·d_k(−ζ)` for every `i`, with `d_k(−ζ) = −1`.
   So `sMatrix_neg_det_eq_zero_of_odd`: the twisted `S` is degenerate and the twisted category
   has a nontrivial Müger centre. **At odd level, nondegeneracy of the braiding fixes the sign**;
   at even level it does not.

5. `positivity_fixes_sign`: at `q > 0` all quantum dimensions are positive and `[2]_{−q} < 0`, so
   positivity of dimensions (unitarity) fixes the sign at every positive `q`, in particular at the
   pinned `q₀`. `positivity_blind_to_inversion`: positivity cannot see `q ↦ q⁻¹` (the time bit χ).

Reading (not a theorem): of the open sign bits, the `sl₂` Kazhdan–Wenzl sign is the one the fusion
rules leave free; a modularity requirement removes it at odd level only. Nothing here adopts a sign
bit.

No empirical input.
-/

namespace QOU.HeckeTemperleyLieb.SignTwist

open QOU.MathlibExt.TemperleyLieb QOU.HeckeTemperleyLieb.TLRootOfUnity Finset

/-! ## 1. The algebra tower is blind to the sign -/

section Algebra

universe u v
variable {R : Type v} [CommRing R] {B : Type u} {Adj : B → B → Prop}

/-- `e_i ↦ −e_i`, from loop value `δ` to loop value `δ'` with `δ' = −δ`. -/
noncomputable def signTwist (δ δ' : R) (h : δ' = -δ) :
    TemperleyLiebAlgebra R δ Adj →ₐ[R] TemperleyLiebAlgebra R δ' Adj :=
  lift R δ Adj (fun i => -e R δ' Adj i)
    (fun i => by
      rw [neg_mul_neg, e_sq, h, map_neg, neg_mul, mul_neg])
    (fun i j hij => by
      rw [neg_mul_neg, mul_neg, e_adjacent hij])
    (fun i j hij => by
      rw [neg_mul_neg, neg_mul_neg, e_farCommute hij])

@[simp] theorem signTwist_e (δ δ' : R) (h : δ' = -δ) (i : B) :
    signTwist (Adj := Adj) δ δ' h (e R δ Adj i) = -e R δ' Adj i := by
  simp [signTwist]

/-- **The sign twist is an isomorphism** `TL(δ) ≃ₐ TL(−δ)`. -/
noncomputable def signTwistEquiv (δ δ' : R) (h : δ' = -δ) :
    TemperleyLiebAlgebra R δ Adj ≃ₐ[R] TemperleyLiebAlgebra R δ' Adj :=
  AlgEquiv.ofAlgHom (signTwist δ δ' h) (signTwist δ' δ (by rw [h, neg_neg]))
    (hom_ext R δ' Adj _ _ (fun i => by simp))
    (hom_ext R δ Adj _ _ (fun i => by simp))

end Algebra

/-! ## 2. Traces see the sign -/

section Traces

variable {R : Type*} [CommRing R]

theorem val_neg_zpow_nat (ζ : Rˣ) (n : ℕ) :
    (((-ζ) ^ (n : ℤ) : Rˣ) : R) = (-1) ^ n * ((ζ ^ (n : ℤ) : Rˣ) : R) := by
  rw [zpow_natCast, zpow_natCast, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val,
    Units.val_neg, neg_pow]

theorem val_neg_inv (ζ : Rˣ) : (((-ζ)⁻¹ : Rˣ) : R) = -((ζ⁻¹ : Rˣ) : R) := by
  rw [inv_neg, Units.val_neg]

/-- `[n]_{−ζ} = (−1)^{n+1}·[n]_ζ`. -/
theorem qIntBal_neg (ζ : Rˣ) (n : ℕ) :
    qIntBal (-ζ) n = (-1) ^ (n + 1) * qIntBal ζ n := by
  induction n with
  | zero => simp [qIntBal]
  | succ n ih =>
    simp only [qIntBal]
    rw [val_neg_zpow_nat, val_neg_inv, ih]
    ring

/-- **Frobenius–Schur sign.** The quantum dimension `d_j = [j+1]` of `f_j` changes by `(−1)^j`. -/
theorem qdim_neg (ζ : Rˣ) (j : ℕ) :
    qIntBal (-ζ) (j + 1) = (-1) ^ j * qIntBal ζ (j + 1) := by
  rw [qIntBal_neg, pow_succ, pow_succ]; ring

theorem sMatrix_neg (ζ : Rˣ) (k : ℕ) (i j : Fin (k + 1)) :
    sMatrix (-ζ) k i j = (-1) ^ ((i.val + 1) * (j.val + 1) + 1) * sMatrix ζ k i j := by
  simp only [sMatrix, qIntBal_neg]

/-- **The colour weights are blind to the sign.** `w_k = [k+1]/[2]^k` (former N16, the N13 trace of
`P_k`) is unchanged by `ζ ↦ −ζ`; stated without division as
`[k+1]_{−ζ}·[2]_ζ^k = [k+1]_ζ·[2]_{−ζ}^k`. -/
theorem colourWeight_sign_blind (ζ : Rˣ) (k : ℕ) :
    qIntBal (-ζ) (k + 1) * qIntBal ζ 2 ^ k = qIntBal ζ (k + 1) * qIntBal (-ζ) 2 ^ k := by
  rw [qdim_neg, show (2 : ℕ) = 1 + 1 from rfl, qdim_neg ζ 1, mul_pow, ← pow_mul]
  ring

/-- **The electron unit is blind to the sign.** The ring mass `m_e = [4]/q³` (balanced bracket,
`= (q²+1)(q⁴+1)/q⁶`) is unchanged by `ζ ↦ −ζ`. -/
theorem electronUnit_sign_blind (ζ : Rˣ) :
    qIntBal (-ζ) 4 * (((-ζ) ^ (-3 : ℤ) : Rˣ) : R) = qIntBal ζ 4 * ((ζ ^ (-3 : ℤ) : Rˣ) : R) := by
  rw [qIntBal_neg, zpow_neg, zpow_neg, show (3 : ℤ) = ((3 : ℕ) : ℤ) from rfl, zpow_natCast,
    zpow_natCast, neg_pow, ← inv_pow, ← inv_pow, inv_neg, neg_pow ζ⁻¹ 3, Units.val_mul]
  have : (((-1 : Rˣ) ^ 3 : Rˣ) : R) = -1 := by
    rw [Units.val_pow_eq_pow_val, Units.val_neg, Units.val_one]; norm_num
  rw [this]
  ring

end Traces

/-! ## 3. Even level: the twist is a Galois conjugation -/

section Even

variable {R : Type*} [CommRing R]

/-- For `ℓ` even and `ζ` a primitive `2ℓ`-th root, `−ζ` is again a primitive `2ℓ`-th root. -/
theorem neg_isPrimitiveRoot_of_even {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (he : Even ℓ)
    (hζ : MathlibExt.RegularRoot ζ (2 * ℓ)) : IsPrimitiveRoot (-ζ) (2 * ℓ) := by
  have hm : -ζ = ζ ^ (ℓ + 1) := by
    rw [pow_succ, pow_half_eq_neg_one hℓ hζ, neg_one_mul]
  rw [hm]
  apply hζ.primitive.pow_of_coprime
  rw [Nat.coprime_comm, Nat.Coprime, Nat.gcd_comm]
  obtain ⟨m, rfl⟩ := he
  have h1 : Nat.Coprime (m + m + 1) 2 := by
    apply Nat.Coprime.symm
    rw [Nat.prime_two.coprime_iff_not_dvd]; omega
  have h2 : Nat.Coprime (m + m + 1) (m + m) := by
    have : m + m + 1 = (m + m) + 1 := rfl
    rw [this, Nat.coprime_self_add_left]; exact Nat.coprime_one_left _
  have := Nat.Coprime.mul_right h1 h2
  rw [Nat.Coprime] at this
  simpa [Nat.gcd_comm] using this

/-- The same for regular roots. -/
theorem neg_regularRoot_of_even {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (he : Even ℓ)
    (hζ : MathlibExt.RegularRoot ζ (2 * ℓ)) : MathlibExt.RegularRoot (-ζ) (2 * ℓ) := by
  have hp := neg_isPrimitiveRoot_of_even hℓ he hζ
  have hm : -ζ = ζ ^ ((ℓ + 1 : ℕ) : ℤ) := by
    rw [zpow_natCast, pow_succ, pow_half_eq_neg_one hℓ hζ, neg_one_mul]
  rw [hm] at hp ⊢
  exact hζ.zpow_of_primitive hp

theorem sMatrix_neg_det_regular_of_even {ζ : Rˣ} (k : ℕ) (he : Even (k + 2))
    (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) : (sMatrix (-ζ) k).det ∈ nonZeroDivisors R :=
  sMatrix_det_regular k (neg_regularRoot_of_even (by omega) he hζ)

end Even

/-! ## 4. Odd level: the twist makes `f_k` transparent -/

section Odd

variable {R : Type*} [CommRing R]

/-- `[(i+1)(ℓ−1)]_ζ = (−1)^i·[i+1]_ζ` at a primitive `2ℓ`-th root (the invertible simple `f_k`,
`k = ℓ − 2`, acts on `f_i` by the sign `(−1)^i`). Stated after multiplying by `ζ − ζ⁻¹`. -/
theorem qDelta_mul_last {ζ : Rˣ} {ℓ : ℕ} (hℓ : 0 < ℓ) (hζ : MathlibExt.RegularRoot ζ (2 * ℓ)) (a : ℕ) :
    qDelta ζ * qIntBal ζ (a * (ℓ - 1)) = (-1) ^ (a + 1) * (qDelta ζ * qIntBal ζ a) := by
  rw [qDelta_mul_qInt, qDelta_mul_qInt]
  have hm : ζ ^ (ℓ : ℤ) = -1 := by rw [zpow_natCast]; exact pow_half_eq_neg_one hℓ hζ
  have e1 : ((a * (ℓ - 1) : ℕ) : ℤ) = (ℓ : ℤ) * a + (-(a : ℤ)) := by
    push_cast [Nat.cast_sub (by omega : 1 ≤ ℓ)]; ring
  have e2 : -(((a * (ℓ - 1) : ℕ) : ℤ)) = (ℓ : ℤ) * (-(a : ℤ)) + (a : ℤ) := by
    rw [e1]; ring
  rw [e2, e1, zpow_add, zpow_add, zpow_mul, zpow_mul, hm, Units.val_mul, Units.val_mul]
  have hp : ∀ m : ℤ, (((-1 : Rˣ) ^ m : Rˣ) : R) = (-1) ^ (a + 1) * (-1) ^ (a + 1) *
      (((-1 : Rˣ) ^ m : Rˣ) : R) := by
    intro m; rw [← pow_add, ← two_mul, pow_mul]; simp
  have ha : (((-1 : Rˣ) ^ (a : ℤ) : Rˣ) : R) = (-1) ^ a := by simp
  have hna : (((-1 : Rˣ) ^ (-(a : ℤ)) : Rˣ) : R) = (-1) ^ a := by
    rw [zpow_neg, zpow_natCast, ← inv_pow, inv_neg_one]; simp
  rw [ha, hna, pow_succ]
  ring

/-- With `ℓ` odd, the twisted quantum dimension of `f_k` is `−1`. -/
theorem twisted_qdim_last_of_odd {ζ : Rˣ} (k : ℕ) (ho : Odd (k + 2))
    (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) : qIntBal (-ζ) (k + 1) = -1 := by
  have hd := qDelta_regular k hζ
  have h := qDelta_mul_last (by omega) hζ 1
  rw [one_mul, show k + 2 - 1 = k + 1 by omega] at h
  have h1 : qIntBal ζ (k + 1) = 1 := by
    have : qIntBal ζ 1 = 1 := by simp [qIntBal]
    rw [this] at h
    exact cancel_regular hd (by rw [h]; ring)
  rw [qdim_neg, h1, mul_one]
  obtain ⟨m, hm⟩ := ho
  rw [show k = 2 * m - 1 by omega]
  rcases m with _ | m
  · omega
  · rw [show 2 * (m + 1) - 1 = 2 * m + 1 by omega, pow_succ, pow_mul]; simp

/-- **Transparency.** With `ℓ` odd, for every `i`, `S_{ik}(−ζ) = d_i(−ζ)·d_k(−ζ)`: the invertible
simple `f_k` braids trivially with everything in the twisted data (Müger centre). -/
theorem twisted_last_transparent_of_odd {ζ : Rˣ} (k : ℕ) (ho : Odd (k + 2))
    (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) (i : Fin (k + 1)) :
    sMatrix (-ζ) k i (Fin.last k) = sMatrix (-ζ) k i 0 * sMatrix (-ζ) k 0 (Fin.last k) := by
  have hd := qDelta_regular k hζ
  simp only [sMatrix, Fin.val_last, Fin.val_zero, zero_add, mul_one, one_mul]
  rw [twisted_qdim_last_of_odd k ho hζ, qIntBal_neg, qIntBal_neg]
  have h := qDelta_mul_last (by omega) hζ (i.val + 1)
  rw [show k + 2 - 1 = k + 1 by omega] at h
  have h' : qIntBal ζ ((i.val + 1) * (k + 1)) = (-1) ^ (i.val + 1 + 1) * qIntBal ζ (i.val + 1) :=
    cancel_regular hd (by rw [h]; ring)
  rw [h']
  obtain ⟨m, hm⟩ := ho
  have hk : k + 1 = 2 * m := by omega
  have hs : ∀ n : ℕ, (-1 : R) ^ (n * (k + 1) + 1) = -1 := fun n => by
    rw [hk, show n * (2 * m) + 1 = 2 * (n * m) + 1 by ring, pow_succ, pow_mul]; simp
  rw [hs]
  ring

/-- **Degeneracy.** With `ℓ` odd (so `k ≥ 1`), the twisted `S`-matrix has column `k` equal to
`d_k` times column `0`, so its determinant vanishes: the twisted braiding is not modular. -/
theorem sMatrix_neg_det_eq_zero_of_odd {ζ : Rˣ} (k : ℕ) (ho : Odd (k + 2))
    (hζ : MathlibExt.RegularRoot ζ (2 * (k + 2))) : (sMatrix (-ζ) k).det = 0 := by
  have hk : (0 : Fin (k + 1)) ≠ Fin.last k := by
    intro h
    have := congrArg Fin.val h
    simp at this
    obtain ⟨m, hm⟩ := ho; omega
  set S := sMatrix (-ζ) k with hSdef
  set c := S 0 (Fin.last k) with hcdef
  have hcol : ∀ i, S i (Fin.last k) = c * S i 0 := fun i => by
    have := twisted_last_transparent_of_odd k ho hζ i
    rw [← hSdef] at this
    rw [this, hcdef]; ring
  have hupd : S.updateCol (Fin.last k) (fun i => S i (Fin.last k) + (-c) • S i 0) =
      S.updateCol (Fin.last k) 0 := by
    ext i j
    by_cases hj : j = Fin.last k
    · subst hj; simp [hcol]
    · simp [Matrix.updateCol_ne hj]
  have h1 : S.det = (S.updateCol (Fin.last k) 0).det := by
    rw [← hupd, Matrix.det_updateCol_add_smul_self S hk.symm]
  rw [h1]
  exact Matrix.det_eq_zero_of_column_eq_zero (Fin.last k) (fun i => by simp)

end Odd

/-! ## 5. Positivity fixes the sign at every positive `q`, and is blind to `q ↦ q⁻¹` -/

section Positivity

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- In an ordered commutative ring, the inverse of a positive unit is positive. -/
theorem inv_unit_pos (q : Kˣ) (hq : 0 < (q : K)) : 0 < ((q⁻¹ : Kˣ) : K) := by
  have h : (q : K) * ((q⁻¹ : Kˣ) : K) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  exact pos_of_mul_pos_right (h ▸ one_pos) hq.le

theorem qIntBal_nonneg (q : Kˣ) (hq : 0 < (q : K)) (n : ℕ) : 0 ≤ qIntBal q n := by
  induction n with
  | zero => simp [qIntBal]
  | succ n ih =>
    simp only [qIntBal]
    have h1 : 0 < ((q ^ (n : ℤ) : Kˣ) : K) := by
      rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hq n
    have h2 : 0 < ((q⁻¹ : Kˣ) : K) := inv_unit_pos q hq
    exact add_nonneg h1.le (mul_nonneg h2.le ih)

/-- **Every quantum dimension is positive at `q > 0`.** -/
theorem qIntBal_pos (q : Kˣ) (hq : 0 < (q : K)) {n : ℕ} (hn : 1 ≤ n) : 0 < qIntBal q n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  simp only [qIntBal]
  have h1 : 0 < ((q ^ (m : ℤ) : Kˣ) : K) := by
    rw [zpow_natCast, Units.val_pow_eq_pow_val]; exact pow_pos hq m
  have h2 : 0 < ((q⁻¹ : Kˣ) : K) := inv_unit_pos q hq
  exact add_pos_of_pos_of_nonneg h1 (mul_nonneg h2.le (qIntBal_nonneg q hq m))

/-- **Positivity fixes the Kazhdan–Wenzl sign.** At `q > 0` every `[n]_q` (`n ≥ 1`) is positive,
while at `−q` the dimension `[2]_{−q}` of the fundamental is negative. So among `{q, −q}`
exactly one has all quantum dimensions positive. -/
theorem positivity_fixes_sign (q : Kˣ) (hq : 0 < (q : K)) :
    (∀ n, 1 ≤ n → 0 < qIntBal q n) ∧ qIntBal (-q) 2 < 0 := by
  refine ⟨fun n hn => qIntBal_pos q hq hn, ?_⟩
  rw [show (2 : ℕ) = 1 + 1 from rfl, qdim_neg q 1, pow_one, neg_one_mul, neg_lt_zero]
  exact qIntBal_pos q hq (by norm_num)

/-- **Positivity is blind to the time bit `q ↦ q⁻¹`.** If `q > 0` then `q⁻¹ > 0`, so every
quantum dimension at `q⁻¹` is positive as well. -/
theorem positivity_blind_to_inversion (q : Kˣ) (hq : 0 < (q : K)) {n : ℕ} (hn : 1 ≤ n) :
    0 < qIntBal q⁻¹ n :=
  qIntBal_pos q⁻¹ (inv_unit_pos q hq) hn

end Positivity

end QOU.HeckeTemperleyLieb.SignTwist
