# `ArchimedeanLimit x` for `x > 1`: no uniform limit, whatever the target (2026-12-07)

Bean `qou-adgd` (epic `qou-r9ih`, milestone `b9cj`). Owner card tap 2026-12-07 13:37Z, *"Do all of these"*, which included starting the dilog front.

## Where the bean stood

`ArchimedeanLimit x` (uniform Faddeev limit `(1 - q)·log Φ_n(x; q) → LiTwo x` as `q → 1⁻`, `n(1 - q) → ∞`) is proved on `(0, 1)`, `(-1, 0)` and at `-1`. It is false at `x = 1` as stated, and the shifted `(q; q)_n` form holds there. It is false for `x < -1`. The last open case was `x > 1`. The bean proposed restating it there with `Re Li₂(x)` in place of the `tsum`, which is `0` for `|x| > 1`.

## Literature first

- The classical limit `(x; q)_∞ ~ exp(-Li₂(x)/(1 - q))` is stated for `|x| < 1`: Faddeev–Kashaev, *Quantum dilogarithm*, Mod. Phys. Lett. A 9 (1994); Kirillov, *Dilogarithm identities*, Prog. Theor. Phys. Suppl. 118 (1995) §2; Zagier, *The dilogarithm function* (2007) §I.3.
- For real `x > 1` the dilogarithm is multivalued; the usual real form is `Re Li₂(x) = -∫₀ˣ log|1 - u| du/u` (Zagier §I.1). In the product, the factors `1 - x qᵏ` change sign at `q = x^{-1/k}`. We found no source that states a uniform limit across these points.

## Result

`QOU/Transcendental/MassTheory/ArchimedeanLimitAboveOne.lean`, sorry-free. `#print axioms`: `[propext, Classical.choice, Quot.sound]`. Checked with `scripts/lean-verify.sh` and `scripts/lean-direct-cone.sh`.

`no_uniformFaddeevLimit_of_one_lt (hx : 1 < x) : (∀ c : ℝ, ¬ UniformFaddeevLimit x c) ∧ ¬ ArchimedeanLimit x`

- For **every** real target `c`, the uniform limit fails.
- The second conjunct is the case `c = LiTwo x`. Taking `c = Re Li₂(x)` rules out the bean's proposed restatement too.

The module has one theorem, and its helper facts are proved inline, so it adds no per-theorem transcendental strangler debt (`scripts/strangler-ratchet-diff.py`: clean).

**Why it fails (resonance).** `D_n(x; q) = ∏_{k<n}(1 - x qᵏ)` vanishes at `q₀ = x^{-1/k}` whenever `k < n`, and these zeros accumulate at `q = 1`. Near `q₀`, at points where `D_n(q) ≠ 0`, the value `(1 - q)·log Φ_n = -(1 - q)·log|D_n(q)|` is arbitrarily large, while `1 - q` stays above `(1 - q₀)/2`. Every window `1 - δ < q < 1`, `n(1 - q) > δ⁻¹` contains such points.

The proof never evaluates Lean's `log 0` or `0⁻¹`: it uses only points with `D_n(q) ≠ 0` (`D_n` has finitely many positive zeros).

**Scope.** This rules out the uniform statement, in the form the class makes. It does not rule out:

- a pointwise limit along `q` that avoids the resonances;
- a limit of a regularised or principal-value product;
- convergence in measure in `q`.

## The open statement for x > 1 (owner card 2026-12-07 14:16Z)

`OffResonanceArchimedeanLimit x η` (class, no instance): the same uniform limit, with target `Re Li₂(x) = π²/3 − log²x/2 − Li₂(1/x)` (`reLiTwoAboveOne`), over the window restricted to `|1 − x qᵏ| ≥ η(1 − q)` for all `k < n`. The block `conj:dilogarithm-archimedean-limit` now states it, with the negative result.

**Proof route.** Let `s = log x / (−log q)`, so that `x q^s = 1`.

1. For `k < s`, write `1 − x qᵏ = −x qᵏ (1 − x⁻¹ q⁻ᵏ)`. Then `log|1 − x qᵏ| = log x + k log q + log(1 − q^(s−k))`. The linear terms sum to `(1 − q)·Σ_{k<s}(log x + k log q) → log²x / 2`.
2. For `k > s`, `1 − x qᵏ = 1 − q^(k−s)`.
3. Both halves are products `∏(1 − q^(j+θ))` with offset `θ = {s}` or `1 − {s}`. The off-resonance condition keeps `θ` at least about `η` away from `0`. Under the scaling, the first half tends to `π²/6 − Li₂(1/x)` (truncated where `q^j = 1/x`), and the second tends to `π²/6`.
4. Summing, `−(1 − q) log|D_n| → π²/3 − log²x/2 − Li₂(1/x)`.

The input still missing in Lean is the offset form of `archimedeanLimit_shifted_one`: `(1 − q)·Σ_j −log(1 − q^(j+θ)) → π²/6`, uniformly for `θ ∈ [η, 1]`, together with its truncated version.

## Proof progress (2026-12-07)

| brick | statement | status |
|---|---|---|
| B1 | `archimedeanLimit_band`: `(1 − q) log Φ_n(x; q) → π²/6` uniformly for `q² ≤ x ≤ q` (the offset products `∏(1 − q^(k+1+θ))`, `θ ∈ [0, 1]`) | **proved**, sorry-free, `ArchimedeanLimitBand.lean` |
| B2 | first factor: `(1 − q)·|log(1 − q^θ)| → 0` for `θ` bounded away from `0` (this is where `η` enters) | **proved** (2026-12-22), `rescaled_log_factor_small`, `ArchimedeanLimitAboveOne/OffResonanceFirstFactor.lean` |
| B3 | truncated half: `(1 − q)·Σ_{j<J} −log(1 − q^(j+θ)) → π²/6 − Li₂(1/x)` when `q^J ≈ 1/x` | **not needed as a separate limit** (2026-12-22): see below |
| B4 | assembly: split at the resonance index, add the linear terms (`→ log²x/2`), and combine B1–B3 into an instance of `OffResonanceArchimedeanLimit x η` | **proved** (2026-12-22), `offResonanceArchimedeanLimit`, for every `x > 1`, `η > 0`, `ArchimedeanLimitAboveOne/OffResonanceLimit.lean` |

**How B3 was avoided (2026-12-22).** Let `K` be the last index with `x qᴷ > 1` and `w = (x qᴷ)⁻¹`. The lower half, in reversed order, is a monomial times `∏_{j≤K} (1 − w qʲ)`. Since `w q^(K+1) = q/x` exactly, this truncated product is a quotient of two products of full length: `(1 − w) ∏_{j<K+N} (1 − w q·qʲ) / ∏_{j<N} (1 − (q/x) qʲ)` for every `N` (`lower_complete` in `QOU/Core/QPochhammerResonanceSplit.lean`, over any commutative ring). The numerator is in the band of B1 and gives `π²/6`. The denominator is the limit already proved at `1/x < 1` and gives `Li₂(1/x)`. So no truncated `m`-series is needed.

`#print axioms QOU.Archimedean.offResonanceArchimedeanLimit`: `[propext, Classical.choice, Quot.sound]`. The block `conj:dilogarithm-archimedean-limit` still lists this limit as open; changing its text is the owner's decision.
