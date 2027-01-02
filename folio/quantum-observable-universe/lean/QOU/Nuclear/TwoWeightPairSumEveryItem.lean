import QOU.Nuclear.NucleonPairSums

/-!
# The pair sum of a two-weight nucleon force, on states

`prop:two-weight-pair-sum-casimir`. A state of `n` nucleons is a function of the `n` spins, the `n`
isospins and further variables, with values in a commutative ring in which `4` is a unit. For a pair
let `s` and `t` exchange the two spins and the two isospins. The projections on spin and isospin
`(1, 0)` and `(0, 1)` are `Π₁₀ = (1 + s)(1 - t)/4` and `Π₀₁ = (1 - s)(1 + t)/4`. The force is
`V = w₁₀ Π₁₀ + w₀₁ Π₀₁`. `two_weight_pair_sum_every_item` computes the sum of `V` over all pairs on
each state with definite total spin, total isospin and pair-exchange sum, with Dirac's exchange
identity (`four_smul_sum_spinEx`) as the only input.
-/

namespace QOU.Nuclear.TwoWeightPairSum

open Finset Equiv QOU.Nuclear.NucleonPairSums

variable {n : ℕ} {R X : Type*} [CommRing R]

/-- The projection of a pair on spin `1`, isospin `0`; `f` is the inverse of `4`. -/
def proj10 (f : R) (p : Fin n × Fin n) (ψ : State n (X → R)) : State n (X → R) :=
  f • (ψ + spinEx p ψ - isoEx p ψ - spinEx p (isoEx p ψ))

/-- The projection of a pair on spin `0`, isospin `1`; `f` is the inverse of `4`. -/
def proj01 (f : R) (p : Fin n × Fin n) (ψ : State n (X → R)) : State n (X → R) :=
  f • (ψ - spinEx p ψ + isoEx p ψ - spinEx p (isoEx p ψ))

/-- The two-weight force of a pair. -/
def force (f w10 w01 : R) (p : Fin n × Fin n) (ψ : State n (X → R)) : State n (X → R) :=
  w10 • proj10 f p ψ + w01 • proj01 f p ψ

theorem comp_swap_swap (p : Fin n × Fin n) (x : Fin n → Bool) :
    (x ∘ swap p.1 p.2) ∘ swap p.1 p.2 = x := by
  funext k; simp

/-- **The two projections.** The range of `Π₁₀` consists of the states that are unchanged by the
exchange of the two spins and change sign under the exchange of the two isospins; for `Π₀₁` the
signs are exchanged. Both are idempotent and their products are `0`. -/
theorem proj_spec {f : R} (hf : 4 * f = 1) (p : Fin n × Fin n) (ψ : State n (X → R)) :
    (spinEx p (proj10 f p ψ) = proj10 f p ψ ∧ isoEx p (proj10 f p ψ) = -proj10 f p ψ) ∧
    (spinEx p (proj01 f p ψ) = -proj01 f p ψ ∧ isoEx p (proj01 f p ψ) = proj01 f p ψ) ∧
    (spinEx p ψ = ψ → isoEx p ψ = -ψ → proj10 f p ψ = ψ ∧ proj01 f p ψ = 0) ∧
    (spinEx p ψ = -ψ → isoEx p ψ = ψ → proj10 f p ψ = 0 ∧ proj01 f p ψ = ψ) := by
  have h4 : ∀ a : R, f * (a + a + a + a) = a := fun a => by linear_combination a * hf
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, fun hs ht => ?_, fun hs ht => ?_⟩
  · funext x y z
    simp only [proj10, spinEx, isoEx, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, smul_eq_mul,
      comp_swap_swap]
    ring
  · funext x y z
    simp only [proj10, spinEx, isoEx, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
      smul_eq_mul, comp_swap_swap]
    ring
  · funext x y z
    simp only [proj01, spinEx, isoEx, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
      smul_eq_mul, comp_swap_swap]
    ring
  · funext x y z
    simp only [proj01, spinEx, isoEx, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, smul_eq_mul,
      comp_swap_swap]
    ring
  · have hst : spinEx p (-ψ) = -ψ := by
      funext x y z
      exact congrArg (fun a => -a) (congrFun (congrFun (congrFun hs x) y) z)
    constructor <;> funext x y z
    · simp only [proj10, hst, hs, ht, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
        smul_eq_mul]
      linear_combination h4 (ψ x y z)
    · simp only [proj01, hst, hs, ht, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
        smul_eq_mul, Pi.zero_apply]
      ring
  · constructor <;> funext x y z
    · simp only [proj10, hs, ht, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
        smul_eq_mul, Pi.zero_apply]
      ring
    · simp only [proj01, hs, ht, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.neg_apply,
        smul_eq_mul]
      linear_combination h4 (ψ x y z)

/-- **`prop:two-weight-pair-sum-casimir`, every item.** Let `4f = 1` in `R`. The operators `Π₁₀` and
`Π₀₁` are the projections on spin and isospin `(1, 0)` and `(0, 1)` of a pair (first clause). Let
`ψ` be a state of `n` nucleons with `4S² ψ = S2 ψ` and `4T² ψ = T2 ψ` (so `S2 = 4S(S+1)` and
`T2 = 4T(T+1)`) on which the sum over all pairs of the spin–isospin exchanges acts by `x`, and put
`C4 = 16n - n² + 8x`. Then the sum of the force over all pairs acts by a number `σ` with
`32σ = (w₁₀ + w₀₁)(3n² + 12n - C4) + 2(w₁₀ - w₀₁)(S2 - T2)`. If `S2 = 4s` and `T2 = 4t`, the last
term is `8(w₁₀ - w₀₁)(s - t)`. -/
theorem two_weight_pair_sum_every_item {f : R} (hf : 4 * f = 1) (w10 w01 : R) :
    (∀ (p : Fin n × Fin n) (ψ : State n (X → R)),
      (spinEx p (proj10 f p ψ) = proj10 f p ψ ∧ isoEx p (proj10 f p ψ) = -proj10 f p ψ) ∧
      (spinEx p (proj01 f p ψ) = -proj01 f p ψ ∧ isoEx p (proj01 f p ψ) = proj01 f p ψ) ∧
      (spinEx p ψ = ψ → isoEx p ψ = -ψ → proj10 f p ψ = ψ ∧ proj01 f p ψ = 0) ∧
      (spinEx p ψ = -ψ → isoEx p ψ = ψ → proj10 f p ψ = 0 ∧ proj01 f p ψ = ψ)) ∧
    ∀ (ψ : State n (X → R)) (S2 T2 x C4 : R), IsLevel S2 T2 x ψ →
      C4 = 16 * n - (n : R) ^ 2 + 8 * x →
      ∃ σ : R, ∑ p ∈ pairs n, force f w10 w01 p ψ = σ • ψ ∧
        32 * σ = (w10 + w01) * (3 * (n : R) ^ 2 + 12 * n - C4) + 2 * (w10 - w01) * (S2 - T2) ∧
        ∀ s t : R, S2 = 4 * s → T2 = 4 * t →
          32 * σ = (w10 + w01) * (3 * (n : R) ^ 2 + 12 * n - C4) + 8 * (w10 - w01) * (s - t) := by
  refine ⟨proj_spec hf, fun ψ S2 T2 x C4 h hC => ?_⟩
  have hc : (2 : R) * (#(pairs n) : R) = n * n - n := by
    exact_mod_cast congrArg (Int.cast (R := R)) (card_pairs n)
  have k4 : ∀ χ : State n (X → R), (4 : ℤ) • χ = (4 : R) • χ := fun χ => by
    rw [← Int.cast_smul_eq_zsmul R]; norm_num
  have kA : ((n : ℤ) * (n - 4)) • ψ = ((n : R) * (n - 4)) • ψ := by
    rw [← Int.cast_smul_eq_zsmul R]; push_cast; rfl
  have inv4 : ∀ χ : State n (X → R), f • (4 : R) • χ = χ := fun χ => by
    rw [smul_smul, mul_comm, hf, one_smul]
  have eS : ∑ p ∈ pairs n, spinEx p ψ = (f * (S2 + n * (n - 4))) • ψ := by
    have e := four_smul_sum_spinEx ψ
    rw [k4, h.spin, kA, ← add_smul] at e
    rw [← inv4 (∑ p ∈ pairs n, spinEx p ψ), e, smul_smul]
  have eT : ∑ p ∈ pairs n, isoEx p ψ = (f * (T2 + n * (n - 4))) • ψ := by
    have e := four_smul_sum_isoEx ψ
    rw [k4, h.iso, kA, ← add_smul] at e
    rw [← inv4 (∑ p ∈ pairs n, isoEx p ψ), e, smul_smul]
  have eF : ∀ p : Fin n × Fin n, force f w10 w01 p ψ =
      (f * (w10 + w01)) • (ψ - spinEx p (isoEx p ψ)) +
        (f * (w10 - w01)) • (spinEx p ψ - isoEx p ψ) := by
    intro p
    funext a b z
    simp only [force, proj10, proj01, Pi.smul_apply, Pi.sub_apply, Pi.add_apply, smul_eq_mul]
    ring
  have h32 : 32 * (f * (w10 + w01) * ((#(pairs n) : R) - x)
        + f * (w10 - w01) * (f * (S2 + n * (n - 4)) - f * (T2 + n * (n - 4))))
      = (w10 + w01) * (3 * (n : R) ^ 2 + 12 * n - C4) + 2 * (w10 - w01) * (S2 - T2) := by
    rw [hC]
    linear_combination (8 * (w10 + w01) * ((#(pairs n) : R) - x)
      + 2 * (w10 - w01) * (S2 - T2) * (4 * f + 1)) * hf + 4 * (w10 + w01) * hc
  refine ⟨_, ?_, h32, fun s t hs ht => ?_⟩
  · rw [sum_congr rfl fun p _ => eF p, sum_add_distrib, ← smul_sum, ← smul_sum, sum_sub_distrib,
      sum_sub_distrib, h.shape, eS, eT, sum_const, ← Nat.cast_smul_eq_nsmul R, ← sub_smul,
      ← sub_smul, smul_smul, smul_smul, ← add_smul]
  · rw [h32, hs, ht]; ring

end QOU.Nuclear.TwoWeightPairSum
