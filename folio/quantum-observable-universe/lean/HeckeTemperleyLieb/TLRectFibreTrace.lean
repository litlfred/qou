import HeckeTemperleyLieb.TLRectFibreFunctor
import HeckeTemperleyLieb.KaroubiTLJW

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Traces of `ρ(p_n)`: the Jones–Wenzl projector goes to `V_n` (milestone M10, last item)

`p_n = jw δ n ∈ TL_{n+1}(δ)` is the Jones–Wenzl projector on `N = n + 1` strands
(`TemperleyLiebMarkovNondegenerate`), and `ρ = rhoM q ∘ toEnd δ n` sends it to an endomorphism
`rhoTL q δ n (jw δ n)` of `(K²)^{⊗N}`, realised as functions on words `Fin N → Fin 2`
(`TLRectFibreFunctor`, `TLRectBridge`). Hypotheses throughout: `q` a unit, `δ = −(q + q⁻¹)`
(`q⁻¹ = Ring.inverse q`), and `[k] = qint δ k` a unit for `1 ≤ k ≤ n + 1`. Ring-first: no field,
no division.

The weight of a word `w` is `ones w`, its number of letters `1` (so `#0 − #1 = N − 2·ones w`).

## Main statements

* `trace_weight`: on each weight space `{w | ones w = k}`, `0 ≤ k ≤ N`, the trace of `ρ(p_n)`
  is `1`; `rank_one`: there, every vector in the image of `ρ(p_n)` is a multiple of the single
  vector `symVec q k` (`w ↦ q^{zeroPos w}`), up to the unit `q^{zeroPos (sortedWord N k)}`.
  So `ρ(p_n)` has rank one on each of the `N + 1` weight spaces: it is the projection onto `V_n`.
* `trace_char`: for every `f : ℕ → K`, `∑_w f(ones w) ρ(p_n)_{ww} = ∑_{k=0}^{N} f k` (the
  character of `V_n` against an arbitrary torus weight).
* **(b)** `trace_jw`: `∑_w ρ(p_n)_{ww} = N + 1`.
* **(a)** `markov_trace_jw`: with the Markov weights `μ(0) = −q`, `μ(1) = −q⁻¹`,
  `∑_w (−q)^{#0(w)} (−q⁻¹)^{#1(w)} ρ(p_n)_{ww} = qint δ (N + 1)`, the TL quantum dimension;
  `qtrace_jw`: `∑_w q^{#0(w)} (q⁻¹)^{#1(w)} ρ(p_n)_{ww} = [N + 1]_q := qint (q + q⁻¹) (N + 1)`;
  `markov_sign`: `qint δ (N + 1) = (−1)^N [N + 1]_q`. These weights are the Markov ones:
  `markov_partial_U` checks that the `μ`-weighted partial trace of `ρ(U)` over its second strand
  is the identity, which is the Markov property `Tr(ι x · e_last) = Tr(x)` of the unnormalised
  trace `Tr = ∑_w μ(w) (·)_{ww}`, with `Tr(1_N) = δ^N` (`δ = μ(0) + μ(1)`).
* Non-vacuity over `ℚ` at `q = 2`: `hg_rat` and the closing `example`s, for every `n`.

## Route

No Markov tower is used. A vector `v` is killed by every `ρ(e_i)` iff it is *q-symmetric*
(`SymV`: `v(…10…) = q·v(…01…)` at every pair of neighbouring letters; `rhoTL_e_apply`,
`sym_of_rhoTL_e`, `rhoTL_e_eq_zero_of_sym`). The `ρ(e_i)` generate `ρ(TL)` together with `1`,
so `ρ(x) v = ε(x) v` for such `v` (`rhoTL_apply_of_killed`, `ε` the augmentation), and
`ε(p_n) = 1` gives `ρ(p_n) v = v`. Since `e_i p_n = 0`, every column of `ρ(p_n)` is
q-symmetric (`col_sym`). A q-symmetric vector is determined on a weight space by its value at
the sorted word (bubble sort, `sym_conn`, by induction on `zeroPos`, the sum of the positions
of the zeros, which drops by one at each swap `10 → 01`; a word with no descent is sorted,
`eq_base_of`). The trace on the weight space is then `ρ(p_n)` applied to `symVec q k`, read at
the sorted word, which is `1`. Quantum traces follow from `∑_{k=0}^{N} a^{N−k} b^k =
qint (a + b) (N + 1)` for `ab = 1` (`qint_eq_geom`).

## Not proved here

* A statement in terms of an `O_q(SU(2))`-comodule `V_n` or of the Karoubi equivalence objects
  (`karoubiTLEquivComod`); here `V_n` is identified through its weight-space dimensions and its
  quantum dimension, on the word model.
* The Markov tower of the corpus (`MarkovTower`, normalised `τ`) is not instantiated by this
  weighted trace; only the one-generator Markov identity `markov_partial_U` is checked.

No `sorry`, no axiom, no field hypothesis, no fractions. No empirical input.

-- Ref: [jones1983]; [wenzl1987]; [kauffman-lins1994] ch. 3–4; [kassel1995] VII.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibreTrace

open CategoryTheory RTL QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLRectFibre
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

section Words

variable {N : ℕ}

/-- The weight of a word: its number of letters `1`. -/
def ones (w : Fin N → Fin 2) : ℕ := ∑ j, (w j).val

/-- The sum of the positions of the zeros of a word. A swap `10 → 01` of neighbouring letters
lowers it by exactly one (`zeroPos_swap`), so it measures the distance to the sorted word. -/
def zeroPos (w : Fin N → Fin 2) : ℕ := ∑ j, if w j = 0 then j.val else 0

/-- The sorted word of weight `k` on `N` letters: `0^{N−k} 1^k`. -/
def sortedWord (N k : ℕ) : Fin N → Fin 2 := fun j => if j.val + k < N then 0 else 1

theorem fin2_cases (c : Fin 2) : c = 0 ∨ c = 1 := by fin_cases c <;> simp

/-- Counting the positions `≥ t`. -/
theorem sum_thr (N t : ℕ) : ∑ j : Fin N, (if j.val < t then 0 else 1) = N - t := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.coe_castSucc, Fin.val_last, ih]
    split_ifs <;> omega

theorem sum_split2 {M : Type*} [AddCommMonoid M] (F : Fin N → M) {I J : Fin N} (h : I ≠ J) :
    ∑ j, F j = F I + F J + ∑ j ∈ (Finset.univ.erase I).erase J, F j := by
  have hJ : J ∈ Finset.univ.erase I := Finset.mem_erase.mpr ⟨h.symm, Finset.mem_univ _⟩
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ I), ← Finset.add_sum_erase _ _ hJ, add_assoc]

/-- A sum over positions only sees the two changed letters of `xupd x i a b`. -/
theorem sum_xupd (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) (a b : Fin 2)
    (g : Fin N → Fin 2 → ℕ) :
    ∑ j, g j (xupd x i a b j) + (g ⟨i, by omega⟩ (x ⟨i, by omega⟩) + g ⟨i + 1, hi⟩ (x ⟨i + 1, hi⟩)) =
      ∑ j, g j (x j) + (g ⟨i, by omega⟩ a + g ⟨i + 1, hi⟩ b) := by
  have hIJ : (⟨i, by omega⟩ : Fin N) ≠ ⟨i + 1, hi⟩ := by simp [Fin.ext_iff]
  rw [sum_split2 _ hIJ, sum_split2 (fun j => g j (x j)) hIJ]
  have hrest : ∑ j ∈ (Finset.univ.erase (⟨i, by omega⟩ : Fin N)).erase ⟨i + 1, hi⟩,
      g j (xupd x i a b j) = ∑ j ∈ (Finset.univ.erase (⟨i, by omega⟩ : Fin N)).erase ⟨i + 1, hi⟩,
      g j (x j) := by
    refine Finset.sum_congr rfl fun j hj => ?_
    simp only [Finset.mem_erase] at hj
    have h1 : j.val ≠ i := fun h => hj.2.1 (Fin.ext h)
    have h2 : j.val ≠ i + 1 := fun h => hj.1 (Fin.ext h)
    simp [xupd, h1, h2]
  have hI : xupd x i a b ⟨i, by omega⟩ = a := by simp [xupd]
  have hJ : xupd x i a b ⟨i + 1, hi⟩ = b := by simp [xupd]
  rw [hrest, hI, hJ]
  omega

theorem zeroPos_swap (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) :
    zeroPos (xupd x i 1 0) = zeroPos (xupd x i 0 1) + 1 := by
  have h1 := sum_xupd x hi 1 0 (fun j c => if c = 0 then j.val else 0)
  have h2 := sum_xupd x hi 0 1 (fun j c => if c = 0 then j.val else 0)
  simp only [show (1 : Fin 2) ≠ 0 by decide, if_true, if_false] at h1 h2
  unfold zeroPos
  omega

/-- A swap of two neighbouring letters keeps the weight. -/
theorem ones_swap (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) :
    ones (xupd x i 1 0) = ones (xupd x i 0 1) := by
  have h1 := sum_xupd x hi 1 0 (fun _ c => c.val)
  have h2 := sum_xupd x hi 0 1 (fun _ c => c.val)
  simp only [Fin.val_zero, Fin.val_one] at h1 h2
  unfold ones
  omega

theorem xupd_self (w : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) :
    xupd w i (w ⟨i, by omega⟩) (w ⟨i + 1, hi⟩) = w := by
  funext j
  unfold xupd
  split_ifs with h1 h2
  · congr 1; exact Fin.ext h1.symm
  · congr 1; exact Fin.ext h2.symm
  · rfl

theorem xupd_xupd (x : Fin N → Fin 2) (i : ℕ) (a b c d : Fin 2) :
    xupd (xupd x i a b) i c d = xupd x i c d := by
  funext j
  unfold xupd
  split_ifs <;> rfl

theorem xupd_apply_left (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) (a b : Fin 2) :
    xupd x i a b ⟨i, by omega⟩ = a := by simp [xupd]

theorem xupd_apply_right (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) (a b : Fin 2) :
    xupd x i a b ⟨i + 1, hi⟩ = b := by simp [xupd]

theorem ones_le (w : Fin N → Fin 2) : ones w ≤ N := by
  have : ones w ≤ ∑ _j : Fin N, 1 :=
    Finset.sum_le_sum fun j _ => Nat.lt_succ_iff.mp (w j).isLt
  simpa using this

theorem ones_base {k : ℕ} (hk : k ≤ N) : ones (sortedWord N k) = k := by
  unfold ones
  rw [Finset.sum_congr rfl (g := fun j : Fin N => if j.val < N - k then 0 else 1) fun j _ => by
    unfold sortedWord
    by_cases h : j.val + k < N
    · simp only [if_pos h, if_pos (show j.val < N - k by omega)]; rfl
    · simp only [if_neg h, if_neg (show ¬ j.val < N - k by omega)]; rfl, sum_thr]
  omega

/-- No descent `10` on neighbouring letters means no descent at all: once a `1`, always a `1`. -/
theorem mono_of (w : Fin N → Fin 2)
    (H : ∀ (i : ℕ) (h : i + 1 < N), w ⟨i, by omega⟩ = 1 → w ⟨i + 1, h⟩ = 1) :
    ∀ a b : Fin N, a ≤ b → w a = 1 → w b = 1 := by
  intro a b hab ha
  obtain ⟨d, hd⟩ : ∃ d, b.val = a.val + d := ⟨b.val - a.val, by have := Fin.le_def.mp hab; omega⟩
  induction d generalizing b with
  | zero => rw [show b = a from Fin.ext (by omega)]; exact ha
  | succ d ih =>
    have hb := ih ⟨a.val + d, by omega⟩ (Fin.le_def.mpr (by simp)) rfl
    have := H (a.val + d) (by omega) hb
    have hb' : b = ⟨a.val + d + 1, by omega⟩ := Fin.ext (by simp only; omega)
    rw [hb']
    exact this

/-- A word with no descent `10` on neighbouring letters is the sorted word of its weight. -/
theorem eq_base_of (w : Fin N → Fin 2)
    (H : ∀ (i : ℕ) (h : i + 1 < N), w ⟨i, by omega⟩ = 1 → w ⟨i + 1, h⟩ = 1) :
    w = sortedWord N (ones w) := by
  have hm := mono_of w H
  funext j
  rcases fin2_cases (w j) with hj | hj
  · have hz : ∀ j' : Fin N, j' ≤ j → w j' = 0 := fun j' hj' => by
      rcases fin2_cases (w j') with h | h
      · exact h
      · rw [hm j' j hj' h] at hj; exact absurd hj (by decide)
    have : ones w ≤ ∑ j' : Fin N, (if j'.val < j.val + 1 then 0 else 1) := by
      refine Finset.sum_le_sum fun j' _ => ?_
      by_cases h : j'.val < j.val + 1
      · rw [if_pos h, hz j' (Fin.le_def.mpr (by omega))]; rfl
      · rw [if_neg h]; exact Nat.lt_succ_iff.mp (w j').isLt
    rw [sum_thr] at this
    rw [hj]; unfold sortedWord; rw [if_pos (by omega)]
  · have : ∑ j' : Fin N, (if j'.val < j.val then 0 else 1) ≤ ones w := by
      refine Finset.sum_le_sum fun j' _ => ?_
      by_cases h : j'.val < j.val
      · rw [if_pos h]; exact Nat.zero_le _
      · rw [if_neg h, hm j j' (Fin.le_def.mpr (by omega)) hj]; rfl
    rw [sum_thr] at this
    rw [hj]; unfold sortedWord; rw [if_neg (by omega)]

end Words

section Sym

variable {K : Type*} [CommRing K] {N : ℕ}

/-- **q-symmetric vectors**: `v(…10…) = q·v(…01…)` at every pair of neighbouring letters. These
are exactly the vectors killed by every `ρ(e_i)` (`sym_of_rhoTL_e`, `rhoTL_e_eq_zero_of_sym`). -/
def SymV (q : K) (v : (Fin N → Fin 2) → K) : Prop :=
  ∀ (x : Fin N → Fin 2) (i : ℕ) (_ : i + 1 < N), v (xupd x i 1 0) = q * v (xupd x i 0 1)

/-- **A q-symmetric vector is fixed by its value at the sorted word**: bubble-sort `w`, each swap
`10 → 01` costing one factor `q`. Stated without division: `q^{zeroPos(sorted)} v(w) =
q^{zeroPos(w)} v(sorted)`. -/
theorem sym_conn (q : K) {v : (Fin N → Fin 2) → K} (hv : SymV q v) (w : Fin N → Fin 2) :
    q ^ zeroPos (sortedWord N (ones w)) * v w = q ^ zeroPos w * v (sortedWord N (ones w)) := by
  induction hz : zeroPos w using Nat.strong_induction_on generalizing w with
  | _ z ih =>
    by_cases hd : ∃ (i : ℕ) (h : i + 1 < N), w ⟨i, by omega⟩ = 1 ∧ w ⟨i + 1, h⟩ = 0
    · obtain ⟨i, h, h1, h0⟩ := hd
      have hw : xupd w i 1 0 = w := by rw [← h1, ← h0]; exact xupd_self w h
      have hvw := hv w i h
      have hzs := zeroPos_swap w h
      have hcs := ones_swap w h
      rw [hw] at hvw hzs hcs
      have := ih (zeroPos (xupd w i 0 1)) (by omega) (xupd w i 0 1) rfl
      rw [hvw, hcs, hz.symm, hzs, pow_succ]
      linear_combination q * this
    · push_neg at hd
      have hb := eq_base_of w fun i h h1 => by
        rcases fin2_cases (w ⟨i + 1, h⟩) with h0 | h0
        · exact absurd h0 (hd i h h1)
        · exact h0
      rw [← hz, ← hb]

/-- The q-symmetric vector of weight `k`: `q^{zeroPos u}` on the words of weight `k`, `0` elsewhere. -/
def symVec (q : K) (k : ℕ) : (Fin N → Fin 2) → K := fun u => if ones u = k then q ^ zeroPos u else 0

theorem symVec_sym (q : K) (k : ℕ) : SymV q (symVec (N := N) q k) := by
  intro x i h
  unfold symVec
  rw [ones_swap x h, zeroPos_swap x h]
  split_ifs
  · ring
  · ring

end Sym

section Cheb

variable {K : Type*} [CommRing K]

/-- `∑_{k=0}^{m} a^{m−k} b^k`. -/
def geom (a b : K) (m : ℕ) : K := ∑ k ∈ Finset.range (m + 1), a ^ (m - k) * b ^ k

theorem geom_succ (a b : K) (m : ℕ) : geom a b (m + 1) = a * geom a b m + b ^ (m + 1) := by
  unfold geom
  rw [Finset.sum_range_succ, Nat.sub_self, pow_zero, one_mul, Finset.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' := Finset.mem_range.mp hk
  rw [show m + 1 - k = (m - k) + 1 by omega, pow_succ]
  ring

/-- **Chebyshev numbers as quantum integers**: with `ab = 1`, `qint (a + b) (m + 1) =
∑_{k=0}^{m} a^{m−k} b^k`; both satisfy `S_{m+2} = (a + b) S_{m+1} − S_m`. -/
theorem qint_eq_geom (a b : K) (hab : a * b = 1) (m : ℕ) :
    qint (a + b) (m + 1) = geom a b m := by
  have : ∀ m : ℕ, qint (a + b) (m + 1) = geom a b m ∧ qint (a + b) (m + 2) = geom a b (m + 1) := by
    intro m
    induction m with
    | zero =>
      refine ⟨by simp [geom], ?_⟩
      rw [qint_two, geom_succ]
      simp [geom]
    | succ m ih =>
      refine ⟨ih.2, ?_⟩
      rw [show m + 1 + 2 = m + 3 from rfl, show m + 3 = (m + 1) + 2 from rfl, qint_add_two,
        ih.2, ih.1, geom_succ a b (m + 1), geom_succ a b m]
      linear_combination geom a b m * hab
  exact (this m).1

/-- Changing the sign of the loop value changes `qint` by a sign: `qint (−d) m = (−1)^{m+1} qint d m`. -/
theorem qint_neg (d : K) (m : ℕ) : qint (-d) m = (-1) ^ (m + 1) * qint d m := by
  have : ∀ m : ℕ, qint (-d) m = (-1) ^ (m + 1) * qint d m ∧
      qint (-d) (m + 1) = (-1) ^ (m + 2) * qint d (m + 1) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      refine ⟨ih.2, ?_⟩
      rw [show m + 1 + 1 = m + 2 from rfl, qint_add_two, qint_add_two, ih.1, ih.2]
      ring
  exact (this m).1

end Cheb

universe u

section Rho

variable {K : Type u} [CommRing K]

/-- `ρ` on `TL_{n+1}(δ)`: the fibre functor applied to the bridge `toEnd`, an endomorphism of
`(K²)^{⊗(n+1)}`. -/
noncomputable def rhoTL (q δ : K) (n : ℕ) (x : TLFin K δ n) :
    Module.End K ((Fin (n + 1) → Fin 2) → K) :=
  rhoM q (toEnd δ n x).asHom

/-- **`ρ(Uᵢ)` on a vector**: `(ρ(Uᵢ) v)(x) = X(xᵢ, xᵢ₊₁)·(v(…01…) − q⁻¹ v(…10…))`, the cap form `E`
contracted with the letters `i, i+1` and the cup tensor `X` put back. -/
theorem rhoL_U_apply (q : K) {N i : ℕ} (h : i + 1 < N) (v : (Fin N → Fin 2) → K)
    (x : Fin N → Fin 2) :
    rhoL q (TLRect.U N i h) v x = cupX q (x ⟨i, by omega⟩) (x ⟨i + 1, h⟩) *
      (v (xupd x i 0 1) - Ring.inverse q * v (xupd x i 1 0)) := by
  rw [rhoL, ofCoeff_apply]
  simp_rw [rho_Ugen q h]
  have hs : ∀ y : Fin N → Fin 2,
      capE q (wordAt y i) (wordAt y (i + 1)) * cupX q (wordAt x i) (wordAt x (i + 1)) *
        (if ∀ p ∈ offI N i, wordAt y p = wordAt x p then 1 else 0) * v y =
      if ∀ p ∈ offI N i, wordAt x p = wordAt y p then
        cupX q (wordAt x i) (wordAt x (i + 1)) *
          (capE q (wordAt y i) (wordAt y (i + 1)) * v y) else 0 := by
    intro y
    by_cases hc : ∀ p ∈ offI N i, wordAt y p = wordAt x p
    · rw [if_pos hc, if_pos fun p hp => (hc p hp).symm]; ring
    · rw [if_neg hc, if_neg fun h' => hc fun p hp => (h' p hp).symm]; ring
  simp_rw [hs]
  rw [sum_agree h x]
  simp only [wordAt_xupd x i _ _ h, upd, if_true, if_neg (show i + 1 ≠ i by omega),
    Fin.sum_univ_two, wordAt_of_lt x (show i < N by omega), wordAt_of_lt x h]
  simp [capE]
  ring

theorem rhoTL_e_apply (q δ : K) (n : ℕ) (i : Fin n) (v : (Fin (n + 1) → Fin 2) → K)
    (x : Fin (n + 1) → Fin 2) :
    rhoTL q δ n (e K δ adjFin i) v x = cupX q (x ⟨i.val, by omega⟩) (x ⟨i.val + 1, by omega⟩) *
      (v (xupd x i.val 0 1) - Ring.inverse q * v (xupd x i.val 1 0)) := by
  unfold rhoTL
  rw [toEnd_e]
  show rhoM q (dg (δ := δ) (TLRect.U (n + 1) i.val (by omega))) v x = _
  rw [rhoM_dg, rhoL_U_apply]

/-- **The Markov weights.** With `μ(0) = −q`, `μ(1) = −q⁻¹`, the `μ`-weighted partial trace of
`ρ(U)` on two strands over its second strand is the identity. Hence the unnormalised weighted
trace `∑_w ∏ μ(w_j) (·)_{ww}` satisfies `Tr(ι x · e_last) = Tr(x)`, and `δ = μ(0) + μ(1)`. -/
theorem markov_partial_U (q : K) (hq : IsUnit q) (a b : Fin 2) :
    ∑ c : Fin 2, (if c = 0 then -q else -Ring.inverse q) *
      coeff (rhoL q (TLRect.U 2 0 (by omega))) ![a, c] ![b, c] = if a = b then 1 else 0 := by
  have hqq := Ring.mul_inverse_cancel _ hq
  have hqq' := Ring.inverse_mul_cancel _ hq
  simp only [coeff_rhoL, rho_Ugen q (show 0 + 1 < 2 by omega), Fin.sum_univ_two]
  fin_cases a <;> fin_cases b <;> simp [wordAt, capE, cupX, hqq, hqq']

section Trace

variable {q δ : K}

/-- `ρ` is multiplicative (`toEnd` reverses composition order, `rhoM` reverses it back). -/
theorem rhoTL_mul (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) (n : ℕ) (x y : TLFin K δ n) :
    rhoTL q δ n (x * y) = rhoTL q δ n x ∘ₗ rhoTL q δ n y := by
  unfold rhoTL
  rw [toEnd_mul, rhoM_comp hq hδ]

theorem rhoTL_zero (n : ℕ) : rhoTL q δ n 0 = 0 := by
  unfold rhoTL; rw [map_zero, show (0 : End (obj δ (n + 1))).asHom = 0 from rfl, rhoM_zero]

theorem rhoTL_algebraMap (n : ℕ) (r : K) : rhoTL q δ n (algebraMap K _ r) = r • LinearMap.id := by
  unfold rhoTL
  rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, End.smul_asHom, rhoM_smul]
  congr 1
  exact rhoM_id q (n + 1)

theorem rhoTL_e_eq_zero_of_sym (hq : IsUnit q) {n : ℕ} {v : (Fin (n + 1) → Fin 2) → K}
    (hv : SymV q v) (i : Fin n) : rhoTL q δ n (e K δ adjFin i) v = 0 := by
  funext x
  rw [rhoTL_e_apply, hv x i.val (by omega), ← mul_assoc, Ring.inverse_mul_cancel _ hq, one_mul,
    sub_self, mul_zero]
  rfl

/-- Killed by every `ρ(e_i)` implies q-symmetric: evaluate at a word with `01` at `i, i+1`, where
the cup weight `X(0,1) = −q` is a unit. -/
theorem sym_of_rhoTL_e (hq : IsUnit q) {n : ℕ} {v : (Fin (n + 1) → Fin 2) → K}
    (hv : ∀ i : Fin n, rhoTL q δ n (e K δ adjFin i) v = 0) : SymV q v := by
  intro x i h
  have := congrFun (hv ⟨i, by omega⟩) (xupd x i 0 1)
  rw [rhoTL_e_apply] at this
  simp only [xupd_xupd] at this
  rw [xupd_apply_left x h, xupd_apply_right x h] at this
  have hqq := Ring.mul_inverse_cancel _ hq
  simp only [cupX] at this
  simp at this
  linear_combination -this - v (xupd x i 1 0) * hqq

/-- **On vectors killed by the generators, `ρ(x)` is the augmentation**: every element of TL
is a scalar plus words in the `e_i`. -/
theorem rhoTL_apply_of_killed (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    {v : (Fin (n + 1) → Fin 2) → K} (hv : ∀ i : Fin n, rhoTL q δ n (e K δ adjFin i) v = 0)
    (x : TLFin K δ n) : rhoTL q δ n x v = KaroubiTLJW.aug n x • v := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [hv i, augmentation_e, zero_smul]
  | algebraMap r =>
    rw [rhoTL_algebraMap, AlgHom.commutes]
    rfl
  | add x y _ _ hx hy =>
    unfold rhoTL at hx hy ⊢
    rw [map_add, toEnd_add_asHom, rhoM_add, LinearMap.add_apply, hx, hy, map_add, add_smul]
  | mul x y _ _ hx hy =>
    rw [rhoTL_mul hq hδ, LinearMap.comp_apply, hy, map_smul, hx, map_mul, smul_smul, mul_comm]

/-- Every column of `ρ(p_n)` is q-symmetric, since `e_i p_n = 0`. -/
theorem col_sym (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (u : Fin (n + 1) → Fin 2) :
    SymV q (fun w => coeff (rhoTL q δ n (jw δ n)) w u) := by
  refine sym_of_rhoTL_e (δ := δ) hq fun i => ?_
  have h0 : rhoTL q δ n (e K δ adjFin i) ∘ₗ rhoTL q δ n (jw δ n) = 0 := by
    rw [← rhoTL_mul hq hδ, (jw_spec_of_isUnit δ n hg).2.1 i, rhoTL_zero]
  show rhoTL q δ n (e K δ adjFin i) (rhoTL q δ n (jw δ n) (Pi.single u 1)) = 0
  rw [← LinearMap.comp_apply, h0]
  rfl

/-- `ρ(p_n)` fixes every `symVec q k`: q-symmetric vectors are invariant, as `ε(p_n) = 1`. -/
theorem rhoTL_jw_symVec (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (k : ℕ) :
    rhoTL q δ n (jw δ n) (symVec q k) = symVec q k := by
  rw [rhoTL_apply_of_killed hq hδ (fun i => rhoTL_e_eq_zero_of_sym hq (symVec_sym q k) i),
    KaroubiTLJW.augmentation_jw n hg, one_smul]

/-- **(b), per weight space.** The trace of `ρ(p_n)` on the words of weight `k ≤ N` is `1`. -/
theorem trace_weight (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) {k : ℕ} (hk : k ≤ n + 1) :
    ∑ w ∈ Finset.univ.filter (fun w : Fin (n + 1) → Fin 2 => ones w = k),
      coeff (rhoTL q δ n (jw δ n)) w w = 1 := by
  set P := rhoTL q δ n (jw δ n)
  set b := sortedWord (n + 1) k
  have key : q ^ zeroPos b * ∑ w ∈ Finset.univ.filter (fun w : Fin (n + 1) → Fin 2 => ones w = k),
      coeff P w w = q ^ zeroPos b * 1 := by
    calc q ^ zeroPos b * ∑ w ∈ Finset.univ.filter (fun w : Fin (n + 1) → Fin 2 => ones w = k),
          coeff P w w
        = ∑ w ∈ Finset.univ.filter (fun w : Fin (n + 1) → Fin 2 => ones w = k),
            coeff P b w * q ^ zeroPos w := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun w hw => ?_
          have hw' : ones w = k := (Finset.mem_filter.mp hw).2
          have := sym_conn q (col_sym hq hδ hg w) w
          try simp only at this
          rw [hw'] at this
          rw [this, mul_comm]
      _ = ∑ u, coeff P b u * symVec q k u := by
          rw [Finset.sum_filter]
          refine Finset.sum_congr rfl fun u _ => ?_
          unfold symVec
          split_ifs <;> simp
      _ = P (symVec q k) b := (apply_eq_sum P _ b).symm
      _ = q ^ zeroPos b * 1 := by
          rw [rhoTL_jw_symVec hq hδ hg]
          unfold symVec
          rw [if_pos (ones_base hk), mul_one]
  exact (hq.pow _).mul_left_cancel key

/-- **The character of `ρ(p_n)`**: weight `k` occurs once for each `k = 0, …, N`. -/
theorem trace_char (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (f : ℕ → K) :
    ∑ w : Fin (n + 1) → Fin 2, f (ones w) * coeff (rhoTL q δ n (jw δ n)) w w =
      ∑ k ∈ Finset.range (n + 2), f k := by
  rw [← Finset.sum_fiberwise_of_maps_to (g := ones) (t := Finset.range (n + 2))
    (fun w _ => Finset.mem_range.mpr (Nat.lt_succ_of_le (ones_le w)))]
  refine Finset.sum_congr rfl fun k hk => ?_
  have hk' : k ≤ n + 1 := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  rw [Finset.sum_congr rfl (g := fun w => f k * coeff (rhoTL q δ n (jw δ n)) w w) fun w hw => by
    rw [(Finset.mem_filter.mp hw).2], ← Finset.mul_sum, trace_weight hq hδ hg hk', mul_one]

/-- The image of `ρ(p_n)` is q-symmetric. -/
theorem img_sym (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (v : (Fin (n + 1) → Fin 2) → K) :
    SymV q (rhoTL q δ n (jw δ n) v) := by
  refine sym_of_rhoTL_e (δ := δ) hq fun i => ?_
  have h0 : rhoTL q δ n (e K δ adjFin i) ∘ₗ rhoTL q δ n (jw δ n) = 0 := by
    rw [← rhoTL_mul hq hδ, (jw_spec_of_isUnit δ n hg).2.1 i, rhoTL_zero]
  rw [← LinearMap.comp_apply, h0]
  rfl

/-- **Rank one on each weight space**: on the words of weight `k`, every vector of the image of
`ρ(p_n)` is its value at the sorted word times `symVec q k`, up to the unit
`q^{zeroPos(sorted)}`. -/
theorem rank_one (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) (v : (Fin (n + 1) → Fin 2) → K) {k : ℕ}
    (w : Fin (n + 1) → Fin 2) (hw : ones w = k) :
    q ^ zeroPos (sortedWord (n + 1) k) * rhoTL q δ n (jw δ n) v w =
      rhoTL q δ n (jw δ n) v (sortedWord (n + 1) k) * symVec q k w := by
  have := sym_conn q (img_sym hq hδ hg v) w
  rw [hw] at this
  rw [this, mul_comm]
  unfold symVec
  rw [if_pos hw]

/-- **(b) The ordinary trace**: `tr ρ(p_n) = N + 1 = n + 2`, the dimension of `V_n`. -/
theorem trace_jw (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    ∑ w : Fin (n + 1) → Fin 2, coeff (rhoTL q δ n (jw δ n)) w w = ((n + 2 : ℕ) : K) := by
  have := trace_char hq hδ hg (fun _ => 1)
  simp only [one_mul, Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at this
  exact this

/-- **(a) The quantum trace**, pivotal weight `q^{#0 − #1}`: `[N + 1]_q`, the quantum dimension of
`V_n`, with `[k]_q = qint (q + q⁻¹) k` (`= (q^k − q^{−k})/(q − q⁻¹)` over a field). -/
theorem qtrace_jw (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    ∑ w : Fin (n + 1) → Fin 2,
      q ^ (n + 1 - ones w) * Ring.inverse q ^ ones w * coeff (rhoTL q δ n (jw δ n)) w w =
      qint (q + Ring.inverse q) (n + 2) := by
  rw [trace_char hq hδ hg (fun k => q ^ (n + 1 - k) * Ring.inverse q ^ k),
    qint_eq_geom q _ (Ring.mul_inverse_cancel _ hq) (n + 1)]
  rfl

/-- **(a) The Markov trace**, weights `μ(0) = −q`, `μ(1) = −q⁻¹` (`markov_partial_U`): the TL
quantum dimension `qint δ (N + 1)` of `p_n`, the value of `tau_jw` before normalisation. -/
theorem markov_trace_jw (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {n : ℕ}
    (hg : ∀ k ≤ n, IsUnit (qint δ (k + 1))) :
    ∑ w : Fin (n + 1) → Fin 2,
      (-q) ^ (n + 1 - ones w) * (-Ring.inverse q) ^ ones w * coeff (rhoTL q δ n (jw δ n)) w w =
      qint δ (n + 2) := by
  rw [trace_char hq hδ hg (fun k => (-q) ^ (n + 1 - k) * (-Ring.inverse q) ^ k),
    show δ = -q + -Ring.inverse q by rw [hδ]; ring,
    qint_eq_geom (-q) _ (by rw [neg_mul_neg]; exact Ring.mul_inverse_cancel _ hq) (n + 1)]
  rfl

/-- The sign between the two quantum traces: `qint δ (N + 1) = (−1)^N [N + 1]_q`, because
`ρ(U) = −(the U_q(sl₂) cup–cap)` flips the sign of the loop. -/
theorem markov_sign (hδ : δ = -(q + Ring.inverse q)) (n : ℕ) :
    qint δ (n + 2) = (-1) ^ (n + 1) * qint (q + Ring.inverse q) (n + 2) := by
  rw [hδ, qint_neg, show n + 2 + 1 = (n + 1) + 2 from rfl, pow_add]
  ring

end Trace

end Rho

section NonVacuity

/-- Over `ℚ` at `q = 2`, `δ = −5/2`: every `[k]`, `k ≥ 1`, is a unit. -/
theorem hg_rat (n : ℕ) : ∀ k ≤ n, IsUnit (qint (-(2 + Ring.inverse (2 : ℚ))) (k + 1)) :=
  fun k _ => by
    rw [qint_neg]
    exact (isUnit_neg_one.pow _).mul
      (KaroubiTLJW.isUnit_qint_succ _ (by rw [Ring.inverse_eq_inv']; norm_num) k)

example (n : ℕ) : ∑ w : Fin (n + 1) → Fin 2,
    coeff (rhoTL (2 : ℚ) (-(2 + Ring.inverse 2)) n (jw _ n)) w w = n + 2 := by
  rw [trace_jw (by norm_num) rfl (hg_rat n)]
  push_cast; ring

example (n : ℕ) : ∑ w : Fin (n + 1) → Fin 2,
    (2 : ℚ) ^ (n + 1 - ones w) * Ring.inverse 2 ^ ones w *
      coeff (rhoTL (2 : ℚ) (-(2 + Ring.inverse 2)) n (jw _ n)) w w =
    qint (2 + Ring.inverse 2) (n + 2) :=
  qtrace_jw (by norm_num) rfl (hg_rat n)

end NonVacuity

end QOU.HeckeTemperleyLieb.TLRectFibreTrace
