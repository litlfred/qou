/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollPassClosure
import BraidKnotOctonion.PLListPolygon
import BraidKnotOctonion.Topology.PL.Braiding.Count

set_option autoImplicit false

/-!
# Starting every pass `j` vertices later does not change the closure

For a family of passes `V` with `M` vertices each and strand permutation `σ`, `rotV M j σ V`
starts the pass of `p` at vertex `j` of `p`: its vertices are vertices `j, …, M - 1` of the
pass of `p`, then vertices `0, …, j - 1` of the pass of `σ p`. Its pieces are the pieces of
`V`, re-indexed, so they still never meet, and each component of its closure is the same
polygon started `j` vertices later. The two closures are one relabelling apart.

## What is a DEFINITION here

* `Bridge.rotV M j σ V` — the passes started `j` vertices later.

## What is a THEOREM here

* `Bridge.passComp_eq_rotateBy` — two components with the same number of vertices whose
  vertex lists agree after a shift are re-indexings of each other.
* `Bridge.passInjective_rotV` — the re-started passes still never meet.
* `Bridge.deltaEquiv_passClosure_rotV` — **re-starting every pass `j < M` vertices later gives
  a Δ-equivalent closure.**
* `Bridge.deltaEquiv_passClosure_of_lt` — the closure depends only on the vertices `k < M`.
* `Bridge.passInjective_of_lt` — so does injectivity of the pieces.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (period period_pos pow_period reps repOf)

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {n : ℕ}

namespace Bridge

/-- **Matching components**: same cycle length, vertex lists equal after a shift by `s`. -/
theorem passComp_eq_rotateBy (M : ℕ) (hM : 3 ≤ M) (σ σ' : Equiv.Perm (Fin n))
    (V V' : Fin n → ℕ → E) (r r' : Fin n) (hp : period σ' r' = period σ r) (s : ℕ)
    (hv : ∀ i, i < period σ r * M →
      V' ((σ' ^ (i / M)) r') (i % M) =
        V ((σ ^ ((i + s) % (period σ r * M) / M)) r) ((i + s) % (period σ r * M) % M)) :
    passComp M σ' V' r' = (passComp M σ V r).rotateBy s := by
  have hN := passComp_N M σ V hM r
  have hN' := passComp_N M σ' V' hM r'
  refine Polygon.ext' (by rw [Polygon.rotateBy_n']; rw [hp] at hN'; omega) fun i => ?_
  rw [Polygon.rotateBy_v_val]
  have hi := i.isLt
  show V' ((σ' ^ (i.val / M)) r') (i.val % M) =
    V ((σ ^ (((Fin.cast _ i).val + s) % ((passComp M σ V r).n + 1) / M)) r)
      (((Fin.cast _ i).val + s) % ((passComp M σ V r).n + 1) % M)
  rw [Fin.coe_cast, hN]
  exact hv i.val (by rw [hp] at hN'; omega)

/-- **The closure depends only on the vertices `k < M`.** -/
theorem deltaEquiv_passClosure_of_lt (M : ℕ) (hM : 3 ≤ M) (σ : Equiv.Perm (Fin n))
    {V W : Fin n → ℕ → E} (hVW : ∀ p k, k < M → V p k = W p k) (h : PassInjective M σ V)
    (h' : PassInjective M σ W) :
    DeltaEquiv (passClosure M σ V hM h) (passClosure M σ W hM h') := by
  refine Relation.EqvGen.rel _ _ (Move.relabel _ _ (Equiv.refl _) (fun _ => 0) fun a => ?_)
  show passComp M σ W (repOf σ a) = passComp M σ V (repOf σ a)
  refine passComp_eq_rotateBy M hM σ σ V W _ _ rfl 0 fun i hi => ?_
  rw [Nat.add_zero, Nat.mod_eq_of_lt hi]
  exact (hVW _ _ (Nat.mod_lt _ (by omega))).symm

/-- **Injectivity depends only on the vertices `k < M`.** -/
theorem passInjective_of_lt (M : ℕ) (hM : 0 < M) (σ : Equiv.Perm (Fin n))
    {V W : Fin n → ℕ → E} (hVW : ∀ p k, k < M → V p k = W p k) (h : PassInjective M σ V) :
    PassInjective M σ W := by
  have hp : ∀ p k u, k < M → passPiece M σ W p k u = passPiece M σ V p k u := by
    intro p k u hk
    unfold passPiece passNext
    split_ifs with h1
    · rw [hVW p k hk, hVW p (k + 1) h1]
    · rw [hVW p k hk, hVW (σ p) 0 hM]
  intro p p' k k' u u' hk hk' hu hu' he
  rw [hp p k u hk, hp p' k' u' hk'] at he
  exact h _ _ _ _ _ _ hk hk' hu hu' he

/-- **The passes started `j` vertices later.** -/
def rotV (M j : ℕ) (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E) (p : Fin n) (k : ℕ) : E :=
  if k + j < M then V p (k + j) else V (σ p) (k + j - M)

variable {M j : ℕ} {σ : Equiv.Perm (Fin n)} {V : Fin n → ℕ → E}

lemma passPiece_rotV (hj : j < M) (p : Fin n) {k : ℕ} (hk : k < M) (u : ℝ) :
    passPiece M σ (rotV M j σ V) p k u =
      if k + j < M then passPiece M σ V p (k + j) u
      else passPiece M σ V (σ p) (k + j - M) u := by
  unfold passPiece passNext rotV
  by_cases h1 : k + j < M
  · rw [if_pos h1, if_pos h1]
    by_cases h2 : k + 1 < M
    · rw [if_pos h2]
      by_cases h3 : k + 1 + j < M
      · rw [if_pos h3, if_pos (by omega), show k + 1 + j = k + j + 1 by omega]
      · rw [if_neg h3, if_neg (by omega), show k + 1 + j - M = 0 by omega]
    · rw [if_neg h2, if_pos (by omega), if_neg (by omega), show j = 0 by omega]
  · rw [if_neg h1, if_neg h1]
    by_cases h2 : k + 1 < M
    · rw [if_pos h2, if_neg (by omega), if_pos (by omega),
        show k + 1 + j - M = k + j - M + 1 by omega]
    · rw [if_neg h2, if_pos (by omega : 0 + j < M), if_pos (by omega),
        show k + j - M + 1 = 0 + j by omega]

/-- **The re-started passes never meet.** -/
theorem passInjective_rotV (hj : j < M) (h : PassInjective M σ V) :
    PassInjective M σ (rotV M j σ V) := by
  intro p p' k k' u u' hk hk' hu hu' he
  rw [passPiece_rotV hj p hk, passPiece_rotV hj p' hk'] at he
  split_ifs at he with h1 h2 h2
  · obtain ⟨rfl, e, rfl⟩ := h _ _ _ _ _ _ (by omega) (by omega) hu hu' he
    exact ⟨rfl, by omega, rfl⟩
  · obtain ⟨-, e, -⟩ := h _ _ _ _ _ _ (by omega) (by omega) hu hu' he; omega
  · obtain ⟨-, e, -⟩ := h _ _ _ _ _ _ (by omega) (by omega) hu hu' he; omega
  · obtain ⟨e1, e, rfl⟩ := h _ _ _ _ _ _ (by omega) (by omega) hu hu' he
    exact ⟨σ.injective e1, by omega, rfl⟩

lemma passComp_rotV (hM : 3 ≤ M) (hj : j < M) (r : Fin n) :
    passComp M σ (rotV M j σ V) r = (passComp M σ V r).rotateBy j := by
  refine passComp_eq_rotateBy M hM σ σ V _ r r rfl j fun i hi => ?_
  have hM0 : 0 < M := by omega
  have hP := period_pos σ r
  obtain ⟨q, c, hc, rfl⟩ : ∃ q c, c < M ∧ i = q * M + c :=
    ⟨i / M, i % M, Nat.mod_lt _ hM0, by rw [Nat.mul_comm]; exact (Nat.div_add_mod i M).symm⟩
  have hq : q < period σ r := by
    by_contra hq; push_neg at hq
    have := Nat.mul_le_mul_right M hq; omega
  have hdq : (q * M + c) / M = q := by
    rw [Nat.mul_comm, Nat.mul_add_div hM0, Nat.div_eq_of_lt hc, Nat.add_zero]
  have hmq : (q * M + c) % M = c := by
    rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hc]
  rw [hdq, hmq]
  unfold rotV
  by_cases h1 : c + j < M
  · rw [if_pos h1, show q * M + c + j = q * M + (c + j) by omega,
      Nat.mod_eq_of_lt (by nlinarith), Nat.mul_comm, Nat.mul_add_div hM0,
      Nat.div_eq_of_lt h1, Nat.add_zero, Nat.mul_add_mod, Nat.mod_eq_of_lt h1]
  · rw [if_neg h1, ← Equiv.Perm.mul_apply, ← pow_succ']
    by_cases h2 : q + 1 < period σ r
    · have h3 := Nat.mul_le_mul_right M (show q + 2 ≤ period σ r by omega)
      rw [show q * M + c + j = (q + 1) * M + (c + j - M) by rw [Nat.add_mul]; omega,
        Nat.mod_eq_of_lt (by rw [Nat.add_mul] at h3 ⊢; omega), Nat.mul_comm, Nat.mul_add_div hM0,
        Nat.div_eq_of_lt (by omega), Nat.add_zero, Nat.mul_add_mod,
        Nat.mod_eq_of_lt (by omega)]
    · have he : q + 1 = period σ r := by omega
      rw [he, pow_period,
        show q * M + c + j = (c + j - M) + period σ r * M by rw [← he, Nat.add_mul]; omega,
        Nat.add_mod_right, Nat.mod_eq_of_lt (by have := Nat.le_mul_of_pos_left M hP; omega),
        Nat.div_eq_of_lt (by omega), pow_zero, Nat.mod_eq_of_lt (by omega)]
      rfl

/-- **Re-starting every pass `j < M` vertices later gives a Δ-equivalent closure.** -/
theorem deltaEquiv_passClosure_rotV (hM : 3 ≤ M) (hj : j < M) (h : PassInjective M σ V) :
    DeltaEquiv (passClosure M σ V hM h)
      (passClosure M σ (rotV M j σ V) hM (passInjective_rotV hj h)) :=
  Relation.EqvGen.rel _ _ (Move.relabel _ _ (Equiv.refl _) (fun _ => j) fun a =>
    passComp_rotV hM hj (repOf σ a))

end Bridge

end QOU.MathlibExt.PL
