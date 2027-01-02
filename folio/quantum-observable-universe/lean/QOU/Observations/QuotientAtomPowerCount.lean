import QOU.Observations.NormalFormConjectures

/-!
# The term count of the quotient atom for almost every power of the crossing

Fix the number `k` of electrons, and let the nucleus–electron crossing be `(σ₀⁻¹)^n` with a power
`n` that is free. The quotient atom of `conj:shell-closure-nf-term-count` is the case `n = k`.

* `core_pos`: with a crossing `c σ₀ + d`, and with `q - q⁻¹`, `c` and `d` positive in an ordered
  ring, every coefficient of the reduced factor is positive.
* `finite_exceptional_powers`: over `ℤ[q, q⁻¹]` the count is exactly `(⌈k/2⌉ + 1)!` for all but
  finitely many powers `n`.

So the upper bound `quotientAtom_termCount_le` is attained for every number of electrons. The
conjecture, that no exceptional power equals the number of electrons, stays open.

The proof: `[2]_q qⁿ (σ₀⁻¹)ⁿ = (1 - s) σ₀ + (q⁻¹ + q s)` with `s = (-q²)ⁿ`. Each coefficient is
therefore, up to a non-zero factor, the value at `s` of one polynomial that does not depend on `n`.
At `s = 0` the crossing is `σ₀ + q⁻¹`, and for `q = 2` every coefficient is positive. So the
polynomial is not zero and has finitely many roots, while the powers of `-q²` are all different.
-/

set_option autoImplicit false

namespace QOU.Molecular.QuotientAtom

open Equiv QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeGS QOU.SchurWeyl.HeckeCoset
open QOU.Molecular.HeckeNormalForm QOU.Molecular.NormalFormConjectures

/-! ## Right multiplication on coordinates -/

section Coordinates

variable {K : Type*} [CommRing K] {M : ℕ}

/-- Coordinates of `v · σ_i`, on functions (`v` itself when there is no generator `σ_i`). -/
def actR (h t : K) (i : ℕ) (v : Perm (Fin (M + 1)) → K) (w : Perm (Fin (M + 1))) : K :=
  if hi : i < M then
    if w (Fin.castSucc ⟨i, hi⟩) < w (Fin.succ ⟨i, hi⟩) then t * v (w * adjT ⟨i, hi⟩)
    else h * v w + v (w * adjT ⟨i, hi⟩)
  else v w

/-- Coordinates of `v · (c σ₀ + d)`. -/
def actN (h t c d : K) (v : Perm (Fin (M + 1)) → K) (w : Perm (Fin (M + 1))) : K :=
  c * actR h t 0 v w + d * v w

/-- Coordinates of `v · σ_t σ_{t-1} ⋯`, `n` letters. -/
def descR (h t : K) : ℕ → ℕ → (Perm (Fin (M + 1)) → K) → Perm (Fin (M + 1)) → K
  | _, 0, v => v
  | i, n + 1, v => descR h t (i - 1) n (actR h t i v)

/-- Coordinates of `v · σ_i σ_{i+1} ⋯`, `n` letters. -/
def ascR (h t : K) : ℕ → ℕ → (Perm (Fin (M + 1)) → K) → Perm (Fin (M + 1)) → K
  | _, 0, v => v
  | i, n + 1, v => ascR h t (i + 1) n (actR h t i v)

/-- Coordinates of the two reduced factors, for `2m` and for `2m + 1` electrons. -/
def coreR (h t c d : K) : ℕ → (Perm (Fin (M + 1)) → K) × (Perm (Fin (M + 1)) → K)
  | 0 => (fun w => if w = 1 then 1 else 0, actN h t c d fun w => if w = 1 then 1 else 0)
  | m + 1 =>
      let e := ascR h t 1 m (actN h t c d (coreR h t c d m).2)
      (e, ascR h t 1 (m + 1) (actN h t c d (descR h t (m + 1) (m + 1) e)))

/-- **Right multiplication by `σ_i`** on coefficients, from the multiplication rule of the `T_w`. -/
theorem stdVal_mul_gen (q qi : K) (i : ℕ) (v : Perm (Fin (M + 1)) → K) :
    stdVal q qi v * gen q qi M i = stdVal q qi (actR (q - qi) (q * qi) i v) := by
  by_cases hi : i < M
  swap
  · have : actR (q - qi) (q * qi) i v = v := by funext w; simp [actR, hi]
    rw [this, gen, dite_eq_right hi, mul_one]
  rw [gen_of_lt q qi hi]
  set j : Fin M := ⟨i, hi⟩
  have hinv : ∀ u : Perm (Fin (M + 1)), u * adjT j * adjT j = u := fun u => by
    rw [mul_assoc, adjT_mul_self, mul_one]
  have hasc : ∀ u : Perm (Fin (M + 1)),
      (u * adjT j) j.castSucc < (u * adjT j) j.succ ↔ ¬ u j.castSucc < u j.succ := fun u => by
    have hne : u j.castSucc ≠ u j.succ := u.injective.ne (Fin.castSucc_lt_succ (i := j)).ne
    have h1 : (u * adjT j) j.castSucc = u j.succ := by
      rw [Perm.mul_apply, adjT, swap_apply_left]
    have h2 : (u * adjT j) j.succ = u j.castSucc := by
      rw [Perm.mul_apply, adjT, swap_apply_right]
    rw [h1, h2]
    exact ⟨fun h => h.asymm, fun h => lt_of_le_of_ne (not_lt.1 h) hne.symm⟩
  have hL : stdVal q qi v * σ K q qi M j
      = (∑ w, (if w j.castSucc < w j.succ then 0 else (q - qi) * v w) •
          stdElt (K := K) (q := q) (qi := qi) M w)
        + ∑ w, (if w j.castSucc < w j.succ then v w else q * qi * v w) •
          stdElt (K := K) (q := q) (qi := qi) M (w * adjT j) := by
    rw [stdVal, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [smul_mul_assoc, stdElt_mul_σ]
    split_ifs
    · rw [zero_smul, zero_add]
    · rw [smul_add, smul_smul, smul_smul, mul_comm (v w), mul_comm (v w)]
  rw [hL, ← Equiv.sum_comp (Equiv.mulRight (adjT j)) fun w =>
    (if w j.castSucc < w j.succ then v w else q * qi * v w) •
      stdElt (K := K) (q := q) (qi := qi) M (w * adjT j), ← Finset.sum_add_distrib, stdVal]
  refine Finset.sum_congr rfl fun w _ => ?_
  have hA := hasc w
  rw [Equiv.coe_mulRight, hinv, ← add_smul, actR, dite_eq_left hi]
  by_cases h : w j.castSucc < w j.succ
  · rw [ite_eq_left h, ite_eq_left h, ite_eq_right fun h' => hA.1 h' h, zero_add]
  · rw [ite_eq_right h, ite_eq_right h, ite_eq_left (hA.2 h)]

theorem stdVal_mul_crossing (q qi c d : K) (v : Perm (Fin (M + 1)) → K) :
    stdVal q qi v * crossing q qi M c d = stdVal q qi (actN (q - qi) (q * qi) c d v) := by
  rw [crossing, mul_add, mul_smul_comm, stdVal_mul_gen, mul_smul_comm, mul_one, stdVal, stdVal,
    stdVal, Finset.smul_sum, Finset.smul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun w _ => by rw [smul_smul, smul_smul, ← add_smul]; rfl

theorem stdVal_mul_dnat (q qi : K) : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    stdVal q qi v * ev (gen q qi M) (dnat i n) = stdVal q qi (descR (q - qi) (q * qi) i n v)
  | 0, _, _ => by simp [dnat, descR]
  | n + 1, i, v => by
      rw [dnat_succ, ev_cons, ← mul_assoc, stdVal_mul_gen, stdVal_mul_dnat q qi n, descR]

theorem stdVal_mul_asc (q qi : K) : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    stdVal q qi v * asc (gen q qi M) i n = stdVal q qi (ascR (q - qi) (q * qi) i n v)
  | 0, _, _ => by simp [asc, ascR]
  | n + 1, i, v => by
      rw [asc, ← mul_assoc, stdVal_mul_gen, stdVal_mul_asc q qi n, ascR]

/-- The reduced factors have the coordinates `coreR`. -/
theorem core_eq_stdVal (q qi c d : K) : ∀ m : ℕ,
    coreEven (gen q qi M) (crossing q qi M c d) m
        = stdVal q qi (coreR (q - qi) (q * qi) c d m).1 ∧
      coreOdd (gen q qi M) (crossing q qi M c d) m
        = stdVal q qi (coreR (q - qi) (q * qi) c d m).2
  | 0 => by
      have h1 : stdVal q qi (fun w : Perm (Fin (M + 1)) => if w = 1 then (1 : K) else 0) = 1 := by
        simp [stdVal, stdElt_one]
      refine ⟨by rw [coreEven, coreR, h1], ?_⟩
      rw [coreOdd, coreEven, coreR, ← stdVal_mul_crossing, h1]
      simp [dnat, asc]
  | m + 1 => by
      have hE : coreEven (gen q qi M) (crossing q qi M c d) (m + 1)
          = stdVal q qi (coreR (q - qi) (q * qi) c d (m + 1)).1 := by
        rw [coreEven, (core_eq_stdVal q qi c d m).2, ← mul_assoc, stdVal_mul_crossing,
          stdVal_mul_asc, coreR]
      refine ⟨hE, ?_⟩
      rw [coreOdd, hE, ← mul_assoc, ← mul_assoc, stdVal_mul_dnat, stdVal_mul_crossing,
        stdVal_mul_asc]
      rfl

/-! ## Change of ring, and rescaling of the crossing -/

section Map

variable {k : Type*} [CommRing k] (φ : K →+* k) (h t : K)

theorem map_actR (i : ℕ) (v : Perm (Fin (M + 1)) → K) :
    (fun w => φ (actR h t i v w)) = actR (φ h) (φ t) i fun w => φ (v w) := by
  funext w; simp only [actR]; split_ifs <;> simp

theorem map_actN (c d : K) (v : Perm (Fin (M + 1)) → K) :
    (fun w => φ (actN h t c d v w)) = actN (φ h) (φ t) (φ c) (φ d) fun w => φ (v w) := by
  funext w
  simp only [actN, map_add, map_mul, ← map_actR]

theorem map_descR : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    (fun w => φ (descR h t i n v w)) = descR (φ h) (φ t) i n fun w => φ (v w)
  | 0, _, _ => rfl
  | n + 1, i, v => by simp only [descR, map_descR n, map_actR]

theorem map_ascR : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    (fun w => φ (ascR h t i n v w)) = ascR (φ h) (φ t) i n fun w => φ (v w)
  | 0, _, _ => rfl
  | n + 1, i, v => by simp only [ascR, map_ascR n, map_actR]

theorem map_coreR (c d : K) : ∀ m : ℕ,
    (fun w => φ ((coreR (M := M) h t c d m).1 w)) = (coreR (φ h) (φ t) (φ c) (φ d) m).1 ∧
      (fun w => φ ((coreR (M := M) h t c d m).2 w)) = (coreR (φ h) (φ t) (φ c) (φ d) m).2
  | 0 => by
      have h1 : (fun w : Perm (Fin (M + 1)) => φ (if w = 1 then (1 : K) else 0))
          = fun w => if w = 1 then 1 else 0 := by funext w; split_ifs <;> simp
      exact ⟨h1, by rw [coreR, coreR]; simp only [map_actN, h1]⟩
  | m + 1 => by
      have ih := (map_coreR c d m).2
      constructor
      · simp only [coreR, map_ascR, map_actN, ih]
      · simp only [coreR, map_ascR, map_actN, map_descR, ih]

theorem actR_smul (i : ℕ) (r : K) (v : Perm (Fin (M + 1)) → K) :
    actR h t i (r • v) = r • actR h t i v := by
  funext w; simp only [actR, Pi.smul_apply, smul_eq_mul]; split_ifs <;> ring

theorem actN_smul (c d r s : K) (v : Perm (Fin (M + 1)) → K) :
    actN h t (r * c) (r * d) (s • v) = (r * s) • actN h t c d v := by
  funext w; simp only [actN, actR_smul, Pi.smul_apply, smul_eq_mul]; ring

theorem descR_smul (r : K) : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    descR h t i n (r • v) = r • descR h t i n v
  | 0, _, _ => rfl
  | n + 1, i, v => by rw [descR, descR, actR_smul, descR_smul r n]

theorem ascR_smul (r : K) : ∀ (n i : ℕ) (v : Perm (Fin (M + 1)) → K),
    ascR h t i n (r • v) = r • ascR h t i n v
  | 0, _, _ => rfl
  | n + 1, i, v => by rw [ascR, ascR, actR_smul, ascR_smul r n]

/-- The factor for `k` electrons contains the crossing `k` times. -/
theorem coreR_smul (c d r : K) : ∀ m : ℕ,
    (coreR (M := M) h t (r * c) (r * d) m).1 = r ^ (2 * m) • (coreR h t c d m).1 ∧
      (coreR (M := M) h t (r * c) (r * d) m).2 = r ^ (2 * m + 1) • (coreR h t c d m).2
  | 0 => by
      refine ⟨by simp [coreR], ?_⟩
      have := actN_smul (M := M) h t c d r 1 fun w => if w = 1 then 1 else 0
      simpa [coreR] using this
  | m + 1 => by
      have ih := (coreR_smul c d r m).2
      have hE : (coreR (M := M) h t (r * c) (r * d) (m + 1)).1
          = r ^ (2 * (m + 1)) • (coreR h t c d (m + 1)).1 := by
        simp only [coreR]
        rw [ih, actN_smul, ascR_smul]
        congr 1; ring
      refine ⟨hE, ?_⟩
      have h2 : ∀ c d : K, (coreR (M := M) h t c d (m + 1)).2
          = ascR h t 1 (m + 1) (actN h t c d (descR h t (m + 1) (m + 1)
              (coreR h t c d (m + 1)).1)) := fun _ _ => rfl
      rw [h2, h2, hE, descR_smul, actN_smul, ascR_smul]
      congr 1; ring

end Map

end Coordinates

/-! ## Positivity -/

section Positive

variable {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k] {M : ℕ}

/-- The permutations that move only the first `r + 1` places. -/
def Low (r : ℕ) (w : Perm (Fin (M + 1))) : Prop := ∀ i : Fin (M + 1), r < i.val → w i = i

/-- Non-negative everywhere, and positive on `S`. -/
def PosOn (S : Perm (Fin (M + 1)) → Prop) (v : Perm (Fin (M + 1)) → k) : Prop :=
  (∀ w, 0 ≤ v w) ∧ ∀ w, S w → 0 < v w

theorem low_mul_adjT {r i : ℕ} (hi : i < M) (hir : i < r) {w : Perm (Fin (M + 1))} (hw : Low r w) :
    Low r (w * adjT ⟨i, hi⟩) := fun j hj => by
  have h1 : j ≠ Fin.castSucc ⟨i, hi⟩ := fun h => by
    have := congrArg Fin.val h; simp at this; omega
  have h2 : j ≠ Fin.succ ⟨i, hi⟩ := fun h => by
    have := congrArg Fin.val h; simp at this; omega
  rw [Perm.mul_apply, adjT, swap_apply_of_ne_of_ne h1 h2, hw j hj]

variable {h t c d : k}

theorem actR_nonneg (hh : 0 < h) (ht : 0 < t) (i : ℕ) {v : Perm (Fin (M + 1)) → k}
    (hv : ∀ w, 0 ≤ v w) (w : Perm (Fin (M + 1))) : 0 ≤ actR h t i v w := by
  unfold actR
  split_ifs
  · exact mul_nonneg ht.le (hv _)
  · exact add_nonneg (mul_nonneg hh.le (hv _)) (hv _)
  · exact hv _

/-- A generator keeps positivity at `w` when `v` is positive at `w s_i`. -/
theorem actR_pos_of_swap (hh : 0 < h) (ht : 0 < t) {i : ℕ} (hi : i < M)
    {v : Perm (Fin (M + 1)) → k} (hv : ∀ w, 0 ≤ v w) {w : Perm (Fin (M + 1))}
    (hw : 0 < v (w * adjT ⟨i, hi⟩)) : 0 < actR h t i v w := by
  rw [actR, dite_eq_left hi]
  split_ifs
  · exact mul_pos ht hw
  · exact add_pos_of_nonneg_of_pos (mul_nonneg hh.le (hv _)) hw

/-- A generator keeps positivity at a descent. -/
theorem actR_pos_of_descent (hh : 0 < h) {i : ℕ} (hi : i < M)
    {v : Perm (Fin (M + 1)) → k} (hv : ∀ w, 0 ≤ v w) {w : Perm (Fin (M + 1))}
    (hd : w (Fin.succ ⟨i, hi⟩) < w (Fin.castSucc ⟨i, hi⟩)) (hw : 0 < v w) :
    0 < actR h t i v w := by
  rw [actR, dite_eq_left hi, ite_eq_right hd.asymm]
  exact add_pos_of_pos_of_nonneg (mul_pos hh hw) (hv _)

theorem actN_nonneg (hh : 0 < h) (ht : 0 < t) (hc : 0 < c) (hd : 0 < d)
    {v : Perm (Fin (M + 1)) → k} (hv : ∀ w, 0 ≤ v w) (w : Perm (Fin (M + 1))) :
    0 ≤ actN h t c d v w :=
  add_nonneg (mul_nonneg hc.le (actR_nonneg hh ht 0 hv w)) (mul_nonneg hd.le (hv w))

theorem actN_pos_of_pos (hh : 0 < h) (ht : 0 < t) (hc : 0 < c) (hd : 0 < d)
    {v : Perm (Fin (M + 1)) → k} (hv : ∀ w, 0 ≤ v w) {w : Perm (Fin (M + 1))} (hw : 0 < v w) :
    0 < actN h t c d v w :=
  add_pos_of_nonneg_of_pos (mul_nonneg hc.le (actR_nonneg hh ht 0 hv w)) (mul_pos hd hw)

/-- Runs of generators and the crossing keep positivity on `Low r`. -/
theorem posOn_ascR_low (hh : 0 < h) (ht : 0 < t) {r : ℕ} (hr : r ≤ M) :
    ∀ (n i : ℕ) {v : Perm (Fin (M + 1)) → k}, i + n ≤ r → PosOn (Low r) v →
      PosOn (Low r) (ascR h t i n v)
  | 0, _, _, _, hv => hv
  | n + 1, i, _, hin, hv => posOn_ascR_low hh ht hr n (i + 1) (by omega)
      ⟨actR_nonneg hh ht i hv.1, fun _ hw => actR_pos_of_swap hh ht (by omega) hv.1
        (hv.2 _ (low_mul_adjT (by omega) (by omega) hw))⟩

/-- The place `j` holds the largest value `r` that a permutation in `Low r` moves. -/
def TopAt (r j : ℕ) (w : Perm (Fin (M + 1))) : Prop :=
  Low r w ∧ ∃ i : Fin (M + 1), i.val = j ∧ (w i).val = r

theorem le_of_low {r : ℕ} {w : Perm (Fin (M + 1))} (hw : Low r w) {i : Fin (M + 1)}
    (hi : i.val ≤ r) : (w i).val ≤ r := by
  by_contra hlt
  have h1 := hw (w i) (by omega)
  have := w.injective h1
  omega

/-- Descending through `σ_{j+n}, …, σ_{j+1}` moves the largest value down to place `j + 1`. -/
theorem posOn_descR (hh : 0 < h) (ht : 0 < t) {r : ℕ} (hr : r ≤ M) (j : ℕ) :
    ∀ (n : ℕ) {v : Perm (Fin (M + 1)) → k}, j + n + 1 ≤ r → PosOn (TopAt r (j + n + 1)) v →
      PosOn (TopAt r (j + 1)) (descR h t (j + n) n v)
  | 0, _, _, hv => hv
  | n + 1, v, hn, hv => by
      rw [descR, show j + (n + 1) - 1 = j + n by omega]
      refine posOn_descR hh ht hr j n (by omega) ⟨actR_nonneg hh ht _ hv.1, ?_⟩
      rintro w ⟨hw, i, hi, htop⟩
      have hM : j + (n + 1) < M := by omega
      refine actR_pos_of_swap hh ht hM hv.1
        (hv.2 _ ⟨low_mul_adjT hM (by omega) hw, Fin.succ ⟨_, hM⟩, by simp, ?_⟩)
      have : Fin.castSucc ⟨j + (n + 1), hM⟩ = i := Fin.ext (by simp; omega)
      rw [Perm.mul_apply, adjT, swap_apply_right, this, htop]

/-- After the crossing and `σ_1, …, σ_j`, the largest value may stand at any place up to `j + 1`. -/
def TopUpTo (r j : ℕ) (w : Perm (Fin (M + 1))) : Prop := ∃ i, i ≤ j ∧ TopAt r i w

theorem posOn_ascR_top (hh : 0 < h) (ht : 0 < t) {r : ℕ} (hr : r ≤ M) :
    ∀ (n i : ℕ) {v : Perm (Fin (M + 1)) → k}, i + n ≤ r → PosOn (TopUpTo r i) v →
      PosOn (TopUpTo r (i + n)) (ascR h t i n v)
  | 0, _, _, _, hv => hv
  | n + 1, i, v, hin, hv => by
      rw [ascR, show i + (n + 1) = i + 1 + n by omega]
      refine posOn_ascR_top hh ht hr n (i + 1) (by omega) ⟨actR_nonneg hh ht _ hv.1, ?_⟩
      rintro w ⟨a, ha, hw, b, hb, htop⟩
      have hM : i < M := by omega
      have hlow := low_mul_adjT hM (show i < r by omega) hw
      rcases lt_trichotomy a i with hlt | rfl | hgt
      · refine actR_pos_of_swap hh ht hM hv.1 (hv.2 _ ⟨a, hlt.le, hlow, b, hb, ?_⟩)
        rw [Perm.mul_apply, adjT, swap_apply_of_ne_of_ne, htop]
        · intro h'; have := congrArg Fin.val h'; simp at this; omega
        · intro h'; have := congrArg Fin.val h'; simp at this; omega
      · have hbc : Fin.castSucc ⟨a, hM⟩ = b := Fin.ext (by simp; omega)
        refine actR_pos_of_descent hh hM hv.1 ?_ (hv.2 _ ⟨a, le_rfl, hw, b, hb, htop⟩)
        have h1 : (w (Fin.succ ⟨a, hM⟩)).val ≤ r := le_of_low hw (by simp; omega)
        have h2 : w (Fin.succ ⟨a, hM⟩) ≠ w b := w.injective.ne fun h' => by
          have := congrArg Fin.val h'; simp at this; omega
        have h3 : (w (Fin.succ ⟨a, hM⟩)).val ≠ (w b).val := fun h' => h2 (Fin.ext h')
        rw [hbc, Fin.lt_def]; omega
      · refine actR_pos_of_swap hh ht hM hv.1
          (hv.2 _ ⟨i, le_rfl, hlow, Fin.castSucc ⟨i, hM⟩, by simp, ?_⟩)
        have : Fin.succ ⟨i, hM⟩ = b := Fin.ext (by simp; omega)
        rw [Perm.mul_apply, adjT, swap_apply_left, this, htop]

theorem posOn_actN_top (hh : 0 < h) (ht : 0 < t) (hc : 0 < c) (hd : 0 < d) {r : ℕ} (hr : r ≤ M)
    (h1r : 1 ≤ r) {v : Perm (Fin (M + 1)) → k} (hv : PosOn (TopAt r 1) v) :
    PosOn (TopUpTo r 1) (actN h t c d v) := by
  refine ⟨actN_nonneg hh ht hc hd hv.1, ?_⟩
  rintro w ⟨a, ha, hw, b, hb, htop⟩
  obtain rfl | rfl : a = 1 ∨ a = 0 := by omega
  · exact actN_pos_of_pos hh ht hc hd hv.1 (hv.2 w ⟨hw, b, hb, htop⟩)
  · have hM : 0 < M := by omega
    refine add_pos_of_pos_of_nonneg (mul_pos hc (actR_pos_of_swap hh ht hM hv.1
      (hv.2 _ ⟨low_mul_adjT hM (by omega) hw, Fin.succ ⟨0, hM⟩, by simp, ?_⟩)))
      (mul_nonneg hd.le (hv.1 w))
    have : Fin.castSucc ⟨0, hM⟩ = b := Fin.ext (by simp; omega)
    rw [Perm.mul_apply, adjT, swap_apply_right, this, htop]

theorem topUpTo_of_low {r : ℕ} (hr : r ≤ M) {w : Perm (Fin (M + 1))} (hw : Low r w) :
    TopUpTo r r w := by
  let b := w⁻¹ ⟨r, by omega⟩
  have hb : w b = ⟨r, by omega⟩ := by simp [b]
  refine ⟨b.val, ?_, hw, b, rfl, by rw [hb]⟩
  by_contra hlt
  have := hw b (by omega)
  rw [hb] at this
  have := congrArg Fin.val this
  simp at this; omega

theorem low_of_topAt {r : ℕ} {w : Perm (Fin (M + 1))} (hw : TopAt (r + 1) (r + 1) w) :
    Low r w := fun i hi => by
  obtain ⟨h1, b, hb, htop⟩ := hw
  rcases Nat.lt_or_ge (r + 1) i.val with h | h
  · exact h1 i h
  · have : i = b := Fin.ext (by omega)
    subst this; exact Fin.ext (by omega)

/-- **Positivity of the reduced factors.** With `q - q⁻¹`, `c` and `d` positive, the factor for
`2m + 1` electrons, and the one for `2m + 2`, are positive on all permutations of the first `m + 2`
strands. -/
theorem core_pos (hh : 0 < h) (ht : 0 < t) (hc : 0 < c) (hd : 0 < d) : ∀ m : ℕ, m + 1 ≤ M →
    PosOn (Low (m + 1)) (coreR (M := M) h t c d m).2 ∧
      PosOn (Low (m + 1)) (coreR (M := M) h t c d (m + 1)).1 := by
  have step : ∀ m : ℕ, m + 1 ≤ M → ∀ {e : Perm (Fin (M + 1)) → k}, PosOn (Low m) e →
      PosOn (Low (m + 1)) (ascR h t 1 m (actN h t c d (descR h t m m e))) := by
    intro m hm e he
    have h1 : PosOn (TopAt (m + 1) (0 + m + 1)) e :=
      ⟨he.1, fun w hw => he.2 w (low_of_topAt (by simpa using hw))⟩
    have h2 := posOn_descR hh ht hm 0 m (by omega) h1
    simp only [Nat.zero_add] at h2
    have h3 := posOn_ascR_top hh ht hm m 1 (by omega)
      (posOn_actN_top hh ht hc hd hm (by omega) h2)
    exact ⟨h3.1, fun w hw => h3.2 w (by
      rw [Nat.add_comm 1 m]; exact topUpTo_of_low hm hw)⟩
  have even : ∀ m : ℕ, m + 1 ≤ M → PosOn (Low (m + 1)) (coreR (M := M) h t c d m).2 →
      PosOn (Low (m + 1)) (coreR (M := M) h t c d (m + 1)).1 := fun m hm hO =>
    posOn_ascR_low hh ht hm m 1 (by omega)
      ⟨actN_nonneg hh ht hc hd hO.1, fun w hw => actN_pos_of_pos hh ht hc hd hO.1 (hO.2 w hw)⟩
  intro m
  induction m with
  | zero =>
    intro hm
    have hO : PosOn (Low (0 + 1)) (coreR (M := M) h t c d 0).2 := by
      refine step 0 hm (e := fun w => if w = 1 then 1 else 0) ⟨fun w => ?_, fun w hw => ?_⟩
      · dsimp only; split_ifs <;> simp
      · have : w = 1 := by
          ext i
          rcases Nat.eq_zero_or_pos i.val with h0 | h0
          · have h1 := le_of_low hw h0.le
            simp; omega
          · rw [hw i h0]; rfl
        simp [this]
    exact ⟨hO, even 0 hm hO⟩
  | succ m ih =>
    intro hm
    have hO := step (m + 1) hm (ih (by omega)).2
    exact ⟨hO, even (m + 1) hm hO⟩

end Positive

/-! ## Almost every power of the crossing -/

section Powers

open LaurentPolynomial

/-- `[2]_q qⁿ (σ₀⁻¹)ⁿ = (1 - s) σ₀ + (q⁻¹ + q s)`, with `s = (-q²)ⁿ`. -/
theorem scaled_invPow {K : Type*} [CommRing K] {q qi : K} (hq : q * qi = 1) : ∀ n : ℕ,
    (q + qi) * q ^ n * (invPow (q - qi) n).1 = 1 - (-q ^ 2) ^ n ∧
      (q + qi) * q ^ n * (invPow (q - qi) n).2 = qi + q * (-q ^ 2) ^ n
  | 0 => by simp [invPow, add_comm]
  | n + 1 => by
      obtain ⟨h1, h2⟩ := scaled_invPow hq n
      constructor
      · rw [invPow, pow_succ, pow_succ]
        linear_combination q * h2 + hq
      · rw [invPow, pow_succ, pow_succ]
        linear_combination q * h1 - q * (q - qi) * h2 + (qi - q + (-q ^ 2) ^ n * q) * hq

/-- The coefficients of the reduced factors, as polynomials in `s`. -/
noncomputable def corePoly (M m : ℕ) :
    (Perm (Fin (M + 1)) → Polynomial ℤ[T;T⁻¹]) × (Perm (Fin (M + 1)) → Polynomial ℤ[T;T⁻¹]) :=
  coreR (Polynomial.C (T 1 - T (-1))) (Polynomial.C (T 1 * T (-1))) (1 - Polynomial.X)
    (Polynomial.C (T (-1)) + Polynomial.C (T 1) * Polynomial.X) m

/-- Evaluation at `s = 0` and `q = 2`. -/
noncomputable def atTwo : Polynomial ℤ[T;T⁻¹] →+* ℚ :=
  (eval₂ (Int.castRingHom ℚ) (Units.mk0 2 two_ne_zero)).comp (Polynomial.evalRingHom 0)

/-- No coefficient is the zero polynomial. -/
theorem corePoly_ne_zero (m : ℕ) (w : Perm (Fin (m + 2))) :
    (corePoly (m + 1) m).2 w ≠ 0 ∧ (corePoly (m + 1) (m + 1)).1 w ≠ 0 := by
  have hpos := core_pos (M := m + 1) (h := (3 / 2 : ℚ)) (t := 1) (c := 1) (d := 1 / 2)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) m le_rfl
  have hw : Low (m + 1) w := fun i hi => by omega
  have e1 : atTwo (Polynomial.C (T 1 - T (-1))) = 3 / 2 := by
    simp [atTwo]; norm_num
  have e2 : atTwo (Polynomial.C (T 1 * T (-1))) = 1 := by
    rw [show (T 1 * T (-1) : ℤ[T;T⁻¹]) = 1 by rw [← T_add]; simp, map_one, map_one]
  have e3 : atTwo (1 - Polynomial.X) = 1 := by simp [atTwo]
  have e4 : atTwo (Polynomial.C (T (-1)) + Polynomial.C (T 1) * Polynomial.X) = 1 / 2 := by
    simp [atTwo]
  constructor
  · intro h0
    have := congrFun (map_coreR (M := m + 1) atTwo (Polynomial.C (T 1 - T (-1)))
      (Polynomial.C (T 1 * T (-1))) (1 - Polynomial.X)
      (Polynomial.C (T (-1)) + Polynomial.C (T 1) * Polynomial.X) m).2 w
    rw [e1, e2, e3, e4] at this
    have h1 := hpos.1.2 w hw
    rw [← this] at h1
    change 0 < atTwo ((corePoly (m + 1) m).2 w) at h1
    rw [h0, map_zero] at h1
    exact lt_irrefl _ h1
  · intro h0
    have := congrFun (map_coreR (M := m + 1) atTwo (Polynomial.C (T 1 - T (-1)))
      (Polynomial.C (T 1 * T (-1))) (1 - Polynomial.X)
      (Polynomial.C (T (-1)) + Polynomial.C (T 1) * Polynomial.X) (m + 1)).1 w
    rw [e1, e2, e3, e4] at this
    have h1 := hpos.2.2 w hw
    rw [← this] at h1
    change 0 < atTwo ((corePoly (m + 1) (m + 1)).1 w) at h1
    rw [h0, map_zero] at h1
    exact lt_irrefl _ h1

/-- The powers of `-q²` are all different. -/
theorem neg_sq_pow_injective : Function.Injective fun n : ℕ => (-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n := by
  intro a b hab
  have h : ∀ n : ℕ, ((-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n) ^ 2 = T (4 * n) := fun n => by
    rw [← pow_mul, mul_comm n 2, pow_mul, neg_sq, ← pow_mul, ← pow_mul, T_pow]
    congr 1; push_cast; ring
  have h2 := congrArg (· ^ 2) hab
  simp only [h] at h2
  have h3 := congrArg (eval₂ (Int.castRingHom ℚ) (Units.mk0 2 two_ne_zero)) h2
  simp only [eval₂_T] at h3
  simp only [Units.val_zpow_eq_zpow_val, Units.val_mk0] at h3
  have := zpow_right_injective₀ (two_pos : (0 : ℚ) < 2) (by norm_num) h3
  omega

/-- A non-zero polynomial vanishes at finitely many powers of `-q²`. -/
theorem finite_roots {p : Polynomial ℤ[T;T⁻¹]} (hp : p ≠ 0) :
    {n : ℕ | p.eval ((-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n) = 0}.Finite := by
  refine Set.Finite.preimage (f := fun n : ℕ => (-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n)
    neg_sq_pow_injective.injOn (s := {x | p.IsRoot x}) ?_
  exact Polynomial.finite_setOfPred_isRoot hp

/-- The value of the coefficient polynomials at `s = (-q²)ⁿ` is a multiple of the coefficient with
crossing `(σ₀⁻¹)ⁿ`. -/
theorem coreR_invPow_ne_zero {M m n : ℕ} (w : Perm (Fin (M + 1))) :
    (((corePoly M m).2 w).eval ((-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n) ≠ 0 →
      (coreR (T 1 - T (-1)) (T 1 * T (-1)) (invPow (T 1 - T (-1) : ℤ[T;T⁻¹]) n).1
        (invPow (T 1 - T (-1)) n).2 m).2 w ≠ 0) ∧
    (((corePoly M m).1 w).eval ((-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n) ≠ 0 →
      (coreR (T 1 - T (-1)) (T 1 * T (-1)) (invPow (T 1 - T (-1) : ℤ[T;T⁻¹]) n).1
        (invPow (T 1 - T (-1)) n).2 m).1 w ≠ 0) := by
  have hq : (T 1 : ℤ[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp
  obtain ⟨h1, h2⟩ := scaled_invPow hq n
  have hm := map_coreR (M := M) (Polynomial.evalRingHom ((-(T 1 : ℤ[T;T⁻¹]) ^ 2) ^ n))
    (Polynomial.C (T 1 - T (-1))) (Polynomial.C (T 1 * T (-1))) (1 - Polynomial.X)
    (Polynomial.C (T (-1)) + Polynomial.C (T 1) * Polynomial.X) m
  have hs := coreR_smul (M := M) (T 1 - T (-1) : ℤ[T;T⁻¹]) (T 1 * T (-1))
    (invPow (T 1 - T (-1)) n).1 (invPow (T 1 - T (-1)) n).2 ((T 1 + T (-1)) * T 1 ^ n) m
  simp only [Polynomial.coe_evalRingHom, Polynomial.eval_C, Polynomial.eval_sub,
    Polynomial.eval_one, Polynomial.eval_X, Polynomial.eval_add, Polynomial.eval_mul] at hm
  rw [h1, h2] at hs
  constructor
  · intro hne h0
    refine hne ((congrFun hm.2 w).trans ?_)
    rw [hs.2, Pi.smul_apply, h0, smul_zero]
  · intro hne h0
    refine hne ((congrFun hm.1 w).trans ?_)
    rw [hs.1, Pi.smul_apply, h0, smul_zero]

/-- **For almost every power of the crossing the term count is the largest possible.** Fix the
number `k ≥ 1` of electrons. Over `ℤ[q, q⁻¹]`, the quotient atom with nucleus–electron crossing
`(σ₀⁻¹)ⁿ` has exactly `(⌈k/2⌉ + 1)!` terms, except for finitely many `n`. -/
theorem finite_exceptional_powers {k : ℕ} (hk : 1 ≤ k) :
    {n : ℕ | termCount (T 1 : ℤ[T;T⁻¹]) (T (-1))
        (atom (gen (T 1) (T (-1)) k)
          ((gen (T 1) (T (-1)) k 0 - (T 1 - T (-1) : ℤ[T;T⁻¹]) • 1) ^ n) k)
      ≠ ((k + 1) / 2 + 1).factorial}.Finite := by
  have hq : (T 1 : ℤ[T;T⁻¹]) * T (-1) = 1 := by rw [← T_add]; simp
  obtain ⟨m, rfl | rfl⟩ : ∃ m, k = 2 * m + 1 ∨ k = 2 * m + 2 := ⟨(k - 1) / 2, by omega⟩
  · refine (Set.finite_iUnion fun w => finite_roots (corePoly_ne_zero m w).1).subset fun n hn => ?_
    by_contra hnot
    simp only [Set.mem_iUnion, Set.mem_ofPred_eq, not_exists] at hnot
    refine hn ?_
    rw [← crossing_invPow _ _ (by omega) hq n, termCount_atom_odd, (core_eq_stdVal _ _ _ _ m).2,
      show (2 * m + 1 + 1) / 2 + 1 = m + 1 + 1 by omega]
    refine termCount_eq_of_forall_ne_zero _ _ fun w => ?_
    rw [stdVal, normalForm_of_std]
    exact (coreR_invPow_ne_zero _).1 (hnot _)
  · refine (Set.finite_iUnion fun w => finite_roots (corePoly_ne_zero m w).2).subset fun n hn => ?_
    by_contra hnot
    simp only [Set.mem_iUnion, Set.mem_ofPred_eq, not_exists] at hnot
    refine hn ?_
    rw [← crossing_invPow _ _ (by omega) hq n, termCount_atom_even,
      (core_eq_stdVal _ _ _ _ (m + 1)).1, show (2 * m + 2 + 1) / 2 + 1 = m + 1 + 1 by omega]
    refine termCount_eq_of_forall_ne_zero _ _ fun w => ?_
    rw [stdVal, normalForm_of_std]
    exact (coreR_invPow_ne_zero _).2 (hnot _)

end Powers

end QOU.Molecular.QuotientAtom
