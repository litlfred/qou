import MathlibExt.QuantumWeightModule
import MathlibExt.QuantumClassification
import MathlibExt.QuantumWeightDual

/-!
# Cancellation on the line of one simple root

Let `e`, `f` be endomorphisms of a module over a commutative ring, and `H m`, `m ∈ ℤ`, a family of conditions
on vectors ("`z` has weight `m`"), such that `e` and `f` change the weight by `2` and `−2`, and
`e f z − f e z = [m] z` for `z` of weight `m`. Let `[m]` be a unit for every `m ≠ 0`.

* `sl2_cancel`: if `z` has weight `m ≥ k`, `f^k z = 0`, and `e^j z = 0` for some `j`, then `z = 0`.
* `sl2_cancel'`: the same with `e` and `f` exchanged: if `−m ≥ k`, `e^k z = 0` and `f^j z = 0`, then `z = 0`.
* `serre_nilpotent`: if `f`, `g` satisfy the quantum Serre relation of degree `n + 1` and `f^s z = 0`, then
  `f^{n+s} g z = 0`.

Only the nilpotency on the vector `z` is used, so the statements apply to modules of infinite rank.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §3.5, §5.1
-/

namespace QuantumWeight

variable {A : Type*} [CommRing A] {M : Type*} [AddCommGroup M] [Module A M] {p : Aˣ}
  {e f : Module.End A M} {H : ℤ → M → Prop}

/-- `e f^{n+1} z = f^{n+1} e z + [n+1] [m − n] f^n z`. -/
lemma sl2_comm (hf : ∀ m z, H m z → H (m - 2) (f z))
    (hef : ∀ m z, H m z → e (f z) = f (e z) + qIntZ p m • z) {m : ℤ} {z : M} (hz : H m z) (n : ℕ) :
    e ((f ^ (n + 1)) z) = (f ^ (n + 1)) (e z)
      + (qIntZ p (n + 1) * qIntZ p (m - n)) • (f ^ n) z := by
  have hw : ∀ n : ℕ, H (m - 2 * n) ((f ^ n) z) := fun n => by
    induction n with
    | zero => simpa using hz
    | succ n ih =>
      have h := hf _ _ ih
      rw [pow_succ', Module.End.mul_apply]
      convert h using 1; push_cast; ring
  induction n with
  | zero =>
    have h1 : qIntZ p (1 : ℤ) = 1 := by simp [qIntZ]
    simp [hef m z hz, h1]
  | succ n ih =>
    rw [pow_succ' f (n + 1), Module.End.mul_apply, hef _ _ (hw (n + 1)), ih, map_add, map_smul,
      Module.End.mul_apply, add_assoc, ← Module.End.mul_apply f (f ^ n), ← pow_succ', ← add_smul]
    congr 2
    have h2 := qIntZ_step p m n
    push_cast at h2 ⊢
    linear_combination h2

/-- `f^k` is injective on weights `m ≥ k`. -/
theorem sl2_cancel (hU : ∀ m : ℤ, m ≠ 0 → IsUnit (qIntZ p m : A))
    (he : ∀ m z, H m z → H (m + 2) (e z)) (hf : ∀ m z, H m z → H (m - 2) (f z))
    (hef : ∀ m z, H m z → e (f z) = f (e z) + qIntZ p m • z) {j k : ℕ} {m : ℤ} (hk : (k : ℤ) ≤ m)
    {z : M} (hz : H m z) (h : (f ^ k) z = 0) (hj : (e ^ j) z = 0) : z = 0 := by
  induction j generalizing k m z with
  | zero => simpa using hj
  | succ j ih =>
    have hEz : e z = 0 := by
      refine ih (k := k + 1) (by push_cast; omega) (he _ _ hz) ?_
        (by rw [← Module.End.mul_apply, ← pow_succ, hj])
      have h1 := sl2_comm hf hef hz k
      rw [pow_succ' f k, Module.End.mul_apply, h, map_zero, map_zero, smul_zero, add_zero] at h1
      rw [pow_succ', ← h1]
    induction k with
    | zero => simpa using h
    | succ k ihk =>
      refine ihk (by push_cast at hk; omega) ?_
      have h1 := sl2_comm hf hef hz k
      rw [h, hEz, map_zero, map_zero, zero_add, eq_comm] at h1
      push_cast at hk
      exact ((hU _ (by omega)).mul (hU _ (by omega))).smul_eq_zero.mp h1

/-- `e^k` is injective on weights `m ≤ −k`. -/
theorem sl2_cancel' (hU : ∀ m : ℤ, m ≠ 0 → IsUnit (qIntZ p m : A))
    (he : ∀ m z, H m z → H (m + 2) (e z)) (hf : ∀ m z, H m z → H (m - 2) (f z))
    (hef : ∀ m z, H m z → e (f z) = f (e z) + qIntZ p m • z) {j k : ℕ} {m : ℤ} (hk : (k : ℤ) ≤ -m)
    {z : M} (hz : H m z) (h : (e ^ k) z = 0) (hj : (f ^ j) z = 0) : z = 0 := by
  refine sl2_cancel (e := f) (f := e) (H := fun m z => H (-m) z) hU (fun m z hz => ?_)
    (fun m z hz => ?_) (fun m z hz => ?_) hk ?_ h hj
  · have := hf _ _ hz
    change H (-(m + 2)) (f z)
    rwa [show -(m + 2) = -m - 2 by ring]
  · have := he _ _ hz
    change H (-(m - 2)) (e z)
    rwa [show -(m - 2) = -m + 2 by ring]
  · rw [hef _ _ hz, qIntZ_neg, neg_smul, neg_add_cancel_right]
  · change H (- -m) z
    rwa [neg_neg]

/-- The Serre relation carries nilpotency of `f` from `z` to `g z`. -/
theorem serre_nilpotent {g : Module.End A M} {n : ℕ} (h : serre p (n + 1) f g = 0) {s : ℕ} {z : M}
    (hz : (f ^ s) z = 0) : (f ^ (n + s)) (g z) = 0 := by
  induction s using Nat.strong_induction_on generalizing z with
  | _ s ih =>
    rcases s with _ | s
    · rw [show z = 0 by simpa using hz, map_zero, map_zero]
    have h1 : (f ^ s * serre p (n + 1) f g) z = 0 := by rw [h, mul_zero]; rfl
    rw [serre, Finset.mul_sum, LinearMap.sum_apply, Finset.sum_range_succ', Finset.sum_eq_zero,
      zero_add] at h1
    · rw [pow_zero, qBinom_zero, one_mul, one_smul, pow_zero, mul_one, Nat.sub_zero, ← mul_assoc,
        ← pow_add, Module.End.mul_apply, show s + (n + 1) = n + (s + 1) by ring] at h1
      exact h1
    · intro r hr
      rw [Finset.mem_range] at hr
      rw [mul_smul_comm, LinearMap.smul_apply, ← mul_assoc, ← mul_assoc, ← pow_add,
        Module.End.mul_apply, Module.End.mul_apply]
      by_cases hrs : r ≤ s
      · rw [show s + (n + 1 - (r + 1)) = n + (s - r) by omega, ih (s - r) (by omega), smul_zero]
        rw [← Module.End.mul_apply, ← pow_add, show s - r + (r + 1) = s + 1 by omega, hz]
      · have h2 : (f ^ (r + 1)) z = 0 := by
          rw [show r + 1 = (r - s) + (s + 1) by omega, pow_add, Module.End.mul_apply, hz, map_zero]
        rw [h2, map_zero, map_zero, smul_zero]

end QuantumWeight
