# Results: the pressure-derived cut depth `k⋆ = q/(q − 1)` (qou-9f4h)

Preregistration: [`2026-12-07-klambda-pressure-depth-prereg.md`](2026-12-07-klambda-pressure-depth-prereg.md),
pushed in `e89edecc4` before this ran. Probe:
[`computations/probes/klambda_pressure_depth_probe.py`](../../computations/probes/klambda_pressure_depth_probe.py),
witness `computations/probes/klambda-pressure-depth.witness.json`. Ball arithmetic
(python-flint `acb`, 256 bits) on matrices built by the producer in mpmath; every eigenvalue is
a certified enclosure; no float64; no AME value read.

## Outcome: fails, as predicted

At the proton pin `q = 1.10997858…`, `k⋆ = q/(q − 1) = 10.0926794561…`.

| atom | k = 1 (reference) | P2 `k = 10` | P1 `k⋆` (real depth) | P3 `k = 11` | k = ∞ (reference) |
|---|---:|---:|---:|---:|---:|
| D | 0.450599 | 2 858 861 | 3 057 280 | 5 609 085 | 8.633 × 10⁸ |
| T | 3.688554 | 2 573 532 | 2 716 483 | 4 462 404 | 3.987 × 10⁸ |
| ³He | 1.505381 | 808 743 | 882 255 | 1 910 998 | 8.257 × 10⁸ |

All towers are real to the printed precision (imaginary parts are enclosed around 0).

- **Cross-check.** The `k = 1` column reproduces the bean's relayed current-word values
  0.451 / 3.689 / 1.505, and `k = ∞` reproduces the relayed `~1e8–1e9`. Both are now computed
  here rather than relayed.
- **P1, P2, P3 all give towers of order 10⁶**, so none is O(1) and the May `|tower| < 2`
  diagnostic fails by six orders of magnitude. Scope (a): this refutes the pressure rule only.
- For all three atoms the real-depth tower P1 lies between the two integer cuts.

## Why it had to fail (exact, no data)

Every rule fixed by `q` alone gives a depth of order `1/log q ≈ q/(q − 1)`, about 10 here: the
mean renewal depth (`PressureDepth.pressure_scale` with the limit step `Transcendental…PressureDepth.depth_mass`), the Garoufalidis–Zagier scale of
`(x; q⁻¹)_∞`, and a Gibbs/KMS weight `e^{−j log q}`. All are the same scale. Only `k ≈ 1` keeps
the tower O(1), so no q-only depth can (bean Finding 1).

## Literature leads (pass of 2026-12-07)

- **q-Gevrey optimal truncation** (Ramis, Sauloy, Zhang; Zhang, *Ann. Inst. Fourier* 49,
  1999): stops a *divergent* q-series at its smallest term. `Φ` here converges, so the smallest
  term is at infinite depth; this gives no finite cut.
- **Asymptotics of q-Pochhammer near q = 1** (Garoufalidis–Zagier, arXiv:1812.07690): the
  natural depth is `~1/log q`, the scale already refuted above.
- **Habiro cyclotomic completion and Jones–Wenzl depth**: both give a finite depth only at a
  root of unity (`(q; q)_n = 0` for `n ≥ ord q`; Wenzl depth `ℓ − 1`). `q₀` is not one
  (bean Finding 2).
- **Finite (polynomial) Rogers–Ramanujan and principal specialisations** (Andrews; the
  principal specialisation `s_λ(1, q, …, q^{N−1})`): here the depth is tied to the partition,
  e.g. a product of length `ℓ(λ)` or `λ₁`. This is the one lead that gives a *per-block*
  structural depth. Under convention D only blocks with at most two rows carry weight, so
  `k_λ = ℓ(λ)` would give `k ∈ {1, 2}`. **Not tested here and not yet preregistered.**

## Status

Bean `qou-9f4h` stays open.
