import MathlibExt.QuantumCasimir.PreModule
import MathlibExt.QuantumCasimir.SlTwo

/-!
# An operator that commutes with `E_i` and lowers weights is zero

Let `𝓔` be a weight module of the quantum group with finitely many weights, over a commutative ring in
which `[m]_{q_i}` is a unit for every integer `m ≠ 0` (this includes `q = 1` in characteristic `0`).

* `F_pow_cancel`: if `z` has weight `μ` with `μ_i ≥ k` and `F_i^k z = 0`, then `z = 0`.
* `eq_zero_of_comm`: if `X E_i = E_i X`, and `X` maps weight `μ` to weight `μ − β` with `β_i > 0`, then
  `X = 0`.

*Proof of the second.* Let `x` have weight `m = μ_i`, and `F_i^r x = 0` with `r ≥ 1`; induction on `r`.
If `m ≥ r`, then `x = 0`. If `r = 1` and `m ≤ 0`, then `E_i^{1−m} x = 0`, so `E_i^{1−m}` kills `X x`, which
has weight `m − β_i`, and `X x = 0`. If `r ≥ 2`, then `F_i^{r−1}` kills both `F_i x` and
`x' = E_i F_i x + [r−1][m−r] x`; so `0 = X x' = E_i X F_i x + [r−1][m−r] X x = [r−1][m−r] X x`. ∎

This is the statement that a highest-weight vector of `End M` under the adjoint action has a dominant
weight. It needs no complete reducibility.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §3.2, §5.1
-/

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ} {𝓔 : Type*} [Ring 𝓔] [Algebra A 𝓔]

namespace QPre

variable (ρ : QPre q a d 𝓔)

/-- Exchange of `E_i` and `F_i` with `μ ↦ −μ`, in the same algebra. -/
def flip : QPre q a d 𝓔 where
  E := ρ.F
  F := ρ.E
  S := ρ.S.image fun μ => -μ
  P μ := ρ.P (-μ)
  P_mul μ ν := by rw [ρ.P_mul]; simp only [neg_inj]
  P_sum := by
    rw [Finset.sum_image fun _ _ _ _ h => neg_injective h]
    simp only [neg_neg, ρ.P_sum]
  E_P i μ := by rw [ρ.F_P, neg_add']
  F_P i μ := by rw [ρ.E_P, neg_sub, sub_eq_neg_add, add_comm]
  EF i j μ := by
    have h := ρ.EF j i (-μ)
    rw [← neg_sub (ρ.E j * ρ.F i), neg_mul, h]
    by_cases hij : i = j
    · subst hij; rw [if_pos rfl, if_pos rfl, Pi.neg_apply, qIntZ_neg, neg_smul, neg_neg]
    · rw [if_neg hij, if_neg (Ne.symm hij), neg_zero]

lemma pow_F_P (i : I) (μ : I → ℤ) (n : ℕ) :
    ρ.F i ^ n * ρ.P μ = ρ.P (μ - n • root a i) * ρ.F i ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ', mul_assoc, ih, ← mul_assoc, ρ.F_P, mul_assoc, sub_sub, succ_nsmul]

lemma pow_E_P (i : I) (μ : I → ℤ) (n : ℕ) :
    ρ.E i ^ n * ρ.P μ = ρ.P (μ + n • root a i) * ρ.E i ^ n := by
  have h := ρ.flip.pow_F_P i (-μ) n
  change ρ.E i ^ n * ρ.P (- -μ) = ρ.P (-(-μ - n • root a i)) * _ at h
  rwa [neg_neg, neg_sub, sub_neg_eq_add, add_comm] at h

/-- `z` has a weight `μ` with `μ_i = m`. -/
def HasWt (i : I) (m : ℤ) (z : 𝓔) : Prop := ∃ μ, ρ.P μ * z = z ∧ μ i = m

variable {ρ} in
lemma HasWt.E (ha : ∀ i, a i i = 2) {i : I} (m : ℤ) (z : 𝓔) (h : ρ.HasWt i m z) :
    ρ.HasWt i (m + 2) (LinearMap.mulLeft A (ρ.E i) z) := by
  obtain ⟨μ, hz, rfl⟩ := h
  refine ⟨μ + root a i, ?_, by simp [root, ha]⟩
  rw [LinearMap.mulLeft_apply, ← mul_assoc, ← ρ.E_P, mul_assoc, hz]

variable {ρ} in
lemma HasWt.F (ha : ∀ i, a i i = 2) {i : I} (m : ℤ) (z : 𝓔) (h : ρ.HasWt i m z) :
    ρ.HasWt i (m - 2) (LinearMap.mulLeft A (ρ.F i) z) := by
  obtain ⟨μ, hz, rfl⟩ := h
  refine ⟨μ - root a i, ?_, by simp [root, ha]⟩
  rw [LinearMap.mulLeft_apply, ← mul_assoc, ← ρ.F_P, mul_assoc, hz]

variable {ρ} in
lemma HasWt.EF {i : I} (m : ℤ) (z : 𝓔) (h : ρ.HasWt i m z) :
    LinearMap.mulLeft A (ρ.E i) (LinearMap.mulLeft A (ρ.F i) z)
      = LinearMap.mulLeft A (ρ.F i) (LinearMap.mulLeft A (ρ.E i) z) + qIntZ (q ^ d i) m • z := by
  obtain ⟨μ, hz, rfl⟩ := h
  have h1 := congrArg (· * z) (ρ.EF i i μ)
  simp only [if_pos, smul_mul_assoc, mul_assoc, hz, sub_mul] at h1
  simp only [LinearMap.mulLeft_apply]
  rw [← h1, add_sub_cancel]

/-- `(E F^{n+1} − F^{n+1} E) P_μ = [n+1] [μ_i − n] F^n P_μ`. -/
lemma E_F_pow (ha : ∀ i, a i i = 2) (i : I) (μ : I → ℤ) (n : ℕ) :
    (ρ.E i * ρ.F i ^ (n + 1) - ρ.F i ^ (n + 1) * ρ.E i) * ρ.P μ =
      (qIntZ (q ^ d i) (n + 1) * qIntZ (q ^ d i) (μ i - n)) • (ρ.F i ^ n * ρ.P μ) := by
  have h := sl2_comm (A := A) (HasWt.F ha) HasWt.EF
    (show ρ.HasWt i (μ i) (ρ.P μ) from ⟨μ, by rw [ρ.P_mul, if_pos rfl], rfl⟩) n
  simp only [LinearMap.pow_mulLeft, LinearMap.mulLeft_apply] at h
  rw [sub_mul, mul_assoc, h, mul_assoc, add_sub_cancel_left]

variable (ha : ∀ i, a i i = 2)
  (hU : ∀ i (m : ℤ), m ≠ 0 → IsUnit (qIntZ (A := A) (q ^ d i) m))
include ha hU

/-- `F_i^k` is injective on weights with `μ_i ≥ k`. -/
lemma F_pow_cancel {i : I} {r : ℕ} (hr : ρ.E i ^ r = 0) {k : ℕ} {μ : I → ℤ} (hk : (k : ℤ) ≤ μ i)
    {z : 𝓔} (hz : ρ.P μ * z = z) (h : ρ.F i ^ k * z = 0) : z = 0 := by
  refine sl2_cancel (A := A) (j := r) (hU i) (HasWt.E ha) (HasWt.F ha) HasWt.EF hk ⟨μ, hz, rfl⟩ ?_ ?_
  · rw [LinearMap.pow_mulLeft, LinearMap.mulLeft_apply, h]
  · rw [LinearMap.pow_mulLeft, LinearMap.mulLeft_apply, hr, zero_mul]

/-- **An operator that commutes with `E_i` and lowers weights on the line of `α_i` is `0`.** -/
theorem eq_zero_of_comm {i : I} {r₁ r₂ : ℕ} (hr₁ : ρ.E i ^ r₁ = 0) (hr₂ : ρ.F i ^ r₂ = 0)
    {β : I → ℤ} (hβ : 0 < β i) {X : 𝓔} (hX : ∀ μ, X * ρ.P μ = ρ.P (μ - β) * X)
    (hc : X * ρ.E i = ρ.E i * X) : X = 0 := by
  suffices H : ∀ (r : ℕ) (μ : I → ℤ) (x : 𝓔), ρ.P μ * x = x → ρ.F i ^ r * x = 0 → X * x = 0 by
    refine ρ.ext_P fun μ => ?_
    rw [zero_mul]
    exact H r₂ μ _ (by rw [ρ.P_mul, if_pos rfl]) (by rw [hr₂, zero_mul])
  intro r
  induction r with
  | zero => intro μ x _ h; rw [show x = 0 by simpa using h, mul_zero]
  | succ r ih =>
    intro μ x hx h
    by_cases hm : ((r + 1 : ℕ) : ℤ) ≤ μ i
    · rw [ρ.F_pow_cancel ha hU hr₁ hm hx h, mul_zero]
    push_cast at hm
    rcases Nat.eq_zero_or_pos r with rfl | hr
    · -- a lowest-weight vector
      obtain ⟨n, hn⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -μ i by omega)
      have h1 : ρ.F i * (ρ.E i ^ (n + 1) * x) = 0 := by
        have h2 := congrArg (· * x) (ρ.flip.E_F_pow ha i (-μ) n)
        change (ρ.F i * ρ.E i ^ (n + 1) - ρ.E i ^ (n + 1) * ρ.F i) * ρ.P (- -μ) * x
          = (_ * qIntZ _ (-μ i - n)) • _ * x at h2
        have h3 : qIntZ (A := A) (q ^ d i) 0 = 0 := by simp [qIntZ]
        rw [hn, sub_self, h3, mul_zero, zero_smul, zero_mul, neg_neg, mul_assoc, hx, sub_mul,
          mul_assoc (_ ^ _), show ρ.F i * x = 0 by simpa using h, mul_zero, sub_zero,
          mul_assoc] at h2
        exact h2
      have h4 : ρ.E i ^ (n + 1) * x = 0 := by
        refine ρ.F_pow_cancel ha hU hr₁ (k := 1) (μ := μ + (n + 1) • root a i) ?_ ?_
          (by rwa [pow_one])
        · simp [root, ha]; omega
        · rw [← mul_assoc, ← ρ.pow_E_P, mul_assoc, hx]
      have hcp : ∀ n : ℕ, X * ρ.E i ^ n = ρ.E i ^ n * X := fun n => (Commute.pow_right hc n)
      refine ρ.flip.F_pow_cancel ha hU (r := r₂) hr₂ (k := n + 1) (μ := -(μ - β)) ?_ ?_ ?_
      · simp only [Pi.neg_apply, Pi.sub_apply]; push_cast; omega
      · change ρ.P (- -(μ - β)) * _ = _
        rw [neg_neg, ← mul_assoc, ← hX, mul_assoc, hx]
      · change ρ.E i ^ (n + 1) * (X * x) = 0
        rw [← mul_assoc, ← hcp, mul_assoc, h4, mul_zero]
    · obtain ⟨r, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
      have hFx : ρ.P (μ - root a i) * (ρ.F i * x) = ρ.F i * x := by
        rw [← mul_assoc, ← ρ.F_P, mul_assoc, hx]
      have h1 : X * (ρ.F i * x) = 0 :=
        ih _ _ hFx (by rw [← mul_assoc, ← pow_succ, h])
      set c : A := qIntZ (q ^ d i) (r + 1) * qIntZ (q ^ d i) (μ i - 2 - r) with hc'
      have h2 : ρ.F i ^ (r + 1) * (ρ.E i * (ρ.F i * x) + c • x) = 0 := by
        have h3 := congrArg (· * (ρ.F i * x)) (ρ.E_F_pow ha i (μ - root a i) r)
        simp only [smul_mul_assoc, mul_assoc, hFx] at h3
        have h4 : ρ.F i ^ (r + 1) * (ρ.F i * x) = 0 := by rw [← mul_assoc, ← pow_succ, h]
        rw [sub_mul, mul_assoc, h4, mul_zero, zero_sub, ← mul_assoc (_ ^ r), ← pow_succ,
          show (μ - root a i) i - (r : ℤ) = μ i - 2 - r by simp [root, ha], mul_assoc] at h3
        rw [mul_add, mul_smul_comm, ← h3, add_neg_cancel]
      have h5 : X * (ρ.E i * (ρ.F i * x) + c • x) = 0 := by
        refine ih μ _ ?_ h2
        rw [mul_add, mul_smul_comm, hx, ← mul_assoc, ρ.P_E, mul_assoc, hFx]
      rw [mul_add, ← mul_assoc, hc, mul_assoc, h1, mul_zero, zero_add, mul_smul_comm] at h5
      push_cast at hm
      exact ((hU i _ (by omega)).mul (hU i _ (by omega))).smul_eq_zero.mp h5

end QPre

end QuantumWeight
