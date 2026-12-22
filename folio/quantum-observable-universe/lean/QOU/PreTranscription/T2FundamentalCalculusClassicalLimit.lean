import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Order.BigOperators.Group.List

set_option autoImplicit false

/-!
# N28 pulled back to the first-order calculus: the classical-limit selections

Heckenberger–Schmüdgen (q-alg/9707032, J. reine angew. Math. 502 (1998); main theorem and its irreducibility corollary): for transcendental `q`,
every irreducible finite-dimensional bicovariant first-order calculus on `O(SL_q(2))` is
`Γ_ζ(v)` for an irreducible corepresentation `v` and `ζ² = 1`, of dimension `(dim v)²`; its
quantum Lie algebra is spanned by `X_ij = ε_ζ · l_ij − δ_ij ε` with `l = S(L⁻) L⁺`.

This file proves, ring-first (no field, no matrix type, no `ℝ`), the three algebraic facts that
select the fundamental, untwisted calculus `Γ_1(u)` (Woronowicz's 4D calculus) by its
classical limit:

* `hecke_monodromy_sub_one`: if the braiding `b` obeys the Hecke relation
  `b² = (q − q⁻¹) b + 1`, then `b² − 1 = (q − q⁻¹) b`. On the fundamental corepresentation the
  functionals `X_ij` of `Γ_1(u)` evaluate through the monodromy `b²`, so they all vanish to first
  order in `ħ` (they are divisible by `q − q⁻¹`): `Γ_1(u)` deforms a classical calculus.
* `twisted_no_classical_limit`: for `ζ = −1` the twist `ε_{−1}(u) = −1` gives, at the classical
  point where the monodromy is `1`, the value `−1 − 1 = −2`, a unit whenever `2` is. So
  `Γ_{−1}(v)` has no classical limit: the classical-limit requirement forces `ζ = 1`.
* `leading_trace_zero`, `leading_rank_three`: at first order the four functionals are the
  matrix entries of the split Casimir `P − ½·1` on `V ⊗ V`. Their trace vanishes identically,
  and the three others are linearly independent. So the four-dimensional calculus is the
  three classical directions (`sl₂`) plus one direction that appears only at second order
  (the trace, i.e. the inner form `θ = Σ θ_ii`).
-/

namespace QOU.PreTranscription.T2FundamentalCalculusClassicalLimit

variable {R : Type*} [CommRing R]

theorem hecke_monodromy_sub_one (q qi b : R) (h : b ^ 2 = (q - qi) * b + 1) :
    b ^ 2 - 1 = (q - qi) * b := by
  linear_combination h

/-- The `ζ`-twisted functional on the fundamental matrix coefficient, at a point where the
monodromy has become the identity: `ε_ζ(u) · 1 − 1`. -/
def twistedAtClassical (ζ : R) : R := ζ * 1 - 1

theorem untwisted_vanishes : twistedAtClassical (1 : R) = 0 := by
  simp [twistedAtClassical]

theorem twisted_no_classical_limit (h2 : IsUnit (2 : R)) :
    IsUnit (twistedAtClassical (-1 : R)) := by
  have : twistedAtClassical (-1 : R) = -2 := by simp [twistedAtClassical]; ring
  rw [this]; exact h2.neg

/-- Leading-order functional `X_ij` on the matrix coefficient `u^k_l`: the split Casimir
`P − ½·1` of `gl₂ → sl₂`, with `half` a chosen inverse of `2`. Entry `(i j) (k l)` is
`δ_il δ_kj − half · δ_ij δ_kl`. -/
def lead (half : R) (i j k l : Fin 2) : R :=
  (if i = l ∧ k = j then 1 else 0) - half * (if i = j ∧ k = l then 1 else 0)

theorem leading_trace_zero (half : R) (h : 2 * half = 1) (k l : Fin 2) :
    ∑ i : Fin 2, lead half i i k l = 0 := by
  rw [Fin.sum_univ_two]
  fin_cases k <;> fin_cases l <;> simp [lead] <;>
    linear_combination (-1 : R) * h

/-- The three leading functionals `X_01`, `X_10`, `X_00` are linearly independent. -/
theorem leading_rank_three (half : R) (a b c : R)
    (hz : ∀ k l : Fin 2, a * lead half 0 1 k l + b * lead half 1 0 k l + c * lead half 0 0 k l = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  have h01 := hz 1 0
  have h10 := hz 0 1
  have h00 := hz 0 0
  have h11 := hz 1 1
  simp [lead] at h01 h10 h00 h11
  refine ⟨?_, ?_, ?_⟩
  · simpa using h01
  · simpa using h10
  · linear_combination h00 + h11

/-- Dimensions of bicovariant calculi with a classical limit are sums `Σ kᵢ²` with every
`kᵢ ≥ 2` (Heckenberger–Schmüdgen with `ζ = 1`, `v ≠ 1`). A single summand is at least `4`,
so no such calculus has dimension `1`, `2` or `3`: Woronowicz's three-dimensional calculus
cannot be bicovariant, and the minimal bicovariant one has the four directions
`dim (V ⊗ V*) = 2²`. -/
theorem classical_summand_ge_four (k : ℕ) (hk : 2 ≤ k) : 4 ≤ k ^ 2 := by
  nlinarith

theorem sum_classical_ne_three (ks : List ℕ) (hks : ∀ k ∈ ks, 2 ≤ k) :
    (ks.map (· ^ 2)).sum ≠ 3 := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
      intro h
      have hk : 4 ≤ k ^ 2 := classical_summand_ge_four k (hks k (by simp))
      simp at h
      omega

end QOU.PreTranscription.T2FundamentalCalculusClassicalLimit
