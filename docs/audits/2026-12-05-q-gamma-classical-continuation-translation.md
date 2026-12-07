# Classical Γ continuation results, translated to divided-power and q-power machinery (2026-12-05)

Companion to `2026-12-05-q-gamma-continuation-ideal.md` (PR #11953). Labels: **Derived** = in the corpus, Lean, no `sorry`. **Hand-checked** = algebra done by hand here and spot-checked numerically at `q = 1/2` (not in Lean). **Cited** = literature, not re-read. **Speculation** = labelled guess, out of proofs and production rows. No empirical inputs. Variables: `a = q^x`, `0<q<1`, `G_q(a) = (q;q)_∞/(a;q)_∞`, `Γ_q(x) = G_q(a)(1−q)^{1−x}`, `[n] = (1−q^n)/(1−q)`.

## 1. Dictionary

| Classical | Divided-power form | q-form |
|---|---|---|
| `Γ(n+1) = n!` | denominator of `γ_n(x) = xⁿ/n!` | `Γ_q(n+1) = [n]_q!`, denominator of `X^{(n)} = Xⁿ/[n]!` |
| `Γ(x+1) = xΓ(x)` | `γ_a γ_b = C(a+b,a) γ_{a+b}` (Lean `dividedPower_mul`) | `G_q(qa) = (1−a) G_q(a)`; `X^{(i)}X^{(j)} = [i+j choose i]_q X^{(i+j)}` |
| rising factorial `x(x+1)…(x+j−1)` | | `(a;q)_j = (1−q)^j Π_{i<j}[x+i]_q` |
| growth factor `n^x` | | none: `(q;q)_n` converges |
| `Γ(x) Γ(1−x) = π/sin πx` | | `θ(a;q)`, below |
| Gauss multiplication, `m` shifts | | split of `(a;q)_∞` over residues mod `m`, `q ↦ q^m` |
| poles at `−k`, residue `(−1)^k/k!` | Taylor coefficients of `e^{−t}` | below |
| Bohr–Mollerup (log-convexity) | `indexContinuation_unique` (Lean) | q-Wielandt via q-Liouville, below |

## 2. Each result

**2.1 Gauss limit and sheets.** Classical: `Γ(x) = lim n! nˣ / (x(x+1)…(x+n))`, continued backward through `c_j(x) = x(x+1)…(x+j−1)`. Corpus: `GammaStep` (Gauss stages, monotone, with rate) and `GammaAtlas` (sheets, `c_j`). q-form: `P_n(a) = (q;q)_n/(a;q)_n`, sheets `c_j(a) = (a;q)_j`, all **Derived** (`QGammaStep`, `QGammaAtlas`). The translation: the factor `nˣ`, which makes the classical limit converge and is where the archimedean step lives, is absent at `q<1`. The same tail bound `gRate` is geometric.

**2.2 Weierstrass product.** Classical `1/Γ(x) = x e^{γx} Π (1+x/n) e^{−x/n}` needs convergence factors. q-form: `1/G_q(a) = (a;q)_∞/(q;q)_∞`, an entire function of `a`, no convergence factors; its zeros are exactly `a = q^{−k}`, `k ≥ 0`. Standard, **Cited**; the zero set is **Derived** (`poles`, `poles_bounded`). In the `x`-plane the same poles are `x = −k + 2πi m / ln q`; the atlas works in `a`, the quotient.

**2.3 Residues are divided-power coefficients (Hand-checked).** Near `a = q^{−k}`,
`G_q(a) ≈ [(−1)^k q^{k(k+1)/2} / (q;q)_k] · 1/(1 − a q^k)`.
So the principal part is a **rational function of `q`**, a finite tower element, as `CutAtlas` requires of a meromorphic atlas. In terms of `[k]_q! = (q;q)_k/(1−q)^k`, the coefficient is `(−1)^k q^{k(k+1)/2}(1−q)^k/(q;q)_k · (1−q)^{−k}`, i.e. it is the Taylor coefficient `(−1)^k q^{k(k+1)/2}/[k]_q!` of the q-exponential `E_q^{−qt}` (coefficients as in Gasper–Rahman, **Cited**) up to the factor `(1−q)^k` absorbed in the `(1−q)^{1−x}` normaliser. Converting to the variable `x` gives the extra factor `(1−q)/(−ln q)`, which tends to 1 as `q → 1`; so the classical `(−1)^k/k!` is recovered. All `ln q` content sits in the change of variable `a = q^x`, not in the tower. Same pattern classically: Cauchy–Saalschütz continues `∫ t^{x−1} e^{−t} dt` by subtracting the Taylor terms of `e^{−t}` modulo `(t^N)`.
Numerical check, `q = 1/2`, `k = 0..3`: limit values `1, −1, 0.33333, −0.047619` against the formula, agreeing to 1e-8.

**2.4 Reflection (Hand-checked).** With `θ(a;q) = (a;q)_∞ (q/a;q)_∞ (q;q)_∞` (Jacobi triple product, **Cited**; algebraic summand `jacobiThetaTermField` is **Derived**):
`Γ_q(x) Γ_q(1−x) = (1−q) (q;q)_∞³ / θ(a;q)`.
`θ` is quasi-periodic, `θ(qa) = −a^{−1} θ(a)`, the q-analogue of `sin π(x+1) = −sin πx`. Numerical check at `q = 1/2`, `x = 0.3`: both sides of the shift law agree to 1e-15. So the "q-periodic theta factor" in the PR 11938 note should read **quasi-periodic**.

**2.5 Multiplication (Hand-checked).** `(a;q)_∞ = Π_{r<m} (a q^r; q^m)_∞` (partition exponents by residue mod `m`; numerical check at `m = 3` agrees). Hence `Γ_q(x)` is a constant times `Π_{r<m} Γ_{q^m}((x+r)/m)`, times `[m]_q^x`, the analogue of `m^{mz}`. This is the tower step `q ↦ q^m`; the integer shadow `[mn]_q = [m]_q [n]_{q^m}` is **Derived** (`qInt_mul`, PR #11938). Classically, Gauss multiplication costs Bohr–Mollerup plus a sine product (`GammaMultiplication`, **Derived**); at `q < 1` it is an exact splitting, with no limit.

**2.6 Uniqueness (Hand proof sketch, Interpretation).** q-Wielandt: let `φ` be meromorphic on ℂ, holomorphic at `a = 0`, with `φ(qa) = (1−a)φ(a)` and poles only in `{q^{−k}}`. Then `φ/G_q` is meromorphic and q-periodic (`G_q` has no zeros), has no poles (any pole at `q^{−k}` is cancelled; periodicity moves any pole to `q^{k}` where `φ, G_q` are regular), so is bounded by periodicity and continuity at 0, hence constant by Liouville. So `φ = c·G_q`. This replaces log-convexity (Bohr–Mollerup) by holomorphy at the origin. It is not found in the corpus, and it needs `ℂ`, so it sits at the archimedean step. Check against Cited Askey/Moak before relying on it.

## 3. Choices of proof style (the owner's question)

Same results, four styles. They differ in where analysis enters and in what Lean already has.

| | Style | What it proves | Costs | Risks | Commits to |
|---|---|---|---|---|---|
| A | **Algebraic tower** (division-free, any ring, ideals `(c_j)`, `(q^n)`) | functional equation, sheets, residues as elements of `ℚ(q)`, multiplication split | smallest; extends `QGammaTower`; finite-level `H¹ = 0` already proved | says nothing about values off ℚ-points | nothing archimedean |
| B | **Cut atlas** (located cuts, rates) | single-valued, pole discreteness, values with modulus | already built (`QGammaAtlas`) | rational points only | the cut language |
| C | **Complex-analytic** (Liouville, identity theorem, Weierstrass) | q-Wielandt uniqueness, entire `1/Γ_q`, reflection with `θ` | needs Mathlib complex analysis; closest to classical proofs | introduces ℂ and hypotheses of holomorphy | an archimedean T1 step |
| D | **Filtration by Newton / q-adic ideals** (subtract Taylor terms mod `(t^N)`, or mod `(q^n)`) | Cauchy–Saalschütz-style continuation, `definedLevels` depth | matches the existing `Hasse*` files and the speculation blocks | the two chains have opposite monotonicity (§ ideal note) | the ideal chain chosen |

Recommendation (my judgement): A first for everything algebraic (2.3 principal parts, 2.4 shift law, 2.5 splitting, ideal chain), then C only for 2.6, and keep D as the exposition thread that explains why the regions are what they are.
