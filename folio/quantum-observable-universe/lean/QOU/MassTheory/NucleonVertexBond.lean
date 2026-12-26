import QOU.MassTheory.NucleonWordTraceClosedForm
import QOU.MassTheory.B3SignOneRoot
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The bond factor of a vertex power between two nucleons, exactly, and the chain sign

Bean `qou-rf43`. The vertex between two nucleon blocks is `V = g_n g_{n+1}⁻¹`, `g_n` the bridge
generator and `g_{n+1}, g_{n+2}` the generators of the block on the right. `VertexPowerChainSign`
leaves the sign of the chain three-body term open for such vertices. It is computed here for the
powers `1, 2, 3` and the production proton and neutron words.

On any Markov trace on a tower with the quadratic and braid relations, and any left block `a`:

* `tr_right_reduce`: the right block acts through `b₀ + b₁ g_{n+1}`, two ring elements read off
  its normal form (`red₀`, `red₁`);
* `tr_left`: the left block acts through its trace alone;
* `change_one`, `change_two`, `change_three`: with `D = 1 + hz − z²`,
  `tr(a V B) − tr(a B) = −D tr(a) b₀`,
  `tr(a V² B) − tr(a B) = −D tr(a) (b₀(1 − h²) + b₁ h)`,
  `tr(a V³ B) − tr(a B) = D h³ tr(a) (b₁ − b₀ h)`.

Convention D is `(h² + 4) z (z − h) = 1`, `0 < h < z` (`conventionD_relation`: this holds for
`z = q³/(q²+1)`, `h = q − q⁻¹`). There, for both nucleon words, the first two changes are negative
and the third is positive (`proton_signs`, `neutron_signs`), for every `h > 0`. Therefore
(`chain_one_two_neg`, `chain_mixed_three_pos`, `chain_three_three_neg`) the chain three-body term
`b₃ = −(f₀₁ − 1)(f₁₂ − 1)` is

* negative when both powers are `1` or `2`, or both are `3`;
* **positive** when one power is `3` and the other is `1` or `2`.

So the statement "no pair of vertex powers between nucleons gives a positive chain term" is false,
and the selected vertex `V³` on both bonds gives a negative one. No binding energy is claimed: the
map from bond factors to energies is not used. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.NucleonVertexBond

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.BraidedBlockShiftTrace
open QOU.Machinery.H3 QOU.Mass.NucleonWordTraceClosedForm
open QOU.MassTheory.B3SignOneRoot QOU.MassTheory.UrsellPartitionFunctionB3

section Entries

variable {R : Type*} (a b c d e f : R)

theorem at0 : (![a, b, c, d, e, f] : Fin 6 → R) 0 = a := rfl
theorem at1 : (![a, b, c, d, e, f] : Fin 6 → R) 1 = b := rfl
theorem at2 : (![a, b, c, d, e, f] : Fin 6 → R) 2 = c := rfl
theorem at3 : (![a, b, c, d, e, f] : Fin 6 → R) 3 = d := rfl
theorem at4 : (![a, b, c, d, e, f] : Fin 6 → R) 4 = e := rfl
theorem at5 : (![a, b, c, d, e, f] : Fin 6 → R) 5 = f := rfl

end Entries

section Tower

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] (h : R)

/-- The element with normal-form coordinates `v` in two generators `x, y`. -/
def emb (x y : A) (v : Fin 6 → R) : A :=
  v 0 • 1 + v 1 • x + v 2 • y + v 3 • (y * x) + v 4 • (x * y) + v 5 • (x * y * x)

theorem emb_add (x y : A) (u v : Fin 6 → R) : emb x y (u + v) = emb x y u + emb x y v := by
  simp only [emb, Pi.add_apply, add_smul]; abel

theorem emb_smul (x y : A) (c : R) (v : Fin 6 → R) : emb x y (c • v) = c • emb x y v := by
  simp only [emb, Pi.smul_apply, smul_eq_mul, mul_smul, smul_add]

variable {x y : A} (hx : x * x = h • x + 1) (hy : y * y = h • y + 1) (hb : y * x * y = x * y * x)

include hx in
theorem emb_mul_x (v : Fin 6 → R) : emb x y v * x = emb x y (mulσ₀ h v) := by
  have e1 : y * x * x = h • (y * x) + y := by rw [mul_assoc, hx, mul_add, mul_smul_comm, mul_one]
  have e2 : x * y * x * x = h • (x * y * x) + x * y := by
    rw [mul_assoc, hx, mul_add, mul_smul_comm, mul_one]
  simp only [emb, mulσ₀, at0, at1, at2, at3, at4, at5, add_mul,
    smul_mul_assoc, one_mul, hx, e1, e2, smul_add, add_smul, smul_smul]
  module

include hy hb in
theorem emb_mul_y (v : Fin 6 → R) : emb x y v * y = emb x y (mulσ₁ h v) := by
  have e1 : x * y * y = h • (x * y) + x := by rw [mul_assoc, hy, mul_add, mul_smul_comm, mul_one]
  have e2 : x * y * x * y = h • (x * y * x) + y * x := by
    rw [← hb, mul_assoc (y * x) y y, hy, mul_add, mul_smul_comm, mul_one, hb]
  simp only [emb, mulσ₁, at0, at1, at2, at3, at4, at5, add_mul,
    smul_mul_assoc, one_mul, hy, e1, e2, hb, smul_add, add_smul, smul_smul]
  module

variable (T : MarkovTrace R A)

/-- The coefficient of `1` in the reduced right block. -/
def red₀ (z : R) (c : Fin 6 → R) : R := c 0 + (c 2 + c 5) * z

/-- The coefficient of `g_{n+1}` in the reduced right block. -/
def red₁ (z : R) (c : Fin 6 → R) : R := c 1 + (c 3 + c 4) * z + c 5 * h * z

variable {n : ℕ} (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)

include hq in
/-- **The right block reduces** to `b₀ + b₁ g_{n+1}` against anything on the strands to its left. -/
theorem tr_right_reduce {Y : A} (hY : Y ∈ T.H (n + 2)) (c : Fin 6 → R) :
    T.tr (Y * emb (T.g (n + 1)) (T.g (n + 2)) c)
      = red₀ T.z c * T.tr Y + red₁ h T.z c * T.tr (Y * T.g (n + 1)) := by
  have hg : T.g (n + 1) ∈ T.H (n + 2) := T.g_mem (n + 1)
  have e2 := T.markov (n + 2) Y hY
  have e4 : T.tr (Y * (T.g (n + 1) * T.g (n + 2))) = T.z * T.tr (Y * T.g (n + 1)) := by
    rw [← mul_assoc]; exact T.markov (n + 2) _ (Subalgebra.mul_mem _ hY hg)
  have e3 : T.tr (Y * (T.g (n + 2) * T.g (n + 1))) = T.z * T.tr (Y * T.g (n + 1)) := by
    rw [← mul_assoc, T.tr_mul_comm, ← mul_assoc, T.markov (n + 2) _ (Subalgebra.mul_mem _ hg hY),
      T.tr_mul_comm]
  have e5 : T.tr (Y * (T.g (n + 1) * T.g (n + 2) * T.g (n + 1)))
      = T.z * (h * T.tr (Y * T.g (n + 1)) + T.tr Y) := by
    rw [← mul_assoc, T.tr_mul_comm, ← mul_assoc, ← mul_assoc, T.markov (n + 2) _
      (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hg hY) hg), mul_assoc, T.tr_mul_comm, mul_assoc,
        hq, mul_add, mul_smul_comm, mul_one, map_add,
      map_smul, smul_eq_mul]
  simp only [emb, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, e2, e3, e4, e5,
    red₀, red₁]
  ring

include hq in
/-- **The left block acts by its trace.** -/
theorem tr_left {a : A} (ha : a ∈ T.H n) (v : Fin 6 → R) :
    T.tr (a * emb (T.g n) (T.g (n + 1)) v) = T.tr a * trM T.z h v := by
  have hg : T.g n ∈ T.H (n + 1) := T.g_mem n
  have ha' : a ∈ T.H (n + 1) := T.H_mono (Nat.le_succ n) ha
  have e1 := T.markov n a ha
  have e2 := T.markov (n + 1) a ha'
  have e4 : T.tr (a * (T.g n * T.g (n + 1))) = T.z * (T.z * T.tr a) := by
    rw [← mul_assoc, T.markov (n + 1) _ (Subalgebra.mul_mem _ ha' hg), e1]
  have e3 : T.tr (a * (T.g (n + 1) * T.g n)) = T.z * (T.z * T.tr a) := by
    rw [← mul_assoc, T.tr_mul_comm, ← mul_assoc, T.markov (n + 1) _ (Subalgebra.mul_mem _ hg ha'),
      T.tr_mul_comm, e1]
  have e5 : T.tr (a * (T.g n * T.g (n + 1) * T.g n)) = T.z * (h * (T.z * T.tr a) + T.tr a) := by
    rw [← mul_assoc, T.tr_mul_comm, ← mul_assoc, ← mul_assoc, T.markov (n + 1) _
      (Subalgebra.mul_mem _ (Subalgebra.mul_mem _ hg ha') hg), T.tr_mul_comm, ← mul_assoc,
      T.tr_mul_comm, hq, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, e1]
  simp only [emb, mul_add, mul_smul_comm, mul_one, map_add, map_smul, smul_eq_mul, e1, e2, e3, e4,
    e5, trM, TRM, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5]
  ring

/-- Coordinates of `V^k`. -/
def vert : ℕ → Fin 6 → R
  | 0 => ![1, 0, 0, 0, 0, 0]
  | k + 1 => mulσ₁ h (mulσ₀ h (vert k)) - h • mulσ₀ h (vert k)

include hq in
theorem vert_eq (hbr : T.g (n + 1) * T.g n * T.g (n + 1) = T.g n * T.g (n + 1) * T.g n) (k : ℕ) :
    (T.g n * T.ginv (n + 1)) ^ k = emb (T.g n) (T.g (n + 1)) (vert h k) := by
  induction k with
  | zero => simp [emb, vert]
  | succ k ih =>
    rw [pow_succ, ih, T.gen_inv_eq_of_quadratic (n + 1) h (hq _), ← mul_assoc,
      emb_mul_x h (hq n), mul_sub, emb_mul_y h (hq (n + 1)) hbr, mul_smul_comm, mul_one, vert,
      sub_eq_add_neg, sub_eq_add_neg, emb_add, ← neg_smul, ← neg_smul, emb_smul]

/-- The bond functional, left trace removed. -/
def bond (z : R) (c : Fin 6 → R) (k : ℕ) : R :=
  red₀ z c * trM z h (vert h k) + red₁ h z c * trM z h (mulσ₁ h (vert h k))

include hq in
/-- **The bond trace** of `V^k` between a left block `a` and a right block with coordinates `c`. -/
theorem tr_bond (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
    {a : A} (ha : a ∈ T.H n) (c : Fin 6 → R) (k : ℕ) :
    T.tr (a * (T.g n * T.ginv (n + 1)) ^ k * emb (T.g (n + 1)) (T.g (n + 2)) c)
      = T.tr a * bond h T.z c k := by
  have hY : a * (T.g n * T.ginv (n + 1)) ^ k ∈ T.H (n + 2) :=
    Subalgebra.mul_mem _ (T.H_mono (by omega) ha) (Subalgebra.pow_mem _
      (Subalgebra.mul_mem _ (T.H_mono (by omega) (T.g_mem n)) (T.ginv_mem (n + 1))) k)
  rw [tr_right_reduce h T hq hY, mul_assoc a, vert_eq h T hq (hbr n), emb_mul_y h (hq (n + 1))
    (hbr n),
    tr_left h T hq ha, tr_left h T hq ha, bond]
  ring

/-- `D = 1 + hz − z²`, the weight of the two-dimensional block times `h² + 3`. -/
def D (z : R) : R := 1 + h * z - z ^ 2

theorem vert_zero : vert h 0 = ![1, 0, 0, 0, 0, 0] := rfl

theorem vert_one : vert h 1 =
    ![0, -h, 0, 0, 1, 0] := by
  rw [vert, vert_zero]
  funext i; fin_cases i <;> simp [mulσ₀, mulσ₁]

theorem vert_two : vert h 2 =
    ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] := by
  rw [vert, vert_one]
  funext i; fin_cases i <;> simp [mulσ₀, mulσ₁] <;> ring

theorem vert_three : vert h 3 =
    ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
  rw [vert, vert_two]
  funext i; fin_cases i <;> simp [mulσ₀, mulσ₁] <;> ring

theorem bond_zero (z : R) (c : Fin 6 → R) : bond h z c 0 = red₀ z c + red₁ h z c * z := by
  simp [bond, vert, trM, TRM, mulσ₁, Fin.sum_univ_six]

theorem change_one (z : R) (c : Fin 6 → R) :
    bond h z c 1 - bond h z c 0 = -(D h z * red₀ z c) := by
  rw [bond_zero, bond, vert_one]
  simp only [trM, TRM, mulσ₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5, D]
  ring

theorem change_two (z : R) (c : Fin 6 → R) :
    bond h z c 2 - bond h z c 0 = -(D h z * (red₀ z c * (1 - h ^ 2) + red₁ h z c * h)) := by
  rw [bond_zero, bond, vert_two]
  simp only [trM, TRM, mulσ₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5, D]
  ring

theorem change_three (z : R) (c : Fin 6 → R) :
    bond h z c 3 - bond h z c 0 = D h z * (h ^ 3 * (red₁ h z c - red₀ z c * h)) := by
  rw [bond_zero, bond, vert_three]
  simp only [trM, TRM, mulσ₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5, D]
  ring

/-! ### The production words -/

/-- Coordinates of a word. -/
def coord (w : List (ℕ × R × R)) : Fin 6 → R := w.foldl (nfStep h) ![1, 0, 0, 0, 0, 0]

include hq in
/-- A word of the right block is `emb` of its coordinates. -/
theorem wordVal_eq_emb (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)
    (off : ℕ) (w : List (ℕ × R × R)) (hw : ∀ l ∈ w, l.1 ≤ 1) :
    wordVal T off w = emb (T.g off) (T.g (off + 1)) (coord h w) := by
  have key : ∀ (w : List (ℕ × R × R)), (∀ l ∈ w, l.1 ≤ 1) → ∀ v : Fin 6 → R,
      emb (T.g off) (T.g (off + 1)) v * wordVal T off w
        = emb (T.g off) (T.g (off + 1)) (w.foldl (nfStep h) v) := by
    intro w
    induction w with
    | nil => intro _ v; simp
    | cons l w ih =>
      intro hw v
      rw [wordVal_cons, ← mul_assoc, List.foldl_cons,
        ← ih (fun l' hl' => hw l' (List.mem_cons_of_mem _ hl'))]
      congr 1
      have hl := hw l (List.mem_cons_self ..)
      obtain ⟨i, s, b⟩ := l
      simp only [letterVal, mul_add, mul_smul_comm, mul_one, nfStep, emb_add, emb_smul]
      rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hl with rfl | rfl
      · simp [emb_mul_x h (hq off)]
      · simp [emb_mul_y h (hq (off + 1)) (hbr off)]
  have := key w hw ![1, 0, 0, 0, 0, 0]
  rw [coord, ← this]; simp [emb]

set_option maxHeartbeats 1000000 in
/-- The proton word in normal form. -/
theorem coord_proton (a : R) : coord h (protonWord h a) =
      ![-a ^ 2 * h ^ 7 - 3 * a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 - 4 * a *
        h ^ 6 - 3 * a * h ^ 4 + a + h ^ 5 + h ^ 3,
        -a ^ 2 * h ^ 8 - 4 * a ^ 2 * h ^ 6 - 3 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + a ^ 2 - a *
        h ^ 9 - 5 * a * h ^ 7 - 6 * a * h ^ 5 - a * h ^ 3 + 2 * a * h + h ^ 6 + 2 * h ^ 4 +
        h ^ 2,
        -a ^ 2 * h ^ 2 - 2 * a * h ^ 3 - h ^ 4 + 1,
        -a ^ 2 * h ^ 3 - a * h ^ 4 + h ^ 3 + h,
        a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 + a * h ^ 6 + a * h ^ 4 + a * h ^ 2 + a - h ^ 5 - h ^
        3 + h,
        a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + a * h ^ 7 + 3 * a * h ^ 5 + 3 *
        a * h ^ 3 + a * h] := by
  simp only [coord, protonWord, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0]
        (0, 0, 1) =
        ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0]
        (1, -h, 1) =
        ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStep h ![0, -h, 0, 0, 1, 0]
        (0, 0, 1) =
        ![-h, -h ^ 2, 0, 0, 0, 1] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStep h ![-h, -h ^ 2, 0, 0, 0, 1]
        (1, -h, 1) =
        ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s4 : nfStep h ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0]
        (0, 0, 1) =
        ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s5 : nfStep h ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2]
        (1, -h, 1) =
        ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s6 : nfStep h ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0]
        (0, 0, 1) =
        ![-h ^ 5 - h ^ 3, -h ^ 6 - 2 * h ^ 4 + 1, -h ^ 2, 0, 0, h ^ 4 + h ^ 2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s7 : nfStep h ![-h ^ 5 - h ^ 3, -h ^ 6 - 2 * h ^ 4 + 1, -h ^ 2, 0, 0, h ^ 4 + h ^ 2]
        (0, a, 1) =
        ![-a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, -a * h ^ 6 - 2 * a * h ^ 4 + a - h
        ^ 7 - 3 * h ^ 5 - h ^ 3 + h, -a * h ^ 2, -h ^ 2, h ^ 4 + h ^ 2, a * h ^ 4 + a * h ^
        2 + h ^ 5 + h ^ 3] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s8 : nfStep h ![-a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, -a * h ^ 6 - 2 * a * h ^ 4
    + a - h
        ^ 7 - 3 * h ^ 5 - h ^ 3 + h, -a * h ^ 2, -h ^ 2, h ^ 4 + h ^ 2, a * h ^ 4 + a * h ^
        2 + h ^ 5 + h ^ 3]
        (1, a, 1) =
        ![-a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - a * h ^ 6 - 2 * a * h ^ 4 - a * h ^ 2 + a, -a ^ 2
        * h ^ 6 - 2 * a ^ 2 * h ^ 4 + a ^ 2 - a * h ^ 7 - 3 * a * h ^ 5 - a * h ^ 3 + a * h
        + h ^ 4 + h ^ 2, -a ^ 2 * h ^ 2 - a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
        a * h ^ 4 + h ^ 5 + h ^ 3, -a * h ^ 6 - a * h ^ 4 + a * h ^ 2 + a - h ^ 7 - 2 * h ^
        5 + h, a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 5 + 2 * a * h ^ 3 + h ^ 6 + h ^ 4
        - h ^ 2] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s9 : nfStep h ![-a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - a * h ^ 6 - 2 * a * h ^ 4 - a * h ^ 2 + a,
    -a ^ 2
        * h ^ 6 - 2 * a ^ 2 * h ^ 4 + a ^ 2 - a * h ^ 7 - 3 * a * h ^ 5 - a * h ^ 3 + a * h
        + h ^ 4 + h ^ 2, -a ^ 2 * h ^ 2 - a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1,
        a * h ^ 4 + h ^ 5 + h ^ 3, -a * h ^ 6 - a * h ^ 4 + a * h ^ 2 + a - h ^ 7 - 2 * h ^
        5 + h, a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 5 + 2 * a * h ^ 3 + h ^ 6 + h ^ 4
        - h ^ 2]
        (0, 0, 1) =
        ![-a ^ 2 * h ^ 6 - 2 * a ^ 2 * h ^ 4 + a ^ 2 - a * h ^ 7 - 3 * a * h ^ 5 - a * h ^ 3
        + a * h + h ^ 4 + h ^ 2, -a ^ 2 * h ^ 7 - 3 * a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 + a ^ 2
        * h - a * h ^ 8 - 4 * a * h ^ 6 - 3 * a * h ^ 4 + a + h ^ 5 + h ^ 3, a * h ^ 4 + h ^
        5 + h ^ 3, -a ^ 2 * h ^ 2 - 2 * a * h ^ 3 - h ^ 4 + 1, a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2
        + 2 * a * h ^ 5 + 2 * a * h ^ 3 + h ^ 6 + h ^ 4 - h ^ 2, a ^ 2 * h ^ 5 + a ^ 2 * h ^
        3 + a * h ^ 6 + a * h ^ 4 + a * h ^ 2 + a - h ^ 5 - h ^ 3 + h] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s10 : nfStep h ![-a ^ 2 * h ^ 6 - 2 * a ^ 2 * h ^ 4 + a ^ 2 - a * h ^ 7 - 3 * a * h ^ 5 - a
    * h ^ 3
        + a * h + h ^ 4 + h ^ 2, -a ^ 2 * h ^ 7 - 3 * a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 + a ^ 2
        * h - a * h ^ 8 - 4 * a * h ^ 6 - 3 * a * h ^ 4 + a + h ^ 5 + h ^ 3, a * h ^ 4 + h ^
        5 + h ^ 3, -a ^ 2 * h ^ 2 - 2 * a * h ^ 3 - h ^ 4 + 1, a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2
        + 2 * a * h ^ 5 + 2 * a * h ^ 3 + h ^ 6 + h ^ 4 - h ^ 2, a ^ 2 * h ^ 5 + a ^ 2 * h ^
        3 + a * h ^ 6 + a * h ^ 4 + a * h ^ 2 + a - h ^ 5 - h ^ 3 + h]
        (0, 0, 1) =
        ![-a ^ 2 * h ^ 7 - 3 * a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 - 4 * a
        * h ^ 6 - 3 * a * h ^ 4 + a + h ^ 5 + h ^ 3, -a ^ 2 * h ^ 8 - 4 * a ^ 2 * h ^ 6 - 3
        * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + a ^ 2 - a * h ^ 9 - 5 * a * h ^ 7 - 6 * a * h ^ 5
        - a * h ^ 3 + 2 * a * h + h ^ 6 + 2 * h ^ 4 + h ^ 2, -a ^ 2 * h ^ 2 - 2 * a * h ^ 3
        - h ^ 4 + 1, -a ^ 2 * h ^ 3 - a * h ^ 4 + h ^ 3 + h, a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 +
        a * h ^ 6 + a * h ^ 4 + a * h ^ 2 + a - h ^ 5 - h ^ 3 + h, a ^ 2 * h ^ 6 + 2 * a ^ 2
        * h ^ 4 + a ^ 2 * h ^ 2 + a * h ^ 7 + 3 * a * h ^ 5 + 3 * a * h ^ 3 + a * h] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10]

theorem red₀_proton (z a : R) : red₀ z (coord h (protonWord h a)) =
      -a ^ 2 * h ^ 7 + a ^ 2 * h ^ 6 * z - 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 4 * z - a ^
        2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 + a * h ^ 7 * z - 4 * a * h ^ 6 + 3 * a * h ^ 5 *
        z - 3 * a * h ^ 4 + a * h ^ 3 * z + a * h * z + a + h ^ 5 - h ^ 4 * z + h ^ 3 + z := by
  rw [coord_proton]; simp only [red₀, at0, at2, at5]; ring

theorem red₁_proton (z a : R) : red₁ h z (coord h (protonWord h a)) =
      -a ^ 2 * h ^ 8 + a ^ 2 * h ^ 7 * z - 4 * a ^ 2 * h ^ 6 + 3 * a ^ 2 * h ^ 5 * z - 3 *
        a ^ 2 * h ^ 4 + a ^ 2 * h ^ 3 * z + a ^ 2 * h ^ 2 + a ^ 2 - a * h ^ 9 + a * h ^ 8 *
        z - 5 * a * h ^ 7 + 4 * a * h ^ 6 * z - 6 * a * h ^ 5 + 3 * a * h ^ 4 * z - a * h ^
        3 + 2 * a * h ^ 2 * z + 2 * a * h + a * z + h ^ 6 - h ^ 5 * z + 2 * h ^ 4 + h ^ 2 +
        2 * h * z := by
  rw [coord_proton]; simp only [red₁, at1, at3, at4, at5];
    ring

set_option maxHeartbeats 1000000 in
/-- The neutron word in normal form. -/
theorem coord_neutron (a : R) : coord h (neutronWord h a) =
      ![a ^ 2 * h ^ 7 + 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 8 +
        6 * a * h ^ 6 + 2 * a * h ^ 4 - 4 * a * h ^ 2 + h ^ 9 + 4 * h ^ 7 + 4 * h ^ 5 - h,
        a ^ 2 * h ^ 8 + 4 * a ^ 2 * h ^ 6 + 4 * a ^ 2 * h ^ 4 + 2 * a * h ^ 9 + 8 * a * h ^
        7 + 6 * a * h ^ 5 - 4 * a * h ^ 3 - 2 * a * h + h ^ 10 + 5 * h ^ 8 + 7 * h ^ 6 + 2 *
        h ^ 4 - h ^ 2,
        a ^ 2 + 1,
        a ^ 2 * h ^ 3 + a ^ 2 * h + 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + 2 * h ^ 3 + h,
        -a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 -
        3 * h ^ 5 - 2 * h ^ 3 + h,
        -a ^ 2 * h ^ 6 - 2 * a ^ 2 * h ^ 4 - a ^ 2 * h ^ 2 - 2 * a * h ^ 7 - 4 * a * h ^ 5 +
        2 * a * h - h ^ 8 - 3 * h ^ 6 - 2 * h ^ 4] := by
  simp only [coord, neutronWord, List.foldl_cons, List.foldl_nil]
  have s0 : nfStep h ![1, 0, 0, 0, 0, 0]
        (0, 0, 1) =
        ![0, 1, 0, 0, 0, 0] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s1 : nfStep h ![0, 1, 0, 0, 0, 0]
        (1, -h, 1) =
        ![0, -h, 0, 0, 1, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s2 : nfStep h ![0, -h, 0, 0, 1, 0]
        (0, 0, 1) =
        ![-h, -h ^ 2, 0, 0, 0, 1] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s3 : nfStep h ![-h, -h ^ 2, 0, 0, 0, 1]
        (1, -h, 1) =
        ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s4 : nfStep h ![h ^ 2, h ^ 3, -h, 1, -h ^ 2, 0]
        (0, 0, 1) =
        ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s5 : nfStep h ![h ^ 3, h ^ 4 + h ^ 2, 1, 0, 0, -h ^ 2]
        (1, -h, 1) =
        ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s6 : nfStep h ![1 - h ^ 4, -h ^ 5 - h ^ 3, h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0]
        (0, a, 1) =
        ![-a * h ^ 4 + a - h ^ 5 - h ^ 3, -a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, a
        * h ^ 3 - h ^ 2, -a * h ^ 2, a * h ^ 4 + a * h ^ 2, h ^ 4 + h ^ 2] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s7 : nfStep h ![-a * h ^ 4 + a - h ^ 5 - h ^ 3, -a * h ^ 5 - a * h ^ 3 - h ^ 6 - 2 * h ^ 4
    + 1, a
        * h ^ 3 - h ^ 2, -a * h ^ 2, a * h ^ 4 + a * h ^ 2, h ^ 4 + h ^ 2]
        (0, a, 1) =
        ![-a ^ 2 * h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, -a
        ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h
        ^ 5 - h ^ 3 + h, a ^ 2 * h ^ 3 - 2 * a * h ^ 2, -a ^ 2 * h ^ 2 - h ^ 2, a ^ 2 * h ^
        4 + a ^ 2 * h ^ 2 + h ^ 4 + h ^ 2, 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + h ^ 3] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s8 : nfStep h ![-a ^ 2 * h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4
    + 1, -a
        ^ 2 * h ^ 5 - a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h
        ^ 5 - h ^ 3 + h, a ^ 2 * h ^ 3 - 2 * a * h ^ 2, -a ^ 2 * h ^ 2 - h ^ 2, a ^ 2 * h ^
        4 + a ^ 2 * h ^ 2 + h ^ 4 + h ^ 2, 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + h ^ 3]
        (1, -h, 1) =
        ![a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 6 + 2 * a * h ^ 4 - 2 * a
        * h ^ 2 + h ^ 7 + 2 * h ^ 5 - h, a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 +
        2 * a * h ^ 7 + 4 * a * h ^ 5 - 2 * a * h + h ^ 8 + 3 * h ^ 6 + 2 * h ^ 4, -a ^ 2 *
        h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, a ^ 2 * h ^ 3
        + 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + 2 * h ^ 3, -a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3
        - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - h ^ 3 + h, -a ^ 2 * h
        ^ 2 - h ^ 2] := by
    rw [nfStep_one]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s9 : nfStep h ![a ^ 2 * h ^ 5 + a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 6 + 2 * a * h ^ 4 -
    2 * a
        * h ^ 2 + h ^ 7 + 2 * h ^ 5 - h, a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 +
        2 * a * h ^ 7 + 4 * a * h ^ 5 - 2 * a * h + h ^ 8 + 3 * h ^ 6 + 2 * h ^ 4, -a ^ 2 *
        h ^ 4 + a ^ 2 - 2 * a * h ^ 5 - 2 * a * h ^ 3 - h ^ 6 - 2 * h ^ 4 + 1, a ^ 2 * h ^ 3
        + 2 * a * h ^ 4 + 2 * a * h ^ 2 + h ^ 5 + 2 * h ^ 3, -a ^ 2 * h ^ 5 - a ^ 2 * h ^ 3
        - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - h ^ 3 + h, -a ^ 2 * h
        ^ 2 - h ^ 2]
        (0, 0, 1) =
        ![a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 7 + 4 * a * h ^ 5
        - 2 * a * h + h ^ 8 + 3 * h ^ 6 + 2 * h ^ 4, a ^ 2 * h ^ 7 + 3 * a ^ 2 * h ^ 5 + 2 *
        a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 8 + 6 * a * h ^ 6 + 2 * a * h ^ 4 - 4 * a *
        h ^ 2 + h ^ 9 + 4 * h ^ 7 + 4 * h ^ 5 - h, a ^ 2 * h ^ 3 + 2 * a * h ^ 4 + 2 * a * h
        ^ 2 + h ^ 5 + 2 * h ^ 3, a ^ 2 + 1, -a ^ 2 * h ^ 2 - h ^ 2, -a ^ 2 * h ^ 5 - 2 * a ^
        2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - 2 * h ^ 3 +
        h] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  have s10 : nfStep h ![a ^ 2 * h ^ 6 + 2 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 2 + 2 * a * h ^ 7 + 4 * a
    * h ^ 5
        - 2 * a * h + h ^ 8 + 3 * h ^ 6 + 2 * h ^ 4, a ^ 2 * h ^ 7 + 3 * a ^ 2 * h ^ 5 + 2 *
        a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 8 + 6 * a * h ^ 6 + 2 * a * h ^ 4 - 4 * a *
        h ^ 2 + h ^ 9 + 4 * h ^ 7 + 4 * h ^ 5 - h, a ^ 2 * h ^ 3 + 2 * a * h ^ 4 + 2 * a * h
        ^ 2 + h ^ 5 + 2 * h ^ 3, a ^ 2 + 1, -a ^ 2 * h ^ 2 - h ^ 2, -a ^ 2 * h ^ 5 - 2 * a ^
        2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - 2 * h ^ 3 +
        h]
        (0, 0, 1) =
        ![a ^ 2 * h ^ 7 + 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h + 2 * a * h ^ 8
        + 6 * a * h ^ 6 + 2 * a * h ^ 4 - 4 * a * h ^ 2 + h ^ 9 + 4 * h ^ 7 + 4 * h ^ 5 - h,
        a ^ 2 * h ^ 8 + 4 * a ^ 2 * h ^ 6 + 4 * a ^ 2 * h ^ 4 + 2 * a * h ^ 9 + 8 * a * h ^
        7 + 6 * a * h ^ 5 - 4 * a * h ^ 3 - 2 * a * h + h ^ 10 + 5 * h ^ 8 + 7 * h ^ 6 + 2 *
        h ^ 4 - h ^ 2, a ^ 2 + 1, a ^ 2 * h ^ 3 + a ^ 2 * h + 2 * a * h ^ 4 + 2 * a * h ^ 2
        + h ^ 5 + 2 * h ^ 3 + h, -a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 3 - 2 * a * h ^ 6 - 4 * a
        * h ^ 4 + 2 * a - h ^ 7 - 3 * h ^ 5 - 2 * h ^ 3 + h, -a ^ 2 * h ^ 6 - 2 * a ^ 2 * h
        ^ 4 - a ^ 2 * h ^ 2 - 2 * a * h ^ 7 - 4 * a * h ^ 5 + 2 * a * h - h ^ 8 - 3 * h ^ 6
        - 2 * h ^ 4] := by
    rw [nfStep_zero]; refine vec6_ext ?_ ?_ ?_ ?_ ?_ ?_ <;> ring
  rw [s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10]

theorem red₀_neutron (z a : R) : red₀ z (coord h (neutronWord h a)) =
      a ^ 2 * h ^ 7 - a ^ 2 * h ^ 6 * z + 3 * a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 4 * z + 2 *
        a ^ 2 * h ^ 3 - a ^ 2 * h ^ 2 * z - a ^ 2 * h + a ^ 2 * z + 2 * a * h ^ 8 - 2 * a *
        h ^ 7 * z + 6 * a * h ^ 6 - 4 * a * h ^ 5 * z + 2 * a * h ^ 4 - 4 * a * h ^ 2 + 2 *
        a * h * z + h ^ 9 - h ^ 8 * z + 4 * h ^ 7 - 3 * h ^ 6 * z + 4 * h ^ 5 - 2 * h ^ 4 *
        z - h + z := by
  rw [coord_neutron]; simp only [red₀, at0, at2, at5]; ring

theorem red₁_neutron (z a : R) : red₁ h z (coord h (neutronWord h a)) =
      a ^ 2 * h ^ 8 - a ^ 2 * h ^ 7 * z + 4 * a ^ 2 * h ^ 6 - 3 * a ^ 2 * h ^ 5 * z + 4 *
        a ^ 2 * h ^ 4 - 2 * a ^ 2 * h ^ 3 * z + a ^ 2 * h * z + 2 * a * h ^ 9 - 2 * a * h ^
        8 * z + 8 * a * h ^ 7 - 6 * a * h ^ 6 * z + 6 * a * h ^ 5 - 2 * a * h ^ 4 * z - 4 *
        a * h ^ 3 + 4 * a * h ^ 2 * z - 2 * a * h + 2 * a * z + h ^ 10 - h ^ 9 * z + 5 * h ^
        8 - 4 * h ^ 7 * z + 7 * h ^ 6 - 4 * h ^ 5 * z + 2 * h ^ 4 - h ^ 2 + 2 * h * z := by
  rw [coord_neutron]; simp only [red₁, at1, at3, at4, at5]; ring

end Tower

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Convention D satisfies `(h² + 4) z (z − h) = 1`: `h = q − q⁻¹`, `z = q³/(q² + 1)`. -/
theorem conventionD_relation {R : Type*} [CommRing R] {q p r : R} (hp : q * p = 1)
    (hr : (q ^ 2 + 1) * r = 1) :
    ((q - p) ^ 2 + 4) * (q ^ 3 * r) * (q ^ 3 * r - (q - p)) = 1 := by
  have h1 : q ^ 3 * r - (q - p) = p * r := by
    linear_combination (q - p) * hr + q * r * hp
  have h2 : (q - p) ^ 2 + 4 = (q + p) ^ 2 := by linear_combination (-4) * hp
  have h3 : (q + p) * (q * r) = 1 := by linear_combination hr + r * hp
  rw [h1, h2]
  linear_combination ((q + p) * (q * r) + 1) * h3 + (q + p) ^ 2 * q ^ 2 * r ^ 2 * hp

variable {h z a : K} (hh : 0 < h) (hz : h < z) (hD : (h ^ 2 + 4) * z * (z - h) = 1)
  (ha : 2 * a = -h)

include hh hz hD in
/-- The two estimates used below, `w = z − h`. -/
theorem w_bounds : 0 < z - h ∧ (h ^ 2 + 4) * h * (z - h) ≤ 1 := by
  have hw : 0 < z - h := sub_pos.2 hz
  refine ⟨hw, ?_⟩
  have : 0 ≤ (h ^ 2 + 4) * (z - h) * (z - h) := by positivity
  linear_combination this + hD

include hh hz hD in
theorem D_pos : 0 < D h z := by
  have hz0 := hh.trans hz
  have h1 : 0 < h ^ 2 * (z * (z - h)) := mul_pos (pow_pos hh 2) (mul_pos hz0 (sub_pos.2 hz))
  have h2 : 4 * (z * (z - h)) < 1 := by linarith [hD, h1]
  rw [D]; nlinarith

include hh hz hD ha in
/-- **Proton block**: `b₀ > 0`, `b₀(1 − h²) + b₁h > 0`, `b₁ > b₀ h`. -/
theorem proton_signs :
    0 < red₀ z (coord h (protonWord h a))
      ∧ 0 < red₀ z (coord h (protonWord h a)) * (1 - h ^ 2)
          + red₁ h z (coord h (protonWord h a)) * h
      ∧ 0 < red₁ h z (coord h (protonWord h a)) - red₀ z (coord h (protonWord h a)) * h := by
  obtain ⟨hw, hb⟩ := w_bounds hh hz hD
  obtain ⟨w, rfl⟩ : ∃ w, z = h + w := ⟨z - h, by ring⟩
  simp only [add_sub_cancel_left] at hw hb
  have b1 : 0 ≤ h * (1 - (h ^ 2 + 4) * h * w) := mul_nonneg hh.le (sub_nonneg.2 hb)
  have b3 : 0 ≤ h ^ 3 * (1 - (h ^ 2 + 4) * h * w) := mul_nonneg (pow_pos hh 3).le (sub_nonneg.2 hb)
  have b5 : 0 ≤ h ^ 5 * (1 - (h ^ 2 + 4) * h * w) := mul_nonneg (pow_pos hh 5).le (sub_nonneg.2 hb)
  have p1 : 0 < h ^ 3 := pow_pos hh 3
  have p2 : 0 < h ^ 5 := pow_pos hh 5
  have p3 : 0 < h ^ 7 := pow_pos hh 7
  have m2 : 0 < h ^ 2 * w := mul_pos (pow_pos hh 2) hw
  have m4 : 0 < h ^ 4 * w := mul_pos (pow_pos hh 4) hw
  have m6 : 0 < h ^ 6 * w := mul_pos (pow_pos hh 6) hw
  rw [red₀_proton, red₁_proton]
  refine ⟨?_, ?_, ?_⟩
  · have s : 0 < (h ^ 2 + 2) * (h ^ 5 + h ^ 3 + h + 2 * w - h ^ 6 * w - 2 * h ^ 4 * w
        - 2 * h ^ 2 * w) := mul_pos (by positivity) (by linarith)
    have e : 4 * (-a ^ 2 * h ^ 7 + a ^ 2 * h ^ 6 * (h + w) - 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 4 *
        (h + w) - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 + a * h ^ 7 * (h + w) - 4 * a * h ^
        6 + 3 * a * h ^ 5 * (h + w) - 3 * a * h ^ 4 + a * h ^ 3 * (h + w) + a * h * (h + w)
        + a + h ^ 5 - h ^ 4 * (h + w) + h ^ 3 + (h + w)) = (h ^ 2 + 2) * (h ^ 5 + h ^ 3 + h + 2 *
          w - h ^ 6 * w - 2 * h ^ 4 * w
        - 2 * h ^ 2 * w) := by
      linear_combination (2 * a * h ^ 6 * w - 2 * a * h ^ 5 + 4 * a * h ^ 4 * w - 2 * a * h ^ 3 +
        2 * a * h +
        h ^ 7 * w - h ^ 6 + 4 * h ^ 5 * w - 3 * h ^ 4 + 2 * h ^ 3 * w + h ^ 2 + 2 * h * w +
        2) * ha
    linarith
  · have s : 0 < 2 * h ^ 7 + 7 * h ^ 5 + 8 * h ^ 3 + 2 * h + 4 * w - 2 * h ^ 8 * w - 7 * h ^ 6 * w
        - 8 * h ^ 4 * w := by linarith
    have e : 4 * ((-a ^ 2 * h ^ 7 + a ^ 2 * h ^ 6 * (h + w) - 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^
      4 *
        (h + w) - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 + a * h ^ 7 * (h + w) - 4 * a * h ^
        6 + 3 * a * h ^ 5 * (h + w) - 3 * a * h ^ 4 + a * h ^ 3 * (h + w) + a * h * (h + w)
        + a + h ^ 5 - h ^ 4 * (h + w) + h ^ 3 + (h + w)) * (1 - h ^ 2) + (-a ^ 2 * h ^ 8 + a ^ 2 *
          h ^ 7 * (h + w) - 4 * a ^ 2 * h ^ 6 + 3 * a ^ 2 * h ^ 5 *
        (h + w) - 3 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 3 * (h + w) + a ^ 2 * h ^ 2 + a ^ 2 - a *
        h ^ 9 + a * h ^ 8 * (h + w) - 5 * a * h ^ 7 + 4 * a * h ^ 6 * (h + w) - 6 * a * h ^
        5 + 3 * a * h ^ 4 * (h + w) - a * h ^ 3 + 2 * a * h ^ 2 * (h + w) + 2 * a * h + a *
        (h + w) + h ^ 6 - h ^ 5 * (h + w) + 2 * h ^ 4 + h ^ 2 + 2 * h * (h + w)) * h)
        = 2 * h ^ 7 + 7 * h ^ 5 + 8 * h ^ 3 + 2 * h + 4 * w - 2 * h ^ 8 * w - 7 * h ^ 6 * w
          - 8 * h ^ 4 * w := by
      linear_combination (4 * a * h ^ 6 * w - 4 * a * h ^ 5 + 6 * a * h ^ 4 * w - 2 * a * h ^ 3 +
        4 * a * h +
        2 * h ^ 7 * w - 2 * h ^ 6 + 7 * h ^ 5 * w - 3 * h ^ 4 + 4 * h ^ 3 * w + 4 * h ^ 2 +
        4 * h * w + 2) * ha
    linarith
  · have s : 0 < h * (h ^ 5 + 4 * h ^ 3 + 5 * h + 2 * w - h ^ 6 * w - 3 * h ^ 4 * w
        - 2 * h ^ 2 * w) := mul_pos hh (by linarith)
    have e : 4 * ((-a ^ 2 * h ^ 8 + a ^ 2 * h ^ 7 * (h + w) - 4 * a ^ 2 * h ^ 6 + 3 * a ^ 2 * h ^
      5 *
        (h + w) - 3 * a ^ 2 * h ^ 4 + a ^ 2 * h ^ 3 * (h + w) + a ^ 2 * h ^ 2 + a ^ 2 - a *
        h ^ 9 + a * h ^ 8 * (h + w) - 5 * a * h ^ 7 + 4 * a * h ^ 6 * (h + w) - 6 * a * h ^
        5 + 3 * a * h ^ 4 * (h + w) - a * h ^ 3 + 2 * a * h ^ 2 * (h + w) + 2 * a * h + a *
        (h + w) + h ^ 6 - h ^ 5 * (h + w) + 2 * h ^ 4 + h ^ 2 + 2 * h * (h + w)) - (-a ^ 2 * h ^ 7
          + a ^ 2 * h ^ 6 * (h + w) - 3 * a ^ 2 * h ^ 5 + 2 * a ^ 2 * h ^ 4 *
        (h + w) - a ^ 2 * h ^ 3 + a ^ 2 * h - a * h ^ 8 + a * h ^ 7 * (h + w) - 4 * a * h ^
        6 + 3 * a * h ^ 5 * (h + w) - 3 * a * h ^ 4 + a * h ^ 3 * (h + w) + a * h * (h + w)
        + a + h ^ 5 - h ^ 4 * (h + w) + h ^ 3 + (h + w)) * h) = h * (h ^ 5 + 4 * h ^ 3 + 5 * h + 2
          * w - h ^ 6 * w
        - 3 * h ^ 4 * w - 2 * h ^ 2 * w) := by
      linear_combination (2 * a * h ^ 5 * w - 2 * a * h ^ 4 + 2 * a * h ^ 3 * w + 2 * a + h ^ 6 *
        w - h ^ 5 +
        3 * h ^ 4 * w + 2 * h ^ 2 * w + 3 * h + 2 * w) * ha
    linarith

include hh hz hD ha in
/-- **Neutron block**: the same three signs. -/
theorem neutron_signs :
    0 < red₀ z (coord h (neutronWord h a))
      ∧ 0 < red₀ z (coord h (neutronWord h a)) * (1 - h ^ 2)
          + red₁ h z (coord h (neutronWord h a)) * h
      ∧ 0 < red₁ h z (coord h (neutronWord h a)) - red₀ z (coord h (neutronWord h a)) * h := by
  obtain ⟨hw, hb⟩ := w_bounds hh hz hD
  obtain ⟨w, rfl⟩ : ∃ w, z = h + w := ⟨z - h, by ring⟩
  simp only [add_sub_cancel_left] at hw hb
  have b1 : 0 ≤ h * (1 - (h ^ 2 + 4) * h * w) := mul_nonneg hh.le (sub_nonneg.2 hb)
  have b3 : 0 ≤ h ^ 3 * (1 - (h ^ 2 + 4) * h * w) := mul_nonneg (pow_pos hh 3).le (sub_nonneg.2 hb)
  have p1 : 0 < h ^ 3 := pow_pos hh 3
  have p2 : 0 < h ^ 5 := pow_pos hh 5
  have m2 : 0 < h ^ 2 * w := mul_pos (pow_pos hh 2) hw
  have m4 : 0 < h ^ 4 * w := mul_pos (pow_pos hh 4) hw
  -- `h² w` is below `w` when `h ≤ 1`, and below `h⁵` when `h ≥ 1`
  have hs : h ^ 2 * w < h ^ 5 + w := by
    rcases le_total h 1 with h1 | h1
    · have : 0 ≤ (1 - h ^ 2) * w := mul_nonneg (by nlinarith) hw.le
      linarith
    · have h3 : h ≤ h ^ 5 := le_self_pow₀ h1 (by norm_num)
      linarith
  have hf : 0 < h ^ 2 + 4 := by positivity
  rw [red₀_neutron, red₁_neutron]
  refine ⟨?_, ?_, ?_⟩
  · have s : 0 < (h ^ 2 + 4) * (h ^ 5 + h ^ 3 + w - h ^ 6 * w - 2 * h ^ 4 * w - h ^ 2 * w) :=
      mul_pos hf (by linarith)
    have e : 4 * (a ^ 2 * h ^ 7 - a ^ 2 * h ^ 6 * (h + w) + 3 * a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 4
      * (h
        + w) + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h ^ 2 * (h + w) - a ^ 2 * h + a ^ 2 * (h + w) + 2
        * a * h ^ 8 - 2 * a * h ^ 7 * (h + w) + 6 * a * h ^ 6 - 4 * a * h ^ 5 * (h + w) + 2
        * a * h ^ 4 - 4 * a * h ^ 2 + 2 * a * h * (h + w) + h ^ 9 - h ^ 8 * (h + w) + 4 * h
        ^ 7 - 3 * h ^ 6 * (h + w) + 4 * h ^ 5 - 2 * h ^ 4 * (h + w) - h + (h + w)) = (h ^ 2 + 4) *
          (h ^ 5 + h ^ 3 + w - h ^ 6 * w - 2 * h ^ 4 * w
        - h ^ 2 * w) := by
      linear_combination (-2 * a * h ^ 6 * w + 2 * a * h ^ 5 - 4 * a * h ^ 4 * w + 2 * a * h ^ 3 -
        2 * a * h ^
        2 * w + 2 * a * w - 3 * h ^ 7 * w + 3 * h ^ 6 - 6 * h ^ 5 * w + 3 * h ^ 4 + h ^ 3 *
        w - 4 * h ^ 2 + 3 * h * w) * ha
    linarith
  · have s : 0 < (h ^ 2 + 4) * (2 * h ^ 5 + 2 * h ^ 3 + w - 2 * h ^ 6 * w - 3 * h ^ 4 * w
        - h ^ 2 * w) := mul_pos hf (by linarith)
    have e : 4 * ((a ^ 2 * h ^ 7 - a ^ 2 * h ^ 6 * (h + w) + 3 * a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 4
      * (h
        + w) + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h ^ 2 * (h + w) - a ^ 2 * h + a ^ 2 * (h + w) + 2
        * a * h ^ 8 - 2 * a * h ^ 7 * (h + w) + 6 * a * h ^ 6 - 4 * a * h ^ 5 * (h + w) + 2
        * a * h ^ 4 - 4 * a * h ^ 2 + 2 * a * h * (h + w) + h ^ 9 - h ^ 8 * (h + w) + 4 * h
        ^ 7 - 3 * h ^ 6 * (h + w) + 4 * h ^ 5 - 2 * h ^ 4 * (h + w) - h + (h + w)) * (1 - h ^ 2) +
          (a ^ 2 * h ^ 8 - a ^ 2 * h ^ 7 * (h + w) + 4 * a ^ 2 * h ^ 6 - 3 * a ^ 2 * h ^ 5 * (h
        + w) + 4 * a ^ 2 * h ^ 4 - 2 * a ^ 2 * h ^ 3 * (h + w) + a ^ 2 * h * (h + w) + 2 * a
        * h ^ 9 - 2 * a * h ^ 8 * (h + w) + 8 * a * h ^ 7 - 6 * a * h ^ 6 * (h + w) + 6 * a
        * h ^ 5 - 2 * a * h ^ 4 * (h + w) - 4 * a * h ^ 3 + 4 * a * h ^ 2 * (h + w) - 2 * a
        * h + 2 * a * (h + w) + h ^ 10 - h ^ 9 * (h + w) + 5 * h ^ 8 - 4 * h ^ 7 * (h + w) +
        7 * h ^ 6 - 4 * h ^ 5 * (h + w) + 2 * h ^ 4 - h ^ 2 + 2 * h * (h + w)) * h)
        = (h ^ 2 + 4) * (2 * h ^ 5 + 2 * h ^ 3 + w - 2 * h ^ 6 * w - 3 * h ^ 4 * w
          - h ^ 2 * w) := by
      linear_combination (-4 * a * h ^ 6 * w + 4 * a * h ^ 5 - 6 * a * h ^ 4 * w + 4 * a * h ^ 3 -
        2 * a * h ^
        2 * w + 2 * a * w - 6 * h ^ 7 * w + 6 * h ^ 6 - 9 * h ^ 5 * w + 6 * h ^ 4 + 5 * h ^
        3 * w - 4 * h ^ 2 + 7 * h * w) * ha
    linarith
  · have s : 0 < h ^ 2 * (h ^ 2 + 1) * (h ^ 2 + 4) * (1 - h * w) := by
      have : 0 < h ^ 3 * w := mul_pos p1 hw
      have h1 : 0 < 1 - h * w := by linarith [mul_pos hh hw]
      positivity
    have e : 4 * ((a ^ 2 * h ^ 8 - a ^ 2 * h ^ 7 * (h + w) + 4 * a ^ 2 * h ^ 6 - 3 * a ^ 2 * h ^ 5
      * (h
        + w) + 4 * a ^ 2 * h ^ 4 - 2 * a ^ 2 * h ^ 3 * (h + w) + a ^ 2 * h * (h + w) + 2 * a
        * h ^ 9 - 2 * a * h ^ 8 * (h + w) + 8 * a * h ^ 7 - 6 * a * h ^ 6 * (h + w) + 6 * a
        * h ^ 5 - 2 * a * h ^ 4 * (h + w) - 4 * a * h ^ 3 + 4 * a * h ^ 2 * (h + w) - 2 * a
        * h + 2 * a * (h + w) + h ^ 10 - h ^ 9 * (h + w) + 5 * h ^ 8 - 4 * h ^ 7 * (h + w) +
        7 * h ^ 6 - 4 * h ^ 5 * (h + w) + 2 * h ^ 4 - h ^ 2 + 2 * h * (h + w)) - (a ^ 2 * h ^ 7 -
          a ^ 2 * h ^ 6 * (h + w) + 3 * a ^ 2 * h ^ 5 - 2 * a ^ 2 * h ^ 4 * (h
        + w) + 2 * a ^ 2 * h ^ 3 - a ^ 2 * h ^ 2 * (h + w) - a ^ 2 * h + a ^ 2 * (h + w) + 2
        * a * h ^ 8 - 2 * a * h ^ 7 * (h + w) + 6 * a * h ^ 6 - 4 * a * h ^ 5 * (h + w) + 2
        * a * h ^ 4 - 4 * a * h ^ 2 + 2 * a * h * (h + w) + h ^ 9 - h ^ 8 * (h + w) + 4 * h
        ^ 7 - 3 * h ^ 6 * (h + w) + 4 * h ^ 5 - 2 * h ^ 4 * (h + w) - h + (h + w)) * h) = h ^ 2 *
          (h ^ 2 + 1) * (h ^ 2 + 4) * (1 - h * w) := by
      linear_combination (-2 * a * h ^ 5 * w + 2 * a * h ^ 4 - 2 * a * h ^ 3 * w + 2 * a * h ^ 2 -
        3 * h ^ 6 *
        w + 3 * h ^ 5 - 3 * h ^ 4 * w + 3 * h ^ 3 + 4 * h ^ 2 * w + 4 * w) * ha
    linarith

/-! ### The chain sign -/

/-- A right block whose three elements have the signs found above. -/
structure Signs (h z : K) (c : Fin 6 → K) : Prop where
  one : 0 < red₀ z c
  two : 0 < red₀ z c * (1 - h ^ 2) + red₁ h z c * h
  three : 0 < red₁ h z c - red₀ z c * h

include hh hz hD ha in
theorem signs_proton : Signs h z (coord h (protonWord h a)) :=
  let ⟨a, b, c⟩ := proton_signs hh hz hD ha; ⟨a, b, c⟩

include hh hz hD ha in
theorem signs_neutron : Signs h z (coord h (neutronWord h a)) :=
  let ⟨a, b, c⟩ := neutron_signs hh hz hD ha; ⟨a, b, c⟩

variable {c c' : Fin 6 → K} (hc : Signs h z c) (hc' : Signs h z c')

include hh hz hc in
theorem bond_zero_pos : 0 < bond h z c 0 := by
  rw [bond_zero]
  have h1 : 0 < red₁ h z c := by linarith [hc.three, mul_pos hc.one hh]
  linarith [hc.one, mul_pos h1 (hh.trans hz)]

include hh hz hD hc in
/-- Powers `1` and `2` lower the bond factor. -/
theorem bond_lt {k : ℕ} (hk : k = 1 ∨ k = 2) : bond h z c k < bond h z c 0 := by
  have d := D_pos hh hz hD
  rcases hk with rfl | rfl
  · linarith [change_one h z c, mul_pos d hc.one]
  · linarith [change_two h z c, mul_pos d hc.two]

include hh hz hD hc in
/-- Power `3` raises it. -/
theorem bond_three_gt : bond h z c 0 < bond h z c 3 := by
  linarith [change_three h z c,
    mul_pos (D_pos hh hz hD) (mul_pos (pow_pos hh 3) hc.three)]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The chain coefficient with bond factors normalised by `V⁰`. -/
theorem chain_eq {u u' : K} (hu : u * bond h z c 0 = 1) (hu' : u' * bond h z c' 0 = 1) (j k : ℕ) :
    b3corpus (u * bond h z c j) 1 (u' * bond h z c' k)
      = -(u * u' * ((bond h z c j - bond h z c 0) * (bond h z c' k - bond h z c' 0))) := by
  rw [b3corpus_chain]
  linear_combination (1 - u' * bond h z c' k) * hu
    + (u * bond h z c 0 - u * bond h z c j) * hu'

variable {u u' : K} (hu : u * bond h z c 0 = 1) (hu' : u' * bond h z c' 0 = 1)

include hh hz hc hc' hu hu' in
theorem units_pos : 0 < u * u' :=
  mul_pos (pos_of_mul_pos_left (hu ▸ one_pos) (bond_zero_pos hh hz hc).le)
    (pos_of_mul_pos_left (hu' ▸ one_pos) (bond_zero_pos hh hz hc').le)

include hh hz hD hc hc' hu hu' in
/-- Powers `1, 2` on both bonds: negative. -/
theorem chain_one_two_neg {j k : ℕ} (hj : j = 1 ∨ j = 2) (hk : k = 1 ∨ k = 2) :
    b3corpus (u * bond h z c j) 1 (u' * bond h z c' k) < 0 := by
  rw [chain_eq hu hu']
  exact neg_neg_of_pos (mul_pos (units_pos hh hz hc hc' hu hu') (mul_pos_of_neg_of_neg
    (sub_neg.2 (bond_lt hh hz hD hc hj)) (sub_neg.2 (bond_lt hh hz hD hc' hk))))

include hh hz hD hc hc' hu hu' in
/-- **Power `3` on one bond and `1` or `2` on the other: positive.** -/
theorem chain_mixed_three_pos {k : ℕ} (hk : k = 1 ∨ k = 2) :
    0 < b3corpus (u * bond h z c 3) 1 (u' * bond h z c' k)
      ∧ 0 < b3corpus (u * bond h z c k) 1 (u' * bond h z c' 3) := by
  have hp := units_pos hh hz hc hc' hu hu'
  rw [chain_eq hu hu', chain_eq hu hu']
  exact ⟨neg_pos.2 (mul_neg_of_pos_of_neg hp (mul_neg_of_pos_of_neg
      (sub_pos.2 (bond_three_gt hh hz hD hc)) (sub_neg.2 (bond_lt hh hz hD hc' hk)))),
    neg_pos.2 (mul_neg_of_pos_of_neg hp (mul_neg_of_neg_of_pos
      (sub_neg.2 (bond_lt hh hz hD hc hk)) (sub_pos.2 (bond_three_gt hh hz hD hc'))))⟩

include hh hz hD hc hc' hu hu' in
/-- Power `3` on both bonds: negative. -/
theorem chain_three_three_neg : b3corpus (u * bond h z c 3) 1 (u' * bond h z c' 3) < 0 := by
  rw [chain_eq hu hu']
  exact neg_neg_of_pos (mul_pos (units_pos hh hz hc hc' hu hu') (mul_pos
    (sub_pos.2 (bond_three_gt hh hz hD hc)) (sub_pos.2 (bond_three_gt hh hz hD hc'))))

end Order

/-! ### Two nucleons: the bound trace against the free one -/

section Pair

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
  {A : Type*} [Ring A] [Algebra K A] {h : K} (T : MarkovTrace K A)
  (hq : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hbr : ∀ m, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The trace of a block is its bond functional without a vertex. -/
theorem trM_eq_bond_zero (z : K) (c : Fin 6 → K) : trM z h c = bond h z c 0 := by
  rw [bond_zero]
  simp only [trM, TRM, red₀, red₁, Fin.sum_univ_six, at0, at1, at2, at3, at4, at5]
  ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
include hq hbr in
/-- Two three-strand blocks joined by `V^k`: the product of the first block's trace and the second
block's bond factor. -/
theorem tr_pair (c c' : Fin 6 → K) (k : ℕ) :
    T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ k * emb (T.g 3) (T.g 4) c')
      = bond h T.z c 0 * bond h T.z c' k := by
  have hm : ∀ m ≤ 1, T.g m ∈ T.H 2 := fun m hm => T.H_mono (by omega) (T.g_mem m)
  have h0 := hm 0 (by omega)
  have h1 := hm 1 (by omega)
  have ha : emb (T.g 0) (T.g 1) c ∈ T.H 2 := by
    unfold emb
    refine Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _ (Subalgebra.add_mem _
      (Subalgebra.add_mem _ ?_ ?_) ?_) ?_) ?_) ?_ <;> apply Subalgebra.smul_mem
    exacts [Subalgebra.one_mem _, h0, h1, Subalgebra.mul_mem _ h1 h0, Subalgebra.mul_mem _ h0 h1,
      Subalgebra.mul_mem _ (Subalgebra.mul_mem _ h0 h1) h0]
  have hl := tr_left h T hq (n := 0) (Subalgebra.one_mem _) c
  rw [one_mul, T.tr_one, one_mul, trM_eq_bond_zero] at hl
  rw [tr_bond h T hq hbr ha c' k, hl]

variable (hh : 0 < h) (hz : h < T.z) (hD : (h ^ 2 + 4) * T.z * (T.z - h) = 1)
  {c c' : Fin 6 → K} (hc : Signs h T.z c) (hc' : Signs h T.z c')

include hq hbr hh hz hD hc hc' in
/-- **The vertex `V³` raises the trace of a pair above the free value, which is positive.** With
`signs_proton` and `signs_neutron` this covers the four ordered pairs of production nucleons, so
`log (tr free / tr bound) < 0` for the deuteron joined by `V³`. -/
theorem pair_three_gt_free :
    0 < T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ 0 * emb (T.g 3) (T.g 4) c')
      ∧ T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ 0 * emb (T.g 3) (T.g 4) c')
        < T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ 3 * emb (T.g 3) (T.g 4) c') := by
  have hp := bond_zero_pos hh hz hc
  rw [tr_pair T hq hbr, tr_pair T hq hbr]
  exact ⟨mul_pos hp (bond_zero_pos hh hz hc'),
    mul_lt_mul_of_pos_left (bond_three_gt hh hz hD hc') hp⟩

include hq hbr hh hz hD hc hc' in
/-- `V` and `V²` lower it. -/
theorem pair_one_two_lt_free {k : ℕ} (hk : k = 1 ∨ k = 2) :
    T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ k * emb (T.g 3) (T.g 4) c')
      < T.tr (emb (T.g 0) (T.g 1) c * (T.g 2 * T.ginv 3) ^ 0 * emb (T.g 3) (T.g 4) c') := by
  rw [tr_pair T hq hbr, tr_pair T hq hbr]
  exact mul_lt_mul_of_pos_left (bond_lt hh hz hD hc' hk) (bond_zero_pos hh hz hc)

include hq hbr hh hz hD in
/-- **The proton–neutron pair on `V³`**, both orders, for the production words. -/
theorem deuteron_three_gt_free {a : K} (ha : 2 * a = -h) :
    T.tr (wordVal T 0 (protonWord h a) * (T.g 2 * T.ginv 3) ^ 0 * wordVal T 3 (neutronWord h a))
        < T.tr (wordVal T 0 (protonWord h a) * (T.g 2 * T.ginv 3) ^ 3
          * wordVal T 3 (neutronWord h a))
      ∧ T.tr (wordVal T 0 (neutronWord h a) * (T.g 2 * T.ginv 3) ^ 0
          * wordVal T 3 (protonWord h a))
        < T.tr (wordVal T 0 (neutronWord h a) * (T.g 2 * T.ginv 3) ^ 3
          * wordVal T 3 (protonWord h a)) := by
  have wp : ∀ l ∈ protonWord h a, l.1 ≤ 1 := by simp [protonWord]
  have wn : ∀ l ∈ neutronWord h a, l.1 ≤ 1 := by simp [neutronWord]
  have sp := signs_proton hh hz hD ha
  have sn := signs_neutron hh hz hD ha
  rw [wordVal_eq_emb h T hq hbr 0 _ wp, wordVal_eq_emb h T hq hbr 3 _ wn,
    wordVal_eq_emb h T hq hbr 0 _ wn, wordVal_eq_emb h T hq hbr 3 _ wp]
  exact ⟨(pair_three_gt_free T hq hbr hh hz hD sp sn).2,
    (pair_three_gt_free T hq hbr hh hz hD sn sp).2⟩

end Pair

end QOU.MassTheory.NucleonVertexBond
