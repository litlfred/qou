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

Any of these would be a new statement, and which one to adopt is the owner's call.

## Content

The block `conj:dilogarithm-archimedean-limit` does not mention `x > 1`. A sentence recording this result there is a content change, so it is not made here.
