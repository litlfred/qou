/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.WordList
import QOU.BraidsAndKnots.GenBraid.TripStates
import BraidKnotOctonion.Topology.PL.GenBraid.Refine

set_option autoImplicit false

/-!
# Strands that move one at a time

Every generic braid is Δ-equivalent to the braid of a list of configurations in which
**consecutive configurations differ in at most one strand** (`exists_moveList`).

## Why

On piece `j` of a generic braid `B` the strand `p` runs straight, `t ↦ P_p(t)`, `t ∈ [0, 1]`, and
distinct strands never meet at equal times. They do not meet at nearly equal times either: for
some `N`, `P_p(t) ≠ P_q(t')` whenever `N |t - t'| ≤ 1` (`exists_skew`). The difference
`P_p(t) - P_q(t)` runs along a segment that misses the origin, so one linear functional `ℓ` is
positive at both ends (`sep_pos`), with margin `m > 0`; moving `q` by `t' - t` changes `ℓ` by at
most `|t - t'| · c`, and `N m > c` for one `N` and all strands and pieces at once: take `N`
above the sum of the ratios `|c| / m` (`exists_nat_mul_gt`).

So a configuration in which every strand `p` is at some time `τ p` of piece `j`, with the times
within `1 / N` of each other, has its strands apart, and so does every piece between two such
configurations (`pieceOK_cfgT`). Cut piece `j` into `N` time slabs of length `1 / N` and move the
strands across each slab one at a time: in slab `k`, after `m` moves, strand `p` is at time
`(k + [p < m]) / N` (`tau`). Scaling all these times by `s ∈ [0, 1]` gives a straight-line
isotopy (`leq_iso`) from `s = 0`, where every configuration of piece `j` is `P(0)`, repeated
(`leq_stutter`, from `leq_stut`), to `s = 1`, where the strands move one at a time.

## What is a DEFINITION here

* `GenBraid.sepA`, `GenBraid.sepB` — a functional positive at both ends of a segment.
* `GenBraid.Pn`, `GenBraid.cfgT` — strand positions at a breakpoint, and at times `τ` of a piece.
* `GenBraid.tau`, `GenBraid.skewCfg`, `GenBraid.Zl` — the times, configurations and list of the
  one-at-a-time motion.
* `GenBraid.Move C C'` — at most one strand differs between `C` and `C'`.

## What is a THEOREM here

* `GenBraid.exists_nat_mul_gt` — one natural number `N` has `c i < N * m i` for all `i`.
* `GenBraid.sep_pos` — **a segment that misses the origin has a functional positive at both
  ends.**
* `GenBraid.exists_skew` — **strands at nearly equal times never meet.**
* `GenBraid.leq_stutter` — every configuration of a list repeated `R` times.
* `GenBraid.exists_moveList` — **every generic braid is Δ-equivalent to the braid of a list in
  which the strands move one at a time.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (lvl)

namespace GenBraid

variable {n : ℕ}

/-- **One natural number beats finitely many ratios.** -/
theorem exists_nat_mul_gt {ι : Type*} [Fintype ι] (m c : ι → ℝ) (hm : ∀ i, 0 < m i) :
    ∃ N : ℕ, 0 < N ∧ ∀ i, c i < N * m i := by
  obtain ⟨N, hN⟩ := exists_nat_gt (∑ i, |c i| / m i)
  have h0 : 0 ≤ ∑ i, |c i| / m i :=
    Finset.sum_nonneg fun i _ => div_nonneg (abs_nonneg _) (hm i).le
  refine ⟨N, by exact_mod_cast (h0.trans_lt hN), fun i => ?_⟩
  have h1 : |c i| / m i ≤ ∑ i, |c i| / m i :=
    Finset.single_le_sum (f := fun i => |c i| / m i)
      (fun i _ => div_nonneg (abs_nonneg _) (hm i).le) (Finset.mem_univ i)
  have h2 : |c i| / m i < N := h1.trans_lt hN
  rw [div_lt_iff₀ (hm i)] at h2
  exact (le_abs_self _).trans_lt h2

/-! ## 1. A functional positive along a segment that misses the origin -/

/-- First coefficient of a functional positive at `D0` and `D1`. -/
noncomputable def sepA (D0 D1 : ℝ × ℝ) : ℝ :=
  if 0 ≤ D0.1 * D1.1 + D0.2 * D1.2 then D0.1 + D1.1
  else (D0.1 * D1.2 - D0.2 * D1.1) * (D1.2 - D0.2)

/-- Second coefficient of a functional positive at `D0` and `D1`. -/
noncomputable def sepB (D0 D1 : ℝ × ℝ) : ℝ :=
  if 0 ≤ D0.1 * D1.1 + D0.2 * D1.2 then D0.2 + D1.2
  else -((D0.1 * D1.2 - D0.2 * D1.1) * (D1.1 - D0.1))

lemma normSq_pos {D : ℝ × ℝ} (h : D ≠ 0) : 0 < D.1 * D.1 + D.2 * D.2 := by
  by_contra hc
  have h1 : D.1 = 0 := by nlinarith [mul_self_nonneg D.1, mul_self_nonneg D.2]
  have h2 : D.2 = 0 := by nlinarith [mul_self_nonneg D.1, mul_self_nonneg D.2]
  exact h (Prod.ext h1 h2)

/-- **A segment that misses the origin has a functional positive at both ends.** When the ends
make an acute or right angle the sum of the ends will do; otherwise the ends are independent
(were they parallel and opposite, the segment would pass through the origin), and the
functional `x ↦ δ · det(x, D1 - D0)`, `δ = det(D0, D1)`, takes the value `δ²` at both ends. -/
theorem sep_pos {D0 D1 : ℝ × ℝ} (h : ∀ u ∈ Icc (0 : ℝ) 1, (1 - u) • D0 + u • D1 ≠ 0) :
    0 < lin (sepA D0 D1) (sepB D0 D1) D0 ∧ 0 < lin (sepA D0 D1) (sepB D0 D1) D1 := by
  have h0 : D0 ≠ 0 := by simpa using h 0 ⟨le_rfl, zero_le_one⟩
  have h1 : D1 ≠ 0 := by simpa using h 1 ⟨zero_le_one, le_rfl⟩
  have n0 := normSq_pos h0
  have n1 := normSq_pos h1
  unfold sepA sepB
  split_ifs with hip
  · constructor <;> simp only [lin] <;> nlinarith
  · push_neg at hip
    set δ := D0.1 * D1.2 - D0.2 * D1.1 with hδdef
    have hδ : δ ≠ 0 := by
      intro hδ
      set a := D0.1 * D0.1 + D0.2 * D0.2
      set ip := D0.1 * D1.1 + D0.2 * D1.2
      have hd : 0 < a - ip := by linarith
      set u := a / (a - ip)
      have hu : u ∈ Icc (0 : ℝ) 1 :=
        ⟨div_nonneg n0.le hd.le, (div_le_one hd).2 (by linarith)⟩
      have e1 : 1 - u = -ip / (a - ip) := by
        rw [eq_div_iff hd.ne', sub_mul, div_mul_cancel₀ _ hd.ne']; ring
      have key : ∀ x y : ℝ, -ip * x + a * y = 0 → (1 - u) * x + u * y = 0 := by
        intro x y hxy
        rw [e1, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, hxy, zero_div]
      refine h u hu (Prod.ext ?_ ?_)
      · simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul, Prod.fst_zero]
        exact key _ _ (by simp only [a, ip]; linear_combination (-D0.2) * hδ)
      · simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul, Prod.snd_zero]
        exact key _ _ (by simp only [a, ip]; linear_combination D0.1 * hδ)
    have e0 : lin (δ * (D1.2 - D0.2)) (-(δ * (D1.1 - D0.1))) D0 = δ * δ := by
      simp only [lin, hδdef]; ring
    have e1 : lin (δ * (D1.2 - D0.2)) (-(δ * (D1.1 - D0.1))) D1 = δ * δ := by
      simp only [lin, hδdef]; ring
    rw [e0, e1]
    exact ⟨mul_self_pos.2 hδ, mul_self_pos.2 hδ⟩

/-! ## 2. Strands at nearly equal times never meet -/

lemma lin3 (α β a b c : ℝ) (X Y Z : ℝ × ℝ) :
    lin α β (a • X + b • Y + c • Z) = a * lin α β X + b * lin α β Y + c * lin α β Z := by
  simp only [lin, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- **Strands at nearly equal times never meet**: for some `N > 0`, on every piece, `P_p(t)` and
`P_q(t')` differ for distinct strands as soon as `N |t - t'| ≤ 1`. -/
theorem exists_skew {K : ℕ} (B : GenBraid n K) (hB : B.Distinct) : ∃ N : ℕ, 0 < N ∧
    ∀ (j : Fin K) (p q : Fin n) (t t' : ℝ), t ∈ Icc (0 : ℝ) 1 → t' ∈ Icc (0 : ℝ) 1 →
      (N : ℝ) * |t - t'| ≤ 1 → B.lerpYZ p j t = B.lerpYZ q j t' → p = q := by
  let D0 : Fin K → Fin n → Fin n → ℝ × ℝ := fun j p q => B.pos p j.castSucc - B.pos q j.castSucc
  let D1 : Fin K → Fin n → Fin n → ℝ × ℝ := fun j p q => B.pos p j.succ - B.pos q j.succ
  let ℓ : Fin K → Fin n → Fin n → ℝ × ℝ → ℝ := fun j p q =>
    lin (sepA (D0 j p q) (D1 j p q)) (sepB (D0 j p q) (D1 j p q))
  have hsep : ∀ j p q, p ≠ q → 0 < ℓ j p q (D0 j p q) ∧ 0 < ℓ j p q (D1 j p q) := by
    intro j p q hpq
    refine sep_pos fun u hu he => hpq (hB j u hu p q ?_)
    rw [lerpYZ_eq, lerpYZ_eq]
    have : (1 - u) • B.pos p j.castSucc + u • B.pos p j.succ -
        ((1 - u) • B.pos q j.castSucc + u • B.pos q j.succ) = 0 := by
      rw [← he]; simp only [D0, D1, smul_sub]; abel
    exact sub_eq_zero.1 this
  let m : Fin K × Fin n × Fin n → ℝ := fun i =>
    if i.2.1 = i.2.2 then 1 else min (ℓ i.1 i.2.1 i.2.2 (D0 i.1 i.2.1 i.2.2))
      (ℓ i.1 i.2.1 i.2.2 (D1 i.1 i.2.1 i.2.2))
  let c : Fin K × Fin n × Fin n → ℝ := fun i =>
    |ℓ i.1 i.2.1 i.2.2 (B.pos i.2.2 i.1.succ - B.pos i.2.2 i.1.castSucc)|
  have hm : ∀ i, 0 < m i := by
    intro i
    simp only [m]
    split_ifs with h
    · exact one_pos
    · exact lt_min (hsep _ _ _ h).1 (hsep _ _ _ h).2
  obtain ⟨N, hN, hc⟩ := exists_nat_mul_gt m c hm
  refine ⟨N, hN, fun j p q t t' ht ht' hNt he => ?_⟩
  by_contra hpq
  have hci := hc ⟨j, p, q⟩
  simp only [m, c, if_neg hpq] at hci
  set L := ℓ j p q (B.pos q j.succ - B.pos q j.castSucc)
  set m0 := ℓ j p q (D0 j p q)
  set m1 := ℓ j p q (D1 j p q)
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have h0 : |L| < N * m0 := hci.trans_le (mul_le_mul_of_nonneg_left (min_le_left _ _) hN0)
  have h1 : |L| < N * m1 := hci.trans_le (mul_le_mul_of_nonneg_left (min_le_right _ _) hN0)
  have key : ℓ j p q (B.lerpYZ p j t - B.lerpYZ q j t') = (1 - t) * m0 + t * m1 + (t - t') * L := by
    rw [lerpYZ_eq, lerpYZ_eq]
    have e : (1 - t) • B.pos p j.castSucc + t • B.pos p j.succ -
        ((1 - t') • B.pos q j.castSucc + t' • B.pos q j.succ) =
        (1 - t) • D0 j p q + t • D1 j p q + (t - t') • (B.pos q j.succ - B.pos q j.castSucc) := by
      simp only [D0, D1, smul_sub, sub_smul, one_smul]; abel
    rw [e]
    show lin _ _ _ = _
    rw [lin3]
  rw [he, sub_self] at key
  have hz : ℓ j p q 0 = 0 := by simp [ℓ, lin]
  rw [hz] at key
  have hx : -(|t - t'| * |L|) ≤ (t - t') * L := by rw [← abs_mul]; exact neg_abs_le _
  have hy : (N : ℝ) * (|t - t'| * |L|) ≤ |L| := by
    rw [← mul_assoc]; exact mul_le_of_le_one_left (abs_nonneg _) hNt
  have hpos := convex_pos (sub_pos.2 h0) (sub_pos.2 h1) ht
  nlinarith

/-! ## 3. Configurations at given times of a piece -/

section times

variable {K : ℕ} (B : GenBraid n K)

/-- The strand positions at breakpoint `j` (clamped at the last breakpoint). -/
def Pn (j : ℕ) : Cfg n := fun p => B.pos p ⟨min j K, by omega⟩

/-- The configuration with strand `p` at time `τ p` of piece `j`. -/
noncomputable def cfgT (j : ℕ) (τ : Fin n → ℝ) : Cfg n :=
  fun p => (1 - τ p) • Pn B j p + τ p • Pn B (j + 1) p

lemma cfgT_eq {j : ℕ} (hj : j < K) (τ : Fin n → ℝ) (p : Fin n) :
    cfgT B j τ p = B.lerpYZ p ⟨j, hj⟩ (τ p) := by
  rw [lerpYZ_eq]
  simp only [cfgT, Pn]
  congr 3 <;> ext <;> simp <;> omega

lemma cfgT_zero (j : ℕ) : cfgT B j (fun _ => 0) = Pn B j := by
  funext p; simp [cfgT]

lemma cfgT_one (j : ℕ) : cfgT B j (fun _ => 1) = Pn B (j + 1) := by
  funext p; simp [cfgT]

lemma cfgT_lerp (j : ℕ) (s : ℝ) (τ τ' : Fin n → ℝ) :
    (1 - s) • cfgT B j τ + s • cfgT B j τ' = cfgT B j fun p => (1 - s) * τ p + s * τ' p := by
  funext p
  simp only [cfgT, Pi.add_apply, Pi.smul_apply]
  module

/-- **Configurations at nearly equal times have their strands apart**, and so does every piece
between two of them. -/
theorem pieceOK_cfgT {N : ℕ}
    (hN : ∀ (j : Fin K) (p q : Fin n) (t t' : ℝ), t ∈ Icc (0 : ℝ) 1 → t' ∈ Icc (0 : ℝ) 1 →
      (N : ℝ) * |t - t'| ≤ 1 → B.lerpYZ p j t = B.lerpYZ q j t' → p = q)
    {j : ℕ} (hj : j < K) {τ τ' : Fin n → ℝ} (hτ : ∀ p, τ p ∈ Icc (0 : ℝ) 1)
    (hτ' : ∀ p, τ' p ∈ Icc (0 : ℝ) 1) (hs : ∀ p q, (N : ℝ) * |τ p - τ q| ≤ 1)
    (hs' : ∀ p q, (N : ℝ) * |τ' p - τ' q| ≤ 1) : PieceOK (cfgT B j τ) (cfgT B j τ') := by
  intro u hu p q h
  have e := congrFun (cfgT_lerp B j u τ τ') p
  have e' := congrFun (cfgT_lerp B j u τ τ') q
  simp only [Pi.add_apply, Pi.smul_apply] at e e'
  rw [e, e', cfgT_eq B hj, cfgT_eq B hj] at h
  obtain ⟨hu0, hu1⟩ := hu
  have hc : ∀ x y : ℝ, x ∈ Icc (0 : ℝ) 1 → y ∈ Icc (0 : ℝ) 1 → (1 - u) * x + u * y ∈ Icc (0 : ℝ) 1 :=
    fun x y hx hy => ⟨by nlinarith [hx.1, hy.1], by nlinarith [hx.2, hy.2]⟩
  refine hN _ p q _ _ (hc _ _ (hτ p) (hτ' p)) (hc _ _ (hτ q) (hτ' q)) ?_ h
  have e2 : (1 - u) * τ p + u * τ' p - ((1 - u) * τ q + u * τ' q) =
      (1 - u) * (τ p - τ q) + u * (τ' p - τ' q) := by ring
  rw [e2]
  have a1 := abs_add_le ((1 - u) * (τ p - τ q)) (u * (τ' p - τ' q))
  rw [abs_mul, abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - u), abs_of_nonneg hu0] at a1
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have b1 := hs p q
  have b2 := hs' p q
  nlinarith [mul_le_mul_of_nonneg_left a1 hN0]

end times

/-! ## 4. Repeating every configuration -/

/-- A configuration repeated `r + 1` times. -/
lemma leq_rep {σ : Equiv.Perm (Fin n)} {pre suf : List (Cfg n)} {A : Cfg n}
    (h : Adm σ (pre ++ A :: suf)) (r : ℕ) :
    LEq σ (pre ++ A :: suf) (pre ++ List.replicate (r + 1) A ++ suf) := by
  induction r with
  | zero => simpa using LEq.refl h
  | succ r ih =>
    have e1 : pre ++ List.replicate (r + 1) A ++ suf = pre ++ A :: (List.replicate r A ++ suf) := by
      simp [List.replicate_succ]
    have e2 : pre ++ List.replicate (r + 1 + 1) A ++ suf =
        pre ++ A :: A :: (List.replicate r A ++ suf) := by
      simp [List.replicate_succ]
    rw [e1] at ih
    rw [e2]
    exact ih.trans (leq_stut ih.right)

/-- **Every configuration of a list repeated `R` times.** -/
theorem leq_stutter {σ : Equiv.Perm (Fin n)} (f : ℕ → Cfg n) (K R : ℕ) (hR : 0 < R)
    (h : Adm σ ((List.range (K + 1)).map f)) :
    LEq σ ((List.range (K + 1)).map f) ((List.range (K * R + 1)).map fun i => f (i / R)) := by
  let H : ℕ → List (Cfg n) := fun J =>
    (List.range (J * R)).map (fun i => f (i / R)) ++ (List.range (K + 1 - J)).map (fun i => f (J + i))
  have h0 : H 0 = (List.range (K + 1)).map f := by simp [H]
  have step : ∀ J, J < K → ∃ A rest, H J = A ++ f J :: rest ∧
      H (J + 1) = A ++ List.replicate (R - 1 + 1) (f J) ++ rest := by
    intro J hJ
    refine ⟨(List.range (J * R)).map (fun i => f (i / R)),
      (List.range (K - J)).map (fun i => f (J + 1 + i)), ?_, ?_⟩
    · simp only [H]
      rw [show K + 1 - J = K - J + 1 by omega, List.range_succ_eq_map]
      simp only [List.map_cons, List.map_map, Nat.add_zero]
      congr 2
      refine List.map_congr_left fun i _ => ?_
      simp only [Function.comp_apply, Nat.succ_eq_add_one]; congr 1; omega
    · have hrep : (List.range R).map ((fun i => f (i / R)) ∘ (J * R + ·)) =
          List.replicate R (f J) := by
        rw [show List.replicate R (f J) = (List.range R).map (fun _ => f J) by
          rw [List.map_const', List.length_range]]
        refine List.map_congr_left fun i hi => ?_
        simp only [Function.comp_apply]
        rw [List.mem_range] at hi
        rw [(divmod_mk hi).1]
      have hrest : (List.range (K + 1 - (J + 1))).map (fun i => f (J + 1 + i)) =
          (List.range (K - J)).map (fun i => f (J + 1 + i)) := by
        rw [show K + 1 - (J + 1) = K - J by omega]
      simp only [H]
      rw [show (J + 1) * R = J * R + R by ring, List.range_add, List.map_append, List.map_map,
        Nat.sub_add_cancel hR, hrep, hrest]
  have key : ∀ J, J ≤ K → LEq σ (H 0) (H J) := by
    intro J
    induction J with
    | zero => intro _; rw [h0]; exact LEq.refl h
    | succ J ih =>
      intro hJ
      have e := ih (by omega)
      obtain ⟨A, rest, e1, e2⟩ := step J (by omega)
      have hA : Adm σ (A ++ f J :: rest) := by rw [← e1]; exact e.right
      rw [e2]
      rw [e1] at e
      exact e.trans (leq_rep hA (R - 1))
  have hK : H K = (List.range (K * R + 1)).map fun i => f (i / R) := by
    simp only [H]
    rw [show K + 1 - K = 1 by omega, List.range_one, List.map_cons, List.map_nil, Nat.add_zero]
    rw [List.range_succ, List.map_append, List.map_cons, List.map_nil]
    congr 3
    rw [Nat.mul_div_cancel _ hR]
  rw [← h0, ← hK]
  exact key K le_rfl

/-! ## 5. The one-at-a-time motion -/

/-- After `m` of the `n + 1` moves of time slab `k`, strand `p` is at time `(k + [p < m]) / N`,
scaled by `s`. -/
noncomputable def tauKM (N : ℕ) (s : ℝ) (k m : ℕ) (p : Fin n) : ℝ :=
  s * ((k : ℝ) + if p.val < m then 1 else 0) / N

/-- The times of configuration `r` of a piece, `r = k (n + 1) + m`. -/
noncomputable def tau (N : ℕ) (s : ℝ) (r : ℕ) : Fin n → ℝ := tauKM N s (r / (n + 1)) (r % (n + 1))

lemma tauKM_mem {N : ℕ} (hN : 0 < N) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {k m : ℕ} (hk : k < N)
    (p : Fin n) : tauKM N s k m p ∈ Icc (0 : ℝ) 1 := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hk' : (k : ℝ) + 1 ≤ N := by exact_mod_cast hk
  have hi : (0 : ℝ) ≤ (if p.val < m then 1 else 0) ∧ (if p.val < m then (1 : ℝ) else 0) ≤ 1 := by
    split_ifs <;> norm_num
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  obtain ⟨hs0, hs1⟩ := hs
  unfold tauKM
  constructor
  · exact div_nonneg (mul_nonneg hs0 (by linarith)) hN'.le
  · rw [div_le_one hN']; nlinarith

lemma tauKM_spread {N : ℕ} (hN : 0 < N) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) (k m : ℕ) (p q : Fin n) :
    (N : ℝ) * |tauKM N s k m p - tauKM N s k m q| ≤ 1 := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have e : tauKM N s k m p - tauKM N s k m q =
      s * ((if p.val < m then 1 else 0) - (if q.val < m then 1 else 0)) / N := by
    unfold tauKM; ring
  rw [e, abs_div, abs_of_pos hN', mul_div_cancel₀ _ hN'.ne', abs_mul, abs_of_nonneg hs.1]
  have hd : |((if p.val < m then (1 : ℝ) else 0) - (if q.val < m then 1 else 0))| ≤ 1 := by
    split_ifs <;> norm_num
  nlinarith [hs.2, abs_nonneg ((if p.val < m then (1 : ℝ) else 0) - (if q.val < m then 1 else 0))]

lemma tau_zero (N : ℕ) (s : ℝ) : tau (n := n) N s 0 = fun _ => 0 := by
  funext p; simp [tau, tauKM]

lemma tau_scale (N : ℕ) (s : ℝ) (r : ℕ) (p : Fin n) : tau N s r p = s * tau N 1 r p := by
  simp only [tau, tauKM]; ring

/-- At most one strand differs between `C` and `C'`. -/
def Move (C C' : Cfg n) : Prop := ∀ p q : Fin n, p ≠ q → C p = C' p ∨ C q = C' q

section motion

variable {K : ℕ} (B : GenBraid n K) (N : ℕ)

/-- Configuration `i` of the one-at-a-time motion, times scaled by `s`. -/
noncomputable def skewCfg (s : ℝ) (i : ℕ) : Cfg n :=
  if i < K * (N * (n + 1)) then cfgT B (i / (N * (n + 1))) (tau N s (i % (N * (n + 1))))
  else Pn B K

/-- The list of the one-at-a-time motion, times scaled by `s`. -/
noncomputable def Zl (s : ℝ) : List (Cfg n) := (List.range (K * (N * (n + 1)) + 1)).map (skewCfg B N s)

lemma skewCfg_block (s : ℝ) {j r : ℕ} (hj : j < K) (hr : r < N * (n + 1)) :
    skewCfg B N s (j * (N * (n + 1)) + r) = cfgT B j (tau N s r) := by
  have hlt : j * (N * (n + 1)) + r < K * (N * (n + 1)) := by nlinarith
  rw [skewCfg, if_pos hlt, (divmod_mk hr).1, (divmod_mk hr).2]

lemma skewCfg_end (s : ℝ) {j : ℕ} (hj : j < K) (hN : 0 < N) :
    skewCfg B N s ((j + 1) * (N * (n + 1))) = cfgT B j (fun _ => 1) := by
  rw [cfgT_one]
  by_cases h : j + 1 < K
  · rw [show (j + 1) * (N * (n + 1)) = (j + 1) * (N * (n + 1)) + 0 by ring,
      skewCfg_block B N s h (by positivity), tau_zero, cfgT_zero]
  · have e : j + 1 = K := by omega
    rw [skewCfg, if_neg (by rw [e]; omega), e]

lemma zc_zero (s : ℝ) (hN : 0 < N) : skewCfg B N s 0 = Pn B 0 := by
  by_cases hK : 0 < K
  · have := skewCfg_block B N s hK (r := 0) (by positivity)
    simp only [zero_mul, zero_add] at this
    rw [this, tau_zero, cfgT_zero]
  · have hK0 : K = 0 := by omega
    rw [skewCfg, if_neg (by simp [hK0])]
    funext p; show B.pos p _ = B.pos p _; congr 1; ext; simp [hK0]

lemma zc_last (s : ℝ) : skewCfg B N s (K * (N * (n + 1))) = Pn B K := by
  rw [skewCfg, if_neg (lt_irrefl _)]

/-- Decompose an index of the motion into its piece and its place in the piece. -/
lemma zc_split {i : ℕ} (hi : i < K * (N * (n + 1))) (hN : 0 < N) :
    ∃ j r, j < K ∧ r < N * (n + 1) ∧ i = j * (N * (n + 1)) + r := by
  have hR : 0 < N * (n + 1) := by positivity
  refine ⟨i / (N * (n + 1)), i % (N * (n + 1)), ?_, Nat.mod_lt _ hR, (Nat.div_add_mod' i _).symm⟩
  rw [Nat.div_lt_iff_lt_mul hR]; exact hi

lemma tau_mem (hN : 0 < N) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {r : ℕ} (hr : r < N * (n + 1))
    (p : Fin n) : tau N s r p ∈ Icc (0 : ℝ) 1 := by
  refine tauKM_mem hN hs ?_ p
  rw [Nat.div_lt_iff_lt_mul (by omega)]; exact hr

variable {B N}

/-- **The one-at-a-time motion has no bad piece**, for every scale `s ∈ [0, 1]`. -/
theorem zc_pieceOK (hN : 0 < N)
    (hS : ∀ (j : Fin K) (p q : Fin n) (t t' : ℝ), t ∈ Icc (0 : ℝ) 1 → t' ∈ Icc (0 : ℝ) 1 →
      (N : ℝ) * |t - t'| ≤ 1 → B.lerpYZ p j t = B.lerpYZ q j t' → p = q)
    {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {i : ℕ} (hi : i < K * (N * (n + 1))) :
    PieceOK (skewCfg B N s i) (skewCfg B N s (i + 1)) := by
  obtain ⟨j, r, hj, hr, rfl⟩ := zc_split N hi hN
  rw [skewCfg_block B N s hj hr]
  have h1 : ∀ p, (fun _ : Fin n => (1 : ℝ)) p ∈ Icc (0 : ℝ) 1 := fun _ => ⟨zero_le_one, le_rfl⟩
  have h2 : ∀ p q : Fin n, (N : ℝ) * |(fun _ : Fin n => (1 : ℝ)) p - (fun _ => 1) q| ≤ 1 :=
    fun _ _ => by simp
  have hsp : ∀ (r : ℕ) (p q : Fin n), (N : ℝ) * |tau N s r p - tau N s r q| ≤ 1 :=
    fun r p q => tauKM_spread hN hs _ _ p q
  by_cases hr1 : r + 1 < N * (n + 1)
  · rw [show j * (N * (n + 1)) + r + 1 = j * (N * (n + 1)) + (r + 1) by ring,
      skewCfg_block B N s hj hr1]
    exact pieceOK_cfgT B hS hj (tau_mem N hN hs hr) (tau_mem N hN hs hr1) (hsp r) (hsp (r + 1))
  · rw [show j * (N * (n + 1)) + r + 1 = (j + 1) * (N * (n + 1)) by
      have : r + 1 = N * (n + 1) := by omega
      rw [Nat.add_assoc, this]; ring, skewCfg_end B N s hj hN]
    exact pieceOK_cfgT B hS hj (tau_mem N hN hs hr) h1 (hsp r) h2

lemma cfgT_congr {j : ℕ} {τ τ' : Fin n → ℝ} {p : Fin n} (h : τ p = τ' p) :
    cfgT B j τ p = cfgT B j τ' p := by
  simp only [cfgT, h]

/-- **In the motion at full scale the strands move one at a time.** -/
theorem zc_move (hN : 0 < N) {i : ℕ} (hi : i < K * (N * (n + 1))) :
    Move (skewCfg B N 1 i) (skewCfg B N 1 (i + 1)) := by
  obtain ⟨j, r, hj, hr, rfl⟩ := zc_split N hi hN
  rw [skewCfg_block B N 1 hj hr]
  have hn1 : 0 < n + 1 := by omega
  obtain ⟨k, m, hm, rfl⟩ : ∃ k m, m < n + 1 ∧ r = k * (n + 1) + m :=
    ⟨r / (n + 1), r % (n + 1), Nat.mod_lt _ hn1, (Nat.div_add_mod' r _).symm⟩
  have ht : tau (n := n) N 1 (k * (n + 1) + m) = tauKM N 1 k m := by
    simp only [tau, (divmod_mk hm).1, (divmod_mk hm).2]
  by_cases hr1 : k * (n + 1) + m + 1 < N * (n + 1)
  · rw [show j * (N * (n + 1)) + (k * (n + 1) + m) + 1 = j * (N * (n + 1)) +
      (k * (n + 1) + m + 1) by ring, skewCfg_block B N 1 hj hr1, ht]
    by_cases hmn : m < n
    · have ht' : tau (n := n) N 1 (k * (n + 1) + m + 1) = tauKM N 1 k (m + 1) := by
        rw [show k * (n + 1) + m + 1 = k * (n + 1) + (m + 1) by ring]
        simp only [tau, (divmod_mk (show m + 1 < n + 1 by omega)).1,
          (divmod_mk (show m + 1 < n + 1 by omega)).2]
      rw [ht']
      intro p q hpq
      by_cases hp : p.val = m
      · right
        refine cfgT_congr ?_
        have : q.val ≠ m := fun hq => hpq (Fin.ext (by omega))
        simp only [tauKM]
        congr 2
        by_cases hq : q.val < m <;> simp [hq, show (q.val < m + 1) ↔ q.val < m by omega]
      · left
        refine cfgT_congr ?_
        simp only [tauKM]
        congr 2
        by_cases hq : p.val < m <;> simp [hq, show (p.val < m + 1) ↔ p.val < m by omega]
    · have hmn' : m = n := by omega
      have ht' : tau (n := n) N 1 (k * (n + 1) + m + 1) = tauKM N 1 (k + 1) 0 := by
        rw [show k * (n + 1) + m + 1 = (k + 1) * (n + 1) + 0 by rw [hmn']; ring]
        simp only [tau, (divmod_mk hn1).1, (divmod_mk hn1).2]
      rw [ht']
      intro p q _
      left
      refine cfgT_congr ?_
      simp only [tauKM, hmn', p.isLt, if_true]
      push_cast; simp
  · rw [show j * (N * (n + 1)) + (k * (n + 1) + m) + 1 = (j + 1) * (N * (n + 1)) by
      have : k * (n + 1) + m + 1 = N * (n + 1) := by omega
      rw [Nat.add_assoc, this]; ring, skewCfg_end B N 1 hj hN, ht]
    have heq : k * (n + 1) + (m + 1) = N * (n + 1) := by omega
    have hmn : m = n := by
      by_contra hc
      have h1 := (divmod_mk (t := k) (show m + 1 < n + 1 by omega)).2
      rw [heq, Nat.mul_mod_left] at h1
      omega
    have hk : k + 1 = N := by
      rw [hmn, show k * (n + 1) + (n + 1) = (k + 1) * (n + 1) by ring] at heq
      exact Nat.eq_of_mul_eq_mul_right hn1 heq
    intro p q _
    left
    refine cfgT_congr ?_
    have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    simp only [tauKM, hmn, p.isLt, if_true, one_mul]
    rw [div_eq_one_iff_eq hN']
    exact_mod_cast hk

end motion

/-- **Every generic braid is Δ-equivalent to the braid of a list in which the strands move one
at a time.** -/
theorem exists_moveList {K : ℕ} (B : GenBraid n K) (hB : B.Distinct) :
    ∃ (l : List (Cfg n)) (h : Adm B.perm l),
      DeltaEquiv (B.genClosure hB) (cl B.perm l h) ∧ l.IsChain Move := by
  obtain ⟨N, hN, hS⟩ := exists_skew B hB
  have hR : 0 < N * (n + 1) := by positivity
  -- the list of positions
  set l0 := (List.range (K + 1)).map (Pn B)
  obtain ⟨h0, e0⟩ := leq_genClosure B hB l0 (by simp [l0]) (fun i p => by
    rw [getD_eq' (by have := i.isLt; simp [l0]; omega)]
    simp only [l0, List.getElem_map, List.getElem_range, Pn]
    congr 1; exact Fin.ext (by have := i.isLt; simp; omega))
  -- repeated
  have e1 := leq_stutter (Pn B) K (N * (n + 1)) hR h0
  have hZ0 : (List.range (K * (N * (n + 1)) + 1)).map (fun i => Pn B (i / (N * (n + 1)))) = Zl B N 0 := by
    refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    by_cases h : i < K * (N * (n + 1))
    · obtain ⟨j, r, hj, hr, rfl⟩ := zc_split N h hN
      rw [skewCfg_block B N 0 hj hr, (divmod_mk hr).1]
      have : tau (n := n) N 0 r = fun _ => 0 := by funext p; simp [tau, tauKM]
      rw [this, cfgT_zero]
    · have e : i = K * (N * (n + 1)) := by omega
      rw [e, zc_last, Nat.mul_div_cancel _ hR]
  rw [hZ0] at e1
  -- the straight-line isotopy
  have hlerp : ∀ s, lerpL s (Zl B N 0) (Zl B N 1) = Zl B N s := by
    intro s
    simp only [lerpL, Zl, List.zipWith_map, List.zipWith_self]
    refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    by_cases h : i < K * (N * (n + 1))
    · obtain ⟨j, r, hj, hr, rfl⟩ := zc_split N h hN
      rw [skewCfg_block B N 0 hj hr, skewCfg_block B N 1 hj hr, skewCfg_block B N s hj hr, cfgT_lerp]
      congr 1; funext p
      rw [tau_scale N 0 r p, tau_scale N s r p]; ring
    · have e : i = K * (N * (n + 1)) := by omega
      rw [e, zc_last, zc_last, zc_last, ← add_smul, sub_add_cancel, one_smul]
  have hchain : ∀ s ∈ Icc (0 : ℝ) 1, (Zl B N s).IsChain PieceOK := by
    intro s hs
    rw [Zl, List.isChain_map, List.isChain_range_succ]
    exact fun i hi => zc_pieceOK hN hS hs hi
  have hadm : ∀ s ∈ Icc (0 : ℝ) 1, Adm B.perm (Zl B N s) := by
    intro s hs
    refine ⟨?_, ?_, ?_, hchain s hs⟩
    · rw [Zl, List.range_succ_eq_map, List.map_cons, List.head?_cons, zc_zero B N s hN]
      congr 1; funext p
      show B.pos p ⟨min 0 K, _⟩ = _
      rw [show (⟨min 0 K, by omega⟩ : Fin (K + 1)) = 0 from Fin.ext (by simp), B.pos_zero]; rfl
    · rw [Zl, List.range_succ, List.map_append, List.map_cons, List.map_nil, List.getLast?_append,
        List.getLast?_singleton, zc_last]
      simp only [Option.some_or]
      congr 1; funext p
      show B.pos p ⟨min K K, _⟩ = _
      rw [show (⟨min K K, by omega⟩ : Fin (K + 1)) = Fin.last K from Fin.ext (by simp),
        B.pos_last]; rfl
    · intro X hX p
      rw [Zl, List.mem_map] at hX
      obtain ⟨i, hi, rfl⟩ := hX
      rw [List.mem_range] at hi
      have hP : ∀ j, (Pn B j p).1 ≤ -1 := fun j => B.pos_fst_le p _
      by_cases h : i < K * (N * (n + 1))
      · obtain ⟨j, r, hj, hr, rfl⟩ := zc_split N h hN
        rw [skewCfg_block B N s hj hr]
        obtain ⟨t0, t1⟩ := tau_mem N hN hs hr p
        have a := hP j
        have b := hP (j + 1)
        simp only [cfgT, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
        nlinarith
      · rw [show i = K * (N * (n + 1)) by omega, zc_last]; exact hP K
  have e2 := leq_iso (hadm 0 ⟨le_rfl, zero_le_one⟩) (hadm 1 ⟨zero_le_one, le_rfl⟩)
    (by simp [Zl]) (fun s hs => by rw [hlerp]; exact hchain s hs)
  obtain ⟨ha, hb, e3⟩ := e1.trans e2
  refine ⟨Zl B N 1, hb, e0.trans _ _ _ e3, ?_⟩
  rw [Zl, List.isChain_map, List.isChain_range_succ]
  exact fun i hi => zc_move hN hi

end GenBraid

end QOU.MathlibExt.PL
