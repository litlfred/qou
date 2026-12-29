import HeckeTemperleyLieb.PlancherelFirstMoment.Current

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The sum of squared contents as a 3-cycle operator

Raising a coordinate to position `x` adds a box of content `x - N`. We show that the diagonal
operator `contentOp` with eigenvalue `Σ_□ c(□)²` acts on the dimension functions
`(power 1)^[n] vac` by

`6 · contentOp f_{m+3} = 3 (m+3)(m+2) f_{m+3} + 2 (m+3)(m+2)(m+1) · power 3 f_m`.

The proof is a double commutator: the weighted operator `raise (x - N)² 1` has commutator
`raise (2(x - N) - 1) 2` with `power 1`, whose own commutator with `power 1` is `2 · power 3`.
-/

namespace QOU.PlancherelFirstMoment

open Finset Function

variable {R : Type*} [CommRing R] {N : ℕ}

theorem vac_lt {l : Fin N → ℕ} (h : (vac l : R) ≠ 0) (i : Fin N) : l i < N := by
  choose s hs using vac_exists h
  have hinj : Injective s := fun a b e => Fin.ext ((hs a).symm.trans ((congrArg l e).trans (hs b)))
  obtain ⟨j, rfl⟩ := (Finite.injective_iff_surjective.1 hinj) i
  rw [hs]; exact j.2

/-- The only box that fits in the empty partition has content zero. -/
theorem vac_up {l : Fin N → ℕ} (hl : Injective l) {i : Fin N} (h1 : 1 ≤ l i)
    (h : (vac (update l i (l i - 1)) : R) ≠ 0) : l i = N := by
  have hlt := vac_lt h i
  rw [update_self] at hlt
  by_contra hne
  obtain ⟨j, hj⟩ := vac_exists h ⟨l i, by omega⟩
  by_cases hji : j = i
  · subst hji; simp at hj; omega
  · rw [update_of_ne hji] at hj
    exact hji (hl hj)

/-- The weight only matters on the support. -/
theorem raise_eq_of_support {f : (Fin N → ℕ) → R} (hf : Alt f) (w w' : ℕ → R) (k : ℕ)
    (h : ∀ l, Injective l → ∀ i, k ≤ l i → f (update l i (l i - k)) ≠ 0 → w (l i) = w' (l i)) :
    raise w k f = raise w' k f := by
  refine (hf.op _ _).ext_injective (hf.op _ _) fun l hl => ?_
  show raise w k f l = raise w' k f l
  rw [raise_apply, raise_apply]
  refine sum_congr rfl fun i _ => ?_
  split_ifs with hi
  · by_cases h0 : f (update l i (l i - k)) = 0
    · rw [h0, mul_zero, mul_zero]
    · rw [h l hl i hi h0]
  · rfl

/-- The content of the box added by a move up to `x`. -/
def boxContent (N x : ℕ) : R := (x : R) - N

theorem raise_sq_vac :
    raise (fun x => boxContent N x ^ 2) 1 (vac : (Fin N → ℕ) → R) = 0 := by
  refine (raise_eq_of_support vac_homog.alt _ (fun _ => 0) 1 fun l hl i h1 h => ?_).trans
    (raise_zero_weight _ _)
  rw [vac_up hl h1 h, boxContent, sub_self, zero_pow two_ne_zero]

theorem raise_sq_one_vac :
    raise (fun x => boxContent N x ^ 2) 1 (power 1 (vac : (Fin N → ℕ) → R)) =
      power 1 (power 1 vac) := by
  have hp : Homog (0 + 1) (power 1 (vac : (Fin N → ℕ) → R)) := Homog.raise vac_homog _ 1
  refine raise_eq_of_support hp.alt _ (fun _ => 1) 1 fun l hl i h1 h => ?_
  set m := update l i (l i - 1) with hm
  have hmi : m i = l i - 1 := update_self _ _ _
  have hmj : ∀ j, j ≠ i → m j = l j := fun j hj => update_of_ne hj _ _
  have hinj : Injective m := hp.alt.injective h
  have h' : power 1 (vac : (Fin N → ℕ) → R) m ≠ 0 := h
  rw [power, raise_apply] at h'
  obtain ⟨j, -, hj⟩ := exists_ne_zero_of_sum_ne_zero h'
  split_ifs at hj with hj1
  swap; · exact absurd rfl hj
  rw [one_mul] at hj
  have hN : m j = N := vac_up hinj hj1 hj
  by_cases hij : i = j
  · subst hij
    have : l i = N + 1 := by omega
    rw [this, boxContent]; push_cast; ring
  · have hlt := vac_lt hj i
    rw [update_of_ne hij] at hlt
    have hlj : l j = N := by rw [← hmj j (Ne.symm hij), hN]
    have hne : l i ≠ N := fun e => hij (hl (e.trans hlj.symm))
    obtain ⟨k, hk⟩ := vac_exists hj ⟨l i, by omega⟩
    have hk' : update m j (m j - 1) k = l i := hk
    by_cases hkj : k = j
    · subst hkj
      rw [update_self] at hk'
      have : N = l i + 1 := by omega
      rw [this, boxContent]; push_cast; ring
    · rw [update_of_ne hkj] at hk'
      by_cases hki : k = i
      · subst hki; omega
      · rw [hmj k hki] at hk'
        exact absurd (hl hk') hki

/-- The commutator with `power 1` is a discrete derivative of the weight. -/
theorem raise_power_one (w : ℕ → R) (k : ℕ) (f : (Fin N → ℕ) → R) :
    raise w k (power 1 f) = power 1 (raise w k f) +
      raise (fun x => w x - w (x - 1)) (k + 1) f := by
  simpa [power] using raise_raise w (fun _ => 1) k 1 f

theorem raise_two_power_one (f : (Fin N → ℕ) → R) :
    raise (fun x => 2 * boxContent N x - 1) 2 (power 1 f) =
      power 1 (raise (fun x => 2 * boxContent N x - 1) 2 f) + (2 : R) • power 3 f := by
  rw [raise_power_one, power, power, ← raise_smul_weight]
  congr 1
  refine raise_congr (fun x hx => ?_) f
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le (show 1 ≤ x by omega)
  rw [Nat.add_sub_cancel_left, boxContent, boxContent]
  push_cast; ring

theorem raise_sq_power_one (f : (Fin N → ℕ) → R) :
    raise (fun x => boxContent N x ^ 2) 1 (power 1 f) =
      power 1 (raise (fun x => boxContent N x ^ 2) 1 f) +
        raise (fun x => 2 * boxContent N x - 1) 2 f := by
  rw [raise_power_one]
  congr 1
  refine raise_congr (fun x hx => ?_) f
  obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le (show 1 ≤ x by omega)
  rw [Nat.add_sub_cancel_left, boxContent, boxContent]
  push_cast; ring

theorem power_three_one (f : (Fin N → ℕ) → R) :
    power 3 (power 1 f) = power 1 (power 3 f) := by
  have := raise_power_one (fun _ => (1 : R)) 3 f
  simpa [power, raise_zero_weight] using this

/-- The dimension function of degree `n`. -/
def dimFun (n : ℕ) : (Fin N → ℕ) → R := (power 1)^[n] vac

theorem dimFun_succ (n : ℕ) : (dimFun (n + 1) : (Fin N → ℕ) → R) = power 1 (dimFun n) :=
  iterate_succ_apply' _ _ _

theorem dimFun_homog (n : ℕ) : Homog n (dimFun n : (Fin N → ℕ) → R) := by
  simpa [dimFun] using vac_homog.iterate_one (N := N) (R := R) n

theorem raise_two_zero : raise (fun x => 2 * boxContent N x - 1) 2 (vac : (Fin N → ℕ) → R) =
    dimFun 2 := by
  have h := raise_sq_power_one (vac : (Fin N → ℕ) → R)
  rw [raise_sq_one_vac, raise_sq_vac, power, raise_zero_fun, zero_add] at h
  exact h.symm

theorem power_smul (r : ℕ) (c : R) (f : (Fin N → ℕ) → R) : power r (c • f) = c • power r f :=
  raise_smul _ _ _ _

theorem power_add (r : ℕ) (f g : (Fin N → ℕ) → R) : power r (f + g) = power r f + power r g :=
  raise_add _ _ _ _

theorem raise_two_dimFun (m : ℕ) :
    raise (fun x => 2 * boxContent N x - 1) 2 (dimFun (m + 1) : (Fin N → ℕ) → R) =
      dimFun (m + 3) + (2 * (m + 1) : R) • power 3 (dimFun m) := by
  induction m with
  | zero =>
    rw [dimFun_succ, raise_two_power_one]
    show power 1 (raise _ 2 vac) + (2 : R) • power 3 vac = _
    rw [raise_two_zero, ← dimFun_succ]
    simp [dimFun]
  | succ m ih =>
    rw [dimFun_succ (m + 1), raise_two_power_one, ih, power_add, power_smul, ← dimFun_succ,
      ← power_three_one, ← dimFun_succ, add_assoc, ← add_smul]
    congr 2
    push_cast; ring

theorem raise_sq_dimFun (m : ℕ) :
    raise (fun x => boxContent N x ^ 2) 1 (dimFun (m + 2) : (Fin N → ℕ) → R) =
      (m + 2 : R) • dimFun (m + 3) + ((m + 2) * (m + 1) : R) • power 3 (dimFun m) := by
  induction m with
  | zero =>
    have h1 : raise (fun x => boxContent N x ^ 2) 1 (dimFun 1 : (Fin N → ℕ) → R) = dimFun 2 :=
      raise_sq_one_vac
    rw [dimFun_succ 1, raise_sq_power_one, h1, raise_two_dimFun 0, ← dimFun_succ]
    funext l
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    push_cast; ring
  | succ m ih =>
    rw [dimFun_succ (m + 2), raise_sq_power_one, ih, raise_two_dimFun (m + 1), power_add,
      power_smul, power_smul, ← dimFun_succ, ← power_three_one, ← dimFun_succ]
    funext l
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    push_cast; ring

/-- The diagonal operator with eigenvalue the sum of the squared contents. -/
def contentOp (f : (Fin N → ℕ) → R) : (Fin N → ℕ) → R := fun l =>
  (∑ i, ∑ y ∈ range (l i), boxContent N (y + 1) ^ 2 -
    ∑ r ∈ range N, ∑ y ∈ range r, boxContent N (y + 1) ^ 2) * f l

theorem contentOp_eq (f : (Fin N → ℕ) → R) : contentOp f =
    raise (fun x => ∑ y ∈ range x, boxContent N (y + 1) ^ 2) 0 f -
      (∑ r ∈ range N, ∑ y ∈ range r, boxContent N (y + 1) ^ 2 : R) • f := by
  funext l
  simp only [contentOp, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, raise_zero_apply]
  ring

theorem contentOp_power_one (f : (Fin N → ℕ) → R) :
    contentOp (power 1 f) = power 1 (contentOp f) +
      raise (fun x => boxContent N x ^ 2) 1 f := by
  rw [contentOp_eq, contentOp_eq, raise_power_one, sub_eq_add_neg (raise _ 0 f), power_add,
    ← neg_smul, power_smul, neg_smul]
  have : raise (fun x => ∑ y ∈ range x, boxContent N (y + 1) ^ 2 -
      ∑ y ∈ range (x - 1), boxContent N (y + 1) ^ 2) (0 + 1) f =
      raise (fun x => boxContent N x ^ 2) 1 f := by
    refine raise_congr (fun x hx => ?_) f
    obtain ⟨y, rfl⟩ := Nat.exists_eq_add_of_le hx
    rw [Nat.add_sub_cancel_left, zero_add, add_comm 1 y, sum_range_succ]
    ring
  rw [this]
  abel

theorem contentOp_vac : contentOp (vac : (Fin N → ℕ) → R) = 0 := by
  funext l
  by_cases h : (vac l : R) = 0
  · simp [contentOp, h]
  · rw [contentOp, vac_sum h fun x => ∑ y ∈ range x, boxContent N (y + 1) ^ 2, sub_self, zero_mul]
    rfl

/-- **The sum of squared contents on the dimension functions.** -/
theorem contentOp_dimFun (m : ℕ) :
    (6 : R) • contentOp (dimFun (m + 3) : (Fin N → ℕ) → R) =
      (3 * (m + 3) * (m + 2) : R) • dimFun (m + 3) +
        (2 * (m + 3) * (m + 2) * (m + 1) : R) • power 3 (dimFun m) := by
  have h1 : contentOp (dimFun 1 : (Fin N → ℕ) → R) = 0 := by
    show contentOp (power 1 vac) = 0
    rw [contentOp_power_one, contentOp_vac, raise_sq_vac, power, raise_zero_fun, add_zero]
  have h2 : contentOp (dimFun 2 : (Fin N → ℕ) → R) = dimFun 2 := by
    rw [dimFun_succ 1, contentOp_power_one, h1]
    show power 1 0 + raise _ 1 (power 1 vac) = _
    rw [raise_sq_one_vac, power, raise_zero_fun, zero_add]
    rfl
  induction m with
  | zero =>
    rw [dimFun_succ 2, contentOp_power_one, h2, raise_sq_dimFun 0, ← dimFun_succ]
    funext l
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    push_cast; ring
  | succ m ih =>
    rw [dimFun_succ (m + 3), contentOp_power_one, raise_sq_dimFun (m + 1), smul_add,
      ← power_smul, ih, power_add, power_smul, power_smul, ← power_three_one, ← dimFun_succ,
      ← dimFun_succ]
    funext l
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    push_cast; ring

end QOU.PlancherelFirstMoment
