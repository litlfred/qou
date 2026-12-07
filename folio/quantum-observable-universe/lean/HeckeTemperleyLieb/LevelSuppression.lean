/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under MIT license. Authors: Claude (Anthropic).
-/
import HeckeTemperleyLieb.ParticleGramFactorisation

/-!
# Level suppression along a chain of weak bonds

A chain of bonds `B₀, B₁, …, B_m` carries the bond element
`P_m = B_mᵗ ⋯ B₁ᵗ (B₀ᵗ B₀) B₁ ⋯ B_m`.  The far bonds are *weak*: `B_j = 1 + s • Y_j`
and `B_jᵗ = 1 + s • Yᵗ_j` for one ring element `s`.  On a braided Markov tower
the connected two-point function of the end particles in the state of `P_m`,
`cov a P_m b = tr (a P_m b) tr P_m - tr (a P_m) tr (P_m b)`, lies in the ideal
`(s ^ m)`: each weak bond the correlation has to cross costs one factor of `s`.

A pure braid is weak with `s = h`, the quadratic scalar of the tower: the full
twist is `g * g = 1 + h • g` (`fullTwist_eq_one_add`).  In `H_n(q)`,
`h = q - q⁻¹`, so a chain whose far bonds are full twists gives a correlation in
`((q - q⁻¹) ^ m)`.  A bond that permutes strands, such as `g` alone, is not weak,
and then the correlation need not be suppressed at all.

The geometry is the one-shared-strand chain: `M = B₀ᵗ B₀` and `a` lie in `H (n₀ + 1)`,
the bond `B_j` straddles one cut (`Y_j ∈ shifted (n₀ + j) ⊓ H (n₀ + j + 2)`), and `b`
lies in `shifted (n₀ + m)`.  The cuts are the corpus disjoint-block law
`disjointBlock_of_braided`, which factorises the trace across one shared strand.
The only other hypothesis is that `a` commutes with `shifted (n₀ + 1)`, which far
commutation gives when `a` sits two generators below.

## Proof

Write `C X Y = tr (a X b) tr Y - tr (a X) tr (Y b)` (so `cov a P b = C P P`) and its
symmetrisation `S X Y = C X Y + C Y X`.  Induct on `j` with the statement: for all
`U, V, U', V', b ∈ shifted (n₀ + j)`, both `S (U P_j V) (U' P_j V')` and
`C (U P_j V) (U P_j V)` lie in `(s ^ j)`.  Expanding the new bond,
`U P_{j+1} V = U P_j V + s • (U Yᵗ P_j V + U P_j Y V) + s² • (U Yᵗ P_j Y V)`.
The `s⁰` term vanishes exactly at the cut `n₀ + j + 1` (`sym_eq_zero`, `diag_eq_zero`).
Every other term carries a factor `s` and is a sandwich at level `j`, so the
induction hypothesis applies.  The ring is a general `CommRing`; nothing is divided.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.Optimization.ParticleGram

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace
  QOU.MathlibExt.HeckeSandwichReduces

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- `shifted` is antitone in the level. -/
theorem shifted_antitone (n k : ℕ) : shifted T (n + k) ≤ shifted T n := by
  refine Algebra.adjoin_le ?_
  intro x hx
  obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
  rcases hi with rfl | hi
  · simpa [Nat.add_assoc] using g_mem_shifted T n (k + i)
  · rw [Set.mem_singleton_iff.1 hi]; simpa [Nat.add_assoc] using ginv_mem_shifted T n (k + i)

/-- The two-replica form `C X Y = tr (a X b) tr Y - tr (a X) tr (Y b)`. -/
def rep (a b X Y : A) : R := T.tr (a * X * b) * T.tr Y - T.tr (a * X) * T.tr (Y * b)

/-- Its symmetrisation. -/
def symRep (a b X Y : A) : R := rep T a b X Y + rep T a b Y X

theorem cov_eq_rep (a P b : A) : cov T a P b = rep T a b P P := by
  simp only [cov, rep]

/-- Expansion of the diagonal form in a four-term sandwich. -/
theorem rep_expand (a b A₀ A₁ A₂ A₃ : A) (s : R) :
    rep T a b (A₀ + s • A₁ + s • A₂ + s ^ 2 • A₃) (A₀ + s • A₁ + s • A₂ + s ^ 2 • A₃) =
      rep T a b A₀ A₀ + s ^ 2 * rep T a b A₁ A₁ + s ^ 2 * rep T a b A₂ A₂
      + s ^ 4 * rep T a b A₃ A₃ + s * symRep T a b A₀ A₁ + s * symRep T a b A₀ A₂
      + s ^ 2 * symRep T a b A₀ A₃ + s ^ 2 * symRep T a b A₁ A₂
      + s ^ 3 * symRep T a b A₁ A₃ + s ^ 3 * symRep T a b A₂ A₃ := by
  simp only [symRep, rep, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add,
    map_smul, smul_eq_mul]
  ring

/-- Expansion of the symmetric form in two four-term sandwiches. -/
theorem symRep_expand (a b A₀ A₁ A₂ A₃ B₀ B₁ B₂ B₃ : A) (s : R) :
    symRep T a b (A₀ + s • A₁ + s • A₂ + s ^ 2 • A₃) (B₀ + s • B₁ + s • B₂ + s ^ 2 • B₃) =
      symRep T a b A₀ B₀
      + s * (symRep T a b A₀ B₁ + symRep T a b A₀ B₂ + symRep T a b A₁ B₀
        + symRep T a b A₂ B₀)
      + s ^ 2 * (symRep T a b A₀ B₃ + symRep T a b A₃ B₀ + symRep T a b A₁ B₁
        + symRep T a b A₁ B₂ + symRep T a b A₂ B₁ + symRep T a b A₂ B₂)
      + s ^ 3 * (symRep T a b A₁ B₃ + symRep T a b A₂ B₃ + symRep T a b A₃ B₁
        + symRep T a b A₃ B₂)
      + s ^ 4 * symRep T a b A₃ B₃ := by
  simp only [symRep, rep, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, map_add,
    map_smul, smul_eq_mul]
  ring

/-- Adding one weak bond to a sandwich. -/
theorem sandwich_expand (U V P Y Yt : A) (s : R) :
    U * ((1 + s • Yt) * P * (1 + s • Y)) * V =
      U * P * V + s • (U * Yt * P * V) + s • (U * P * (Y * V))
      + s ^ 2 • (U * Yt * P * (Y * V)) := by
  simp only [mul_add, add_mul, mul_one, one_mul, mul_smul_comm, smul_mul_assoc, smul_add,
    smul_smul, pow_two]
  noncomm_ring

variable [BraidedTower T]

/-- Trace of a sandwich across a cut: `tr (U x V) = tr x · tr (V U)`. -/
theorem tr_sandwich {N : ℕ} {x U V : A} (hx : x ∈ T.H N) (hU : U ∈ shifted T N)
    (hV : V ∈ shifted T N) : T.tr (U * x * V) = T.tr x * T.tr (V * U) := by
  rw [mul_assoc, T.tr_mul_comm, mul_assoc,
    disjointBlock_of_braided T N x hx (V * U) (Subalgebra.mul_mem _ hV hU)]

/-- The two-replica form of two sandwiches of the same `P` across a cut. -/
theorem rep_sandwich {N : ℕ} {a b P U V U' V' : A} (ha : a ∈ T.H N) (hP : P ∈ T.H N)
    (hU : U ∈ shifted T N) (hV : V ∈ shifted T N) (hU' : U' ∈ shifted T N)
    (hV' : V' ∈ shifted T N) (hb : b ∈ shifted T N) (hcU : a * U = U * a) :
    rep T a b (U * P * V) (U' * P * V') =
      T.tr (a * P) * T.tr P *
        (T.tr (V * b * U) * T.tr (V' * U') - T.tr (V * U) * T.tr (V' * b * U')) := by
  have haP : a * P ∈ T.H N := Subalgebra.mul_mem _ ha hP
  have e1 : T.tr (a * (U * P * V) * b) = T.tr (a * P) * T.tr (V * b * U) := by
    rw [show a * (U * P * V) * b = U * (a * P) * (V * b) by
        rw [show a * (U * P * V) * b = (a * U) * P * V * b by noncomm_ring, hcU]; noncomm_ring,
      tr_sandwich T haP hU (Subalgebra.mul_mem _ hV hb), mul_assoc]
  have e2 : T.tr (a * (U * P * V)) = T.tr (a * P) * T.tr (V * U) := by
    rw [show a * (U * P * V) = U * (a * P) * V by
        rw [show a * (U * P * V) = (a * U) * P * V by noncomm_ring, hcU]; noncomm_ring,
      tr_sandwich T haP hU hV]
  have e3 : T.tr (U' * P * V') = T.tr P * T.tr (V' * U') := tr_sandwich T hP hU' hV'
  have e4 : T.tr (U' * P * V' * b) = T.tr P * T.tr (V' * b * U') := by
    rw [show U' * P * V' * b = U' * P * (V' * b) by noncomm_ring,
      tr_sandwich T hP hU' (Subalgebra.mul_mem _ hV' hb), mul_assoc]
  rw [rep, e1, e2, e3, e4]; ring

/-- **The cut kills the symmetric form.** -/
theorem sym_eq_zero {N : ℕ} {a b P U V U' V' : A} (ha : a ∈ T.H N) (hP : P ∈ T.H N)
    (hU : U ∈ shifted T N) (hV : V ∈ shifted T N) (hU' : U' ∈ shifted T N)
    (hV' : V' ∈ shifted T N) (hb : b ∈ shifted T N) (hcU : a * U = U * a)
    (hcU' : a * U' = U' * a) : symRep T a b (U * P * V) (U' * P * V') = 0 := by
  rw [symRep, rep_sandwich T ha hP hU hV hU' hV' hb hcU,
    rep_sandwich T ha hP hU' hV' hU hV hb hcU']; ring

/-- **The cut kills the diagonal form.** -/
theorem diag_eq_zero {N : ℕ} {a b P U V : A} (ha : a ∈ T.H N) (hP : P ∈ T.H N)
    (hU : U ∈ shifted T N) (hV : V ∈ shifted T N) (hb : b ∈ shifted T N)
    (hcU : a * U = U * a) : rep T a b (U * P * V) (U * P * V) = 0 := by
  rw [rep_sandwich T ha hP hU hV hU hV hb hcU]; ring

/-- The bond element of a chain: `P 0 = M`, `P (j+1) = (1 + s Yᵗ_j) P j (1 + s Y_j)`. -/
def chainP (s : R) (M : A) (Y Yt : ℕ → A) : ℕ → A
  | 0 => M
  | j + 1 => (1 + s • Yt j) * chainP s M Y Yt j * (1 + s • Y j)

theorem chainP_mem {n₀ : ℕ} {s : R} {M : A} {Y Yt : ℕ → A} (hM : M ∈ T.H (n₀ + 1))
    (hY : ∀ j, Y j ∈ T.H (n₀ + j + 2)) (hYt : ∀ j, Yt j ∈ T.H (n₀ + j + 2)) :
    ∀ j, chainP s M Y Yt j ∈ T.H (n₀ + j + 1)
  | 0 => by simpa using hM
  | j + 1 => by
    have ih := T.H_mono (show n₀ + j + 1 ≤ n₀ + (j + 1) + 1 by omega) (chainP_mem (s := s) hM hY hYt j)
    have h1 : (1 : A) ∈ T.H (n₀ + (j + 1) + 1) := Subalgebra.one_mem _
    have hy := hY j
    have hyt := hYt j
    rw [show n₀ + j + 2 = n₀ + (j + 1) + 1 by omega] at hy hyt
    exact Subalgebra.mul_mem _ (Subalgebra.mul_mem _
      (Subalgebra.add_mem _ h1 (Subalgebra.smul_mem _ hyt s)) ih)
      (Subalgebra.add_mem _ h1 (Subalgebra.smul_mem _ hy s))

private theorem mem_pos {s x : R} {j : ℕ} (e : ℕ) (he : 1 ≤ e) (hx : x ∈ Ideal.span {s ^ j}) :
    s ^ e * x ∈ Ideal.span {s ^ (j + 1)} := by
  rw [Ideal.mem_span_singleton] at hx ⊢
  rw [pow_succ']
  exact mul_dvd_mul (dvd_pow (dvd_refl s) (by omega)) hx

private theorem mem_one {s x : R} {j : ℕ} (hx : x ∈ Ideal.span {s ^ j}) :
    s * x ∈ Ideal.span {s ^ (j + 1)} := by
  simpa using mem_pos 1 le_rfl hx

/-- **Level suppression, the induction.**  For every pair of sandwiches of `P_j` by
elements of `shifted (n₀ + j)`, the symmetric form and the diagonal form lie in
`(s ^ j)`. -/
theorem level_induction {n₀ : ℕ} {s : R} {a M : A} {Y Yt : ℕ → A}
    (ha : a ∈ T.H (n₀ + 1)) (hac : ∀ x ∈ shifted T (n₀ + 1), a * x = x * a)
    (hM : M ∈ T.H (n₀ + 1))
    (hY : ∀ j, Y j ∈ shifted T (n₀ + j)) (hYt : ∀ j, Yt j ∈ shifted T (n₀ + j))
    (hY' : ∀ j, Y j ∈ T.H (n₀ + j + 2)) (hYt' : ∀ j, Yt j ∈ T.H (n₀ + j + 2)) :
    ∀ j, ∀ b U V U' V' : A, b ∈ shifted T (n₀ + j) → U ∈ shifted T (n₀ + j) →
      V ∈ shifted T (n₀ + j) → U' ∈ shifted T (n₀ + j) → V' ∈ shifted T (n₀ + j) →
      symRep T a b (U * chainP s M Y Yt j * V) (U' * chainP s M Y Yt j * V')
          ∈ Ideal.span {s ^ j} ∧
        rep T a b (U * chainP s M Y Yt j * V) (U * chainP s M Y Yt j * V)
          ∈ Ideal.span {s ^ j}
  | 0 => by intros; simp [pow_zero, Ideal.span_singleton_one]
  | j + 1 => by
    intro b U V U' V' hb hU hV hU' hV'
    have ih := level_induction (s := s) ha hac hM hY hYt hY' hYt' j
    set P := chainP s M Y Yt j with hPdef
    -- the cut sits at level `N = n₀ + j + 1`
    have hsh : shifted T (n₀ + (j + 1)) = shifted T (n₀ + j + 1) := by rw [Nat.add_assoc]
    rw [hsh] at hb hU hV hU' hV'
    have hP : P ∈ T.H (n₀ + j + 1) := chainP_mem T hM hY' hYt' j
    have haN : a ∈ T.H (n₀ + j + 1) := T.H_mono (by omega) ha
    have hcomm : ∀ x ∈ shifted T (n₀ + j + 1), a * x = x * a := fun x hx =>
      hac x (shifted_antitone T (n₀ + 1) j (by rwa [show n₀ + 1 + j = n₀ + j + 1 by omega]))
    have down : ∀ x ∈ shifted T (n₀ + j + 1), x ∈ shifted T (n₀ + j) := fun x hx =>
      shifted_antitone T (n₀ + j) 1 hx
    have hy := hY j
    have hyt := hYt j
    -- level-`j` membership of the pieces
    have hb' := down b hb
    have mU := down U hU
    have mV := down V hV
    have mU' := down U' hU'
    have mV' := down V' hV'
    have mUYt : U * Yt j ∈ shifted T (n₀ + j) := Subalgebra.mul_mem _ mU hyt
    have mYV : Y j * V ∈ shifted T (n₀ + j) := Subalgebra.mul_mem _ hy mV
    have mUYt' : U' * Yt j ∈ shifted T (n₀ + j) := Subalgebra.mul_mem _ mU' hyt
    have mYV' : Y j * V' ∈ shifted T (n₀ + j) := Subalgebra.mul_mem _ hy mV'
    have hchain : chainP s M Y Yt (j + 1) = (1 + s • Yt j) * P * (1 + s • Y j) := rfl
    rw [hchain, sandwich_expand, sandwich_expand]
    -- the level-`j` facts used below
    have S : ∀ X₁ X₂ Z₁ Z₂ : A, X₁ ∈ shifted T (n₀ + j) → X₂ ∈ shifted T (n₀ + j) →
        Z₁ ∈ shifted T (n₀ + j) → Z₂ ∈ shifted T (n₀ + j) →
        symRep T a b (X₁ * P * X₂) (Z₁ * P * Z₂) ∈ Ideal.span {s ^ j} :=
      fun X₁ X₂ Z₁ Z₂ h₁ h₂ h₃ h₄ => (ih b X₁ X₂ Z₁ Z₂ hb' h₁ h₂ h₃ h₄).1
    have D : ∀ X₁ X₂ : A, X₁ ∈ shifted T (n₀ + j) → X₂ ∈ shifted T (n₀ + j) →
        rep T a b (X₁ * P * X₂) (X₁ * P * X₂) ∈ Ideal.span {s ^ j} :=
      fun X₁ X₂ h₁ h₂ => (ih b X₁ X₂ X₁ X₂ hb' h₁ h₂ h₁ h₂).2
    have mUYt3 := mUYt
    have mYV3 := mYV
    refine ⟨?_, ?_⟩
    · rw [symRep_expand, sym_eq_zero T haN hP hU hV hU' hV' hb (hcomm U hU) (hcomm U' hU'),
        zero_add]
      have g1 := Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _
        (S _ _ _ _ mU mV mUYt' mV') (S _ _ _ _ mU mV mU' mYV'))
        (S _ _ _ _ mUYt mV mU' mV')) (S _ _ _ _ mU mYV mU' mV')
      have g2 := Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _
        (Ideal.add_mem _ (S _ _ _ _ mU mV mUYt' mYV') (S _ _ _ _ mUYt mYV mU' mV'))
        (S _ _ _ _ mUYt mV mUYt' mV')) (S _ _ _ _ mUYt mV mU' mYV'))
        (S _ _ _ _ mU mYV mUYt' mV')) (S _ _ _ _ mU mYV mU' mYV')
      have g3 := Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _
        (S _ _ _ _ mUYt mV mUYt' mYV') (S _ _ _ _ mU mYV mUYt' mYV'))
        (S _ _ _ _ mUYt mYV mUYt' mV')) (S _ _ _ _ mUYt mYV mU' mYV')
      have g4 := S _ _ _ _ mUYt mYV mUYt' mYV'
      exact Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (mem_one g1)
        (mem_pos 2 (by norm_num) g2)) (mem_pos 3 (by norm_num) g3)) (mem_pos 4 (by norm_num) g4)
    · rw [rep_expand, diag_eq_zero T haN hP hU hV hb (hcomm U hU), zero_add]
      exact Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _
        (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _ (Ideal.add_mem _
          (mem_pos 2 (by norm_num) (D _ _ mUYt mV)) (mem_pos 2 (by norm_num) (D _ _ mU mYV)))
          (mem_pos 4 (by norm_num) (D _ _ mUYt mYV)))
          (mem_one (S _ _ _ _ mU mV mUYt mV)))
          (mem_one (S _ _ _ _ mU mV mU mYV)))
          (mem_pos 2 (by norm_num) (S _ _ _ _ mU mV mUYt mYV)))
          (mem_pos 2 (by norm_num) (S _ _ _ _ mUYt mV mU mYV)))
          (mem_pos 3 (by norm_num) (S _ _ _ _ mUYt mV mUYt mYV)))
          (mem_pos 3 (by norm_num) (S _ _ _ _ mU mYV mUYt mYV))

/-- **Level suppression.**  In a chain whose far bonds are weak (`1 + s • Y_j`), the
connected two-point function of the end particles in the state of the chain's bond
element lies in `(s ^ m)`, `m` the number of weak bonds. -/
theorem cov_chain_mem_span_pow {n₀ m : ℕ} {s : R} {a b M : A} {Y Yt : ℕ → A}
    (ha : a ∈ T.H (n₀ + 1)) (hac : ∀ x ∈ shifted T (n₀ + 1), a * x = x * a)
    (hM : M ∈ T.H (n₀ + 1))
    (hY : ∀ j, Y j ∈ shifted T (n₀ + j)) (hYt : ∀ j, Yt j ∈ shifted T (n₀ + j))
    (hY' : ∀ j, Y j ∈ T.H (n₀ + j + 2)) (hYt' : ∀ j, Yt j ∈ T.H (n₀ + j + 2))
    (hb : b ∈ shifted T (n₀ + m)) :
    cov T a (chainP s M Y Yt m) b ∈ Ideal.span {s ^ m} := by
  have h1 : (1 : A) ∈ shifted T (n₀ + m) := Subalgebra.one_mem _
  have := (level_induction T (s := s) ha hac hM hY hYt hY' hYt' m b 1 1 1 1 hb h1 h1 h1 h1).2
  simpa [cov_eq_rep] using this

/-- A full twist is a weak bond: `g * g = 1 + h • g`, `h` the quadratic scalar
(`h = q - q⁻¹` in `H_n(q)`). -/
theorem fullTwist_eq_one_add (m : ℕ) : ∃ h : R, T.g m * T.g m = 1 + h • T.g m := by
  obtain ⟨h, hh⟩ := BraidedTower.quad (T := T) m
  exact ⟨h, by rw [hh, add_comm]⟩

end QOU.Optimization.ParticleGram
