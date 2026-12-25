/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure

set_option autoImplicit false

/-!
# Generic geometric braids

A geometric braid on `n` strands is drawn in the strip `0 ≤ x ≤ m`, `y ≤ -1` of `ℝ³` as `n`
x-monotone polygonal strands. The strip is cut at breakpoints `0 = x 0 < x 1 < … < x K = m`;
at breakpoint `j` the strand that starts at position `p` is at `(x j, pos p j)`, and between two
breakpoints it runs straight. The strands start at the standard points `(0, -lvl p, 0)` and end
at the standard points `(m, -lvl (perm p), 0)`, `lvl q = q + 1` (`GeomBraid.lvl`).

The braid word picture of `BraidKnotOctonion/Topology/PL/BraidClosure.lean` is one such braid
(two breakpoints per crossing). Here nothing is assumed about where the strands go in between,
except that distinct strands never meet (`Distinct`).

## Why simplicity is free

A strand is the graph of a function of `x`. So a point of the strip pieces determines its `x`,
hence its piece and its parameter on that piece (`xlerp_injective`); it then determines its
strand as soon as distinct strands sit at distinct `(y, z)` at that `x`, which is `Distinct`.
The closing arcs (`GeomBraid.closureRect`) are nested rectangles outside the strip. Together:
every point of the pieces of all passes is `pt p k u` for one `(p, k, u)` (`pt_injective`).

## What is a DEFINITION here

* `GenBraid n K` — breakpoints, strand positions at each breakpoint, end permutation.
* `GenBraid.xlerp`, `GenBraid.lerpYZ` — the `x` and the `(y, z)` at parameter `u` between
  breakpoints `j` and `j + 1`.
* `GenBraid.Distinct` — distinct strands are at distinct `(y, z)` at every `x`.
* `GenBraid.pt B p k u` — the point at parameter `u` on piece `k` of the pass of the strand
  starting at `p`: `K` strip pieces, then the `5` sides of the closing arc.

## What is a THEOREM here

* `GenBraid.xlerp_injective` — **an x-monotone graph is injective**: the `x` of a strip point
  determines its piece and its parameter.
* `GenBraid.pt_injective` — **under `Distinct`, the pieces of all passes are jointly
  injective** (the reduction of simplicity and disjointness to `Distinct`).
* `GenBraid.pt_affine`, `GenBraid.pt_one_succ`, `GenBraid.pt_one_last` — consecutive pieces
  join up, and the last piece of a pass ends where the pass of `perm p` starts.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect closureRect_injective closureRect_not_strip closureRect_affine lvl
  one_le_lvl lvl_injective)

/-- **A generic geometric braid** on `n` strands with `K` strip pieces. -/
structure GenBraid (n K : ℕ) where
  /-- The breakpoints. -/
  x : Fin (K + 1) → ℝ
  x_strictMono : StrictMono x
  x_zero : x 0 = 0
  /-- `pos p j`: the `(y, z)` at breakpoint `j` of the strand starting at position `p`. -/
  pos : Fin n → Fin (K + 1) → ℝ × ℝ
  /-- The end permutation: the strand starting at `p` ends at position `perm p`. -/
  perm : Equiv.Perm (Fin n)
  pos_zero : ∀ p, pos p 0 = (-lvl p, 0)
  pos_last : ∀ p, pos p (Fin.last K) = (-lvl (perm p), 0)
  /-- The strands stay at `y ≤ -1`, below the interior of the closing arcs. -/
  pos_fst_le : ∀ p j, (pos p j).1 ≤ -1

namespace GenBraid

variable {n K : ℕ} (B : GenBraid n K)

/-! ## 1. The strip pieces -/

/-- The `x` at parameter `u` between breakpoints `j` and `j + 1`. -/
def xlerp (j : Fin K) (u : ℝ) : ℝ := (1 - u) * B.x j.castSucc + u * B.x j.succ

/-- The `(y, z)` at parameter `u` between breakpoints `j` and `j + 1` of strand `p`. -/
def lerpYZ (p : Fin n) (j : Fin K) (u : ℝ) : ℝ × ℝ :=
  ((1 - u) * (B.pos p j.castSucc).1 + u * (B.pos p j.succ).1,
    (1 - u) * (B.pos p j.castSucc).2 + u * (B.pos p j.succ).2)

/-- **Distinct strands never meet**: at every parameter `u ∈ [0, 1]` between two breakpoints
(equivalently at every `x` between them, `x = xlerp j u`), distinct strands are at distinct
`(y, z)`. -/
def Distinct : Prop :=
  ∀ (j : Fin K) (u : ℝ), u ∈ Icc (0 : ℝ) 1 → ∀ p p' : Fin n,
    B.lerpYZ p j u = B.lerpYZ p' j u → p = p'

@[simp] lemma xlerp_zero (j : Fin K) : B.xlerp j 0 = B.x j.castSucc := by simp [xlerp]

@[simp] lemma xlerp_one (j : Fin K) : B.xlerp j 1 = B.x j.succ := by simp [xlerp]

@[simp] lemma lerpYZ_zero (p : Fin n) (j : Fin K) : B.lerpYZ p j 0 = B.pos p j.castSucc := by
  simp [lerpYZ]

@[simp] lemma lerpYZ_one (p : Fin n) (j : Fin K) : B.lerpYZ p j 1 = B.pos p j.succ := by
  simp [lerpYZ]

lemma x_nonneg (j : Fin (K + 1)) : 0 ≤ B.x j := by
  rw [← B.x_zero]; exact B.x_strictMono.monotone (Fin.zero_le j)

lemma x_le_last (j : Fin (K + 1)) : B.x j ≤ B.x (Fin.last K) :=
  B.x_strictMono.monotone (Fin.le_last j)

lemma x_lt_succ (j : Fin K) : B.x j.castSucc < B.x j.succ :=
  B.x_strictMono (Fin.castSucc_lt_succ (i := j))

lemma xlerp_mem (j : Fin K) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    B.x j.castSucc ≤ B.xlerp j u ∧ B.xlerp j u < B.x j.succ := by
  obtain ⟨hu0, hu1⟩ := hu
  have h := B.x_lt_succ j
  unfold xlerp
  constructor <;> nlinarith

/-- **An x-monotone graph is injective**: the `x` of a point on the half-open strip pieces
determines the piece and the parameter. -/
theorem xlerp_injective {j j' : Fin K} {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1)
    (hu' : u' ∈ Ico (0 : ℝ) 1) (h : B.xlerp j u = B.xlerp j' u') : j = j' ∧ u = u' := by
  have key : ∀ {a b : Fin K} {v v' : ℝ}, v ∈ Ico (0 : ℝ) 1 → v' ∈ Ico (0 : ℝ) 1 → a < b →
      B.xlerp a v < B.xlerp b v' := by
    intro a b v v' hv hv' hab
    have h1 : B.x a.succ ≤ B.x b.castSucc :=
      B.x_strictMono.monotone (Fin.le_def.2 (by simp; omega))
    linarith [(B.xlerp_mem a hv).2, (B.xlerp_mem b hv').1]
  have hj : j = j' := by
    rcases lt_trichotomy j j' with hlt | heq | hgt
    · exact absurd h (key hu hu' hlt).ne
    · exact heq
    · exact absurd h (key hu' hu hgt).ne'
  subst hj
  refine ⟨rfl, ?_⟩
  have hd := B.x_lt_succ j
  unfold xlerp at h
  have : (u - u') * (B.x j.succ - B.x j.castSucc) = 0 := by linarith
  rcases mul_eq_zero.1 this with h0 | h0
  · linarith
  · linarith

lemma lerpYZ_fst_le (p : Fin n) (j : Fin K) {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    (B.lerpYZ p j u).1 ≤ -1 := by
  obtain ⟨hu0, hu1⟩ := hu
  have h1 := B.pos_fst_le p j.castSucc
  have h2 := B.pos_fst_le p j.succ
  simp only [lerpYZ]
  nlinarith

/-! ## 2. The pieces of a pass -/

/-- **The point at parameter `u` on piece `k` of the pass of the strand starting at `p`.**
Pieces `k < K` are the strip pieces; pieces `K, …, K + 4` are the closing arc at the level of
the end position `perm p`. -/
noncomputable def pt (p : Fin n) (k : ℕ) (u : ℝ) : Fin 3 → ℝ :=
  if h : k < K then ![B.xlerp ⟨k, h⟩ u, (B.lerpYZ p ⟨k, h⟩ u).1, (B.lerpYZ p ⟨k, h⟩ u).2]
  else
    ![(closureRect (B.x (Fin.last K)) (lvl (B.perm p)) (k - K) u).1,
      (closureRect (B.x (Fin.last K)) (lvl (B.perm p)) (k - K) u).2, 0]

lemma pt_strip (p : Fin n) {k : ℕ} (h : k < K) (u : ℝ) :
    B.pt p k u = ![B.xlerp ⟨k, h⟩ u, (B.lerpYZ p ⟨k, h⟩ u).1, (B.lerpYZ p ⟨k, h⟩ u).2] := by
  simp [pt, h]

lemma pt_arc (p : Fin n) {k : ℕ} (h : ¬ k < K) (u : ℝ) :
    B.pt p k u =
      ![(closureRect (B.x (Fin.last K)) (lvl (B.perm p)) (k - K) u).1,
        (closureRect (B.x (Fin.last K)) (lvl (B.perm p)) (k - K) u).2, 0] := by
  simp [pt, h]

/-- **Under `Distinct`, the pieces of all passes are jointly injective.** This is the reduction
of simplicity and disjointness of the closure to `Distinct`: strip pieces are told apart by
their `x` (`xlerp_injective`) and then by `Distinct`, closing arcs by their level
(`closureRect_injective`), and a strip point is never on a closing arc
(`closureRect_not_strip`). -/
theorem pt_injective (hD : B.Distinct) {p p' : Fin n} {k k' : ℕ} (hk : k < K + 5)
    (hk' : k' < K + 5) {u u' : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) (hu' : u' ∈ Ico (0 : ℝ) 1)
    (h : B.pt p k u = B.pt p' k' u') : p = p' ∧ k = k' ∧ u = u' := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  have hm := B.x_nonneg (Fin.last K)
  unfold pt at h0 h1 h2
  split_ifs at h0 h1 h2 with hA hB hB
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    obtain ⟨hj, rfl⟩ := B.xlerp_injective hu hu' h0
    have hkk : k = k' := congrArg Fin.val hj
    subst hkk
    exact ⟨hD ⟨k, hA⟩ u (Ico_subset_Icc_self hu) p p' (Prod.ext h1 h2), rfl, rfl⟩
  · exfalso
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    have hx := B.xlerp_mem ⟨k, hA⟩ hu
    refine closureRect_not_strip (m := B.x (Fin.last K)) (a := lvl (B.perm p'))
      (j := k' - K) hm (by linarith [one_le_lvl (B.perm p')]) (by omega) hu' ⟨?_, ?_, ?_⟩
    · rw [← h0]; linarith [B.x_nonneg (⟨k, hA⟩ : Fin K).castSucc]
    · rw [← h0]; linarith [B.x_le_last (⟨k, hA⟩ : Fin K).succ]
    · rw [← h1]; linarith [B.lerpYZ_fst_le p ⟨k, hA⟩ (Ico_subset_Icc_self hu)]
  · exfalso
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at h0 h1 h2
    have hx := B.xlerp_mem ⟨k', hB⟩ hu'
    refine closureRect_not_strip (m := B.x (Fin.last K)) (a := lvl (B.perm p))
      (j := k - K) hm (by linarith [one_le_lvl (B.perm p)]) (by omega) hu ⟨?_, ?_, ?_⟩
    · rw [h0]; linarith [B.x_nonneg (⟨k', hB⟩ : Fin K).castSucc]
    · rw [h0]; linarith [B.x_le_last (⟨k', hB⟩ : Fin K).succ]
    · rw [h1]; linarith [B.lerpYZ_fst_le p' ⟨k', hB⟩ (Ico_subset_Icc_self hu')]
  · simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    obtain ⟨ha, hj, rfl⟩ := closureRect_injective hm
      (by linarith [one_le_lvl (B.perm p)]) (by linarith [one_le_lvl (B.perm p')])
      (by omega : k - K < 5) (by omega : k' - K < 5) hu hu' (Prod.ext h0 h1)
    exact ⟨B.perm.injective (lvl_injective ha), by omega, rfl⟩

/-! ## 3. Consecutive pieces join up -/

/-- Each piece is affine in its parameter. -/
lemma pt_affine (p : Fin n) (k : ℕ) (u : ℝ) :
    B.pt p k u = (1 - u) • B.pt p k 0 + u • B.pt p k 1 := by
  by_cases hk : k < K
  · rw [B.pt_strip p hk, B.pt_strip p hk, B.pt_strip p hk]
    ext i; fin_cases i <;> simp [xlerp, lerpYZ]
  · rw [B.pt_arc p hk, B.pt_arc p hk, B.pt_arc p hk, closureRect_affine _ _ _ u]
    ext i; fin_cases i <;> simp

lemma pt_one_succ (p : Fin n) {k : ℕ} (hk : k + 1 < K + 5) : B.pt p k 1 = B.pt p (k + 1) 0 := by
  by_cases hA : k < K
  · rw [B.pt_strip p hA, xlerp_one, lerpYZ_one]
    by_cases hA1 : k + 1 < K
    · rw [B.pt_strip p hA1, xlerp_zero, lerpYZ_zero]
      have e : (⟨k, hA⟩ : Fin K).succ = (⟨k + 1, hA1⟩ : Fin K).castSucc := Fin.ext rfl
      rw [e]
    · rw [B.pt_arc p hA1]
      have e : (⟨k, hA⟩ : Fin K).succ = Fin.last K := Fin.ext (by simp; omega)
      have e2 : k + 1 - K = 0 := by omega
      rw [e, B.pos_last, e2]
      ext i; fin_cases i <;> simp [closureRect]
  · have hk1 : ¬ k + 1 < K := by omega
    rw [B.pt_arc p hA, B.pt_arc p hk1]
    have e : k + 1 - K = (k - K) + 1 := by omega
    rw [e]
    have hj : k - K < 4 := by omega
    generalize k - K = j at hj
    interval_cases j <;> ext i <;> fin_cases i <;> simp [closureRect] <;> ring

lemma perm_eq_self_of_K_zero (hK : K = 0) (p : Fin n) : B.perm p = p := by
  subst hK
  have h := B.pos_last p
  have e : (Fin.last 0) = 0 := rfl
  rw [e, B.pos_zero] at h
  have := congrArg Prod.fst h
  simp only [neg_inj] at this
  exact (lvl_injective this).symm

/-- The last piece of the pass of `p` ends where the pass of `perm p` starts. -/
lemma pt_one_last (p : Fin n) : B.pt p (K + 4) 1 = B.pt (B.perm p) 0 0 := by
  have hA : ¬ K + 4 < K := by omega
  have e : K + 4 - K = 4 := by omega
  rw [B.pt_arc p hA, e]
  by_cases h0 : 0 < K
  · rw [B.pt_strip _ h0, xlerp_zero, lerpYZ_zero]
    have e0 : (⟨0, h0⟩ : Fin K).castSucc = 0 := Fin.ext rfl
    rw [e0, B.x_zero, B.pos_zero]
    ext i; fin_cases i <;> simp [closureRect]
  · have hK : K = 0 := by omega
    rw [B.pt_arc _ h0, B.perm_eq_self_of_K_zero hK (B.perm p)]
    have hm : B.x (Fin.last K) = 0 := by
      rw [← B.x_zero]; congr 1; exact Fin.ext (by simp [hK])
    rw [hm, show 0 - K = 0 by omega]
    ext i; fin_cases i <;> simp [closureRect]

end GenBraid

end QOU.MathlibExt.PL
