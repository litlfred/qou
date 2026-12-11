import QOU.MassTheory.MTower.SuqStates
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# Mass states, downstream: each scored observable as a state applied to an object (`[CommRing R]`)

Owner, 2026-12-01 (verbatim): *"push this viewpoint as far as poisisble (up and downstream ...
catefgridcal),... Scalar masses become states on that ring: "which trace" turns into "which state",
each forced by a named structural axiom: lean prove all assertions"*. Owner rule #10604: formalise
first; only reduce fittings. Audit: `docs/audits/2026-12-01-mass-states-downstream.md`.

Pure algebraic core (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/MassStatesDownstream.lean`
with **zero** `Real`, **zero** `HasSum`, and **zero** `tsum`:

* Reused from `QOU.MassTheory.MTower.SuqStates` (F12k in the corpus, #10635): `qi`,
  `multiplicative_state_forced`, `qdim_bridge`, `classical_dim`.
* **α_EM tree** (`em_tree_cg`): `[9][10] = Σ_{j<9} [2j+2]` over any `[CommRing R]`.
* **v_weak tree** (`ew_pair_cg`, `ew_half_is_state_ratio`, `ew_half_ne_markov`):
  `[4][6] = [3] + [5] + [7] + [9]` over `[CommRing R]`; `[2]/2 = qdim V₁ / dim V₁` (`Ring.inverse`),
  differing from `1` whenever `2` and `q − 1` are units.
* **Kaon ratio core** (`kaon_core_cg`) & **C1 normalisation** (`three_strand_qdim`) over `[CommRing R]`.
* **Proton F_Bor factor** (`bor_factor_poincare`, `bor_factor_inv_bar_frobenius`) for a unit `q`.
* **Colour weights** (`colour_weight_gen` over `[CommRing R]`; `colour_weight_is_qdim_ratio`,
  `markov_level_independent`, `markov_isotypic_level`, `colour_weight_partial_sum` with units and
  `Ring.inverse`).
  The archimedean infinite-series evaluation `colour_weight_sum` (`HasSum` over `ℝ`) lives in
  `QOU/Transcendental/MassTheory/MTower/MassStatesDownstreamReal.lean`.
* **Charge** (`braid_character_generators_eq`, `braid_character_eq_writhe`): every homomorphism
  `B₃ → ℤ` is `c · writhe`.
-/

set_option autoImplicit false

namespace QOU.MTower.MassStatesDownstream

open QOU.MTower.SuqStates (qi qdim_bridge classical_dim multiplicative_state_forced)

section Ring

variable {R : Type*} [CommRing R]

lemma qi_add_two (δ : R) (n : ℕ) : qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl

/-- Explicit low values, as polynomials in `δ`. -/
lemma qi_vals (δ : R) :
    qi δ 0 = 0 ∧ qi δ 1 = 1 ∧ qi δ 2 = δ ∧ qi δ 3 = δ ^ 2 - 1 ∧ qi δ 4 = δ ^ 3 - 2 * δ ∧
    qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 ∧ qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ ∧
    qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 ∧
    qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ ∧
    qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 ∧
    qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
  have h0 : qi δ 0 = 0 := rfl
  have h1 : qi δ 1 = 1 := rfl
  have h2 : qi δ 2 = δ := by rw [qi_add_two, h1, h0]; ring
  have h3 : qi δ 3 = δ ^ 2 - 1 := by rw [qi_add_two, h2, h1]; ring
  have h4 : qi δ 4 = δ ^ 3 - 2 * δ := by rw [qi_add_two, h3, h2]; ring
  have h5 : qi δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by rw [qi_add_two, h4, h3]; ring
  have h6 : qi δ 6 = δ ^ 5 - 4 * δ ^ 3 + 3 * δ := by rw [qi_add_two, h5, h4]; ring
  have h7 : qi δ 7 = δ ^ 6 - 5 * δ ^ 4 + 6 * δ ^ 2 - 1 := by rw [qi_add_two, h6, h5]; ring
  have h8 : qi δ 8 = δ ^ 7 - 6 * δ ^ 5 + 10 * δ ^ 3 - 4 * δ := by rw [qi_add_two, h7, h6]; ring
  have h9 : qi δ 9 = δ ^ 8 - 7 * δ ^ 6 + 15 * δ ^ 4 - 10 * δ ^ 2 + 1 := by
    rw [qi_add_two, h8, h7]; ring
  have h10 : qi δ 10 = δ ^ 9 - 8 * δ ^ 7 + 21 * δ ^ 5 - 20 * δ ^ 3 + 5 * δ := by
    rw [qi_add_two, h9, h8]; ring
  exact ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩

/-! ## Clebsch–Gordan expansions of the scored tree objects -/

/-- **α_EM tree.** `[9][10] = Σ_{j<9} [2j+2]`: `qdim(V₈ ⊗ V₉) = Σ_{j<9} qdim V_{2j+1}`. -/
theorem em_tree_cg (δ : R) :
    qi δ 9 * qi δ 10 = ∑ j ∈ Finset.range 9, qi δ (2 * j + 2) := by
  obtain ⟨-, -, h2, -, h4, -, h6, -, h8, h9, h10⟩ := qi_vals δ
  have h12 : qi δ 12 = δ * qi δ 11 - qi δ 10 := rfl
  have h11 : qi δ 11 = δ * qi δ 10 - qi δ 9 := rfl
  have h14 : qi δ 14 = δ * qi δ 13 - qi δ 12 := rfl
  have h13 : qi δ 13 = δ * qi δ 12 - qi δ 11 := rfl
  have h16 : qi δ 16 = δ * qi δ 15 - qi δ 14 := rfl
  have h15 : qi δ 15 = δ * qi δ 14 - qi δ 13 := rfl
  have h18 : qi δ 18 = δ * qi δ 17 - qi δ 16 := rfl
  have h17 : qi δ 17 = δ * qi δ 16 - qi δ 15 := rfl
  simp only [Finset.sum_range_succ, Finset.sum_range_zero]
  norm_num
  rw [h18, h17, h16, h15, h14, h13, h12, h11, h10, h9, h8, h6, h4, h2]
  ring

/-- **v_weak tree, first pair.** `[4][6] = [3] + [5] + [7] + [9]`: `V₃ ⊗ V₅ = V₂ ⊕ V₄ ⊕ V₆ ⊕ V₈`. -/
theorem ew_pair_cg (δ : R) : qi δ 4 * qi δ 6 = qi δ 3 + qi δ 5 + qi δ 7 + qi δ 9 := by
  obtain ⟨-, -, -, h3, h4, h5, h6, h7, -, h9, -⟩ := qi_vals δ
  rw [h3, h4, h5, h6, h7, h9]; ring

/-- **Kaon core.** `[3][4] = [2] + [4] + [6]`: `V₂ ⊗ V₃ = V₁ ⊕ V₃ ⊕ V₅`. -/
theorem kaon_core_cg (δ : R) : qi δ 3 * qi δ 4 = qi δ 2 + qi δ 4 + qi δ 6 := by
  obtain ⟨-, -, h2, h3, h4, -, h6, -⟩ := qi_vals δ
  rw [h2, h3, h4, h6]; ring

/-- **C1 normalisation.** `[2]³ = [4] + 2[2]`: `V₁^{⊗3} = V₃ ⊕ 2 V₁`. -/
theorem three_strand_qdim (δ : R) : qi δ 2 ^ 3 = qi δ 4 + 2 * qi δ 2 := by
  obtain ⟨-, -, h2, -, h4, -⟩ := qi_vals δ
  rw [h2, h4]; ring

/-! ## Colour weights of the colour-fidelity tower -/

/-- The finite generating-function identity behind `Σ w_k`:
`(1 − δt + t²) Σ_{k<N} [k+1] t^k = 1 − [N+1] t^N + [N] t^{N+1}`. -/
theorem colour_weight_gen (δ t : R) (N : ℕ) :
    (1 - δ * t + t ^ 2) * ∑ k ∈ Finset.range N, qi δ (k + 1) * t ^ k =
      1 - qi δ (N + 1) * t ^ N + qi δ N * t ^ (N + 1) := by
  induction N with
  | zero => simp [qi]
  | succ N ih =>
    rw [Finset.sum_range_succ, mul_add, ih, show N + 1 + 1 = N + 2 from rfl, qi_add_two]
    ring

/-- Denominator-free homogeneous Chebyshev sequence `U_n(A, B)` over `[CommRing R]`
for rational `[2]_q = A / B` (`A = p² + r²`, `B = p r` when `q = p / r`):
`U_0 = 0`, `U_1 = 1`, `U_{n+2} = A · U_{n+1} − B² · U_n`. -/
def qiHomog (A B : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => A * qiHomog A B (n + 1) - B ^ 2 * qiHomog A B n

lemma qiHomog_add_two (A B : R) (n : ℕ) :
    qiHomog A B (n + 2) = A * qiHomog A B (n + 1) - B ^ 2 * qiHomog A B n := rfl

/-- **Cleared `[CommRing R]` colour-weight partial-sum identity (`qiHomog_colour_weight_cleared`):**
`B² · ∑_{k < N} U_{k+1}(A, B) · A^{N - k} = A² · (A^N − U_{N+1}(A, B)) + A · B² · U_N(A, B)`. -/
theorem qiHomog_colour_weight_cleared (A B : R) (N : ℕ) :
    B ^ 2 * (∑ k ∈ Finset.range N, qiHomog A B (k + 1) * A ^ (N - k)) =
      A ^ 2 * (A ^ N - qiHomog A B (N + 1)) + A * B ^ 2 * qiHomog A B N := by
  induction N with
  | zero => simp [qiHomog]
  | succ N ih =>
    have hsplit : ∑ k ∈ Finset.range (N + 1), qiHomog A B (k + 1) * A ^ (N + 1 - k) =
        A * (∑ k ∈ Finset.range N, qiHomog A B (k + 1) * A ^ (N - k)) +
          qiHomog A B (N + 1) * A := by
      rw [Finset.sum_range_succ, Nat.add_sub_cancel_left, pow_one, Finset.mul_sum]
      congr 1
      refine Finset.sum_congr rfl fun k hk => ?_
      rw [Finset.mem_range] at hk
      rw [show N + 1 - k = (N - k) + 1 by omega, pow_succ]
      ring
    rw [hsplit, mul_add, show N + 1 + 1 = N + 2 from rfl, qiHomog_add_two, pow_succ A N]
    linear_combination A * ih

end Ring

section Units

variable {K : Type*} [CommRing K]

private theorem inverse_eq_of_mul_eq_one' {x y : K} (h : x * y = 1) : Ring.inverse x = y := by
  have hx : IsUnit x := IsUnit.of_mul_eq_one (a := x) y h
  calc Ring.inverse x = Ring.inverse x * (x * y) := by rw [h, mul_one]
    _ = y := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hx, one_mul]

/-- **Colour weight = Markov state of `P_k`.** `w_k = [k+1]/[2]^k = qdim V_k / qdim(V₁)^k`
(`q` a unit, `q − q⁻¹` a unit; inverses as `Ring.inverse`). -/
theorem colour_weight_is_qdim_ratio (q : Kˣ) (hd : IsUnit ((q : K) - ↑q⁻¹)) (k : ℕ) :
    qi ((q : K) + ↑q⁻¹) (k + 1) * Ring.inverse (qi ((q : K) + ↑q⁻¹) 2 ^ k) =
      ((q : K) ^ (k + 1) - (↑q⁻¹ : K) ^ (k + 1)) * Ring.inverse ((q : K) - ↑q⁻¹) *
        Ring.inverse (((q : K) + ↑q⁻¹) ^ k) := by
  rw [qdim_bridge q hd (k + 1), (qi_vals ((q : K) + ↑q⁻¹)).2.2.1]

/-- **Level independence.** The normalised Markov value of `P_k ⊗ 1` (one more strand) equals that
of `P_k`: `qdim(V_k) δ / δ^{k+1} = qdim(V_k)/δ^k` (`δ` a unit). -/
theorem markov_level_independent (δ x : K) (hδ : IsUnit δ) (k : ℕ) :
    x * δ * Ring.inverse (δ ^ (k + 1)) = x * Ring.inverse (δ ^ k) := by
  have e : δ * Ring.inverse δ = 1 := Ring.mul_inverse_cancel _ hδ
  rw [pow_succ, Ring.mul_inverse_rev]
  linear_combination x * Ring.inverse (δ ^ k) * e

/-- **Realisation level matters for an isotypic copy.** A minimal idempotent of the `V_k` block in
`TL_{k+2j}` has normalised Markov value `qdim V_k / δ^{k+2j}`, i.e. `w_k / δ^{2j}`. So `w_k` is the
Markov state evaluated at the first appearance `j = 0` (the ruled one-row choice). Holds for every
`δ` with inverses as `Ring.inverse`. -/
theorem markov_isotypic_level (δ x : K) (k j : ℕ) :
    x * Ring.inverse (δ ^ (k + 2 * j)) =
      x * Ring.inverse (δ ^ k) * Ring.inverse ((δ ^ 2) ^ j) := by
  rw [pow_add, pow_mul, Ring.mul_inverse_rev]; ring

/-- **Finite partial sum of the colour weights.**
`Σ_{k<N} [k+1]/δ^k = δ² (1 − [N+1]/δ^N + [N]/δ^{N+1})` (`δ` a unit). -/
theorem colour_weight_partial_sum (δ : K) (hδ : IsUnit δ) (N : ℕ) :
    ∑ k ∈ Finset.range N, qi δ (k + 1) * Ring.inverse (δ ^ k) =
      δ ^ 2 * (1 - qi δ (N + 1) * Ring.inverse (δ ^ N) +
        qi δ N * Ring.inverse (δ ^ (N + 1))) := by
  have e : δ * Ring.inverse δ = 1 := Ring.mul_inverse_cancel _ hδ
  simp only [← Ring.inverse_pow]
  have g := colour_weight_gen δ (Ring.inverse δ) N
  generalize Ring.inverse δ = t at *
  generalize ∑ k ∈ Finset.range N, qi δ (k + 1) * t ^ k = S at *
  linear_combination δ ^ 2 * g + S * (δ ^ 2 - δ * t - 1) * e

/-- Bridge between homogeneous `qiHomog A B (k + 1)` and `B^k · qi (A B⁻¹) (k + 1)` (`B` a unit). -/
theorem qiHomog_eq_pow_mul_qi (A B : K) (hB : IsUnit B) :
    ∀ k : ℕ, qiHomog A B (k + 1) = B ^ k * qi (A * Ring.inverse B) (k + 1)
  | 0 => by simp [qiHomog, qi]
  | 1 => by
      have e : B * Ring.inverse B = 1 := Ring.mul_inverse_cancel _ hB
      simp only [qiHomog, pow_one, (qi_vals (A * Ring.inverse B)).2.2.1]
      linear_combination (-A) * e
  | k + 2 => by
      have e : B * Ring.inverse B = 1 := Ring.mul_inverse_cancel _ hB
      have ih1 := qiHomog_eq_pow_mul_qi A B hB (k + 1)
      have ih0 := qiHomog_eq_pow_mul_qi A B hB k
      rw [show k + 2 + 1 = (k + 1) + 2 from rfl, qiHomog_add_two, qi_add_two, ih1, ih0]
      rw [pow_succ B (k + 1)]
      linear_combination (-A * B ^ (k + 1) * qi (A * Ring.inverse B) (k + 1 + 1)) * e

/-- Exact rational evaluation of `∑_{k < N} qi(A B⁻¹, k+1) / (A B⁻¹)^k` from `qiHomog`
(`A`, `B` units). -/
theorem colour_weight_partial_sum_homog (A B : K) (hA : IsUnit A) (hB : IsUnit B) (N : ℕ) :
    ∑ k ∈ Finset.range N,
        qi (A * Ring.inverse B) (k + 1) * Ring.inverse ((A * Ring.inverse B) ^ k) =
      (A ^ 2 * (A ^ N - qiHomog A B (N + 1)) + A * B ^ 2 * qiHomog A B N) *
        Ring.inverse (B ^ 2 * A ^ N) := by
  have hcle := qiHomog_colour_weight_cleared A B N
  have eA : A * Ring.inverse A = 1 := Ring.mul_inverse_cancel _ hA
  have eB : B * Ring.inverse B = 1 := Ring.mul_inverse_cancel _ hB
  have hD : IsUnit (B ^ 2 * A ^ N) := (hB.pow 2).mul (hA.pow N)
  have hterm : ∀ k ∈ Finset.range N,
      qi (A * Ring.inverse B) (k + 1) * Ring.inverse ((A * Ring.inverse B) ^ k) *
          (B ^ 2 * A ^ N) =
        B ^ 2 * (qiHomog A B (k + 1) * A ^ (N - k)) := by
    intro k hk
    rw [Finset.mem_range] at hk
    have hinv : Ring.inverse ((A * Ring.inverse B) ^ k) = Ring.inverse A ^ k * B ^ k := by
      apply inverse_eq_of_mul_eq_one'
      rw [← mul_pow, ← mul_pow]
      rw [show A * Ring.inverse B * (Ring.inverse A * B) = (A * Ring.inverse A) * (B * Ring.inverse B)
        by ring, eA, eB, one_mul, one_pow]
    have hAk : (Ring.inverse A) ^ k * A ^ k = 1 := by
      rw [← mul_pow, mul_comm, eA, one_pow]
    rw [hinv, qiHomog_eq_pow_mul_qi A B hB k,
      show A ^ N = A ^ k * A ^ (N - k) by rw [← pow_add]; congr 1; omega]
    linear_combination qi (A * Ring.inverse B) (k + 1) * B ^ k * B ^ 2 * A ^ (N - k) * hAk
  have hsum : (∑ k ∈ Finset.range N,
        qi (A * Ring.inverse B) (k + 1) * Ring.inverse ((A * Ring.inverse B) ^ k)) *
          (B ^ 2 * A ^ N) =
      A ^ 2 * (A ^ N - qiHomog A B (N + 1)) + A * B ^ 2 * qiHomog A B N := by
    rw [← hcle, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl hterm
  rw [← hsum, mul_assoc, Ring.mul_inverse_cancel _ hD, mul_one]

/-- **Proton factor.** `[3]_q!/q³ = P_{S₃}(q⁻²)`, `P_{S₃}(x) = 1 + 2x + 2x² + x³` (`q` a unit). -/
theorem bor_factor_poincare (q : Kˣ) :
    qi ((q : K) + ↑q⁻¹) 1 * qi ((q : K) + ↑q⁻¹) 2 * qi ((q : K) + ↑q⁻¹) 3 *
        Ring.inverse ((q : K) ^ 3) =
      1 + 2 * (↑q⁻¹ : K) ^ 2 + 2 * ((↑q⁻¹ : K) ^ 2) ^ 2 + ((↑q⁻¹ : K) ^ 2) ^ 3 := by
  have e : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hi : Ring.inverse ((q : K) ^ 3) = (↑q⁻¹ : K) ^ 3 := by
    apply inverse_eq_of_mul_eq_one'; rw [← mul_pow, e, one_pow]
  obtain ⟨-, h1, h2, h3, -⟩ := qi_vals ((q : K) + ↑q⁻¹)
  rw [h1, h2, h3, hi]
  generalize (↑q⁻¹ : K) = t at *
  · linear_combination ((q : K)^2*t^2 + 3*(q : K)*t^3 + (q : K)*t + 3*t^4 + 2*t^2 + 1) * e

/-- **Proton factor as a state.** `[3]_q!/q³ · τ̄₀(e₊) = 1`, with
`τ̄₀(e₊) = ((1 + q⁻²)(1 + q⁻² + q⁻⁴))⁻¹` the Frobenius value of the `S₃` symmetriser at `q⁻¹`
(both factors units). -/
theorem bor_factor_inv_bar_frobenius (q : Kˣ) (h2 : IsUnit (1 + (↑q⁻¹ : K) ^ 2))
    (h3 : IsUnit (1 + (↑q⁻¹ : K) ^ 2 + (↑q⁻¹ : K) ^ 4)) :
    qi ((q : K) + ↑q⁻¹) 1 * qi ((q : K) + ↑q⁻¹) 2 * qi ((q : K) + ↑q⁻¹) 3 *
        Ring.inverse ((q : K) ^ 3) *
      Ring.inverse ((1 + (↑q⁻¹ : K) ^ 2) * (1 + (↑q⁻¹ : K) ^ 2 + (↑q⁻¹ : K) ^ 4)) = 1 := by
  rw [bor_factor_poincare q]
  have e : (1 : K) + 2 * (↑q⁻¹ : K) ^ 2 + 2 * ((↑q⁻¹ : K) ^ 2) ^ 2 + ((↑q⁻¹ : K) ^ 2) ^ 3 =
      (1 + (↑q⁻¹ : K) ^ 2) * (1 + (↑q⁻¹ : K) ^ 2 + (↑q⁻¹ : K) ^ 4) := by ring
  rw [e, Ring.mul_inverse_cancel _ (h2.mul h3)]

/-! ## The v_weak `[2]/2`: two states on `V₁` -/

/-- `[2]/2 = qdim V₁ / dim V₁`: the pivotal state over the classical state on `V₁`
(inverses as `Ring.inverse`). -/
theorem ew_half_is_state_ratio (q : Kˣ) :
    ((q : K) + ↑q⁻¹) * Ring.inverse 2 =
      qi ((q : K) + ↑q⁻¹) 2 * Ring.inverse (qi (2 : K) 2) := by
  rw [(qi_vals ((q : K) + ↑q⁻¹)).2.2.1, (qi_vals (2 : K)).2.2.1]

/-- The classical normalisation `[2]/2` differs from the Markov normalisation `1` whenever `2` and
`q − 1` are units in a nontrivial commutative ring (over a field of characteristic zero:
`q ≠ 0, q ≠ 1`; no ordering required). -/
theorem ew_half_ne_markov [Nontrivial K] (q : Kˣ) (h2 : IsUnit (2 : K))
    (h1 : IsUnit ((q : K) - 1)) :
    ((q : K) + ↑q⁻¹) * Ring.inverse 2 ≠ 1 := by
  intro h
  have e2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have hqinv : (q : K) * ↑q⁻¹ = 1 := q.mul_inv
  have hsq : ((q : K) - 1) ^ 2 = 0 := by
    linear_combination 2 * (q : K) * h - hqinv - (q : K) * ((q : K) + ↑q⁻¹) * e2
  have hu : IsUnit (((q : K) - 1) ^ 2) := h1.pow 2
  rw [hsq] at hu
  exact not_isUnit_zero hu

end Units

/-! ## Charge: the additive state on `B₃` is forced up to scale -/

/-- The braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂` as a relator in the free group on two letters. -/
def braidRel : FreeGroup (Fin 2) :=
  FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
    (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹

/-- `B₃ = ⟨σ₁, σ₂ | σ₁σ₂σ₁ = σ₂σ₁σ₂⟩`. -/
abbrev B3 := PresentedGroup ({braidRel} : Set (FreeGroup (Fin 2)))

/-- The writhe `B₃ → ℤ`, `σᵢ ↦ 1`. -/
def writhe : B3 →* Multiplicative ℤ :=
  PresentedGroup.toGroup (f := fun _ => Multiplicative.ofAdd (1 : ℤ)) (by
    intro r hr
    rw [Set.mem_singleton_iff] at hr
    subst hr
    simp only [braidRel, map_mul, map_inv, FreeGroup.lift_apply_of]
    apply Multiplicative.toAdd.injective
    norm_num)

/-- Every character of a group presented with the braid relator takes the same value on both
generators (they are conjugate). -/
theorem character_generators_eq {S : Set (FreeGroup (Fin 2))}
    (hS : FreeGroup.of 0 * FreeGroup.of 1 * FreeGroup.of 0 *
      (FreeGroup.of 1 * FreeGroup.of 0 * FreeGroup.of 1)⁻¹ ∈ S)
    (f : PresentedGroup S →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) := by
  have h := congrArg (fun x => Multiplicative.toAdd (f x)) (PresentedGroup.one_of_mem hS)
  simp only [map_mul, map_inv, map_one, toAdd_mul, toAdd_inv, toAdd_one] at h
  have e0 : PresentedGroup.mk S (FreeGroup.of 0) = PresentedGroup.of 0 := rfl
  have e1 : PresentedGroup.mk S (FreeGroup.of 1) = PresentedGroup.of 1 := rfl
  rw [e0, e1] at h
  apply Multiplicative.toAdd.injective
  linarith

/-- On `B₃`: both generators have the same character value. -/
theorem braid_character_generators_eq (f : B3 →* Multiplicative ℤ) :
    f (PresentedGroup.of 0) = f (PresentedGroup.of 1) :=
  character_generators_eq (S := ({braidRel} : Set (FreeGroup (Fin 2)))) (Set.mem_singleton _) f

/-- **Charge state forced up to scale.** Every character `f : B₃ → ℤ` is `c · writhe`, with
`c = f(σ₁)`. -/
theorem braid_character_eq_writhe (f : B3 →* Multiplicative ℤ) (g : B3) :
    Multiplicative.toAdd (f g) =
      Multiplicative.toAdd (f (PresentedGroup.of 0)) * Multiplicative.toAdd (writhe g) := by
  set c := Multiplicative.toAdd (f (PresentedGroup.of 0))
  have hf : f = (zpowGroupHom c).comp writhe := by
    apply PresentedGroup.ext
    intro x
    simp only [MonoidHom.comp_apply, writhe, PresentedGroup.toGroup.of, zpowGroupHom_apply]
    have hx : f (PresentedGroup.of x) = f (PresentedGroup.of 0) := by
      fin_cases x
      · rfl
      · exact (braid_character_generators_eq f).symm
    rw [hx, ← ofAdd_zsmul, smul_eq_mul, mul_one]
    rfl
  rw [hf]
  simp only [MonoidHom.comp_apply, zpowGroupHom_apply, toAdd_zpow, smul_eq_mul]

end QOU.MTower.MassStatesDownstream
