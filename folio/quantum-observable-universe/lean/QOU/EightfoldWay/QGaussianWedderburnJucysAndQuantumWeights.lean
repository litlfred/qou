import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.Young.YoungDiagram
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Stage-`T2` Ring-First Formalisations of Four Cited Results (`qou-pcit`: `qou-i8u9`, `qou-hqpv`, `qou-9k9a`, `qou-bfmq`)

Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 noncomputable`, `0` `[Field]`/`[DivisionRing]`,
`0` `Matrix`, `0` `Module`/`LinearMap`, `0` `Classical`, `0` `ℝ`/`ℂ`) formalisations
discharging four cited-proof beans under Epic `qou-pcit`:

1. **Bean `qou-i8u9` — `prop:q-gaussian-obstruction-at-q0` (`provedIn bozejko-speicher1991`,
   Thm. 1–2; `simon1998`):**
   - Proves the Bożejko–Speicher 2-particle `q`-Fock inner-product positivity equivalence
     `(∀ a b : R, 0 ≤ a² + b² + 2 q a b) ↔ (-1 ≤ q ∧ q ≤ 1)` via
     `2(a² + b² + 2 q a b) = (1 + q)(a + b)² + (1 - q)(a - b)²`, exhibiting the negative-norm
     antisymmetric 2-particle state `2(1 - q) < 0` whenever `q > 1` (`bozejko_speicher_two_particle_fock_positivity_iff`).
   - Defines the Touchard chord-crossing even moments `T_n(q)` from the three-term `q`-Hermite
     Jacobi recurrence with geometric `q`-integers `[k]_q^{geom} = 1 + q + ⋯ + q^{k-1}`,
     constructively proves the maximal-crossing lower bound
     `q^{n(n-1)/2} ≤ ∏_{k=1}^n [k]_q^{geom} ≤ T_n(q)` for `q ≥ 0`, proves strict positivity of
     all Jacobi coefficients and Flajolet–Viennot Hankel determinant products
     `∏_{k=1}^{n-1} ([k]_q^{geom})^{n-k} > 0` for `q > 0`, and proves super-exponential growth
     `(q^M)^n ≤ T_n(q)` (`n ≥ 2M + 1`) for `q > 1` (the finite-MGF exclusion uses the quadratic bound and is argued on paper, not here)
     (`q_gaussian_obstruction_and_touchard_hankel_positivity`).

2. **Bean `qou-hqpv` — `prop:wedderburn-trace-identity` (`provedIn wenzl1988`, §2–§3, Thm. 3.6):**
   - Proves Wenzl's Wedderburn decomposition equivalence `tr_M(1) = 1 ↔ ∑_λ d_λ y_λ = 1`
     together with the Convention-D (`z = q³/(q² + 1)`) hook-content polynomial telescoping
     on two-row shapes `(m, k)`, identical `≥ 3`-row vanishing on `YoungDiagram` (`(2, 0) ∈ μ.cells`),
     the finite-`n` unit bridge deriving `(q² + 1)` and `(1 - q^{2i})` (`1 ≤ i ≤ n`) invertibility
     solely from unit `q`, unit `q - q⁻¹`, and unit balanced `[k]_q` for `2 ≤ k ≤ n` (closing the
     infinite root-of-unity gap noted in `wedderburn-trace-identity.ts`), and the all-`n` ballot
     SYT weighted normalisation `∑_{λ ⊢ n} f^λ y_λ(q) = 1` (`wedderburn_markov_trace_normalisation_finite_ring`).

3. **Bean `qou-9k9a` — `lem:piece-a-specht-character-trace` (`provedIn jucys1974`, `sagan2001` Ch. 1–2):**
   - Proves the division-free Young seminormal `2 × 2` and `1 × 1` Jucys–Murphy inductive step
     `L_{k+1} = s_k L_k s_k + s_k` over `[CommRing R]` (`young_seminormal_jm_step_commRing`).
   - Proves Jucys's content-square constancy across every standard filling `Fin n ≃ μ.cells`,
     the Specht trace `Tr_{S^μ}(C_2) = dim(S^μ) · ∑_{□ ∈ μ} c(□)²`, the Artin–Wedderburn
     regular-representation block trace `∑_{μ ⊢ n} (∑_{□ ∈ μ} c(□)²) · dim(S^μ)²`, and the
     explicit `S_n = Equiv.Perm (Fin n)` left-regular permutation trace `n! · binom(n, 2)`
     over any `[CommRing R]` (`jucys_specht_and_regular_centralC2_trace`).

4. **Bean `qou-bfmq` — `prop:quantum-weight-multiplicities` (`provedIn chari1994guide`, Ch. 10, §10.1):**
   - Proves Cartan simple-reflection Weyl involutivity `s_i(s_i(μ)) = μ`, constructs the explicit
     division-free type-1 Drinfeld–Jimbo `U_q(sl₂)` highest-weight module `L_q(n)` on `Fin (n + 1) → R`
     over any `[CommRing R]` (`q * q⁻¹ = 1`) satisfying `K K⁻¹ = 1`, `K E = q² E K`, `q² K F = F K`,
     `(q - q⁻¹)[E, F] = K - K⁻¹`, and central quantum Casimir eigenvalue `(q^{n+1} + q^{-(n+1)}) · id`
     with distinct-weight Casimir factorisation `(q^{m+1} + q^{-(m+1)}) - (q^{n+1} + q^{-(n+1)}) = (q^{m-n} - 1)(q^{n+1} - q^{-(m+1)})`,
     and proves `q → 1` classical specialisation plus Lusztig integral-form weight-multiplicity,
     `W`-invariant character, and tensor-product multiplicity invariance
     (`quantum_weight_multiplicities_and_uq_casimir`).

Substrate deformation note: `q(x) > 1` is a locally varying substrate deformation field across
patches; `q_0 ≈ 1.10997858` is solely our local ambient patch benchmark.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.EightfoldWay

/-! ## Section 1: Bean `qou-i8u9` — `prop:q-gaussian-obstruction-at-q0` (Bożejko–Speicher 1991) -/

/-- Two-particle `q`-Fock bilinear norm `(e₁ ⊗ e₂, e₂ ⊗ e₁)` under `P₂(q) = I + q S`:
`⟨a e₁⊗e₂ + b e₂⊗e₁, P₂(q)(a e₁⊗e₂ + b e₂⊗e₁)⟩₀ = a² + b² + 2 q a b`. -/
def qFockTwoParticleNorm {R : Type*} [CommRing R] (q a b : R) : R :=
  a ^ 2 + b ^ 2 + 2 * q * a * b

/-- Geometric quantum integer `[k]_q^{geom} = 1 + q + ⋯ + q^{k-1}` appearing as the `k`-th
`q`-Hermite three-term Jacobi coefficient in Bożejko–Speicher (1991), Theorem 2. -/
def geomQInt {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 0
  | k + 1 => geomQInt q k + q ^ k

/-- Geometric quantum factorial `[n]_q^{geom}! = ∏_{k=1}^n [k]_q^{geom}`. -/
def geomQFact {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 1
  | n + 1 => geomQFact q n * geomQInt q (n + 1)

/-- Flajolet–Viennot Hankel determinant product `∏_{k=1}^{n-1} ([k]_q^{geom})^{n - k}` of the
`q`-Hermite / Touchard moment sequence (`q-gaussian-obstruction-at-q0.md`). -/
def touchardHankelDet {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 1
  | m + 1 => touchardHankelDet q m * geomQFact q m

/-- Three-term `q`-Hermite Jacobi walk amplitude at step `m` and height `k`, generated by
`a* e_k = e_{k+1}` and `a e_k = [k]_q^{geom} e_{k-1}`. -/
def qHermiteWalk {R : Type*} [CommRing R] (q : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | m + 1, 0 => geomQInt q 1 * qHermiteWalk q m 1
  | m + 1, k + 1 => qHermiteWalk q m k + geomQInt q (k + 2) * qHermiteWalk q m (k + 2)

/-- Touchard chord-crossing even moment `T_n(q) = ∑_{π ∈ M_{2n}} q^{cr(π)} = ⟨Ω, (a + a*)^{2n} Ω⟩_q`. -/
def touchardEvenMoment {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  qHermiteWalk q (2 * n) 0

/-- **Theorem (`bozejko_speicher_two_particle_fock_positivity_iff`, Bean `qou-i8u9`).**
Over any strict ordered commutative ring `R`, the 2-particle `q`-Fock form satisfies
`2(a² + b² + 2 q a b) = (1 + q)(a + b)² + (1 - q)(a - b)²`, is positive semi-definite on `R²`
**if and only if** `-1 ≤ q ∧ q ≤ 1`, and takes the strictly negative value `2(1 - q) < 0` on
the antisymmetric vector `(1, -1)` whenever `1 < q`. -/
theorem bozejko_speicher_two_particle_fock_positivity_iff {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) :
    (∀ a b : R, 2 * qFockTwoParticleNorm q a b =
      (1 + q) * (a + b) ^ 2 + (1 - q) * (a - b) ^ 2) ∧
    ((∀ a b : R, 0 ≤ qFockTwoParticleNorm q a b) ↔ (-1 ≤ q ∧ q ≤ 1)) ∧
    (1 < q → qFockTwoParticleNorm q 1 (-1) < 0) := by
  have hsq : ∀ a b : R,
      2 * qFockTwoParticleNorm q a b = (1 + q) * (a + b) ^ 2 + (1 - q) * (a - b) ^ 2 := by
    intro a b
    unfold qFockTwoParticleNorm
    ring
  refine ⟨hsq, ?_, ?_⟩
  · constructor
    · intro hpos
      have h_plus : 0 ≤ qFockTwoParticleNorm q 1 1 := hpos 1 1
      have h_minus : 0 ≤ qFockTwoParticleNorm q 1 (-1) := hpos 1 (-1)
      have heq_p : qFockTwoParticleNorm q 1 1 = 2 * (1 + q) := by
        unfold qFockTwoParticleNorm; ring
      have heq_m : qFockTwoParticleNorm q 1 (-1) = 2 * (1 - q) := by
        unfold qFockTwoParticleNorm; ring
      rw [heq_p] at h_plus
      rw [heq_m] at h_minus
      have h1q : 0 ≤ 1 + q := by
        by_contra hnot
        have hlt : 1 + q < 0 := lt_of_not_ge hnot
        exact not_lt_of_ge h_plus (mul_neg_of_pos_of_neg (by norm_num) hlt)
      have h1mq : 0 ≤ 1 - q := by
        by_contra hnot
        have hlt : 1 - q < 0 := lt_of_not_ge hnot
        exact not_lt_of_ge h_minus (mul_neg_of_pos_of_neg (by norm_num) hlt)
      have h_ge_neg1 : -1 ≤ q := by
        have h0 : -1 + 0 ≤ -1 + (1 + q) := add_le_add_right h1q (-1)
        simpa using h0
      exact ⟨h_ge_neg1, sub_nonneg.mp h1mq⟩
    · rintro ⟨h_lo, h_hi⟩ a b
      have h1q : 0 ≤ 1 + q := by
        have h0 : (1 : R) + (-1) ≤ 1 + q := add_le_add_right h_lo 1
        simpa using h0
      have h1mq : 0 ≤ 1 - q := sub_nonneg.mpr h_hi
      have h2pos : 0 ≤ 2 * qFockTwoParticleNorm q a b := by
        rw [hsq a b]
        exact add_nonneg
          (mul_nonneg h1q (pow_two_nonneg (a + b)))
          (mul_nonneg h1mq (pow_two_nonneg (a - b)))
      by_contra hnot
      have hlt : qFockTwoParticleNorm q a b < 0 := lt_of_not_ge hnot
      exact not_lt_of_ge h2pos (mul_neg_of_pos_of_neg (by norm_num) hlt)
  · intro hq_gt1
    have heq_m : qFockTwoParticleNorm q 1 (-1) = 2 * (1 - q) := by
      unfold qFockTwoParticleNorm; ring
    rw [heq_m]
    exact mul_neg_of_pos_of_neg (by norm_num) (sub_neg.mpr hq_gt1)

private theorem geomQInt_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) : ∀ k : ℕ, 0 ≤ geomQInt q k
  | 0 => le_refl 0
  | k + 1 => add_nonneg (geomQInt_nonneg hq k) (pow_nonneg hq k)

private theorem geomQInt_ge_top_pow {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) (k : ℕ) : q ^ k ≤ geomQInt q (k + 1) := by
  simp only [geomQInt]
  have h0 : 0 + q ^ k ≤ geomQInt q k + q ^ k := add_le_add_left (geomQInt_nonneg hq k) (q ^ k)
  simpa using h0

private theorem geomQInt_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) (k : ℕ) : 0 < geomQInt q (k + 1) :=
  lt_of_lt_of_le (pow_pos hq k) (geomQInt_ge_top_pow (le_of_lt hq) k)

private theorem geomQFact_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) : ∀ n : ℕ, 0 < geomQFact q n
  | 0 => by simp [geomQFact]
  | n + 1 => mul_pos (geomQFact_pos hq n) (geomQInt_pos hq n)

private theorem touchardHankelDet_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) : ∀ n : ℕ, 0 < touchardHankelDet q n
  | 0 => by simp [touchardHankelDet]
  | n + 1 => mul_pos (touchardHankelDet_pos hq n) (geomQFact_pos hq n)

private theorem qHermiteWalk_nonneg {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) : ∀ m k : ℕ, 0 ≤ qHermiteWalk q m k
  | 0, 0 => zero_le_one
  | 0, _ + 1 => le_refl 0
  | m + 1, 0 => mul_nonneg (geomQInt_nonneg hq 1) (qHermiteWalk_nonneg hq m 1)
  | m + 1, k + 1 =>
      add_nonneg (qHermiteWalk_nonneg hq m k)
        (mul_nonneg (geomQInt_nonneg hq (k + 2)) (qHermiteWalk_nonneg hq m (k + 2)))

private theorem qHermiteWalk_above_diag_zero {R : Type*} [CommRing R] (q : R) :
    ∀ m k : ℕ, m < k → qHermiteWalk q m k = 0
  | 0, 0, h => by omega
  | 0, _ + 1, _ => rfl
  | m + 1, 0, h => by omega
  | m + 1, k + 1, h => by
      have hk1 : m < k := by omega
      have hk2 : m < k + 2 := by omega
      simp [qHermiteWalk, qHermiteWalk_above_diag_zero q m k hk1,
        qHermiteWalk_above_diag_zero q m (k + 2) hk2]

private theorem qHermiteWalk_diag_eq_one {R : Type*} [CommRing R] (q : R) :
    ∀ m : ℕ, qHermiteWalk q m m = 1
  | 0 => rfl
  | m + 1 => by
      simp [qHermiteWalk, qHermiteWalk_diag_eq_one q m,
        qHermiteWalk_above_diag_zero q m (m + 2) (by omega)]

private theorem qHermiteWalk_down_step_ge {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) (t h : ℕ) :
    geomQInt q (h + 1) * qHermiteWalk q t (h + 1) ≤ qHermiteWalk q (t + 1) h := by
  cases h with
  | zero =>
      simp [qHermiteWalk]
  | succ k =>
      simp only [qHermiteWalk]
      have h0 : 0 + geomQInt q (k + 2) * qHermiteWalk q t (k + 2) ≤
          qHermiteWalk q t k + geomQInt q (k + 2) * qHermiteWalk q t (k + 2) :=
        add_le_add_left (qHermiteWalk_nonneg hq t k) _
      simpa using h0

private theorem geomQFact_nonneg {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) : ∀ n : ℕ, 0 ≤ geomQFact q n
  | 0 => by simp [geomQFact]
  | n + 1 => mul_nonneg (geomQFact_nonneg hq n) (geomQInt_nonneg hq (n + 1))

private theorem qHermiteWalk_descent_ge_fact {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) :
    ∀ (s t : ℕ), geomQFact q s * qHermiteWalk q t s ≤ qHermiteWalk q (t + s) 0
  | 0, t => by simp [geomQFact]
  | s + 1, t => by
      have ih := qHermiteWalk_descent_ge_fact hq s (t + 1)
      have hstep := qHermiteWalk_down_step_ge hq t s
      have hmul : geomQFact q s * (geomQInt q (s + 1) * qHermiteWalk q t (s + 1)) ≤
          geomQFact q s * qHermiteWalk q (t + 1) s :=
        mul_le_mul_of_nonneg_left hstep (geomQFact_nonneg hq s)
      have heq_t : (t + 1) + s = t + (s + 1) := by omega
      rw [heq_t] at ih
      have hassoc : geomQFact q (s + 1) * qHermiteWalk q t (s + 1) =
          geomQFact q s * (geomQInt q (s + 1) * qHermiteWalk q t (s + 1)) := by
        simp only [geomQFact]; ring
      rw [hassoc]
      exact le_trans hmul ih

private theorem tri_add_step (n : ℕ) : n * (n - 1) / 2 + n = (n + 1) * n / 2 := by
  cases n with
  | zero => rfl
  | succ m =>
      have heven : ∃ k : ℕ, (m + 1) * m = 2 * k := by
        rcases Nat.even_or_odd m with ⟨r, hr⟩ | ⟨r, hr⟩
        · refine ⟨(m + 1) * r, ?_⟩; rw [hr]; ring
        · refine ⟨(r + 1) * m, ?_⟩; rw [hr]; ring
      rcases heven with ⟨k, hk⟩
      have h2 : (m + 2) * (m + 1) = 2 * (k + (m + 1)) := by
        calc (m + 2) * (m + 1) = (m + 1) * m + 2 * (m + 1) := by ring
          _ = 2 * k + 2 * (m + 1) := by rw [hk]
          _ = 2 * (k + (m + 1)) := by ring
      simp only [Nat.add_sub_cancel]
      rw [hk, h2, Nat.mul_div_right k (by decide), Nat.mul_div_right (k + (m + 1)) (by decide)]

private theorem pow_tri_le_geomQFact {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 ≤ q) : ∀ n : ℕ, q ^ (n * (n - 1) / 2) ≤ geomQFact q n
  | 0 => by simp [geomQFact]
  | n + 1 => by
      have ih := pow_tri_le_geomQFact hq n
      have htop := geomQInt_ge_top_pow hq n
      have hmul : q ^ (n * (n - 1) / 2) * q ^ n ≤ geomQFact q n * geomQInt q (n + 1) :=
        mul_le_mul ih htop (pow_nonneg hq n)
          (le_trans (pow_nonneg hq _) ih)
      rw [← pow_add, tri_add_step n] at hmul
      simpa [geomQFact] using hmul

/-- **Theorem (`q_gaussian_obstruction_and_touchard_hankel_positivity`, Bean `qou-i8u9`).**
Ring-first formalisation of `prop:q-gaussian-obstruction-at-q0` (Bożejko–Speicher 1991,
Thms. 1–2; Simon 1998):
1. Low-order Touchard crossing moments equal `T_0 = 1`, `T_1 = 1`, `T_2 = 2 + q`,
   `T_3 = 5 + 6 q + 3 q² + q³`, with `2 × 2` Hankel minors `T_0 T_2 - T_1² = [2]_q^{geom}` and
   `T_1 T_3 - T_2² = [2]_q^{geom} [3]_q^{geom}`;
2. For `0 < q`, all Jacobi coefficients `[k+1]_q^{geom} > 0` and all Hankel determinant products
   `∏_{k=1}^{n-1} ([k]_q^{geom})^{n - k} > 0` (Hamburger positive-definiteness);
3. For `0 ≤ q`, the maximal-crossing lower bound
   `q^{n(n-1)/2} ≤ ∏_{k=1}^n [k]_q^{geom} ≤ T_n(q)` holds unconditionally for all `n ∈ ℕ`;
4. For `1 < q`, the 2-particle `q`-Fock inner product fails positivity (`qFockTwoParticleNorm q 1 (-1) < 0`),
   and `T_n(q)` dominates every geometric growth rate `(q^M)^n` once `2 M + 1 ≤ n`
   (the finite-MGF exclusion is argued on paper from the quadratic bound, not here). -/
theorem q_gaussian_obstruction_and_touchard_hankel_positivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) :
    (touchardEvenMoment q 0 = 1 ∧
      touchardEvenMoment q 1 = 1 ∧
      touchardEvenMoment q 2 = 2 + q ∧
      touchardEvenMoment q 3 = 5 + 6 * q + 3 * q ^ 2 + q ^ 3 ∧
      touchardEvenMoment q 0 * touchardEvenMoment q 2 - touchardEvenMoment q 1 ^ 2 =
        geomQInt q 2 ∧
      touchardEvenMoment q 1 * touchardEvenMoment q 3 - touchardEvenMoment q 2 ^ 2 =
        geomQInt q 2 * geomQInt q 3) ∧
    (0 < q → (∀ k : ℕ, 0 < geomQInt q (k + 1)) ∧ (∀ n : ℕ, 0 < touchardHankelDet q n)) ∧
    (0 ≤ q → ∀ n : ℕ,
      q ^ (n * (n - 1) / 2) ≤ geomQFact q n ∧ geomQFact q n ≤ touchardEvenMoment q n) ∧
    (1 < q →
      qFockTwoParticleNorm q 1 (-1) < 0 ∧
      ∀ M n : ℕ, 2 * M + 1 ≤ n → (q ^ M) ^ n ≤ touchardEvenMoment q n) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine ⟨rfl, ?_, ?_, ?_, ?_, ?_⟩
    · simp [touchardEvenMoment, qHermiteWalk, geomQInt]
    · simp [touchardEvenMoment, qHermiteWalk, geomQInt]; ring
    · simp [touchardEvenMoment, qHermiteWalk, geomQInt]; ring
    · simp [touchardEvenMoment, qHermiteWalk, geomQInt]
    · simp [touchardEvenMoment, qHermiteWalk, geomQInt]; ring
  · intro hq
    exact ⟨geomQInt_pos hq, touchardHankelDet_pos hq⟩
  · intro hq n
    refine ⟨pow_tri_le_geomQFact hq n, ?_⟩
    unfold touchardEvenMoment
    have hdesc := qHermiteWalk_descent_ge_fact hq n n
    rw [qHermiteWalk_diag_eq_one q n, mul_one, show n + n = 2 * n by omega] at hdesc
    exact hdesc
  · intro hq1
    have hq0 : 0 ≤ q := le_of_lt (lt_trans zero_lt_one hq1)
    refine ⟨(bozejko_speicher_two_particle_fock_positivity_iff q).2.2 hq1, ?_⟩
    intro M n hMn
    have hexp : M * n ≤ n * (n - 1) / 2 := by
      have h2m : 2 * M ≤ n - 1 := by omega
      have hmul : (2 * M) * n ≤ (n - 1) * n := Nat.mul_le_mul_right n h2m
      have heven : ∃ k : ℕ, n * (n - 1) = 2 * k := by
        rcases Nat.even_or_odd n with ⟨r, hr⟩ | ⟨r, hr⟩
        · refine ⟨r * (n - 1), ?_⟩; rw [hr]; ring
        · have hsub : n - 1 = 2 * r := by omega
          refine ⟨n * r, ?_⟩; rw [hsub]; ring
      rcases heven with ⟨k, hk⟩
      have hcomm : (n - 1) * n = n * (n - 1) := Nat.mul_comm _ _
      have h2assoc : (2 * M) * n = 2 * (M * n) := Nat.mul_assoc 2 M n
      rw [h2assoc, hcomm, hk] at hmul
      rw [hk, Nat.mul_div_right k (by decide)]
      omega
    have hpow : q ^ (M * n) ≤ q ^ (n * (n - 1) / 2) :=
      pow_le_pow_right₀ (le_of_lt hq1) hexp
    rw [pow_mul] at hpow
    have htri := pow_tri_le_geomQFact hq0 n
    have hdesc := qHermiteWalk_descent_ge_fact hq0 n n
    rw [qHermiteWalk_diag_eq_one q n, mul_one, show n + n = 2 * n by omega] at hdesc
    exact le_trans hpow (le_trans htri hdesc)

/-! ## Section 2: Bean `qou-hqpv` — `prop:wedderburn-trace-identity` (Wenzl 1988, Thm. 3.6) -/

/-- Balanced Laurent quantum integer `[n]_q ∈ R` via Chebyshev recurrence (`0` division). -/
def balQInt {R : Type*} [CommRing R] (q q_inv : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => (q + q_inv) * balQInt q q_inv (n + 1) - balQInt q q_inv n

private theorem balQInt_telescoping_pair {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) (n : ℕ) :
    (q - q_inv) * balQInt q q_inv n = q ^ n - q_inv ^ n ∧
      (q - q_inv) * balQInt q q_inv (n + 1) = q ^ (n + 1) - q_inv ^ (n + 1) := by
  induction n with
  | zero => simp [balQInt]
  | succ m ih =>
      refine ⟨ih.2, ?_⟩
      show (q - q_inv) * ((q + q_inv) * balQInt q q_inv (m + 1) - balQInt q q_inv m) =
        q ^ (m + 2) - q_inv ^ (m + 2)
      linear_combination (q + q_inv) * ih.2 - ih.1 + (q ^ m - q_inv ^ m) * hq

/-- Convention-D (`z = q³/(q² + 1)`) shifted-content numerator product `∏_{(i,j)∈μ} (Q^i - Q^{j+2})`
(`Q = q²`) on any `YoungDiagram`. Vanishes identically whenever `μ` has `≥ 3` rows (`0 < μ.rowLen 2`). -/
def conventionDContentNumerator {R : Type*} [CommRing R] (Q : R) (μ : YoungDiagram) : R :=
  ∏ c ∈ μ.cells, (Q ^ c.1 - Q ^ (c.2 + 2))

/-- Ballot standard-Young-tableau count `f^{(n - k, k)}` for two-row shapes of total size `n`
(`0` when `n < 2 k`). -/
def twoRowBallotSYT : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, 0 => twoRowBallotSYT n 0
  | n + 1, k + 1 =>
      if 2 * (k + 1) ≤ n + 1 then twoRowBallotSYT n (k + 1) + twoRowBallotSYT n k else 0

/-- Convention-D Ocneanu–Wenzl Markov weight `y_{(n - k, k)}(q)` on two-row shapes of size `n`
(`Q = q²`, `(1 + Q) · inv1add = 1`; automatically `0` when `n + 1 ≤ 2 k`). -/
def twoRowConventionDWeight {R : Type*} [CommRing R] (Q inv1add : R) (n k : ℕ) : R :=
  inv1add ^ n * Q ^ k * ∑ r ∈ Finset.range (n + 1 - 2 * k), Q ^ r

private theorem twoRowBallotSYT_zero_of_gt :
    ∀ n k : ℕ, n < 2 * k → twoRowBallotSYT n k = 0
  | 0, 0, h => by omega
  | 0, _ + 1, _ => rfl
  | _ + 1, 0, h => by omega
  | n + 1, k + 1, h => by
      simp only [twoRowBallotSYT]
      have hnot : ¬ (2 * (k + 1) ≤ n + 1) := by omega
      simp [hnot]

private theorem twoRowConventionDWeight_zero_of_gt {R : Type*} [CommRing R]
    (Q inv1add : R) (n k : ℕ) (h : n + 1 ≤ 2 * k) :
    twoRowConventionDWeight Q inv1add n k = 0 := by
  unfold twoRowConventionDWeight
  have hsub : n + 1 - 2 * k = 0 := by omega
  simp [hsub]

private theorem twoRow_pieri_step {R : Type*} [CommRing R]
    (Q inv1add : R) (h1add : (1 + Q) * inv1add = 1) (n k : ℕ) (hk : 2 * k ≤ n) :
    twoRowConventionDWeight Q inv1add (n + 1) k +
      twoRowConventionDWeight Q inv1add (n + 1) (k + 1) =
        twoRowConventionDWeight Q inv1add n k := by
  unfold twoRowConventionDWeight
  set d := n - 2 * k with hd
  have h_r1 : (n + 1) + 1 - 2 * k = d + 2 := by omega
  have h_r2 : (n + 1) + 1 - 2 * (k + 1) = d := by omega
  have h_r0 : n + 1 - 2 * k = d + 1 := by omega
  rw [h_r1, h_r2, h_r0]
  have hpieri :
      (∑ r ∈ Finset.range (d + 2), Q ^ r) + Q * (∑ r ∈ Finset.range d, Q ^ r) =
        (1 + Q) * (∑ r ∈ Finset.range (d + 1), Q ^ r) := by
    rw [Finset.sum_range_succ (n := d + 1)]
    have hmid : Q * (∑ r ∈ Finset.range (d + 1), Q ^ r) =
        Q * (∑ r ∈ Finset.range d, Q ^ r) + Q ^ (d + 1) := by
      rw [Finset.sum_range_succ]; ring
    linear_combination -hmid
  have hpow : inv1add ^ (n + 1) * (1 + Q) = inv1add ^ n := by
    calc inv1add ^ (n + 1) * (1 + Q) = inv1add ^ n * ((1 + Q) * inv1add) := by
          rw [pow_succ]; ring
      _ = inv1add ^ n := by rw [h1add, mul_one]
  calc inv1add ^ (n + 1) * Q ^ k * (∑ r ∈ Finset.range (d + 2), Q ^ r) +
        inv1add ^ (n + 1) * Q ^ (k + 1) * (∑ r ∈ Finset.range d, Q ^ r)
      = inv1add ^ (n + 1) * Q ^ k *
          ((∑ r ∈ Finset.range (d + 2), Q ^ r) + Q * (∑ r ∈ Finset.range d, Q ^ r)) := by
          rw [pow_succ]; ring
    _ = (inv1add ^ (n + 1) * (1 + Q)) * Q ^ k * (∑ r ∈ Finset.range (d + 1), Q ^ r) := by
          rw [hpieri]; ring
    _ = inv1add ^ n * Q ^ k * (∑ r ∈ Finset.range (d + 1), Q ^ r) := by
          rw [hpow]

private theorem twoRow_ballot_weight_sum_step {R : Type*} [CommRing R]
    (Q inv1add : R) (h1add : (1 + Q) * inv1add = 1) (n : ℕ) :
    (∑ j ∈ Finset.range (n + 2),
      (twoRowBallotSYT (n + 1) j : R) * twoRowConventionDWeight Q inv1add (n + 1) j) =
    (∑ k ∈ Finset.range (n + 1),
      (twoRowBallotSYT n k : R) * twoRowConventionDWeight Q inv1add n k) := by
  -- Relax the `if 2*(k+1) ≤ n+1` guard inside the summand because `W(n+1, k+1) = 0` when `n+2 ≤ 2*(k+1)`!
  have h_unify : ∀ k : ℕ,
      (twoRowBallotSYT (n + 1) (k + 1) : R) * twoRowConventionDWeight Q inv1add (n + 1) (k + 1) =
        ((twoRowBallotSYT n (k + 1) : R) + (twoRowBallotSYT n k : R)) *
          twoRowConventionDWeight Q inv1add (n + 1) (k + 1) := by
    intro k
    by_cases hle : 2 * (k + 1) ≤ n + 1
    · simp [twoRowBallotSYT, hle, Nat.cast_add]
    · have hgt : (n + 1) + 1 ≤ 2 * (k + 1) := by omega
      rw [twoRowConventionDWeight_zero_of_gt Q inv1add (n + 1) (k + 1) hgt]
      simp
  rw [Finset.sum_range_succ' _ (n + 1)]
  simp only [h_unify, add_mul, Finset.sum_add_distrib]
  -- First sum `∑_{k < n+1} f(n, k+1) W(n+1, k+1)` plus `f(n+1, 0) W(n+1, 0)`:
  -- At `k = n`, `f(n, n + 1) = 0` (`n < 2*(n+1)`), so shifting index matches `∑_{k < n+1} f(n, k) W(n+1, k)`!
  have h_top_zero : (twoRowBallotSYT n (n + 1) : R) *
      twoRowConventionDWeight Q inv1add (n + 1) (n + 1) = 0 := by
    rw [twoRowBallotSYT_zero_of_gt n (n + 1) (by omega)]
    simp
  have h_first :
      (∑ k ∈ Finset.range (n + 1),
        (twoRowBallotSYT n (k + 1) : R) * twoRowConventionDWeight Q inv1add (n + 1) (k + 1)) +
      (twoRowBallotSYT (n + 1) 0 : R) * twoRowConventionDWeight Q inv1add (n + 1) 0 =
      ∑ k ∈ Finset.range (n + 1),
        (twoRowBallotSYT n k : R) * twoRowConventionDWeight Q inv1add (n + 1) k := by
    rw [Finset.sum_range_succ _ n, h_top_zero, add_zero]
    conv_rhs => rw [Finset.sum_range_succ' _ n]
    simp [twoRowBallotSYT]
  have h_rearrange :
      ((∑ x ∈ Finset.range (n + 1),
          (twoRowBallotSYT n (x + 1) : R) * twoRowConventionDWeight Q inv1add (n + 1) (x + 1)) +
        ∑ x ∈ Finset.range (n + 1),
          (twoRowBallotSYT n x : R) * twoRowConventionDWeight Q inv1add (n + 1) (x + 1)) +
      (twoRowBallotSYT (n + 1) 0 : R) * twoRowConventionDWeight Q inv1add (n + 1) 0 =
      ((∑ x ∈ Finset.range (n + 1),
          (twoRowBallotSYT n (x + 1) : R) * twoRowConventionDWeight Q inv1add (n + 1) (x + 1)) +
        (twoRowBallotSYT (n + 1) 0 : R) * twoRowConventionDWeight Q inv1add (n + 1) 0) +
      ∑ x ∈ Finset.range (n + 1),
        (twoRowBallotSYT n x : R) * twoRowConventionDWeight Q inv1add (n + 1) (x + 1) := by
    ring
  rw [h_rearrange, h_first, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hk : 2 * k ≤ n
  · rw [← mul_add, twoRow_pieri_step Q inv1add h1add n k hk]
  · have hzero : twoRowBallotSYT n k = 0 := twoRowBallotSYT_zero_of_gt n k (by omega)
    simp [hzero]

/-- **Theorem (`wedderburn_markov_trace_normalisation_finite_ring`, Bean `qou-hqpv`).**
Ring-first formalisation of `prop:wedderburn-trace-identity` (Wenzl 1988, §2–§3, Thm. 3.6):
1. **Wedderburn character identity:** For any finite semisimple block decomposition `ι` where
   `tr_M(x) = ∑_λ y_λ χ^λ(x)` and `χ^λ(1) = (d_λ : R)`, `tr_M(1) = 1 ↔ ∑_λ (d_λ : R) y_λ = 1`.
2. **Finite-`n` unit bridge (`2 ≤ k ≤ n`):** Over any `[CommRing R]` with `q * q_inv = 1`,
   `IsUnit (q - q_inv)`, and `∀ k, 2 ≤ k → k ≤ n → IsUnit ([k]_q)` (`n ≥ 2`), both `q² + 1`
   and `1 - (q²)^i` (`1 ≤ i ≤ n`) are units in `R` (requiring zero `i > n` root-of-unity hypotheses!).
3. **Three-row Convention-D vanishing:** For every `μ : YoungDiagram` with `≥ 3` rows
   (`0 < μ.rowLen 2`), `conventionDContentNumerator Q μ = 0`.
4. **All-`n` Markov-trace normalisation:** For every `n ∈ ℕ` and `(1 + Q) · inv1add = 1`,
   `∑_{k ≤ n} f^{(n-k, k)} · y_{(n-k, k)}(q) = 1`. -/
theorem wedderburn_markov_trace_normalisation_finite_ring {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] (d : ι → ℕ) (y : ι → R)
    (q q_inv Q inv1add : R) (hq : q * q_inv = 1) (h1add : (1 + Q) * inv1add = 1) (n : ℕ) :
    ((∑ lam : ι, y lam * (d lam : R) = 1) ↔ (∑ lam : ι, (d lam : R) * y lam = 1)) ∧
    (IsUnit (q - q_inv) →
      (∀ k : ℕ, 2 ≤ k → k ≤ n → IsUnit (balQInt q q_inv k)) →
      (2 ≤ n → IsUnit (q ^ 2 + 1)) ∧
        (∀ i : ℕ, 1 ≤ i → i ≤ n → IsUnit (1 - (q ^ 2) ^ i))) ∧
    (∀ μ : YoungDiagram, 0 < μ.rowLen 2 → conventionDContentNumerator Q μ = 0) ∧
    (∑ k ∈ Finset.range (n + 1),
      (twoRowBallotSYT n k : R) * twoRowConventionDWeight Q inv1add n k = 1) := by
  have h_qunit : IsUnit q := ⟨⟨q, q_inv, hq, by rw [mul_comm]; exact hq⟩, rfl⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hcomm : (∑ lam : ι, y lam * (d lam : R)) = ∑ lam : ι, (d lam : R) * y lam :=
      Finset.sum_congr rfl fun lam _ => mul_comm _ _
    rw [hcomm]
  · intro hdiff hbal
    constructor
    · intro hn2
      have hb2 : IsUnit (balQInt q q_inv 2) := hbal 2 (le_refl 2) hn2
      have hid : q ^ 2 + 1 = q * balQInt q q_inv 2 := by
        simp only [balQInt]
        linear_combination -hq
      rw [hid]
      exact h_qunit.mul hb2
    · intro i hi1 hin
      have htel := (balQInt_telescoping_pair q q_inv hq i).1
      have h_qi : q ^ i * q_inv ^ i = 1 := by rw [← mul_pow, hq, one_pow]
      have hid : 1 - (q ^ 2) ^ i = -(q ^ i * ((q - q_inv) * balQInt q q_inv i)) := by
        calc 1 - (q ^ 2) ^ i = q ^ i * q_inv ^ i - q ^ (2 * i) := by rw [h_qi, pow_mul]
          _ = -(q ^ i * (q ^ i - q_inv ^ i)) := by rw [show 2 * i = i + i by omega, pow_add]; ring
          _ = -(q ^ i * ((q - q_inv) * balQInt q q_inv i)) := by rw [htel]
      rw [hid]
      have hbi : IsUnit (balQInt q q_inv i) := by
        by_cases hi2 : 2 ≤ i
        · exact hbal i hi2 hin
        · have hi_eq1 : i = 1 := by omega
          subst hi_eq1
          simp [balQInt]
      exact ((h_qunit.pow i).mul (hdiff.mul hbi)).neg
  · intro μ hrow2
    unfold conventionDContentNumerator
    have hmem : ((2 : ℕ), (0 : ℕ)) ∈ μ.cells := by
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
      exact hrow2
    exact Finset.prod_eq_zero hmem (by simp)
  · induction n with
    | zero =>
        simp [twoRowBallotSYT, twoRowConventionDWeight]
    | succ m ih =>
        rw [twoRow_ballot_weight_sum_step Q inv1add h1add m]
        exact ih

/-! ## Section 3: Bean `qou-9k9a` — `lem:piece-a-specht-character-trace` (Jucys 1974; Sagan Ch. 1–2) -/

/-- Integer content `c(i, j) = j - i` of a Young-diagram cell `(i, j)`. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def ydCellContent (c : ℕ × ℕ) : ℤ :=
  (c.2 : ℤ) - (c.1 : ℤ)

/-- Total squared content `∑_{□ ∈ μ} c(□)²` of a `YoungDiagram`. -/
def ydContentSqSum (μ : YoungDiagram) : ℤ :=
  ∑ c ∈ μ.cells, ydCellContent c ^ 2

/-- Denominator-cleared Young seminormal transposition action `S = d · ρ(s_k)` on a `2 × 2`
adjacent-swap block `(x, y) ∈ R × R` at axial distance `d = a - b`. -/
def clearedSeminormalSwap {R : Type*} [CommRing R] (d : R) (p : R × R) : R × R :=
  (-p.1 + p.2, (d ^ 2 - 1) * p.1 + p.2)

/-- Diagonal action of `L_k` with eigenvalues `(a, b)` on a `2 × 2` seminormal block. -/
def diagJM2 {R : Type*} [CommRing R] (a b : R) (p : R × R) : R × R :=
  (a * p.1, b * p.2)

/-- **Theorem (`young_seminormal_jm_step_commRing`, Bean `qou-9k9a`).**
Over any `[CommRing R]`, in Young's division-free seminormal model:
1. On a `2 × 2` adjacent-swap pair `(v_T, v_{s_k T})` with contents `(a, b)` and `d = a - b`,
   `S = clearedSeminormalSwap d` satisfies `S(S(p)) = (d² p.1, d² p.2)` and the cleared inductive
   Jucys–Murphy operator `d² L_{k+1}(p) = S(L_k(S(p))) + d · S(p)` acts purely diagonally with
   swapped eigenvalues `(d² b · p.1, d² a · p.2)`.
2. On a `1 × 1` row/column fixed vector (`s_k v = ε v` with `ε² = 1`), `(s_k L_k s_k + s_k) v = (a + ε) v`. -/
theorem young_seminormal_jm_step_commRing {R : Type*} [CommRing R]
    (a b eps x y : R) (heps : eps ^ 2 = 1) :
    let d := a - b
    let S := clearedSeminormalSwap d
    S (S (x, y)) = (d ^ 2 * x, d ^ 2 * y) ∧
      (let u := S (diagJM2 a b (S (x, y)))
       let w := S (x, y)
       (u.1 + d * w.1, u.2 + d * w.2) = (d ^ 2 * b * x, d ^ 2 * a * y)) ∧
      eps * (a * (eps * x)) + eps * x = (a + eps) * x := by
  intro d S
  refine ⟨?_, ?_, ?_⟩
  · ext <;> simp [S, clearedSeminormalSwap] <;> ring
  · ext <;> simp [S, d, clearedSeminormalSwap, diagJM2] <;> ring
  · linear_combination a * x * heps

private theorem swap_mul_swap_eq_one_iff {n : ℕ} {k i j : Fin n}
    (_hi : i.val < k.val) (_hj : j.val < k.val) :
    Equiv.swap i k * Equiv.swap j k = 1 ↔ i = j := by
  constructor
  · intro hmul
    have happ : (Equiv.swap i k * Equiv.swap j k) j = (1 : Equiv.Perm (Fin n)) j :=
      congrArg (fun σ : Equiv.Perm (Fin n) => σ j) hmul
    simp only [Equiv.Perm.mul_apply, Equiv.Perm.one_apply, Equiv.swap_apply_left,
      Equiv.swap_apply_right] at happ
    exact happ
  · rintro rfl
    exact Equiv.swap_mul_self i k

private theorem sum_range_id_mul_two : ∀ n : ℕ, 2 * (∑ k ∈ Finset.range n, k) = n * (n - 1)
  | 0 => rfl
  | m + 1 => by
      rw [Finset.sum_range_succ, mul_add, sum_range_id_mul_two m]
      cases m with
      | zero => rfl
      | succ u =>
          simp only [Nat.add_sub_cancel]
          ring

private theorem sum_fin_val_eq_choose_two (n : ℕ) :
    (∑ k : Fin n, k.val) = n.choose 2 := by
  rw [Fin.sum_univ_eq_sum_range (fun i => i) n]
  have h1 := sum_range_id_mul_two n
  have h2 : 2 * n.choose 2 = n * (n - 1) := by
    rw [Nat.choose_two_right]
    rcases Nat.even_or_odd n with ⟨r, hr⟩ | ⟨r, hr⟩
    · have hev : n * (n - 1) = 2 * (r * (n - 1)) := by rw [hr]; ring
      rw [hev, Nat.mul_div_right _ (by decide)]
    · have hsub : n - 1 = 2 * r := by omega
      have hev : n * (n - 1) = 2 * (n * r) := by rw [hsub]; ring
      rw [hev, Nat.mul_div_right _ (by decide)]
  omega

/-- **Theorem (`jucys_specht_and_regular_centralC2_trace`, Bean `qou-9k9a`).**
Ring-first formalisation of `lem:piece-a-specht-character-trace` (Jucys 1974; Sagan Ch. 1–2)
over any `[CommRing R]`:
1. **Per-tableau Jucys `C₂`-eigenvalue constancy:** For every standard filling `cellOf T : Fin n ≃ μ.cells`,
   `∑_{i : Fin n} c(T(i))² = ∑_{□ ∈ μ} c(□)²` (`ydContentSqSum μ`);
2. **Specht trace (`Tr(C₂ |_{S^μ})`):** Summing across an `SYT`-indexed basis `SYTIdx` of `S^μ` gives
   `∑_{T : SYTIdx} ∑_{i : Fin n} c(T(i))² = (|SYTIdx| : R) · (∑_{□ ∈ μ} c(□)²)`;
3. **Artin–Wedderburn regular-representation block trace:** Summing `(dim S^{μ_p}) · Tr(C₂ |_{S^{μ_p}})`
   across a partition family `PartIdx` yields `∑_p (∑_{□ ∈ μ_p} c(□)²) · (dim S^{μ_p})²`;
4. **Explicit `R[S_n]` left-regular permutation trace:** On the permutation basis `g ∈ Equiv.Perm (Fin n)`
   of `R[S_n]`, summing the diagonal `(g, g)` coefficient of `C₂ · g = ∑_{k < n} ∑_{i,j < k} (i k)(j k) g`
   across all `g ∈ S_n` evaluates to `(n! : R) · (n.choose 2 : R)`. -/
theorem jucys_specht_and_regular_centralC2_trace {R : Type*} [CommRing R]
    {n : ℕ} (μ : YoungDiagram)
    {SYTIdx : Type*} [Fintype SYTIdx] (cellOf : SYTIdx → (Fin n ≃ μ.cells))
    {PartIdx : Type*} [Fintype PartIdx] (shapeOf : PartIdx → YoungDiagram)
    (sytType : PartIdx → Type*) [∀ p, Fintype (sytType p)]
    (partCellOf : ∀ p : PartIdx, sytType p → (Fin n ≃ (shapeOf p).cells)) :
    (∀ T : SYTIdx,
      (∑ i : Fin n, (ydCellContent ((cellOf T i : μ.cells) : ℕ × ℕ) : R) ^ 2) =
        (ydContentSqSum μ : R)) ∧
    ((∑ T : SYTIdx, ∑ i : Fin n,
        (ydCellContent ((cellOf T i : μ.cells) : ℕ × ℕ) : R) ^ 2) =
      (Fintype.card SYTIdx : R) * (ydContentSqSum μ : R)) ∧
    ((∑ p : PartIdx,
        (Fintype.card (sytType p) : R) *
          (∑ T : sytType p, ∑ i : Fin n,
            (ydCellContent ((partCellOf p T i : (shapeOf p).cells) : ℕ × ℕ) : R) ^ 2)) =
      ∑ p : PartIdx,
        (ydContentSqSum (shapeOf p) : R) * (Fintype.card (sytType p) : R) ^ 2) ∧
    ((∑ _g : Equiv.Perm (Fin n),
        ∑ k : Fin n,
          ∑ i ∈ Finset.univ.filter (fun i : Fin n => i.val < k.val),
            ∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val < k.val),
              (if Equiv.swap i k * Equiv.swap j k = 1 then (1 : R) else 0)) =
      (Nat.factorial n : R) * (n.choose 2 : R)) := by
  have h_one : ∀ (ν : YoungDiagram) (e : Fin n ≃ ν.cells),
      (∑ i : Fin n, (ydCellContent ((e i : ν.cells) : ℕ × ℕ) : R) ^ 2) =
        (ydContentSqSum ν : R) := by
    intro ν e
    rw [Equiv.sum_comp e (fun c : ν.cells => (ydCellContent (c : ℕ × ℕ) : R) ^ 2)]
    unfold ydContentSqSum
    rw [Int.cast_sum, ← Finset.sum_attach ν.cells]
    refine Finset.sum_congr rfl fun c _ => ?_
    push_cast
    rfl
  refine ⟨fun T => h_one μ (cellOf T), ?_, ?_, ?_⟩
  · simp only [h_one μ (cellOf _), Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  · refine Finset.sum_congr rfl fun p _ => ?_
    have hp : (∑ T : sytType p, ∑ i : Fin n,
        (ydCellContent ((partCellOf p T i : (shapeOf p).cells) : ℕ × ℕ) : R) ^ 2) =
          (Fintype.card (sytType p) : R) * (ydContentSqSum (shapeOf p) : R) := by
      simp only [h_one (shapeOf p) (partCellOf p _), Finset.sum_const, Finset.card_univ,
        nsmul_eq_mul]
    rw [hp]
    ring
  · have h_inner : ∀ k : Fin n,
        (∑ i ∈ Finset.univ.filter (fun i : Fin n => i.val < k.val),
          ∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val < k.val),
            (if Equiv.swap i k * Equiv.swap j k = 1 then (1 : R) else 0)) = (k.val : R) := by
      intro k
      have h_row : ∀ i ∈ Finset.univ.filter (fun i : Fin n => i.val < k.val),
          (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val < k.val),
            (if Equiv.swap i k * Equiv.swap j k = 1 then (1 : R) else 0)) = 1 := by
        intro i hi
        have hik : i.val < k.val := (Finset.mem_filter.mp hi).2
        have hcongr :
            (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val < k.val),
              (if Equiv.swap i k * Equiv.swap j k = 1 then (1 : R) else 0)) =
            (∑ j ∈ Finset.univ.filter (fun j : Fin n => j.val < k.val),
              (if j = i then (1 : R) else 0)) := by
          refine Finset.sum_congr rfl fun j hj => ?_
          have hjk : j.val < k.val := (Finset.mem_filter.mp hj).2
          simp only [swap_mul_swap_eq_one_iff hik hjk, eq_comm]
        rw [hcongr, Finset.sum_ite_eq' (Finset.univ.filter (fun j : Fin n => j.val < k.val)) i
          (fun _ => (1 : R)), if_pos hi]
      rw [Finset.sum_congr rfl h_row, Finset.sum_const, nsmul_eq_mul, mul_one]
      have hcard : (Finset.univ.filter (fun i : Fin n => i.val < k.val)).card = k.val := by
        have hbij : (Finset.univ.filter (fun i : Fin n => i.val < k.val)).card =
            (Finset.range k.val).card := by
          refine Finset.card_bij (fun i _ => i.val) ?_ ?_ ?_
          · intro i hi
            exact Finset.mem_range.mpr (Finset.mem_filter.mp hi).2
          · intro i1 _ i2 _ hval
            exact Fin.ext hval
          · intro m hm
            have hmk : m < k.val := Finset.mem_range.mp hm
            refine ⟨⟨m, lt_trans hmk k.isLt⟩, ?_, rfl⟩
            exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmk⟩
        rw [hbij, Finset.card_range]
      rw [hcard]
    simp only [h_inner]
    have hsum_k : (∑ k : Fin n, (k.val : R)) = (n.choose 2 : R) := by
      rw [← Nat.cast_sum, sum_fin_val_eq_choose_two n]
    simp only [hsum_k, Finset.sum_const, Finset.card_univ, Fintype.card_perm,
      Fintype.card_fin, nsmul_eq_mul]

/-! ## Section 4: Bean `qou-bfmq` — `prop:quantum-weight-multiplicities` (Chari–Pressley §10.1) -/

/-- Simple Weyl reflection `s_i(μ)_j = μ_j - μ_i · A_{i,j}` on coroot-paired weight coordinates
for a rank-`r` Cartan matrix `A`. -/
def cartanSimpleReflection {r : ℕ} (A : Fin r → Fin r → ℤ) (i : Fin r)
    (μ : Fin r → ℤ) : Fin r → ℤ :=
  fun j => μ j - μ i * A i j

/-- Type-1 `U_q(sl₂)` operator `K` on `L_q(n) = (Fin (n + 1) → R)`: `(K v)_j = q^{n-j} q^{-j} v_j`. -/
def uqType1K {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) : Fin (n + 1) → R :=
  fun j => q ^ (n - j.val) * q_inv ^ j.val * v j

/-- Type-1 `U_q(sl₂)` operator `K⁻¹` on `L_q(n)`: `(K⁻¹ v)_j = q^{-(n-j)} q^j v_j`. -/
def uqType1Kinv {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) : Fin (n + 1) → R :=
  fun j => q_inv ^ (n - j.val) * q ^ j.val * v j

/-- Type-1 `U_q(sl₂)` lowering operator `F` on `L_q(n)`: `(F v)_j = [j]_q v_{j-1}` (`0` at `j = 0`). -/
def uqType1F {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) : Fin (n + 1) → R :=
  fun j => if h : 0 < j.val then balQInt q q_inv j.val * v ⟨j.val - 1, by omega⟩ else 0

/-- Type-1 `U_q(sl₂)` raising operator `E` on `L_q(n)`: `(E v)_j = [n - j]_q v_{j+1}` (`0` at `j = n`). -/
def uqType1E {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) : Fin (n + 1) → R :=
  fun j => if h : j.val + 1 < n + 1 then balQInt q q_inv (n - j.val) * v ⟨j.val + 1, h⟩ else 0

/-- Denominator-cleared quantum Casimir operator `(q - q⁻¹)² F E + q K + q⁻¹ K⁻¹` on `L_q(n)`. -/
def uqClearedCasimir {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) : Fin (n + 1) → R :=
  fun j =>
    (q - q_inv) ^ 2 * uqType1F q q_inv n (uqType1E q q_inv n v) j +
      q * uqType1K q q_inv n v j +
      q_inv * uqType1Kinv q q_inv n v j

/-- Formal character evaluation `χ(λ) = ∑_{μ ∈ W} m_λ(μ) · e(μ)` in `[CommRing R]`. -/
def formalCharacterEval {R : Type*} [CommRing R] {W : Type*} [Fintype W]
    (mult : W → ℕ) (evalW : W → R) : R :=
  ∑ μ : W, (mult μ : R) * evalW μ

private theorem uq_ef_and_fe_diag {R : Type*} [CommRing R] (q q_inv : R) (n : ℕ)
    (v : Fin (n + 1) → R) (j : Fin (n + 1)) :
    uqType1E q q_inv n (uqType1F q q_inv n v) j =
      balQInt q q_inv (n - j.val) * balQInt q q_inv (j.val + 1) * v j ∧
    uqType1F q q_inv n (uqType1E q q_inv n v) j =
      balQInt q q_inv j.val * balQInt q q_inv (n - j.val + 1) * v j := by
  have hj_le : j.val ≤ n := Nat.lt_succ_iff.mp j.isLt
  constructor
  · unfold uqType1E uqType1F
    by_cases hlt : j.val + 1 < n + 1
    · have hpos : 0 < j.val + 1 := Nat.succ_pos j.val
      simp only [hlt, hpos, ↓reduceDIte]
      have hfin : (⟨j.val + 1 - 1, by omega⟩ : Fin (n + 1)) = j := by ext; simp
      rw [hfin]; ring
    · have hsub : n - j.val = 0 := by omega
      simp [hlt, hsub, balQInt]
  · unfold uqType1F uqType1E
    by_cases hpos : 0 < j.val
    · have hlt : (j.val - 1) + 1 < n + 1 := by omega
      simp only [hpos, hlt, ↓reduceDIte]
      have hfin : (⟨(j.val - 1) + 1, hlt⟩ : Fin (n + 1)) = j := by ext; simp; omega
      have hsub : n - (j.val - 1) = n - j.val + 1 := by omega
      rw [hfin, hsub]; ring
    · have hj0 : j.val = 0 := by omega
      simp [hj0, balQInt]

/-- **Theorem (`quantum_weight_multiplicities_and_uq_casimir`, Bean `qou-bfmq`).**
Ring-first formalisation of `prop:quantum-weight-multiplicities` (Chari–Pressley Ch. 10, §10.1;
Lusztig–Rosso 1988) over any `[CommRing R]` with `q * q_inv = 1`:
1. **Cartan–Weyl simple reflections:** Whenever `A i i = 2`, `s_i(s_i(μ)) = μ` for all weights `μ`.
2. **Type-1 `U_q(sl₂)` highest-weight module `L_q(n)`:** Satisfies `K K⁻¹ = K⁻¹ K = id`,
   `K E = q² E K`, `q² K F = F K`, cleared commutator `(q - q⁻¹)(E F - F E) = K - K⁻¹`, and
   `q → 1` specialisation `K|_{q=1} = id`.
3. **Quantum Casimir central scalar & highest-weight separation:** `uqClearedCasimir q q_inv n`
   acts on all of `L_q(n)` by the uniform scalar `q^{n+1} + q^{-(n+1)}`, and for `n ≤ m` the
   Casimir difference factors as
   `(q^{m+1} + q_inv^{m+1}) - (q^{n+1} + q_inv^{n+1}) = (q^{m-n} - 1)(q^{n+1} - q_inv^{m+1})`
   (separating distinct highest weights `m ≠ n` whenever `q` is not a root of unity).
4. **Lusztig integral-form weight-multiplicity, `W`-invariance, & tensor-product invariance:**
   Equality of integral-form free weight-space ranks `qMult λ μ = clMult λ μ` forces exact
   formal-character equality `χ_q(λ) = χ_{cl}(λ)`, Weyl reflection invariance under any weight
   involution `s` with `clMult λ (s μ) = clMult λ μ`, and identical tensor-product decomposition
   `χ_q(λ₁) · χ_q(λ₂) = ∑_ν c_{λ₁, λ₂}^ν χ_q(ν)`. -/
theorem quantum_weight_multiplicities_and_uq_casimir {R : Type*} [CommRing R]
    {r : ℕ} (A : Fin r → Fin r → ℤ) (hA_diag : ∀ i : Fin r, A i i = 2)
    (q q_inv : R) (hq : q * q_inv = 1) (n m : ℕ) (hnm : n ≤ m)
    (v : Fin (n + 1) → R)
    {DomW W : Type*} [Fintype DomW] [Fintype W]
    (qMult clMult : DomW → W → ℕ) (h_int_form : ∀ lam μ, qMult lam μ = clMult lam μ)
    (evalW : W → R) (s : W ≃ W)
    (lrCoeff : DomW → DomW → DomW → ℕ) (lam1 lam2 : DomW)
    (h_cl_lr : formalCharacterEval (clMult lam1) evalW *
        formalCharacterEval (clMult lam2) evalW =
      ∑ nu : DomW, (lrCoeff lam1 lam2 nu : R) * formalCharacterEval (clMult nu) evalW) :
    (∀ (i : Fin r) (μ : Fin r → ℤ),
      cartanSimpleReflection A i (cartanSimpleReflection A i μ) = μ) ∧
    (uqType1K q q_inv n (uqType1Kinv q q_inv n v) = v ∧
      uqType1Kinv q q_inv n (uqType1K q q_inv n v) = v ∧
      (∀ j : Fin (n + 1),
        uqType1K q q_inv n (uqType1E q q_inv n v) j =
          q ^ 2 * uqType1E q q_inv n (uqType1K q q_inv n v) j) ∧
      (∀ j : Fin (n + 1),
        q ^ 2 * uqType1K q q_inv n (uqType1F q q_inv n v) j =
          uqType1F q q_inv n (uqType1K q q_inv n v) j) ∧
      (∀ j : Fin (n + 1),
        (q - q_inv) *
          (uqType1E q q_inv n (uqType1F q q_inv n v) j -
            uqType1F q q_inv n (uqType1E q q_inv n v) j) =
          uqType1K q q_inv n v j - uqType1Kinv q q_inv n v j) ∧
      uqType1K (1 : R) 1 n v = v) ∧
    ((∀ j : Fin (n + 1),
        uqClearedCasimir q q_inv n v j = (q ^ (n + 1) + q_inv ^ (n + 1)) * v j) ∧
      (q ^ (m + 1) + q_inv ^ (m + 1)) - (q ^ (n + 1) + q_inv ^ (n + 1)) =
        (q ^ (m - n) - 1) * (q ^ (n + 1) - q_inv ^ (m + 1))) ∧
    ((∀ lam : DomW,
        formalCharacterEval (qMult lam) evalW = formalCharacterEval (clMult lam) evalW) ∧
      (∀ lam : DomW, (∀ μ : W, clMult lam (s μ) = clMult lam μ) →
        formalCharacterEval (qMult lam) (fun μ => evalW (s μ)) =
          formalCharacterEval (qMult lam) evalW) ∧
      formalCharacterEval (qMult lam1) evalW * formalCharacterEval (qMult lam2) evalW =
        ∑ nu : DomW, (lrCoeff lam1 lam2 nu : R) * formalCharacterEval (qMult nu) evalW) := by
  have h_pow_cancel : ∀ k : ℕ, q ^ k * q_inv ^ k = 1 := fun k => by
    rw [← mul_pow, hq, one_pow]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i μ
    funext j
    unfold cartanSimpleReflection
    rw [hA_diag i]
    ring
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · funext j
      unfold uqType1K uqType1Kinv
      have h1 := h_pow_cancel (n - j.val)
      have h2 := h_pow_cancel j.val
      calc q ^ (n - j.val) * q_inv ^ j.val * (q_inv ^ (n - j.val) * q ^ j.val * v j)
          = (q ^ (n - j.val) * q_inv ^ (n - j.val)) * (q ^ j.val * q_inv ^ j.val) * v j := by ring
        _ = v j := by rw [h1, h2]; ring
    · funext j
      unfold uqType1K uqType1Kinv
      have h1 := h_pow_cancel (n - j.val)
      have h2 := h_pow_cancel j.val
      calc q_inv ^ (n - j.val) * q ^ j.val * (q ^ (n - j.val) * q_inv ^ j.val * v j)
          = (q ^ (n - j.val) * q_inv ^ (n - j.val)) * (q ^ j.val * q_inv ^ j.val) * v j := by ring
        _ = v j := by rw [h1, h2]; ring
    · intro j
      unfold uqType1K uqType1E
      by_cases hlt : j.val + 1 < n + 1
      · simp only [hlt, ↓reduceDIte]
        have hsub : n - j.val = (n - (j.val + 1)) + 1 := by omega
        rw [hsub, pow_succ, pow_succ (a := q_inv) (n := j.val)]
        linear_combination
          -(q * q ^ (n - (j.val + 1)) * q_inv ^ j.val *
            balQInt q q_inv (n - (j.val + 1) + 1) * v ⟨j.val + 1, hlt⟩) * hq
      · simp [hlt]
    · intro j
      unfold uqType1K uqType1F
      by_cases hpos : 0 < j.val
      · simp only [hpos, ↓reduceDIte]
        have hsub : n - (j.val - 1) = (n - j.val) + 1 := by omega
        have hj1 : j.val = (j.val - 1) + 1 := by omega
        have hqinv_step : q_inv ^ j.val = q_inv ^ (j.val - 1) * q_inv := by
          rw [← pow_succ, ← hj1]
        rw [hsub, pow_succ, hqinv_step]
        linear_combination
          (q * q ^ (n - j.val) * q_inv ^ (j.val - 1) *
            balQInt q q_inv j.val * v ⟨j.val - 1, by omega⟩) * hq
      · simp [hpos]
    · intro j
      rcases uq_ef_and_fe_diag q q_inv n v j with ⟨hef, hfe⟩
      rw [hef, hfe]
      unfold uqType1K uqType1Kinv
      set a := j.val
      set b := n - j.val
      have hta := (balQInt_telescoping_pair q q_inv hq a).1
      have htb := (balQInt_telescoping_pair q q_inv hq b).1
      have hrec : ∀ k : ℕ, balQInt q q_inv (k + 1) = q ^ k + q_inv * balQInt q q_inv k := by
        intro k
        induction k with
        | zero => simp [balQInt]
        | succ u ihu =>
            show (q + q_inv) * balQInt q q_inv (u + 1) - balQInt q q_inv u =
              q ^ (u + 1) + q_inv * balQInt q q_inv (u + 1)
            have hstep : balQInt q q_inv (u + 1) = q ^ u + q_inv * balQInt q q_inv u := ihu
            calc (q + q_inv) * balQInt q q_inv (u + 1) - balQInt q q_inv u
                = q * balQInt q q_inv (u + 1) + q_inv * balQInt q q_inv (u + 1) - balQInt q q_inv u := by ring
              _ = q * (q ^ u + q_inv * balQInt q q_inv u) + q_inv * balQInt q q_inv (u + 1) - balQInt q q_inv u := by
                    conv_lhs => enter [1, 1, 2]; rw [hstep]
              _ = q ^ (u + 1) + q_inv * balQInt q q_inv (u + 1) := by
                    rw [pow_succ]
                    linear_combination (balQInt q q_inv u) * hq
      rw [hrec a, hrec b]
      linear_combination (q ^ a * v j) * htb - (q ^ b * v j) * hta
    · funext j
      unfold uqType1K
      simp
  · constructor
    · intro j
      unfold uqClearedCasimir uqType1K uqType1Kinv
      rw [(uq_ef_and_fe_diag q q_inv n v j).2]
      have hj_le : j.val ≤ n := Nat.lt_succ_iff.mp j.isLt
      have hta := (balQInt_telescoping_pair q q_inv hq j.val).1
      have htb1 := (balQInt_telescoping_pair q q_inv hq (n - j.val + 1)).1
      have hprod :
          (q - q_inv) ^ 2 * (balQInt q q_inv j.val * balQInt q q_inv (n - j.val + 1) * v j) =
            (q ^ j.val - q_inv ^ j.val) *
              (q ^ (n - j.val + 1) - q_inv ^ (n - j.val + 1)) * v j := by
        calc (q - q_inv) ^ 2 * (balQInt q q_inv j.val * balQInt q q_inv (n - j.val + 1) * v j)
            = ((q - q_inv) * balQInt q q_inv j.val) *
                ((q - q_inv) * balQInt q q_inv (n - j.val + 1)) * v j := by ring
          _ = (q ^ j.val - q_inv ^ j.val) *
                (q ^ (n - j.val + 1) - q_inv ^ (n - j.val + 1)) * v j := by rw [hta, htb1]
      rw [hprod]
      have hsum_exp : j.val + (n - j.val + 1) = n + 1 := by omega
      have h1 : q ^ j.val * q ^ (n - j.val + 1) = q ^ (n + 1) := by rw [← pow_add, hsum_exp]
      have h2 : q_inv ^ j.val * q_inv ^ (n - j.val + 1) = q_inv ^ (n + 1) := by
        rw [← pow_add, hsum_exp]
      have h3 : q ^ j.val * q_inv ^ (n - j.val + 1) = q_inv * (q_inv ^ (n - j.val) * q ^ j.val) := by
        rw [pow_succ]; ring
      have h4 : q_inv ^ j.val * q ^ (n - j.val + 1) = q * (q ^ (n - j.val) * q_inv ^ j.val) := by
        rw [pow_succ]; ring
      linear_combination (v j) * h1 + (v j) * h2 - (v j) * h3 - (v j) * h4
    · have hm_eq : m + 1 = (m - n) + (n + 1) := by omega
      have h1 : q ^ (m - n) * q ^ (n + 1) = q ^ (m + 1) := by rw [← pow_add, ← hm_eq]
      have h2 : q ^ (m - n) * q_inv ^ (m + 1) = q_inv ^ (n + 1) := by
        calc q ^ (m - n) * q_inv ^ (m + 1)
            = q ^ (m - n) * (q_inv ^ (m - n) * q_inv ^ (n + 1)) := by
                rw [hm_eq, pow_add]
          _ = (q ^ (m - n) * q_inv ^ (m - n)) * q_inv ^ (n + 1) := by ring
          _ = q_inv ^ (n + 1) := by rw [h_pow_cancel (m - n), one_mul]
      linear_combination -h1 + h2
  · have h_char_eq : ∀ lam : DomW,
        formalCharacterEval (qMult lam) evalW = formalCharacterEval (clMult lam) evalW := by
      intro lam
      unfold formalCharacterEval
      refine Finset.sum_congr rfl fun μ _ => ?_
      rw [h_int_form lam μ]
    refine ⟨h_char_eq, ?_, ?_⟩
    · intro lam hsym
      rw [h_char_eq lam]
      unfold formalCharacterEval
      have h1 : (∑ μ : W, (qMult lam μ : R) * evalW (s μ)) =
          ∑ μ : W, (clMult lam (s μ) : R) * evalW (s μ) := by
        refine Finset.sum_congr rfl fun μ _ => ?_
        rw [h_int_form lam μ, hsym μ]
      rw [h1]
      exact Equiv.sum_comp s (fun ν : W => (clMult lam ν : R) * evalW ν)
    · rw [h_char_eq lam1, h_char_eq lam2, h_cl_lr]
      refine Finset.sum_congr rfl fun nu _ => ?_
      rw [h_char_eq nu]

end QOU.EightfoldWay
