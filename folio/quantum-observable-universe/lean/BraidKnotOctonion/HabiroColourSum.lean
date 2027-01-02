import BraidKnotOctonion.HabiroEveryKnot
import MathlibExt.HabiroKnot.ColourSum

/-!
# The regularised colour sums of a closed braid vanish at every jet level

At the level `n` of the jet tower a strand is coloured by the tensor power `A^{⊗ 2^n}` of the Peter–Weyl algebra
`A = ⊕_N V_N ⊗ V_N^*`, and `V_N` occurs in `A` with the multiplicity `[N]`. So the trace of a closed braid is a sum over the colours
`N, M_1, …, M_m`, `m = 2^n - 1`, with the weights `[N][M_1]⋯[M_m]`, of the invariants of the channels of `V_N ⊗ V_{M_1} ⊗ ⋯ ⊗ V_{M_m}`.
The invariants are written in the cyclotomic expansion, and the sum over `N` is regularised term by term.

`habiro_transients`:
1. for a knot the expansion is Habiro's, with coefficients in `ℤ[q^{±1}]`;
2. for a component of a link, and in general, every function of the colour has one expansion;
3. every term has the regularised sum `0`, for all `M_1, …, M_m`.

So the trace has the value `0` at every level, for each component of a closed braid, and with it the transient part, the difference of the
traces at two neighbouring levels.
-/

set_option autoImplicit false

namespace QOU.Descent.HabiroTransient

open Finset LaurentPolynomial MathlibExt.HabiroKnot MathlibExt.HabiroKnot.ColourSum MathlibExt.KashaevJones
open QOU.Mass.QuantumSl2.Alg QOU.MathlibExt.Braid QOU.BraidKnot.HabiroEveryKnot QOU.HeckeTemperleyLieb.BraidedStrandAction

local notation "𝔸" => ℤ[T;T⁻¹]

variable {R : Type*} [CommRing R]

/-- Let `r` be a unit such that `2` and all `1 - r^{2m}`, `m ≠ 0`, are units; `v = r²`, `q = r⁴`.
1. For a braid whose closure is a knot there are `a_i ∈ ℤ[q^{±1}]` with `J_N = ∑_{i<N} a_i P_i(N)` at `r`, for all `N ≥ 1`.
2. For every function `J` of the colour there are unique `a_i ∈ R` with `J(N) = ∑_{i<N} a_i P_i(N)` for all `N ≥ 1`.
3. For all `i` and `M_1, …, M_m` the regularised sum over `N` of `[N]` times the sum of `[j] P_i(j)` over the channels `j` of
   `V_N ⊗ V_{M_1} ⊗ ⋯ ⊗ V_{M_m}` is `0`. -/
theorem habiro_transients (r : Rˣ) (h : Generic (r ^ 2)) :
    (∀ {n : ℕ} {b : BraidGroup n}, (∀ i j, (braidPerm n b).SameCycle i j) → ∃ a : ℕ → 𝔸, ∀ d : ℕ,
      colouredJones (d + 1) r ⟨n, b⟩ = ∑ i ∈ range (d + 1), spec (r ^ 4) (a i) * ev (r ^ 2) (d + 1 : ℕ) (P (r ^ 2) i)) ∧
    (∀ J : ℕ → R, ∃! a : ℕ → R, ∀ d : ℕ, J (d + 1) = ∑ i ∈ range (d + 1), a i * ev (r ^ 2) (d + 1 : ℕ) (P (r ^ 2) i)) ∧
    ∀ (i : ℕ) (Ms : List ℕ), reg (r ^ 2) (term (r ^ 2) i Ms) = 0 := by
  refine ⟨fun {n b} hb => ?_, h.exists_unique_expansion, h.reg_term_eq_zero⟩
  obtain ⟨a, ha, -⟩ := cyclotomic_expansion hb
  refine ⟨a, fun d => ?_⟩
  have h1 := congrArg (spec r) (ha d)
  rw [map_sum] at h1
  refine Eq.trans ?_ (h1.trans (sum_congr rfl fun i _ => ?_))
  · rfl
  rw [map_mul, spec_qT4, ev_P, map_prod]
  congr 1
  refine prod_congr rfl fun j _ => ?_
  have e : ∀ x : ℤ, ((((r ^ 2 : Rˣ) ^ (2 * x) : Rˣ)) : R) = spec r (T (4 * x)) := fun x => by
    rw [spec_T, zp, ← zpow_natCast, ← zpow_mul]; congr 2; push_cast; ring
  have e' : ∀ x : ℤ, ((((r ^ 2 : Rˣ) ^ (-(2 * x)) : Rˣ)) : R) = spec r (T (-(4 * x))) := fun x => by
    rw [← mul_neg, e, mul_neg]
  rw [e, e', e, e', map_sub, map_add, map_add]

end QOU.Descent.HabiroTransient
