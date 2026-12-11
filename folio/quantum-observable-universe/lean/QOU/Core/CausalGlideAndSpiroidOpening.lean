import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.FluidDynamics.RelationalQuantumPressureGradient

/-!
# Universal First-Step Causal Glide and `q`-Spiroid Opening

This module formalizes the division-free commutative-ring algebra governing the departure from the
degenerate classical origin `q = 1` (`s = ℏ_q = 1 - q⁻¹ = 0`) upon the first non-empty causal
extension step:

1. **Multiplicative Formal-Group Glide (`formalGlide`):**
   On `s = ℏ_q = 1 - q⁻¹`, the formal group law `F(s, ε) := s + ε - s ε` satisfies the exact
   multiplicative complement factorization `1 - F(s, ε) = (1 - s)(1 - ε)`, fixes the classical
   origin `F(0, 0) = 0`, steps immediately off `0` at the first non-zero increment `F(0, ε) = ε`,
   satisfies `(1 - ε) q₁ = 1 → q₁ - 1 = q₁ ε`, telescopes over `n` steps as
   `1 - s_n = ∏_{k < n} (1 - ε_k)`, and has exact step increment `F(s, ε) - s = ε (1 - s)`.
2. **Chiral Burau `q`-Spiroid Period-3 Unlocking (`chiralBurauStep_cubed_sub_one`):**
   For the reduced Burau chiral transfer step `V(q, qi) = B₁(q) B₂(q)⁻¹` (`q * qi = 1`) from
   `QOU.FluidDynamics.RelationalQuantumPressureGradient`, with bulk quantum pressure
   `Q_bulk(q, qi) = 2 - (q + qi) = -q (1 - qi)²`, we prove the exact `2 × 2` matrix identity
   `V(q, qi)³ - I₂ = Q_bulk(q, qi) • ((Q_bulk(q, qi) - 2) • V(q, qi) - I₂)`
   and lower-left entry formula `(V(q, qi)³ - I₂)_{1, 0} = (1 - qi)² (q² + 1)`. Over any integral
   domain with `q² + 1 ≠ 0` (and unconditionally over every strictly ordered commutative ring),
   `V(q, qi)³ = I₂ ↔ 1 - qi = 0 ↔ q = 1`: the locked period-3 classical cycle unlocks into a
   non-periodic `q`-spiroid at the very first non-trivial step.
3. **Division-Free Homogeneous Causal Cone Opening (`causalConeForm`):**
   The homogeneous quadratic causal cone form `C_q(ω, u) := ω² - (q - 1)² u²` factors over `[CommRing R]`
   as `(ω - (q - 1) u)(ω + (q - 1) u) = ω² - (q (1 - qi))² u²`, collapses to the double line `ω²`
   at `q = 1`, and splits into two distinct null branches at the first step `s₁ = F(0, ε) = ε`
   (`(1 - ε) q₁ = 1`) whenever `2 q₁ ε u ≠ 0`.
4. **Ordered-Cut Monotonic Irreversibility into the Elliptic `q`-Spiroid Window:**
   Over any strictly ordered commutative ring `[CommRing L] [LinearOrder L] [IsStrictOrderedRing L]`,
   `0 ≤ s < 1` and `0 < ε < 1` imply `0 < F(s, ε)`, `s < F(s, ε)`, and `F(s, ε) < 1` (strictly
   increasing irreversible glide toward the horizon `s = 1` without reaching `1`), while
   `2 < q + qi < 3` places `V(q, qi)` strictly inside the unlocked elliptic `q`-spiroid window
   `tr(V)² - 4 = (q + qi + 1)(q + qi - 3) < 0` with `V(q, qi)³ ≠ I₂`.
-/

set_option autoImplicit false

namespace QOU.Core.CausalGlideAndSpiroidOpening

open QOU.FluidDynamics.RelationalQuantumPressureGradient

section FormalGroupGlide

variable {R : Type*} [CommRing R]

/-- Multiplicative formal-group glide `F(s, ε) = s + ε - s * ε` on the deformation coordinate
`s = ℏ_q = 1 - q⁻¹`. -/
def formalGlide (s ε : R) : R :=
  s + ε - s * ε

/-- Exact multiplicative complement identity `1 - F(s, ε) = (1 - s)(1 - ε)`. -/
theorem one_sub_formalGlide (s ε : R) :
    1 - formalGlide s ε = (1 - s) * (1 - ε) := by
  unfold formalGlide
  ring

/-- The degenerate classical origin `s = 0` is a fixed point under zero step `F(0, 0) = 0`. -/
@[simp]
theorem formalGlide_zero_zero :
    formalGlide (0 : R) 0 = 0 := by
  unfold formalGlide
  ring

/-- Left unit law `F(0, ε) = ε`: the first step from the classical origin equals `ε`. -/
@[simp]
theorem formalGlide_zero_left (ε : R) :
    formalGlide 0 ε = ε := by
  unfold formalGlide
  ring

/-- Right unit law `F(s, 0) = s`: an empty causal extension does not move `s`. -/
@[simp]
theorem formalGlide_zero_right (s : R) :
    formalGlide s 0 = s := by
  unfold formalGlide
  ring

/-- Commutativity of the formal-group glide `F(s, ε) = F(ε, s)`. -/
theorem formalGlide_comm (s ε : R) :
    formalGlide s ε = formalGlide ε s := by
  unfold formalGlide
  ring

/-- Associativity of the formal-group glide `F(F(a, b), c) = F(a, F(b, c))`. -/
theorem formalGlide_assoc (a b c : R) :
    formalGlide (formalGlide a b) c = formalGlide a (formalGlide b c) := by
  unfold formalGlide
  ring

/-- Exact step-increment factorization `F(s, ε) - s = ε * (1 - s)`. -/
theorem formalGlide_sub_left (s ε : R) :
    formalGlide s ε - s = ε * (1 - s) := by
  unfold formalGlide
  ring

/-- Any non-zero first step `ε ≠ 0` moves `s₁ = F(0, ε)` strictly off the classical origin `0`. -/
theorem first_step_glide_ne_zero {ε : R} (hε : ε ≠ 0) :
    formalGlide 0 ε ≠ 0 := by
  rwa [formalGlide_zero_left]

/-- Division-free relation `(1 - ε) * q₁ = 1 → q₁ - 1 = q₁ * ε` at the first causal step. -/
theorem first_step_q_sub_one {ε q₁ : R} (hq₁ : (1 - ε) * q₁ = 1) :
    q₁ - 1 = q₁ * ε := by
  linear_combination hq₁

/-- Over any integral domain, a non-zero invertible first step `ε ≠ 0` with `(1 - ε) * q₁ = 1`
forces `q₁ - 1 ≠ 0` (`q₁ ≠ 1`). -/
theorem first_step_q_sub_one_ne_zero [IsDomain R] {ε q₁ : R}
    (hq₁ : (1 - ε) * q₁ = 1) (hε : ε ≠ 0) :
    q₁ - 1 ≠ 0 := by
  rw [first_step_q_sub_one hq₁]
  have hq₁_ne : q₁ ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hq₁
    exact zero_ne_one hq₁
  exact mul_ne_zero hq₁_ne hε

/-- Iterated `n`-step formal-group glide `s_n` accumulated from a sequence of step increments
`ε : ℕ → R` starting at `s₀ = 0`. -/
def iteratedFormalGlide (ε : ℕ → R) : ℕ → R
  | 0 => 0
  | n + 1 => formalGlide (iteratedFormalGlide ε n) (ε n)

/-- Exact `n`-step multiplicative product law `1 - s_n = ∏_{k < n} (1 - ε_k)`. -/
theorem one_sub_iteratedFormalGlide (ε : ℕ → R) (n : ℕ) :
    1 - iteratedFormalGlide ε n = ∏ k ∈ Finset.range n, (1 - ε k) := by
  induction n with
  | zero =>
    simp [iteratedFormalGlide]
  | succ m ih =>
    rw [iteratedFormalGlide, one_sub_formalGlide, ih, Finset.prod_range_succ]

end FormalGroupGlide

section SpiroidPeriodThreeUnlocking

variable {R : Type*} [CommRing R]

/-- Bulk quantum pressure shift `Q_bulk(q, qi) = 2 - (q + qi)` from the period-3 classical trace. -/
def qBulk (q qi : R) : R :=
  2 - (q + qi)

/-- Exact quadratic factorization `Q_bulk(q, qi) = -q * (1 - qi)²` whenever `q * qi = 1`. -/
theorem qBulk_eq_neg_mul_sq {q qi : R} (hq : q * qi = 1) :
    qBulk q qi = -q * (1 - qi) ^ 2 := by
  unfold qBulk
  linear_combination (qi - 2) * hq

/-- Exact `2 × 2` matrix identity governing period-3 unlocking of the chiral Burau transfer step
`V(q, qi) = chiralBurauStep q qi` (`q * qi = 1`):
`V(q, qi)³ - I₂ = Q_bulk(q, qi) • ((Q_bulk(q, qi) - 2) • V(q, qi) - I₂)`. -/
theorem chiralBurauStep_cubed_sub_one (q qi : R) (hq : q * qi = 1) :
    chiralBurauStep q qi ^ 3 - 1 =
      qBulk q qi • ((qBulk q qi - 2) • chiralBurauStep q qi - (1 : Matrix (Fin 2) (Fin 2) R)) := by
  set V : Matrix (Fin 2) (Fin 2) R := chiralBurauStep q qi
  have hch := cayley_hamilton_chiralBurauStep q qi hq
  change V ^ 2 - Matrix.trace V • V + 1 = 0 at hch
  have htr : Matrix.trace V = qBulk q qi - 1 := by
    change Matrix.trace (chiralBurauStep q qi) = qBulk q qi - 1
    rw [trace_chiralBurauStep_eq_boundary_qp]
    unfold qBulk
    ring
  have hV2 : V ^ 2 = (qBulk q qi - 1) • V - 1 := by
    rw [htr] at hch
    have hadd := congr_arg (fun M => M + ((qBulk q qi - 1) • V - 1)) hch
    simpa [sub_eq_add_neg, add_assoc, add_left_comm, add_comm] using hadd
  calc
    V ^ 3 - 1 = V ^ 2 * V - 1 := by rw [pow_succ]
    _ = ((qBulk q qi - 1) • V - 1) * V - 1 := by rw [hV2]
    _ = (qBulk q qi - 1) • V ^ 2 - V - 1 := by
      rw [sub_mul, smul_mul_assoc, one_mul, ← sq]
    _ = (qBulk q qi - 1) • ((qBulk q qi - 1) • V - 1) - V - 1 := by rw [hV2]
    _ = ((qBulk q qi - 1) * (qBulk q qi - 1) - 1) • V -
          ((qBulk q qi - 1) + 1) • (1 : Matrix (Fin 2) (Fin 2) R) := by
      rw [smul_sub, smul_smul]
      ext i j
      simp
      ring
    _ = (qBulk q qi * (qBulk q qi - 2)) • V -
          qBulk q qi • (1 : Matrix (Fin 2) (Fin 2) R) := by
      have hc1 : (qBulk q qi - 1) * (qBulk q qi - 1) - 1 = qBulk q qi * (qBulk q qi - 2) := by
        ring
      have hc2 : (qBulk q qi - 1) + 1 = qBulk q qi := by ring
      rw [hc1, hc2]
    _ = qBulk q qi • ((qBulk q qi - 2) • V - (1 : Matrix (Fin 2) (Fin 2) R)) := by
      rw [smul_sub, mul_smul]

/-- Exact lower-left `(1, 0)` entry of `V(q, qi)³ - I₂`:
`(V(q, qi)³ - I₂) 1 0 = (1 - qi)² * (q² + 1)` whenever `q * qi = 1`. -/
theorem chiralBurauStep_cubed_sub_one_entry10 (q qi : R) (hq : q * qi = 1) :
    (chiralBurauStep q qi ^ 3 - (1 : Matrix (Fin 2) (Fin 2) R)) 1 0 =
      (1 - qi) ^ 2 * (q ^ 2 + 1) := by
  have hbulk : qBulk q qi = -q * (1 - qi) ^ 2 := qBulk_eq_neg_mul_sq hq
  have hbulk2 : qBulk q qi - 2 = -(q + qi) := by
    unfold qBulk
    ring
  rw [chiralBurauStep_cubed_sub_one q qi hq, hbulk2, hbulk]
  rw [chiralBurauStep_explicit, Matrix.one_fin_two]
  simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.of_apply, Matrix.cons_val_one,
    Matrix.cons_val_zero, Matrix.cons_val_fin_one, smul_eq_mul]
  linear_combination (1 - qi) ^ 2 * hq

/-- Unit equivalence `1 - qi = 0 ↔ q = 1` over any commutative ring whenever `q * qi = 1`. -/
theorem one_sub_inv_eq_zero_iff_eq_one {q qi : R} (hq : q * qi = 1) :
    1 - qi = 0 ↔ q = 1 := by
  constructor
  · intro h
    have hqi : qi = 1 := (sub_eq_zero.mp h).symm
    calc
      q = q * 1 := (mul_one q).symm
      _ = q * qi := by rw [hqi]
      _ = 1 := hq
  · intro hq1
    rw [hq1, one_mul] at hq
    rw [hq, sub_self]

/-- Over any integral domain with `q * qi = 1` and `q² + 1 ≠ 0`, the chiral Burau transfer step has
period `3` (`V(q, qi)³ = I₂`) if and only if `1 - qi = 0`. -/
theorem chiralBurauStep_cubed_eq_one_iff_hbar_zero [IsDomain R] {q qi : R}
    (hq : q * qi = 1) (hq2 : q ^ 2 + 1 ≠ 0) :
    chiralBurauStep q qi ^ 3 = 1 ↔ 1 - qi = 0 := by
  constructor
  · intro hV3
    have hsub : chiralBurauStep q qi ^ 3 - (1 : Matrix (Fin 2) (Fin 2) R) = 0 :=
      sub_eq_zero.mpr hV3
    have hentry : (chiralBurauStep q qi ^ 3 - (1 : Matrix (Fin 2) (Fin 2) R)) 1 0 = 0 := by
      rw [hsub]; rfl
    rw [chiralBurauStep_cubed_sub_one_entry10 q qi hq] at hentry
    rcases mul_eq_zero.mp hentry with hsq | hq2_zero
    · exact eq_zero_of_pow_eq_zero hsq
    · exact absurd hq2_zero hq2
  · intro hhbar
    have hbulk : qBulk q qi = 0 := by
      rw [qBulk_eq_neg_mul_sq hq, hhbar]
      ring
    have hsub := chiralBurauStep_cubed_sub_one q qi hq
    rw [hbulk, zero_smul] at hsub
    exact sub_eq_zero.mp hsub

/-- Over any integral domain with `q * qi = 1` and `q² + 1 ≠ 0`, the chiral Burau transfer step has
period `3` (`V(q, qi)³ = I₂`) if and only if `q = 1`. -/
theorem chiralBurauStep_cubed_eq_one_iff [IsDomain R] {q qi : R}
    (hq : q * qi = 1) (hq2 : q ^ 2 + 1 ≠ 0) :
    chiralBurauStep q qi ^ 3 = 1 ↔ q = 1 :=
  (chiralBurauStep_cubed_eq_one_iff_hbar_zero hq hq2).trans (one_sub_inv_eq_zero_iff_eq_one hq)

end SpiroidPeriodThreeUnlocking

section CausalConeOpening

variable {R : Type*} [CommRing R]

/-- Division-free homogeneous quadratic causal cone form `C_q(ω, u) = ω² - (q - 1)² u²`. -/
def causalConeForm (q ω u : R) : R :=
  ω ^ 2 - (q - 1) ^ 2 * u ^ 2

/-- Exact linear-branch factorization `C_q(ω, u) = (ω - (q - 1) u)(ω + (q - 1) u)`. -/
theorem causalConeForm_factor (q ω u : R) :
    causalConeForm q ω u = (ω - (q - 1) * u) * (ω + (q - 1) * u) := by
  unfold causalConeForm
  ring

/-- Rewrite of `C_q(ω, u)` in terms of `ℏ_q = 1 - qi` when `q * qi = 1`:
`C_q(ω, u) = ω² - (q * (1 - qi))² u²`. -/
theorem causalConeForm_eq_hbar {q qi : R} (hq : q * qi = 1) (ω u : R) :
    causalConeForm q ω u = ω ^ 2 - (q * (1 - qi)) ^ 2 * u ^ 2 := by
  have hq1 : q - 1 = q * (1 - qi) := by linear_combination hq
  unfold causalConeForm
  rw [hq1]

/-- Degenerate collapse of the causal cone at the classical origin `q = 1`:
`C₁(ω, u) = ω²` (a single doubled line independent of spatial displacement `u`). -/
@[simp]
theorem causalConeForm_at_one (ω u : R) :
    causalConeForm (1 : R) ω u = ω ^ 2 := by
  unfold causalConeForm
  ring

/-- Exact separation `(ω + (q₁ - 1) u) - (ω - (q₁ - 1) u) = 2 q₁ ε u` between the two null branches
of `C_{q₁}` at the first causal glide step `(1 - ε) * q₁ = 1`. -/
theorem causalCone_branch_diff_first_step {ε q₁ : R} (hq₁ : (1 - ε) * q₁ = 1) (ω u : R) :
    (ω + (q₁ - 1) * u) - (ω - (q₁ - 1) * u) = 2 * q₁ * ε * u := by
  rw [first_step_q_sub_one hq₁]
  ring

/-- Distinctness of the forward and backward null cone factors at the first causal step
`s₁ = F(0, ε) = ε` whenever `(1 - ε) * q₁ = 1` and `2 * q₁ * ε * u ≠ 0`. -/
theorem causalCone_branches_distinct_first_step {ε q₁ ω u : R}
    (hq₁ : (1 - ε) * q₁ = 1) (hsep : 2 * q₁ * ε * u ≠ 0) :
    ω - (q₁ - 1) * u ≠ ω + (q₁ - 1) * u := by
  intro heq
  have hdiff := causalCone_branch_diff_first_step hq₁ ω u
  rw [← heq, sub_self] at hdiff
  exact hsep hdiff.symm

end CausalConeOpening

section OrderedIrreversibilityAndEllipticWindow

variable {L : Type*} [CommRing L] [LinearOrder L] [IsStrictOrderedRing L]

/-- Strictly ordered-ring period-3 unlocking: over any strictly ordered commutative ring with
`q * qi = 1`, `V(q, qi)³ = I₂ ↔ q = 1` holds unconditionally (since `q² + 1 > 0`). -/
theorem chiralBurauStep_cubed_eq_one_iff_ordered {q qi : L} (hq : q * qi = 1) :
    chiralBurauStep q qi ^ 3 = 1 ↔ q = 1 := by
  have hpos : (0 : L) < q ^ 2 + 1 := by
    have hsq : (0 : L) ≤ q ^ 2 := sq_nonneg q
    linarith
  exact chiralBurauStep_cubed_eq_one_iff hq (ne_of_gt hpos)

/-- Monotonic irreversible causal glide on `(0, 1)`: in any strictly ordered commutative ring, if
`0 ≤ s < 1` and `0 < ε < 1`, then `0 < F(s, ε)`, `s < F(s, ε)`, and `F(s, ε) < 1` (each positive
sub-horizon step advances `s` strictly toward the horizon `1` without reaching `1`). -/
theorem formalGlide_strict_irreversible {s ε : L}
    (hs0 : 0 ≤ s) (hs1 : s < 1) (hε0 : 0 < ε) (hε1 : ε < 1) :
    0 < formalGlide s ε ∧ s < formalGlide s ε ∧ formalGlide s ε < 1 := by
  have hinc : 0 < formalGlide s ε - s := by
    rw [formalGlide_sub_left]
    exact mul_pos hε0 (sub_pos.mpr hs1)
  have hlt1 : 0 < 1 - formalGlide s ε := by
    rw [one_sub_formalGlide]
    exact mul_pos (sub_pos.mpr hs1) (sub_pos.mpr hε1)
  have hstep : s < formalGlide s ε := sub_pos.mp hinc
  exact ⟨lt_of_le_of_lt hs0 hstep, hstep, sub_pos.mp hlt1⟩

/-- Unlocked elliptic `q`-spiroid window: when `q * qi = 1` and `2 < q + qi < 3` (corresponding on
an ordered cut with `q > 1` to `1 < q < φ²`), the chiral Burau discriminant `tr(V)² - 4` is
strictly negative and the period-3 classical lock is strictly broken (`V(q, qi)³ ≠ I₂`). -/
theorem elliptic_spiroid_unlocked_window {q qi : L}
    (hq : q * qi = 1) (hgt : 2 < q + qi) (hlt : q + qi < 3) :
    Matrix.trace (chiralBurauStep q qi) ^ 2 - 4 < 0 ∧ chiralBurauStep q qi ^ 3 ≠ 1 := by
  refine ⟨elliptic_spiroid_discriminant_neg q qi (le_of_lt hgt) hlt, ?_⟩
  intro hcubed
  have hq1 : q = 1 := (chiralBurauStep_cubed_eq_one_iff_ordered hq).mp hcubed
  have hqi1 : qi = 1 := by
    rw [hq1, one_mul] at hq
    exact hq
  rw [hq1, hqi1] at hgt
  norm_num at hgt

/-- Master bundled theorem for `prop:first-step-causal-glide-and-spiroid-opening`: collects the
multiplicative formal-group glide law, the `n`-step complement product, the `2 × 2` chiral Burau
period-3 unlocking identity and its `(1, 0)` obstruction, the division-free causal cone
factorization, and ordered-cut irreversible entry into the unlocked elliptic `q`-spiroid window. -/
theorem universal_first_step_causal_glide_and_spiroid_opening
    (s ε q qi ω u : L) (steps : ℕ → L) (n : ℕ)
    (hq : q * qi = 1) :
    (1 - formalGlide s ε = (1 - s) * (1 - ε) ∧
      formalGlide s ε - s = ε * (1 - s) ∧
      1 - iteratedFormalGlide steps n = ∏ k ∈ Finset.range n, (1 - steps k)) ∧
    (chiralBurauStep q qi ^ 3 - 1 =
        qBulk q qi •
          ((qBulk q qi - 2) • chiralBurauStep q qi - (1 : Matrix (Fin 2) (Fin 2) L)) ∧
      (chiralBurauStep q qi ^ 3 - (1 : Matrix (Fin 2) (Fin 2) L)) 1 0 =
        (1 - qi) ^ 2 * (q ^ 2 + 1) ∧
      (chiralBurauStep q qi ^ 3 = 1 ↔ q = 1)) ∧
    (causalConeForm q ω u = (ω - (q - 1) * u) * (ω + (q - 1) * u) ∧
      causalConeForm q ω u = ω ^ 2 - (q * (1 - qi)) ^ 2 * u ^ 2 ∧
      causalConeForm (1 : L) ω u = ω ^ 2) ∧
    ((0 ≤ s → s < 1 → 0 < ε → ε < 1 → s < formalGlide s ε ∧ formalGlide s ε < 1) ∧
      (2 < q + qi → q + qi < 3 →
        Matrix.trace (chiralBurauStep q qi) ^ 2 - 4 < 0 ∧ chiralBurauStep q qi ^ 3 ≠ 1)) := by
  refine ⟨⟨one_sub_formalGlide s ε, formalGlide_sub_left s ε,
      one_sub_iteratedFormalGlide steps n⟩,
    ⟨chiralBurauStep_cubed_sub_one q qi hq,
      chiralBurauStep_cubed_sub_one_entry10 q qi hq,
      chiralBurauStep_cubed_eq_one_iff_ordered hq⟩,
    ⟨causalConeForm_factor q ω u,
      causalConeForm_eq_hbar hq ω u,
      causalConeForm_at_one ω u⟩,
    ⟨fun hs0 hs1 hε0 hε1 =>
        ⟨(formalGlide_strict_irreversible hs0 hs1 hε0 hε1).2.1,
          (formalGlide_strict_irreversible hs0 hs1 hε0 hε1).2.2⟩,
      fun hgt hlt => elliptic_spiroid_unlocked_window hq hgt hlt⟩⟩

end OrderedIrreversibilityAndEllipticWindow

end QOU.Core.CausalGlideAndSpiroidOpening
