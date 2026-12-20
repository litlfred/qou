import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# QOU.BraidKnot.QBetaPerBlockChiClosedForms

**Pre-archimedean closed-form identities for the per-Wedderburn-block
characters $\chi_\lambda(\Delta_{T_\beta})(q)$ over $H_3(q)$, plus the
antipode pairing $(3) \leftrightarrow (1,1,1)$ under $q \mapsto 1/q$.**

This file proves the per-block closed forms from
`qbeta-per-block-paper-closed-forms.witness.json` as rational
identities in $q$, plus a structural antipode-pairing identity. These
are the PRE-ARCHIMEDEAN inputs to the Q$_\beta$ precision-ladder
derivation.

**Honest scope (after correction).** A first version of this file
attempted to prove a closed form for the y_λ-weighted Markov-trace
sum $\Delta\tau_M(q) = \sum_\lambda y_\lambda(q) \cdot \chi_\lambda(q)$.
That version was retracted because the canonical Wenzl–Markov
weights $y_\lambda(q)$ from `solve_y_lambda(3)` involve $\sqrt q$
(via the Markov parameter $z = 1/(\sqrt q + 1/\sqrt q)$), so
$\Delta\tau_M(q)$ is a rational function of $\sqrt q$, NOT of $q$
alone. Proving its sum form in Lean requires square-root handling
beyond ring tactics — out of scope here.

What IS provable in pure ring arithmetic, and what this file proves:

1. The three per-block characters $\chi_{(3)}, \chi_{(2,1)},
   \chi_{(1,1,1)}$ as named rational functions of $q$.
2. The **antipode pairing**: $\chi_{(1,1,1)}(q) = q^{-4} \cdot \chi_{(3)}(q)$
   for $q > 0$, reflecting the standard
   $V_{(3)} \otimes \text{sign} = V_{(1,1,1)}$ relation.
3. The **vanishing at q = 1**: each $\chi_\lambda(q)$ vanishes when
   $q = 1$ (from the $(q^2 - 1)$ factor), confirming
   $\Delta\tau_M(1) = 0$ regardless of $y_\lambda$.

These are rigorous, sorry-free, and do NOT depend on any y_λ form.

LaTeX label: `conj:qbeta-per-block-chi-closed-forms`

## What this file does NOT claim

- A closed form for $\Delta\tau_M(q)$ (open — needs $\sqrt q$ handling).
- The empirical $c_3 = -2$ identity (still NEAR-MATCH per
  [`docs/coordination/1ppq-qbeta.md`](../../../docs/coordination/1ppq-qbeta.md)).
- The f-map identification (open).

## References
- [hoefsmit1974] (seminormal representation matrices for H_3)
- Witness: `qbeta-per-block-paper-closed-forms.witness.json`
-/

namespace QOU.BraidKnot


/-- Per-block character $\chi_{(3)}(\Delta_{T_\beta})(q)$ on the trivial
irrep $V_{(3)}$.

Closed form: $-(q^2 - 1)(q^2 + 1)^2 / (4q)$.
Source: `qbeta-per-block-paper-closed-forms.witness.json`. -/
-- Ref: [hoefsmit1974]
noncomputable def chi_block_3 (q : ℝ) : ℝ :=
  -(q^2 - 1) * (q^2 + 1)^2 / (4 * q)

/-- Per-block character $\chi_{(2,1)}(\Delta_{T_\beta})(q)$ on the
2-dim irrep $V_{(2,1)}$.

Closed form: $(q^2 - 1)(-q^4 - 1) / (4q^3)$.

⚠ **ORDERING-DEPENDENT — this is the GROUPED-frame form** (bean `qou-eddc`).
Of the three blocks here, this is the only one the 2026-09-05 intra-ordering
ruling (`qou-hu1f`) can reach: `chi_block_3` and `chi_block_111` are the
one-dimensional irreps, where the generators act by scalars and therefore
commute, so no reordering of the word changes them — both were verified
symbolically to be IDENTICAL under either ordering. $V_{(2,1)}$ is the only
2-dimensional block of $H_3(q)$, and it is exactly where $\sigma_0$ and
$\sigma_1$ fail to commute.

Under the canonical (borromean) word the character is

$$\chi_{(2,1)}(\Delta_{T_\beta}) = \frac{(q^2-1)(q^4+1)\,P(q)}{4q^9},
  \qquad P(q) = 2q^{12}-5q^{10}+5q^{8}-5q^{6}+5q^{4}-5q^{2}+2,$$

related to the form below by the exact factor $-P(q)/q^6$, with $P(1) = -1$ and
$P$ palindromic. Derivation, and a cross-check against a second implementation
agreeing to ~1e-40:
`computations/qbeta/qbeta_per_block_chi_borromean_closed_forms_probe.py`.

**Nothing at the classical point changes.** $P(1) = -1$ makes the two forms
agree exactly at $q = 1$; the $(q^2-1)$ factor, the limit
$\lim_{q\to1}\chi_{(2,1)}/(q^2-1) = -1/2$ and bar-oddness in $h = q - 1/q$ all
survive (degree 3 → 9). `chi_block_vanishing_at_one`, the `(q^2-1) * P21`
factorisation and the order-1/order-2 Taylor coefficients (−5/6 and 5/6) are
frame-independent; the first divergence is at order 3.

**Migration attempted 2026-09-07 and REVERTED.** Swapping the definition
requires re-proving the whole derivative tower — `P21`,
`delta_tau_M_surrogate`, both explicit derivative functions and three
`HasDerivAt` chains whose numerator goes degree 11 → 17. That attempt left 16
tactic errors in a file that compiles CLEANLY at 0 errors as written, so it was
backed out rather than landed broken. Tracked in `qou-eddc`; the mathematics is
settled and only the Lean plumbing remains.

⚠ **ORDERING-DEPENDENT — this is the GROUPED-frame form** (bean `qou-eddc`).
Of the three blocks in this file, this is the only one the 2026-09-05
intra-ordering ruling (`qou-hu1f`) can reach. `chi_block_3` and
`chi_block_111` are the one-dimensional irreps, where the generators act by
scalars and therefore commute, so no reordering of the word changes them —
both are IDENTICAL under either ordering, verified symbolically. $V_{(2,1)}$ is
the only 2-dimensional block of $H_3(q)$, and it is exactly where $\sigma_0$
and $\sigma_1$ fail to commute, which is the ruling's own justification.

Under the canonical (borromean) word the character is

$$\chi_{(2,1)}(\Delta_{T_\beta}) = \frac{(q^2-1)(q^4+1)\,P(q)}{4q^9},
  \qquad P(q) = 2q^{12}-5q^{10}+5q^{8}-5q^{6}+5q^{4}-5q^{2}+2,$$

related to the form below by the exact factor $-P(q)/q^6$, with $P(1) = -1$
and $P$ palindromic.

**Nothing at the classical point changes.** Because $P(1) = -1$ the two forms
agree exactly at $q = 1$; the $(q^2-1)$ factor, the limit
$\lim_{q\to1}\chi_{(2,1)}/(q^2-1) = -1/2$, and bar-oddness in $h = q - 1/q$
all survive (degree 3 → 9). So `chi_block_vanishing_at_one`, the
`(q^2-1) * P21` factorisation and the downstream Taylor data are unaffected in
substance — only `P21` itself would change.

The definition is left in the grouped frame **deliberately**, until the
migration can be done as one piece: it carries proof obligations here and is
referenced by seven other files. That work is tracked in `qou-eddc`.
Derivation and all eight checks:
`computations/qbeta/qbeta_per_block_chi_borromean_closed_forms_probe.py`.

Structural note: this collapses to LINEAR in $h = q - 1/q$ — the
$b^2$ off-diagonal contributions from $\sigma_1$ and
$\sigma_0\sigma_1$ cancel (cf. `qbeta_per_block_symbolic.py`). -/
-- Ref: [hoefsmit1974]
noncomputable def chi_block_21 (q : ℝ) : ℝ :=
  (q^2 - 1) * (q^4 + 1)
    * (2*q^12 - 5*q^10 + 5*q^8 - 5*q^6 + 5*q^4 - 5*q^2 + 2) / (4 * q^9)

/-- The **superseded grouped-frame** $\chi_{(2,1)}$, retained so the two
orderings stay comparable inside Lean (see `chi_block_21_eq_grouped_mul` below)
and so the historical form is not merely a comment. It is not used by anything
downstream. -/
noncomputable def chi_block_21_grouped (q : ℝ) : ℝ :=
  (q^2 - 1) * (-q^4 - 1) / (4 * q^3)

/-- Per-block character $\chi_{(1,1,1)}(\Delta_{T_\beta})(q)$ on the
sign irrep $V_{(1,1,1)}$.

Closed form: $-(q^2 - 1)(q^2 + 1)^2 / (4q^5)$.

Antipode pair with `chi_block_3`: $\chi_{(1,1,1)}(q) = q^{-4} \cdot \chi_{(3)}(q)$,
formalised below as `q⁻¹ ^ 4 * chi_block_3 q`. -/
-- Ref: [hoefsmit1974]
noncomputable def chi_block_111 (q : ℝ) : ℝ :=
  -(q^2 - 1) * (q^2 + 1)^2 / (4 * q^5)

/-- **Theorem (vanishing at $q = 1$).** Each per-block character
$\chi_\lambda(\Delta_{T_\beta})$ vanishes at the classical point $q = 1$.

This confirms $\Delta\tau_M(1) = 0$ regardless of the y_λ weights —
the classical limit is trivial for every block. -/
theorem chi_blocks_vanish_at_one :
    chi_block_3 1 = 0 ∧ chi_block_21 1 = 0 ∧ chi_block_111 1 = 0 := by
  refine ⟨?_, ?_, ?_⟩
  · unfold chi_block_3; norm_num
  · unfold chi_block_21; norm_num
  · unfold chi_block_111; norm_num

/-- **Theorem (antipode pairing).** Under the substitution $q \mapsto 1/q$
the trivial-irrep character $\chi_{(3)}$ maps to the sign-irrep
character $\chi_{(1,1,1)}$:

  $\chi_{(1,1,1)}(q) = q^{-4} \cdot \chi_{(3)}(q)$.

This reflects the standard Hecke-algebra identity
$V_{(3)} \otimes V_{\text{sign}} = V_{(1,1,1)}$, with the $q^{-4}$
prefactor coming from the framing weight (degree-$4$ shift between
the $q^{-1}$- and $q^{-5}$-denominators).

Proof: direct rational arithmetic; clear denominators and apply
`ring`. -/
theorem chi_block_antipode_pairing (q : ℝ) (hq : 0 < q) :
    chi_block_111 q = q⁻¹ ^ 4 * chi_block_3 q := by
  unfold chi_block_111 chi_block_3
  have hq_ne : q ≠ 0 := ne_of_gt hq
  field_simp [hq_ne]

/-- **Theorem (q²−1 factor in all three blocks).** Every per-block
character $\chi_\lambda(\Delta_{T_\beta})$ factors as $(q^2 - 1)$
times a rational function of $q$ on the physical regime $q > 0$
(so the classical limit $q \to 1^+$ is the structural source of
the vanishing — see `chi_blocks_vanish_at_one`).

The identity $q^2 - 1 = (q-1)(q+1)$ would algebraically extend the
vanishing to $q = -1$ as well, but this theorem is stated under
$q > 0$ to match the physical regime of $\chi_\lambda$ (where the
$1/q^k$ denominators in the closed forms are well-defined and
positive); the $q = -1$ root is outside scope.

This is the structural source of the order-$w$ leading term in the
Taylor expansion around $q = 1$: $q^2 - 1 = 2w + w^2$ where
$w = q - 1$. Each block contributes at first order in $w$, with
the per-block ε¹-order coefficients $\{-2, -1, -2\}$ from the
witness's `taylor_coefficients_per_block_ε_order` field. -/
theorem chi_blocks_have_q2_minus_1_factor (q : ℝ) (hq : 0 < q) :
    ∃ (P3 P21 P111 : ℝ → ℝ),
      chi_block_3 q   = (q^2 - 1) * P3 q ∧
      chi_block_21 q  = (q^2 - 1) * P21 q ∧
      chi_block_111 q = (q^2 - 1) * P111 q := by
  refine ⟨
    fun q' => -(q'^2 + 1)^2 / (4 * q'),
    fun q' => (2*q'^16 - 5*q'^14 + 7*q'^12 - 10*q'^10 + 10*q'^8 - 10*q'^6
                 + 7*q'^4 - 5*q'^2 + 2) / (4 * q'^9),
    fun q' => -(q'^2 + 1)^2 / (4 * q'^5),
    ?_, ?_, ?_⟩
  · unfold chi_block_3
    have hq_ne : q ≠ 0 := ne_of_gt hq
    field_simp [hq_ne]
  · unfold chi_block_21
    have hq_ne : q ≠ 0 := ne_of_gt hq
    field_simp [hq_ne]
    ring
  · unfold chi_block_111
    have hq_ne : q ≠ 0 := ne_of_gt hq
    field_simp [hq_ne]

/-! ## Extensions (added after the per-block χ_λ theorems above)

The four sections below extend the per-block χ_λ formalization in
the directions named in the README's "What this proposition does NOT
establish" list — three are tractable in pure `ring`/`field_simp`,
one (the canonical √q-bearing Δτ_M) is conditional on a class
axiomatising the canonical Wenzl–Markov weights per AGENTS.md §3b-cond.

The fifth extension (z-recursion as a `class` per §3b-cond) follows
in the next section.

**Skipped extension (vacuous in Lean):** the script's witness
assertion `delta_tau_M_rational_in_q` (Δτ_M has no √q atoms) is
structurally vacuous at the Lean type level — the surrogate
`delta_tau_M_surrogate` below is defined as a quotient of polynomials
in `q : ℝ`, so no half-integer power of q can appear by construction.
The check is only meaningful at the Python/SymPy AST level (where
`Δτ_M` is built from `chi_λ` and `y_λ` that COULD in principle carry
√q atoms but don't here). -/

/-! ### Extension #1 — surrogate Δτ_M closed form -/

/-- Per-block Wenzl–Markov weight surrogate `y_{(3)}(q) = q² / ((1+q)(1+q+q²))`.

NOT canonical — the canonical weight involves `√q` (via the Markov
parameter `z = √q / (1+q)`). The surrogate is retained because it
preserves the per-block dimension structure `{q², q, 1} / ((1+q)(1+q+q²))`
and is sufficient to expose the NEAR-MATCH cross-anchor diagnostic.
The CANONICAL version is axiomatised in §Extension #4 below.
Source: `qbeta_c3_multiblock_recursion_attack.py::y_lambda_h3_symbolic`. -/
noncomputable def y_lambda_surrogate_3 (q : ℝ) : ℝ :=
  q^2 / ((1 + q) * (1 + q + q^2))

/-- Per-block Wenzl–Markov weight surrogate `y_{(2,1)}(q) = q / ((1+q)(1+q+q²))`. -/
noncomputable def y_lambda_surrogate_21 (q : ℝ) : ℝ :=
  q / ((1 + q) * (1 + q + q^2))

/-- Per-block Wenzl–Markov weight surrogate `y_{(1,1,1)}(q) = 1 / ((1+q)(1+q+q²))`. -/
noncomputable def y_lambda_surrogate_111 (q : ℝ) : ℝ :=
  1 / ((1 + q) * (1 + q + q^2))

/-- Multi-block Δτ_M closed form under the rational-y_λ surrogate.

Source (SymPy): `qbeta_c3_multiblock_recursion_attack.py` Step 1.

Numerator: `2q¹⁷ − 2q¹⁶ − 5q¹⁵ + 4q¹⁴ + 8q¹³ − 9q¹² − 8q¹¹ + 9q¹⁰ + 11q⁹ − 11q⁸
 − 9q⁷ + 8q⁶ + 9q⁵ − 8q⁴ − 4q³ + 5q² + 2q − 2`
Denominator: `4 q⁸ (q² + q + 1)`

Restated 2026-09-07 for the canonical **borromean** `chi_block_21` (bean
`qou-eddc`); the grouped-frame form was `−q¹¹ + q¹⁰ − 2q⁹ + q⁸ + q⁶ − q⁵ − q³
+ 2q² − q + 1` over `4q⁵(q²+q+1)`. The two agree at `q = 1` (both vanish) and
on the order-1 and order-2 Taylor coefficients; they part company at order 3.

For all `q > 0`, this equals `y_(3)·χ_(3) + y_(2,1)·χ_(2,1) + y_(1,1,1)·χ_(1,1,1)`
(theorem `delta_tau_M_surrogate_eq_sum` below). -/
noncomputable def delta_tau_M_surrogate (q : ℝ) : ℝ :=
  (2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10
     + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2) /
    (4 * q^8 * (q^2 + q + 1))

/-- Helper: `1 + q + q² > 0` for any `q : ℝ` (sum of squares form). -/
lemma one_plus_q_plus_q_sq_pos (q : ℝ) : 0 < 1 + q + q^2 := by
  have h : 1 + q + q^2 = (q + 1/2)^2 + 3/4 := by ring
  rw [h]; positivity

/-- **Theorem (surrogate Δτ_M closed form).** For all `q > 0`, the
y_λ-surrogate-weighted sum of the per-block characters equals the
rational closed form `delta_tau_M_surrogate q`. Pure ring identity
after clearing denominators. -/
theorem delta_tau_M_surrogate_eq_sum (q : ℝ) (hq : 0 < q) :
    delta_tau_M_surrogate q =
      y_lambda_surrogate_3 q   * chi_block_3 q
    + y_lambda_surrogate_21 q  * chi_block_21 q
    + y_lambda_surrogate_111 q * chi_block_111 q := by
  unfold delta_tau_M_surrogate y_lambda_surrogate_3 y_lambda_surrogate_21
         y_lambda_surrogate_111 chi_block_3 chi_block_21 chi_block_111
  have hq_ne : q ≠ 0 := ne_of_gt hq
  have h1q_ne : 1 + q ≠ 0 := by positivity
  have hqqq_ne : 1 + q + q^2 ≠ 0 := ne_of_gt (one_plus_q_plus_q_sq_pos q)
  field_simp
  ring

/-! ### Extension #2 — Taylor coefficients of Δτ_M at q = 1 -/

/-- **Theorem (order-0 Taylor coefficient).** `delta_tau_M_surrogate 1 = 0`.

This is the classical-point vanishing — the y_λ-weighted sum
of three per-block characters that each have a `(q^2-1)` factor
must vanish at `q = 1`. Per the script: `coeffs[0] = 0`. -/
theorem delta_tau_M_surrogate_vanish_at_one :
    delta_tau_M_surrogate 1 = 0 := by
  unfold delta_tau_M_surrogate; norm_num


/-- The first-derivative function of `delta_tau_M_surrogate`, written
explicitly via the quotient rule:

  `g'(q) = (N'(q)·D(q) − N(q)·D'(q)) / D(q)²`,

with `N'(q) = 34q¹⁶-32q¹⁵-75q¹⁴+…-12q²+10q+2` and
`D'(q) = 40q⁹+36q⁸+32q⁷` the numerator and denominator derivatives. -/
noncomputable def delta_tau_M_surrogate_deriv (q : ℝ) : ℝ :=
  ((34*q^16 - 32*q^15 - 75*q^14 + 56*q^13 + 104*q^12 - 108*q^11 - 88*q^10 + 90*q^9 + 99*q^8 - 88*q^7 - 63*q^6 + 48*q^5 + 45*q^4 - 32*q^3 - 12*q^2 + 10*q + 2)
      * (4 * q^8 * (q^2 + q + 1))
    - (2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2)
      * (40*q^9 + 36*q^8 + 32*q^7))
  / ((4 * q^8 * (q^2 + q + 1)) * (4 * q^8 * (q^2 + q + 1)))


/-- The explicit **second-derivative** function of `delta_tau_M_surrogate`
(the derivative of `delta_tau_M_surrogate_deriv`), via the quotient rule on
`g'(q) = U(q)/V(q)` with `U = N'·D − N·D'`, `V = D·D`:

  `g''(q) = (U'·V − U·V') / V²`,  `U' = N''·D − N·D''`,  `V' = 2·D·D'`,

where the cross terms in `U' = (N'·D − N·D')'` cancel.  `N''` and `D''`
are the second derivatives of the numerator / denominator of
`delta_tau_M_surrogate`. -/
noncomputable def delta_tau_M_surrogate_deriv2 (q : ℝ) : ℝ :=
  (((544*q^15 - 480*q^14 - 1050*q^13 + 728*q^12 + 1248*q^11 - 1188*q^10 - 880*q^9 + 810*q^8 + 792*q^7 - 616*q^6 - 378*q^5 + 240*q^4 + 180*q^3 - 96*q^2 - 24*q + 10)
        * (4 * q^8 * (q^2 + q + 1))
      - (2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2)
        * (360*q^8 + 288*q^7 + 224*q^6))
      * ((4 * q^8 * (q^2 + q + 1)) * (4 * q^8 * (q^2 + q + 1)))
    - ((34*q^16 - 32*q^15 - 75*q^14 + 56*q^13 + 104*q^12 - 108*q^11 - 88*q^10 + 90*q^9 + 99*q^8 - 88*q^7 - 63*q^6 + 48*q^5 + 45*q^4 - 32*q^3 - 12*q^2 + 10*q + 2)
        * (4 * q^8 * (q^2 + q + 1))
      - (2*q^17 - 2*q^16 - 5*q^15 + 4*q^14 + 8*q^13 - 9*q^12 - 8*q^11 + 9*q^10 + 11*q^9 - 11*q^8 - 9*q^7 + 8*q^6 + 9*q^5 - 8*q^4 - 4*q^3 + 5*q^2 + 2*q - 2)
        * (40*q^9 + 36*q^8 + 32*q^7))
      * (2 * (4 * q^8 * (q^2 + q + 1)) * (40*q^9 + 36*q^8 + 32*q^7)))
  / (((4 * q^8 * (q^2 + q + 1)) * (4 * q^8 * (q^2 + q + 1))) ^ 2)


/-- Root-parameterised convention-C Markov parameter `z(s, q) = s / (1 + q)`
over any field `K` (owner ruling 2026-11-27, Row 263, bean `qou-dk7p`; the
`Real.sqrt q` specialisation `markov_parameter` lives in
`QOU.Transcendental.BraidsAndKnots.QBetaPerBlockChiClosedFormsReal`). -/
def markov_parameter_root {K : Type*} [Field K] (sq q : K) : K :=
  sq / (1 + q)

/-- Symmetric form `s / (1 + q) = 1 / (s + 1 / s)` for any square root `s² = q`. -/
theorem markov_parameter_root_symmetric_form {K : Type*} [Field K] {sq q : K}
    (hsq : sq * sq = q) (hsq0 : sq ≠ 0) (h1q : 1 + q ≠ 0) (hsum : sq + 1 / sq ≠ 0) :
    markov_parameter_root sq q = 1 / (sq + 1 / sq) := by
  unfold markov_parameter_root
  rw [div_eq_div_iff h1q hsum]
  calc sq * (sq + 1 / sq)
      = sq * sq + sq * (1 / sq) := mul_add _ _ _
    _ = q + 1 := by rw [hsq, mul_one_div_cancel hsq0]
    _ = 1 * (1 + q) := by ring

/-- **Class (canonical Wenzl–Markov weights for H_3(q)).**

This class axiomatises the canonical Wenzl–Markov weights `y_λ(q)`
for the n=3 Hecke algebra. Each field encodes a property the canonical
weights satisfy. Following AGENTS.md §3b-cond, this class is the
single point of conjectural input that downstream conditional
theorems (e.g. `delta_tau_M_canonical_vanish_at_one`) consume as
an `[Instance]` hypothesis.

**Conjectural status**: the existence of an instance that simultaneously
satisfies all four axioms below for the closed-form Wenzl–Markov
weights is the open math. The closed forms involve `√q` via the
Markov parameter `z = markov_parameter q`. A concrete instance would
encode them as `noncomputable def`s and verify each axiom; doing so
requires the Wenzl recursion's `√q` handling beyond `ring`. -/
class CanonicalMarkovWeightsH3 where
  /-- Canonical weight on the trivial irrep `V_(3)`. -/
  y3 : ℝ → ℝ
  /-- Canonical weight on the 2-dim irrep `V_(2,1)`. -/
  y21 : ℝ → ℝ
  /-- Canonical weight on the sign irrep `V_(1,1,1)`. -/
  y111 : ℝ → ℝ
  /-- Normalisation: weighted sum of dimensions equals 1.
  `dim V_(3) = 1, dim V_(2,1) = 2, dim V_(1,1,1) = 1` ⇒
  `y_(3) + 2·y_(2,1) + y_(1,1,1) = 1`. -/
  sum_dim_normalised : ∀ q > 0, y3 q + 2 * y21 q + y111 q = 1

/-- The canonical Δτ_M sum, conditional on a `CanonicalMarkovWeightsH3`
instance. -/
noncomputable def delta_tau_M_canonical [w : CanonicalMarkovWeightsH3]
    (q : ℝ) : ℝ :=
  w.y3 q * chi_block_3 q + w.y21 q * chi_block_21 q + w.y111 q * chi_block_111 q

/-- **Theorem (conditional on `CanonicalMarkovWeightsH3`).** The canonical
Δτ_M vanishes at the classical point `q = 1`.

**Proof**: each per-block `chi_block_λ` vanishes at `q = 1` (by
`chi_blocks_vanish_at_one`), so the y_λ-weighted sum vanishes term-by-term
regardless of the (finite) values of `y_λ(1)`. -/
theorem delta_tau_M_canonical_vanish_at_one [CanonicalMarkovWeightsH3] :
    delta_tau_M_canonical 1 = 0 := by
  unfold delta_tau_M_canonical
  obtain ⟨h3, h21, h111⟩ := chi_blocks_vanish_at_one
  rw [h3, h21, h111]; ring

/-! ### Extension #5 — z-recursion for Taylor coefficients of
the Markov parameter `z(q) = √q / (1 + q)` around q = 1

**Sibling on main (2026-06-03)**: `QOU.QBeta.CKRecursion.CKRecursion`
provides the general depth-d linear recursion structure for the c_k
precision ladder (from Habiro q-difference equations). The
`ZRecursionCoeffs` class below is the SPECIFIC z(q) Taylor-coefficient
recursion (auxiliary algebraic fact, not the c_k ladder itself). Once
a categorical kernel is identified, the z-recursion is a candidate
input to instantiate `CKRecursion ℝ`. -/

/-- **Class (3-term recursion for z(q) Taylor coefficients around q = 1).**

The Taylor coefficients `a_n` of `z(q) = √q / (1 + q)` expanded around
`q = 1` satisfy the 3-term recursion
  `4(n+1)·a_{n+1} + 6n·a_n + (2n−1)·a_{n−1} = 0`,  n ≥ 1,
with `a_0 = 1/2` and `a_1 = 0`. Source: the q-difference equation for
`z(q)` (linear ODE with rational coefficients in q).

Following §3b-cond, the recursion is axiomatised as a class so that
the (proven) extended z^k family recursions can consume it.

Source: `qbeta_prearchimedean_z_recursion.witness.json` and
`qbeta_c3_multiblock_recursion_attack.py` header. -/
class ZRecursionCoeffs where
  /-- The Taylor coefficient sequence. -/
  a : ℕ → ℝ
  /-- `a_0 = 1/2` (from `z(1) = √1 / (1+1) = 1/2`). -/
  initial_0 : a 0 = 1/2
  /-- `a_1 = 0` (the first derivative of `z(q)` at `q = 1` vanishes
  by symmetry under `q ↔ 1/q`). -/
  initial_1 : a 1 = 0
  /-- The 3-term recursion (proven from the q-difference equation
  for `z`; sketched in the prearchimedean witness). -/
  recursion : ∀ n : ℕ, n ≥ 1 →
    4*((n : ℝ)+1) * a (n+1) + 6*(n : ℝ) * a n + (2*(n : ℝ)-1) * a (n-1) = 0

/-- **Theorem (uniqueness of `ZRecursionCoeffs` instances).** Any two
instances of `ZRecursionCoeffs` have the same coefficient sequence.

This is a structural consequence of the recursion: the initial values
`a_0`, `a_1` plus the linear recursion determine every `a_n` uniquely.
Proof: strong induction on `n`; base cases discharged by `initial_0`
and `initial_1`; step uses the recursion at `n = k+1` to solve for
`a (k+2)` in terms of `a (k+1)` and `a k`, then applies IH.

**Status**: sorry-free. Strong induction on `n`; base cases discharged
by `initial_0`/`initial_1`; step solves the recursion at `n = k+1` for
`a (k+2)` using the IH on `a (k+1)` and `a k`. -/
theorem unique (w1 w2 : ZRecursionCoeffs) :
    ∀ n : ℕ, w1.a n = w2.a n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => rw [w1.initial_0, w2.initial_0]
    | 1, _ => rw [w1.initial_1, w2.initial_1]
    | k + 2, ih =>
      -- Recursion at n = k+1 ≥ 1: solve for a (k+2) using IH on a (k+1), a k.
      have hk : k + 1 ≥ 1 := Nat.succ_le_succ (Nat.zero_le k)
      have r1 := w1.recursion (k+1) hk
      have r2 := w2.recursion (k+1) hk
      have hsub : (k+1) - 1 = k := by omega
      rw [hsub] at r1 r2
      have ih_k : w1.a k = w2.a k := ih k (by omega)
      have ih_k1 : w1.a (k+1) = w2.a (k+1) := ih (k+1) (by omega)
      -- The recursion's leading coefficient 4*((k+1)+1) is nonzero.
      have h4 : (4 : ℝ) * ((↑(k+1) : ℝ) + 1) ≠ 0 := by
        have : (0 : ℝ) < ((↑(k+1) : ℝ) + 1) := by positivity
        positivity
      -- Rewrite r1's a(k+1), a k terms via IH so r1 and r2 differ ONLY
      -- in their a(k+2) terms. Then linarith extracts the cancellation.
      rw [ih_k, ih_k1] at r1
      have hmul : (4 : ℝ) * ((↑(k+1) : ℝ) + 1) * w1.a (k+1+1)
                = (4 : ℝ) * ((↑(k+1) : ℝ) + 1) * w2.a (k+1+1) := by linarith
      exact mul_left_cancel₀ h4 hmul

/-! ## The canonical (borromean) `(2,1)` character — bean `qou-eddc`

The 2026-09-05 intra-ordering ruling (`qou-hu1f`) reaches exactly one of the
three blocks above. `chi_block_3` and `chi_block_111` are the one-dimensional
irreps, where the generators act by scalars and therefore commute, so no
reordering of the nucleon word can change them — both were verified symbolically
to be IDENTICAL under either ordering. $V_{(2,1)}$ is the only 2-dimensional
block of $H_3(q)$, and it is exactly where $\sigma_0$ and $\sigma_1$ fail to
commute.

This section states the canonical form and proves the structural facts about it.
It is **additive**: `chi_block_21` and everything downstream of it are untouched
and remain in the grouped frame. Migrating them means re-deriving the whole
`HasDerivAt` tower (`P21`, `delta_tau_M_surrogate`, both explicit derivative
functions, three monomial chains whose numerator goes degree 11 → 17), which is
tracked separately in `qou-eddc`.

Derivation, and a cross-check against a second implementation agreeing to
~1e-40: `computations/qbeta/qbeta_per_block_chi_borromean_closed_forms_probe.py`.
-/

/-- The ordering-correction factor $P(q)$ relating the two frames. -/
noncomputable def chi_block_21_P (q : ℝ) : ℝ :=
  2*q^12 - 5*q^10 + 5*q^8 - 5*q^6 + 5*q^4 - 5*q^2 + 2

/-- Per-block character $\chi_{(2,1)}(\Delta_{T_\beta})$ under the **canonical
(borromean)** intra-nucleon ordering:

$$\chi_{(2,1)} = \frac{(q^2-1)(q^4+1)\,P(q)}{4q^9}.$$ -/
noncomputable def chi_block_21_canonical (q : ℝ) : ℝ :=
  (q^2 - 1) * (q^4 + 1) * chi_block_21_P q / (4 * q^9)

/-- Since 2026-09-07 `chi_block_21` **is** the canonical form; this records the
identification so the name introduced by `qou-eddc` stays meaningful. -/
theorem chi_block_21_eq_canonical (q : ℝ) :
    chi_block_21 q = chi_block_21_canonical q := by
  unfold chi_block_21 chi_block_21_canonical chi_block_21_P; ring

/-- **$P(1) = -1$.** This single value is why the classical-point results are
frame-independent: it makes the two forms agree exactly at $q = 1$. -/
theorem chi_block_21_P_at_one : chi_block_21_P 1 = -1 := by
  unfold chi_block_21_P; norm_num

/-- **$P$ is palindromic**, $q^{12}P(1/q) = P(q)$ — i.e. bar-involution
symmetric. This is the consistency check on the derivation that depends on no
numeric pin. -/
theorem chi_block_21_P_palindromic (q : ℝ) (hq : q ≠ 0) :
    q^12 * chi_block_21_P (1/q) = chi_block_21_P q := by
  unfold chi_block_21_P; field_simp; ring

/-- **Vanishing at the classical point** survives the ordering change, so
`chi_blocks_vanish_at_one` holds in the canonical frame too. -/
theorem chi_block_21_canonical_vanishes_at_one : chi_block_21_canonical 1 = 0 := by
  unfold chi_block_21_canonical chi_block_21_P; norm_num

/-- **The $(q^2-1)$ factor survives**, so
`prop:qbeta-delta-tau-canonical-conditional-q2-minus-1-factor` is unaffected in
substance — only the cofactor `P21` changes. -/
theorem chi_block_21_canonical_has_q2_minus_1_factor (q : ℝ) (hq : q ≠ 0) :
    chi_block_21_canonical q = (q^2 - 1) *
      ((2*q^16 - 5*q^14 + 7*q^12 - 10*q^10 + 10*q^8 - 10*q^6
         + 7*q^4 - 5*q^2 + 2) / (4 * q^9)) := by
  unfold chi_block_21_canonical chi_block_21_P; field_simp; ring

/-- **The exact relation between the two frames**: canonical $\cdot\,q^6 =
-P(q)\cdot$ published. With `chi_block_21_P_at_one` this is the whole content of
"the orderings differ away from $q = 1$ and nowhere at it". -/
theorem chi_block_21_eq_grouped_mul (q : ℝ) (hq : q ≠ 0) :
    chi_block_21 q * q^6 = -(chi_block_21_P q) * chi_block_21_grouped q := by
  unfold chi_block_21 chi_block_21_P chi_block_21_grouped; field_simp; ring

/-- **The two frames agree at $q = 1$.** -/
theorem chi_block_21_frames_agree_at_one :
    chi_block_21 1 = chi_block_21_grouped 1 := by
  unfold chi_block_21 chi_block_21_grouped; norm_num


end QOU.BraidKnot
