import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.FinCases
import MathlibExt.TileIntegral.Basic

/-!
# One crossing: a charge factor times five tiles

Two strands with states `j` and `r` meet, and `n` quanta pass from one to the other. The entry of the braiding is

  `p ^ (j r) (p)_{j+n} (p)_{r+n} / ((p)_j (p)_r (p)_n)`,

with `p` the parameter of the crossing: three tiles `1 / (p)_k`, two tiles upside down, and one Gaussian. `f` is the tile
of `MathlibExt.TileIntegral.IsTile` with `f 0 = 1`, so nothing is asked of `p` except that the tile exists.

* `num_step`, `tiles_step`: the exact change of any product of upright and upside-down tiles under a shift of the charges,
  where the upside-down charges are non-negative whenever the upright ones are.
* `raise_entry`: the coefficient `∏ {j + s} ∏ {r + s} / ∏ {s}` that `Eⁿ ⊗ Fⁿ / [n]!` has on two weight vectors, in the
  balanced brackets `{k} = q ^ k - q ^ (-k)`, is the product of the five tiles for `p = q ^ (-2)`, up to a power of `q`.
* `crossing_step`: the difference equation of the entry for every shift of `(j, r, n)`.
* `braiding_entry`: so the braiding of `U_q(sl₂)` is the entry, after a diagonal change of basis and up to a character of
  the charges. A generic braiding need not have this split; `MathlibExt.TileIntegral.Exchange` derives it
  from two properties.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TileIntegral

variable {R : Type*} [CommRing R]

/-! ## Tiles upside down -/

/-- `(1 - p) ⋯ (1 - p ^ k)`, and `0` for negative `k`. -/
def num (p : Rˣ) (k : ℤ) : R := if k < 0 then 0 else ∏ j ∈ range k.toNat, (1 - ((p ^ ((j : ℤ) + 1) : Rˣ) : R))

@[simp] theorem num_zero (p : Rˣ) : num p 0 = (1 : R) := by simp [num]

theorem num_natCast (p : Rˣ) (k : ℕ) : num p k = ∏ j ∈ range k, (1 - ((p ^ ((j : ℤ) + 1) : Rˣ) : R)) := by
  simp [num]

theorem num_natCast_succ (p : Rˣ) (k : ℕ) :
    num p ((k : ℤ) + 1) = (1 - ((p ^ ((k : ℤ) + 1) : Rˣ) : R)) * num p k := by
  rw [num_natCast, show (k : ℤ) + 1 = ((k + 1 : ℕ) : ℤ) by push_cast; rfl, num_natCast, prod_range_succ, mul_comm]
  push_cast; rfl

theorem num_fall (p : Rˣ) (m k : ℕ) : num p ((k : ℤ) + m) = fall p m (p ^ ((k : ℤ) + m)) * num p k := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show (k : ℤ) + ((m + 1 : ℕ) : ℤ) = ((k + m : ℕ) : ℤ) + 1 by push_cast; ring, num_natCast_succ,
      show ((k + m : ℕ) : ℤ) = (k : ℤ) + m by push_cast; rfl, ih, ← mul_assoc]
    congr 1
    rw [fall, fall, prod_range_succ', mul_comm]
    congr 1
    · refine prod_congr rfl fun j _ => ?_
      rw [← zpow_add, ← zpow_add]; congr 3; push_cast; ring
    · simp

/-- The change of a tile upside down, between non-negative charges. -/
theorem num_step (p : Rˣ) {k d : ℤ} (hk : 0 ≤ k) (hd : 0 ≤ k - d) :
    num p k * fall p (-d).toNat (p ^ (k - d)) = num p (k - d) * fall p d.toNat (p ^ k) := by
  rcases le_total 0 d with h | h
  · obtain ⟨m, rfl⟩ := Int.eq_ofNat_of_zero_le h
    obtain ⟨c, hc⟩ := Int.eq_ofNat_of_zero_le hd
    have e : k = (c : ℤ) + m := by omega
    have := num_fall p m c
    rw [hc, e, this]
    simp [mul_comm]
  · obtain ⟨m, hm⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ -d by omega)
    obtain ⟨c, rfl⟩ := Int.eq_ofNat_of_zero_le hk
    have e : (c : ℤ) - d = (c : ℤ) + m := by omega
    have := num_fall p m c
    rw [e, this, hm, show d.toNat = 0 by omega]
    simp [mul_comm]

/-- The product of upright and upside-down tiles. -/
def tiles {δ ν : Type*} [Fintype δ] [Fintype ν] (p : Rˣ) (f : ℤ → R) (v : δ → ℤ) (w : ν → ℤ) : R :=
  (∏ b, num p (w b)) * ∏ a, f (v a)

/-- **The change of the tiles** under a shift `d` of the upright and `e` of the upside-down charges. -/
theorem tiles_step {δ ν : Type*} [Fintype δ] [Fintype ν] {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) {v d : δ → ℤ}
    {w e : ν → ℤ} (h : (∀ a, 0 ≤ v a) → ∀ b, 0 ≤ w b) (h' : (∀ a, 0 ≤ v a - d a) → ∀ b, 0 ≤ w b - e b) :
    (∏ a, fall p (d a).toNat (p ^ v a)) * (∏ b, fall p (-e b).toNat (p ^ (w b - e b))) * tiles p f v w =
      (∏ a, fall p (-d a).toNat (p ^ (v a - d a))) * (∏ b, fall p (e b).toNat (p ^ w b)) *
        tiles p f (fun a => v a - d a) fun b => w b - e b := by
  have h1 : (∏ a, fall p (d a).toNat (p ^ v a)) * ∏ a, f (v a) =
      (∏ a, fall p (-d a).toNat (p ^ (v a - d a))) * ∏ a, f (v a - d a) := by
    rw [← prod_mul_distrib, ← prod_mul_distrib]
    exact prod_congr rfl fun a _ => hf.step _ _
  by_cases hv : ∀ a, 0 ≤ v a
  · by_cases hv' : ∀ a, 0 ≤ v a - d a
    · have h2 : (∏ b, num p (w b)) * ∏ b, fall p (-e b).toNat (p ^ (w b - e b)) =
          (∏ b, num p (w b - e b)) * ∏ b, fall p (e b).toNat (p ^ w b) := by
        rw [← prod_mul_distrib, ← prod_mul_distrib]
        exact prod_congr rfl fun b _ => num_step p (h hv b) (h' hv' b)
      rw [tiles, tiles]
      linear_combination (∏ b, num p (w b)) * (∏ b, fall p (-e b).toNat (p ^ (w b - e b))) * h1 +
        (∏ a, fall p (-d a).toNat (p ^ (v a - d a))) * (∏ a, f (v a - d a)) * h2
    · push Not at hv'
      obtain ⟨a, ha⟩ := hv'
      have h0 : ∏ a, f (v a - d a) = 0 := prod_eq_zero (mem_univ a) (hf.eq_zero ha)
      rw [h0, mul_zero] at h1
      rw [tiles, tiles, h0]
      linear_combination (∏ b, num p (w b)) * (∏ b, fall p (-e b).toNat (p ^ (w b - e b))) * h1
  · push Not at hv
    obtain ⟨a, ha⟩ := hv
    have h0 : ∏ a, f (v a) = 0 := prod_eq_zero (mem_univ a) (hf.eq_zero ha)
    rw [h0, mul_zero] at h1
    rw [tiles, tiles, h0]
    linear_combination ((∏ b, num p (w b - e b)) * (∏ b, fall p (e b).toNat (p ^ w b))) * h1

/-- Away from walls: the product of a tile with the same tile upside down is the term of charge zero. -/
theorem num_mul_tile {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (h0 : f 0 = 1) (k : ℕ) : num p k * f k = 1 := by
  induction k with
  | zero => simp [h0]
  | succ k ih =>
    have := hf ((k : ℤ) + 1)
    rw [add_sub_cancel_right] at this
    push_cast
    rw [num_natCast_succ]
    linear_combination num p (k : ℤ) * this + ih

/-! ## The entry of the braiding -/

/-- The charges of the three upright tiles. -/
def up (j r n : ℤ) : Fin 3 → ℤ := ![j, r, n]

/-- The charges of the two tiles upside down. -/
def down (j r n : ℤ) : Fin 2 → ℤ := ![j + n, r + n]

/-- **The entry of a crossing**: the Gaussian `p ^ (j r)` times five tiles. -/
def entry (p : Rˣ) (f : ℤ → R) (j r n : ℤ) : R := ((p ^ (j * r) : Rˣ) : R) * tiles p f (up j r n) (down j r n)

theorem down_nonneg (j r n : ℤ) (h : ∀ a, 0 ≤ up j r n a) (b : Fin 2) : 0 ≤ down j r n b := by
  have h0 : 0 ≤ j := h 0
  have h1 : 0 ≤ r := h 1
  have h2 : 0 ≤ n := h 2
  fin_cases b
  · exact add_nonneg h0 h2
  · exact add_nonneg h1 h2

theorem up_sub (j r n a b c : ℤ) : (fun i => up j r n i - up a b c i) = up (j - a) (r - b) (n - c) := by
  ext i; fin_cases i <;> rfl

theorem down_sub (j r n a b c : ℤ) : (fun i => down j r n i - down a b c i) = down (j - a) (r - b) (n - c) := by
  ext i; fin_cases i <;> simp [down] <;> ring

/-- **The difference equation of a crossing**, for every shift `(a, b, c)` of its charges. -/
theorem crossing_step {p : Rˣ} {f : ℤ → R} (hf : IsTile p f) (j r n a b c : ℤ) :
    (∏ i, fall p (up a b c i).toNat (p ^ up j r n i)) *
        (∏ i, fall p (-down a b c i).toNat (p ^ (down j r n i - down a b c i))) * entry p f j r n =
      (∏ i, fall p (-up a b c i).toNat (p ^ (up j r n i - up a b c i))) *
        (∏ i, fall p (down a b c i).toNat (p ^ down j r n i)) *
        ((p ^ (a * (r - b) + b * (j - a) + a * b) : Rˣ) : R) * entry p f (j - a) (r - b) (n - c) := by
  have h := tiles_step hf (v := up j r n) (d := up a b c) (w := down j r n) (e := down a b c)
    (down_nonneg j r n) (by
      intro h i
      rw [show down j r n i - down a b c i = down (j - a) (r - b) (n - c) i from congrFun (down_sub ..) i]
      exact down_nonneg _ _ _ (fun i => by rw [← up_sub]; exact h i) i)
  rw [up_sub, down_sub] at h
  rw [entry, entry, show j * r = (a * (r - b) + b * (j - a) + a * b) + (j - a) * (r - b) by ring, zpow_add]
  push_cast
  linear_combination ((p ^ (a * (r - b) + b * (j - a) + a * b) : Rˣ) : R) * ((p ^ ((j - a) * (r - b)) : Rˣ) : R) * h

/-! ## The entry from the raising operators -/

/-- The balanced bracket `{k} = q ^ k - q ^ (-k)`. -/
def br (q : Rˣ) (k : ℤ) : R := ((q ^ k : Rˣ) : R) - ((q ^ (-k) : Rˣ) : R)

/-- `{k + 1} ⋯ {k + n}`, the coefficient of the `n`-th power of a raising operator on the vector `k`. -/
def raise (q : Rˣ) (k : ℤ) (n : ℕ) : R := ∏ s ∈ range n, br q (k + s + 1)

/-- A raising operator with `X v_k = {k + 1} v_{k + 1}` has the powers `Xⁿ v_k = {k + 1} ⋯ {k + n} v_{k + n}`. -/
theorem raise_pow {M : Type*} [AddCommGroup M] [Module R M] (q : Rˣ) (X : Module.End R M) (v : ℤ → M)
    (hX : ∀ k, X (v k) = br q (k + 1) • v (k + 1)) (k : ℤ) (n : ℕ) : (X ^ n) (v k) = raise q k n • v (k + n) := by
  induction n with
  | zero => simp [raise]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, ih, map_smul, hX, smul_smul, raise, raise, prod_range_succ]
    congr 2; push_cast; ring

theorem br_eq (q : Rˣ) (k : ℤ) : br q k = ((q ^ k : Rˣ) : R) * (1 - (((q ^ (-2 : ℤ)) ^ k : Rˣ) : R)) := by
  rw [br, mul_sub, mul_one, ← Units.val_mul, ← zpow_mul, ← zpow_add]; congr 4; ring

theorem raise_eq (q : Rˣ) (k n : ℕ) : raise q k n * num (q ^ (-2 : ℤ)) k =
    ((q ^ ((k : ℤ) * n + n * (n + 1) / 2) : Rˣ) : R) * num (q ^ (-2 : ℤ)) ((k : ℤ) + n) := by
  induction n with
  | zero => simp [raise]
  | succ n ih =>
    have e : ((n : ℤ) + 1) * ((n : ℤ) + 1 + 1) / 2 = n * (n + 1) / 2 + (n + 1) := by
      rw [show ((n : ℤ) + 1) * ((n : ℤ) + 1 + 1) = n * (n + 1) + (n + 1) * 2 by ring,
        Int.add_mul_ediv_right _ _ two_ne_zero]
    rw [raise, prod_range_succ, ← raise, br_eq, mul_right_comm, ih,
      show (k : ℤ) + ((n + 1 : ℕ) : ℤ) = ((k + n : ℕ) : ℤ) + 1 by push_cast; ring, num_natCast_succ]
    push_cast
    rw [e, show (k : ℤ) * (n + 1) + (n * (n + 1) / 2 + (n + 1)) = (k * n + n * (n + 1) / 2) + (k + n + 1) by ring,
      zpow_add q (_ + _) (_ + _)]
    push_cast; ring

/-- **The five tiles of a crossing come from the raising operators.** The coefficient of `Eⁿ ⊗ Fⁿ` on the vectors `r`
and `j`, divided by `{1} ⋯ {n}`, is the product of the five tiles, for `p = q ^ (-2)`, times a power of `q`. -/
theorem raise_entry (q : Rˣ) {f : ℤ → R} (hf : IsTile (q ^ (-2 : ℤ)) f) (h0 : f 0 = 1) (j r n : ℕ) {c : R}
    (hc : c * raise q 0 n = 1) :
    c * (raise q j n * raise q r n) = ((q ^ (((j : ℤ) + r) * n + n * (n + 1) / 2) : Rˣ) : R) *
      tiles (q ^ (-2 : ℤ)) f (up j r n) (down j r n) := by
  set p := q ^ (-2 : ℤ) with hp
  have hj := raise_eq q j n
  have hr := raise_eq q r n
  have hn := raise_eq q 0 n
  simp only [Nat.cast_zero, num_zero, mul_one, zero_mul, zero_add, ← hp] at hj hr hn
  have tj := num_mul_tile hf h0 j
  have tr := num_mul_tile hf h0 r
  have tn := num_mul_tile hf h0 n
  have e : ((q ^ (((j : ℤ) + r) * n + n * (n + 1) / 2) : Rˣ) : R) * ((q ^ ((n : ℤ) * (n + 1) / 2) : Rˣ) : R) =
      ((q ^ ((j : ℤ) * n + n * (n + 1) / 2) : Rˣ) : R) * ((q ^ ((r : ℤ) * n + n * (n + 1) / 2) : Rˣ) : R) := by
    rw [← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add]; congr 2; ring
  have hj' : raise q j n = ((q ^ ((j : ℤ) * n + n * (n + 1) / 2) : Rˣ) : R) * num p ((j : ℤ) + n) * f j := by
    linear_combination f j * hj - raise q j n * tj
  have hr' : raise q r n = ((q ^ ((r : ℤ) * n + n * (n + 1) / 2) : Rˣ) : R) * num p ((r : ℤ) + n) * f r := by
    linear_combination f r * hr - raise q r n * tr
  have hc' : c * ((q ^ ((n : ℤ) * (n + 1) / 2) : Rˣ) : R) = f n := by
    rw [hn] at hc
    linear_combination f n * hc - c * ((q ^ ((n : ℤ) * (n + 1) / 2) : Rˣ) : R) * tn
  have ht : tiles p f (up j r n) (down j r n) =
      num p ((j : ℤ) + n) * num p ((r : ℤ) + n) * (f j * f r * f n) := by
    simp [tiles, up, down, Fin.prod_univ_two, Fin.prod_univ_three]
  rw [hj', hr', ht, ← hc']
  linear_combination (-(c * num p ((j : ℤ) + n) * num p ((r : ℤ) + n) * f j * f r)) * e

/-- `k (k + 1) / 2`. -/
def tri (k : ℤ) : ℤ := k * (k + 1) / 2

theorem two_mul_tri (k : ℤ) : 2 * tri k = k * (k + 1) := Int.mul_ediv_cancel' (Int.even_mul_succ_self k).two_dvd

/-- **The braiding is a charge factor times five tiles.** On the vectors `r`, `j` the term `n` of the braiding of
`U_q(sl₂)` is the Cartan factor `q ^ (-2 r' j' + a (r' + j'))` at the outgoing states `r' = r + n`, `j' = j + n`, times
`q ^ (n (n - 1) / 2) Eⁿ ⊗ Fⁿ / ({1} ⋯ {n})`. In the basis `q ^ (-tri k) v_k` it is the entry of the crossing times the
charge factor `q ^ (a (r' + j') + n)`, which is a character of the charges. -/
theorem braiding_entry (q : Rˣ) {f : ℤ → R} (hf : IsTile (q ^ (-2 : ℤ)) f) (h0 : f 0 = 1) (a : ℤ) (j r n : ℕ) {c : R}
    (hc : c * raise q 0 n = 1) :
    ((q ^ (-2 * ((r + n) * (j + n)) + a * ((r + n) + (j + n)) + (tri n - n) : ℤ) : Rˣ) : R) *
        (c * (raise q j n * raise q r n)) =
      ((q ^ (tri j + tri r - tri (j + n) - tri (r + n)) : Rˣ) : R) *
        ((q ^ (a * ((r + n) + (j + n)) + n : ℤ) : Rˣ) : R) * entry (q ^ (-2 : ℤ)) f j r n := by
  rw [raise_entry q hf h0 j r n hc, entry, ← zpow_mul, ← mul_assoc, ← mul_assoc, ← mul_assoc, ← Units.val_mul, ← Units.val_mul,
    ← Units.val_mul, ← zpow_add, ← zpow_add, ← zpow_add]
  congr 3
  change _ + ((j + r) * n + tri n) = _
  have h1 := two_mul_tri n
  have h2 := two_mul_tri j
  have h3 := two_mul_tri r
  have h4 := two_mul_tri (j + n)
  have h5 := two_mul_tri (r + n)
  have : ∀ x y : ℤ, 2 * x = 2 * y → x = y := fun x y h => by omega
  apply this
  linear_combination 2 * h1 - h2 - h3 + h4 + h5

end MathlibExt.TileIntegral
