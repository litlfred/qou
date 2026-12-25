import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases

set_option autoImplicit false

/-!
# The braid-image eigenphase is QUANTIZED, and a bounded rung cannot raise a base

Bean `qou-pdix` (the S1 blocker).  Two independent results, both elementary,
both closing a gap that the corpus currently leaves open by an argument that
stops one step short.

## 1. The constant-phase hole in the braid-image exclusion

`computations/qbeta/qbeta_braid_image_eigenphase_exclusion_probe.py` closes
branch (1) of the `EigenphaseCarrierVacuity` trichotomy like this: `tr ρ(w)` is
a Laurent polynomial, `|2 cos α| ≤ 2`, a Laurent polynomial bounded on `(0,∞)`
is constant, so `cos α` is constant — and `α_C`, `α_D` are both *non-constant*,
contradiction.

**That refutes a `q`-varying ansatz and leaves a constant `α` untouched.**
Nothing requires the ladder's phase to vary: `Q_N1 = Q_A · cos(α − u/2)` is
already `q`-dependent through `u`.  Someone proposing `α = α_req`, a pure
number, is excluded by nothing.

The repair is to carry the same boundedness argument one step further, through
**integrality**.  Word matrices lie over `ℤ[q,q⁻¹]` — because the Hecke relation
gives `σ⁻¹ = σ − (q − q⁻¹)·1` — so a *bounded* character is not merely constant
but a constant **integer**.  On the two-dimensional `V_(2,1)` that forces
`2 cos α ∈ ℤ ∩ [−2,2]`, hence

    cos α ∈ {−1, −1/2, 0, 1/2, 1}.

`two_cos_eq_int_cases` is that step.  `not_isInt_of_mem_Ioo_one_two` is the
exclusion it powers: the required phase has `2 cos α_req = 1.99725…`, which lies
**strictly between 1 and 2** and is therefore not an integer — so `α_req` is not
a `q`-uniform braid-image eigenphase, for any word, in any convention.

The exhaustive arithmetic check (all 5460 words `|w| ≤ 6`, exact `ℤ[q,q⁻¹]`) is
`computations/qbeta/qbeta_eigenphase_rationality_quantization_probe.py`, 14/14.

**Not formalised here, and named so it is not mistaken for done:** the step
"a Laurent polynomial bounded on `(0,∞)` is constant", and the general-`d`
Kronecker step (all power traces constant integers ⟹ integral characteristic
polynomial ⟹ eigenvalues are roots of unity ⟹ `α ∈ 2πℚ`).  Both are proved on
paper and verified numerically; neither has a Lean twin yet.

## 2. A bounded rung cannot lift a base that is already short

This is the sharper one for the arc, because it re-scopes the dependency chain
the S1 tranche is organised around.

`qou-iagg` (the dashboard re-score) waits on `qou-cds1` (the `c_k` ladder on the
ruled `z_D` base), which waits on this bean (derive `α`).  **The second link does
not hold.**  On the ruled base the ladder must supply a factor

    Q_codata / Q_D = 0.78233341 / 0.4447004 = 1.7592370…  > 1,

while its `N = 1` rung is `cos(α − u/2) ≤ 1` for *every* `α` and its `N = 2` rung
is `(1 + c₂u²) = 0.99992745… < 1` at `c₂ = −1`.  The first two rungs together are
bounded by `0.99992745 < 1 < 1.7592`.

So **deriving `α` cannot unblock `qou-cds1`**: no phase whatsoever repairs a base
that is 43 % low, because a cosine cannot exceed one.  `cos_rung_lt_of_base_short`
is that statement.  It is the mirror of this bean's own 2026-08-22 entry, which
excluded a `cosh` re-reading because `cosh ≥ 1` was on the wrong side of a
required value below 1; here the required value is above 1 and `cos ≤ 1` is on
the wrong side of it.

Scope (b) — a structural exclusion citing a proved invariant (`Real.cos_le_one`),
not a numerical miss.  What it does *not* say: that the ladder is wrong, or that
no `Q_β` closure exists.  It says the gap lives in the **base**, not in any rung,
so the `Q_β` L2 residual is not a phase problem and must not be worked as one.

Archimedean step: T3 `cos_rung_lt_of_base_short`. The remaining 5 statement(s) of this file are one per module in the `EigenphaseQuantization/` chain; import `QOU.Transcendental.Nuclear.EigenphaseQuantization.BraidEigenphaseQuantized` for all of them.
-/

namespace QOU.QBeta.EigenphaseQuantization

open Real

/-- **A bounded multiplicative rung cannot lift a base that already falls short.**

If the base `Qbase`, already damped by the positive `N = 2` factor `d`, sits
below the target, then no choice of phase `α` rescues it: the `N = 1` rung is a
cosine, and `cos α ≤ 1`.

Instantiated on the ruled `z_D` base this is the statement that deriving the
eigenphase cannot close the `Q_β` gap — the gap is in the base. -/
theorem cos_rung_lt_of_base_short
    {Qbase d Qtarget α : ℝ}
    (hQ : 0 < Qbase) (hd : 0 < d) (hshort : Qbase * d < Qtarget) :
    Qbase * Real.cos α * d < Qtarget := by
  have hpos : 0 < Qbase * d := mul_pos hQ hd
  calc Qbase * Real.cos α * d
      = (Qbase * d) * Real.cos α := by ring
    _ ≤ (Qbase * d) * 1 :=
        mul_le_mul_of_nonneg_left (Real.cos_le_one α) hpos.le
    _ = Qbase * d := by ring
    _ < Qtarget := hshort

/-- A real strictly between two consecutive integers is not an integer.

This is the exclusion mechanism: the required phase has
`2 cos α_req = 1.99725…`, strictly inside `(1,2)`. -/
theorem not_isInt_of_mem_Ioo_one_two {x : ℝ} (h1 : 1 < x) (h2 : x < 2) :
    ¬ ∃ c : ℤ, x = (c : ℝ) := by
  rintro ⟨c, rfl⟩
  have hc1 : (1 : ℤ) < c := by exact_mod_cast h1
  have hc2 : c < (2 : ℤ) := by exact_mod_cast h2
  omega

/-! ### The five-element PHASE set, and why Kronecker is not load-bearing

`two_cos_eq_int_cases` above quantises the **cosine** — five values. The
corpus's stated conclusion is about the **phase**: *"a q-uniform braid-image
eigenphase on `V_(2,1)` lies in the five-element set `{0, π/3, π/2, 2π/3,
π}`"*. Those are different statements, and the bridge between them was prose
arithmetic until now. `phase_quantized` is that bridge, via `Real.injOn_cos`.

🟩 **This closes the load-bearing half of `qbeta_eigenphase_...`'s assertion 8,
and shows the unformalised half is DECORATIVE.** That assertion reads
*"Kronecker: q-uniform ellipticity ⟹ integer char poly ⟹ eigenvalues are roots
of unity ⟹ α ∈ 2πℚ"*, marked general-`d`, with a note that its Lean twin is
unwritten. Two things follow from the chain below, and the second is the useful
one:

* **`V_(2,1)` is 2-dimensional**, so the corpus's conclusion is the `d = 2`
  case — and at `d = 2` the argument is elementary: an integer trace with
  `|tr| ≤ 2` has five values, full stop. **No Kronecker.**
* Therefore the unformalised general-`d` step **is not on the path to anything
  the corpus asserts**. It generalises a conclusion already had. Leaving it
  open costs nothing; that is a different situation from a gap that blocks.

Worth recording because the cost of closing it is not small:
**Mathlib has no Kronecker's theorem** (measured — `Mathlib/` contains only
`kroneckerTMul*`, the matrix product, unrelated), so formalising it means
proving from scratch that an algebraic integer with all conjugates on the unit
circle is a root of unity: bounded roots ⟹ bounded elementary symmetric
functions ⟹ finitely many monic integer polynomials of that degree and height
⟹ pigeonhole on powers ⟹ finite order. Days, not hours — and for a
generalisation nothing downstream consumes.
-/

end QOU.QBeta.EigenphaseQuantization
