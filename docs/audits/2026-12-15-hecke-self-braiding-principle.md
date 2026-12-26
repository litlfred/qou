# One principle for N68 and I1? The Hecke self-braiding H (2026-12-15)

Thread "Rank tractable gaps in the N-table top hierarchy". Owner, 15:34Z, verbatim: *"can we combine
into one principle for these?"* (N68 and I1 of N20); card tap 15:45:44Z, verbatim option *"Yes: Lean
for N68, probe for I1"*. Scope (a). No measured value. Nothing wired; the register is unchanged.

## Literature

- Hecke symmetries and their bi-rank (the Poincaré series of the braided exterior algebra): Gurevich,
  *Algebraic aspects of the quantum Yang–Baxter equation*, Leningrad Math. J. 2 (1991); standard and
  super (gl(m|n)) examples: Manin, *Quantum groups and non-commutative geometry* (1988).
- Non-standard Hecke solutions that preserve an additive grading: Cremmer and Gervais, Comm. Math.
  Phys. 134 (1990); Hodges, *Nonstandard solutions of the Yang–Baxter equation*, q-alg/9712034
  (titles held; the text was not read in this session, arXiv being unreachable here).
- Braided categories, naturality of the braiding: Kassel, *Quantum Groups*, Ch. XIII.

## Principle H

Every elementary carrier `X` braids with itself by a Hecke symmetry,
`β_{X,X}² = (q − q⁻¹) β_{X,X} + 1`, with `q − q⁻¹` a unit.

## Result 1 (Lean): H leaves no internal parts

[`QOU/BraidsAndKnots/HeckeSelfBraidingIndecomposable.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeSelfBraidingIndecomposable.lean),
lean-direct exit 0, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`. In any braided,
`R`-linear, monoidal preadditive category, if `X` has a Hecke self-braiding with a unit parameter,
then every idempotent `e` of `X` has `(𝟙 − e) ⊗ e = 0` and `e ⊗ (𝟙 − e) = 0`
(`complement_tensor_eq_zero`, `tensor_complement_eq_zero`). Proof: with `P = e ⊗ (𝟙 − e)` and
`Q = (𝟙 − e) ⊗ e`, naturality gives `Pβ = βQ` and `Qβ = βP`, so `Pβ²Q = β²PQ = 0`, while the Hecke
relation makes it `s·βQ`; hence `Q = 0`.

Through a faithful monoidal fibre into free modules over a domain this forces `e ∈ {0, 1}`, the
idempotent half of N68. End(V₀) = R on the nose also needs semisimplicity (no nilpotents). The
existence witness, which violates N68 (`docs/audits/2026-12-15-n68-independent-of-axioms.md`), is
not Hecke: its braiding on `V ⊗ V` has the eigenvalues `q`, `q⁻¹` and `−q⁻¹`.

## Result 1b (Lean, 2026-12-18): H also leaves no nilpotents

Owner, 2026-12-18, verbatim: *"Try"*, then *"Pull back to braided monoidal"*. Same file:
`tensor_self_eq_zero_of_sq_zero` shows, in any braided `R`-linear monoidal preadditive category,
that a Hecke self-braiding with unit parameter gives `n ⊗ n = 0` whenever `n ≫ n = 0` (with
`P = n ⊗ 𝟙`, `Q = 𝟙 ⊗ n`: `Pβ²P = β²P² = 0` and, by the Hecke relation, `= s·β(n ⊗ n)`).
`idempotent_trivial_and_sq_zero_trivial`: if the category has no tensor zero divisors
(`f ⊗ g = 0 → f = 0 ∨ g = 0`, true whenever a faithful monoidal fibre into vector spaces over a
field exists), `End(X)` has no nontrivial idempotent and no nonzero nilpotent. A finite-dimensional
algebra with neither is a division algebra (Wedderburn; cited), so over an algebraically closed
field `End(X) = K·𝟙`. Cross-check (exact, q = 2): the 4×4 braid + Hecke + invertible system with
`R̂(n ⊗ 1) = (1 ⊗ n)R̂` for `n = E₀₁` has Gröbner basis `[1]`, no solution.

So **H, stated in the braided monoidal category, gives all of N68** (simple fundamental object), up to
the cited division-algebra step and the base field. Over ℝ the division algebra could a priori be ℂ;
excluding that needs one more input (for example a real eigenvector, or working over the
algebraic closure).

## Result 1c (Lean, 2026-12-18): the real-field gap closed

[`HeckeSelfBraidingIndecomposable.lean`](../../folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/HeckeSelfBraidingIndecomposable.lean)
`tensor_self_eq_sq_tensor_id`: under H with unit `s`, **every** endomorphism satisfies
`f ⊗ f = (f ≫ f) ⊗ 𝟙` (axioms: propext, Quot.sound). Proof as in 1b with `P = f ⊗ 𝟙`, `Q = 𝟙 ⊗ f`:
`Pβ²P = β²P²` by naturality, and the Hecke relation turns this into `s·β(f ⊗ f) = s·β(f² ⊗ 𝟙)`.
The idempotent and nilpotent lemmas of 1 and 1b are its special cases.

[`TensorSquareScalar.lean`](../../folio/quantum-observable-universe/lean/MathlibExt/TensorSquareScalar.lean)
`eq_smul_one_of_tensor_self`: over any reduced commutative ring (ℝ included), an endomorphism of a
finite free module with `f ⊗ f = f² ⊗ 1` is `c • 1` (axioms: propext, Classical.choice,
Quot.sound). Off-diagonal entries square to zero; diagonal entries satisfy `(aᵢᵢ − aₖₖ)² = 0`.

Glue (stated, not formalised): a faithful linear monoidal fibre functor `τ` into finite free
`R`-modules carries `f ⊗ f = f² ⊗ 𝟙` to `τf ⊗ τf = (τf)² ⊗ 1`, so `τf = c·1 = τ(c·𝟙)` and `f = c·𝟙`
by faithfulness. Hence **H gives `End(X) = R·𝟙` over any reduced base, ℝ included**, with no
algebraic closure, no Wedderburn step and no separate no-zero-divisor hypothesis. The only inputs
beyond H are the unit parameter and the faithful fibre, which every corpus reading has (axiom 4).

## Result 2 (exact probe): H does not give I1 beyond two levels

[`computations/probes/hecke_principle_i1/`](../../computations/probes/hecke_principle_i1/),
preregistered (commit 1fd623bd1) before the run. Summary in its `RESULTS.md`:

- H alone does not give exclusion: super Hecke symmetries put an odd level in the −q⁻¹ channel.
- H with even bi-rank gives exclusion on two levels (full exact solve, L = 2).
- On three levels it does not: a one-parameter family of weight-preserving, even-rank Hecke
  symmetries, exact at symbolic `q`, has a −q⁻¹ eigenvector `−v0v2 − e q v1v1 + v2v0`. The
  preregistered prediction for Q4 is refuted.

## Verdict

H is a single principle that derives N68 over the real base (Results 1b, 1c), and exclusion on the rank-two
object V. It does not merge N68 and N20: the slot's exclusion on many levels needs, beyond H, that
every `v_m ⊗ v_m` is a braiding eigenvector, which is I1 itself. No register change is proposed.
Whether to adopt H in place of N68's idempotent clause is an owner decision.

Update 2026-12-19: main retired N68 on 2026-12-17 (owner-rulings), merging it into the
hypothesis that τ is faithful on End(V₀⊗V₀). H plus a faithful fibre is therefore an alternative
route to the simple fundamental object, not a replacement for a counted choice.
