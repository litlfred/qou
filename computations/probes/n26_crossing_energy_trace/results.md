# Results: the sinh channel of the crossing energy from a trace (2026-12-13)

Run: `python3 -I homfly_zdegree_probe.py` (exact sympy, no measured input). Full output in
`run-output.txt`. Checks: the Hopf link gives `P = (a²z² + a² − 1)/(a³z)`, z-degree 1, and the
Borromean link gives top term `z⁴`, both standard, so the Ocneanu trace normalisation is right.

| Prediction | Outcome |
|---|---|
| P1: `d = p + m` on homogeneous words | **Held**, 6 of 6 (`σ₀^{2,4,6}`, `σ₀σ₁σ₀`, `V³`, `σ₀σ₁`) |
| P2: `d` unchanged by a cancelling pair or by conjugation, while `p + m` grows | **Held**: `σ₀²` with `σ₁σ₁⁻¹` inserted gives d = 2, p + m = 4; `σ₁⁻¹V³σ₁` gives d = 6, p + m = 8; `σ₁(σ₀σ₁σ₀)σ₁⁻¹` gives d = 3, p + m = 5 |
| P3: `d ≤ p + m` on non-homogeneous words, strict at least once | **Held**, strict in both (5 → 3, 4 → 2) |
| P4: the N26/N5 particle words are homogeneous | **Held**: meson `σ₀^{±2}`, leptons `σ₀^{2g}`, electron `σ₀σ₁σ₀` (and the ruled `σ₀²`), Borromean `V³ = (σ₀σ₁⁻¹)³` |

## Reading
`d(β) = max deg_z P(β̂) + n − 1` is a conjugacy invariant of `β ∈ B_n` computed from the Ocneanu
trace, with `z = h = 2 sinh λ`. By Morton–Franks–Williams it never exceeds the length of any word
for `β`, and it equals the length on homogeneous words. So
`𝔈_trace = (p − m) cosh λ + d(β) sinh λ`
agrees with the current crossing energy on every particle word the corpus uses, and unlike it does
not move under cancelling pairs or conjugation. Scope (a): tested on 12 words, plus the cited
general bound.

## What it is not
- Not a link invariant: a positive stabilisation raises `n` by one and leaves `P` unchanged, so `d`
  rises by one, as does `p + m`. The electron as `σ₀² ∈ B₂` has `d = 2`, against `d = 3` for
  `σ₀σ₁σ₀ ∈ B₃`; that difference comes from the owner's ruling on the electron, not from this
  replacement.
- The writhe channel `p − m` is already invariant under cancelling pairs and conjugation (Lean,
  `writhe_part_invariant`).

## Homogeneous words: top coefficient (preregistration-homogeneous-top.md, 2026-12-13)

H1 held on 150/150 random homogeneous words (n ≤ 5, length ≤ 8): the coefficient of
z^{k−(n−1)} in the Ocneanu trace is ∏ t_i, with t_i = a (generator i positive),
(−1)^{c_i−1} a⁻¹ (negative, c_i letters), a − a⁻¹ (absent). It is never zero, so MFW is sharp,
d = p + m, on every sampled homogeneous word. This reproduces Cromwell's Murasugi-sum product
formula (Cromwell 1989). H2 held: on 60/60 non-homogeneous words the formula fails (there the
top coefficient is 0 in every sampled case or differs). Scope: a finite exact check, not a proof.
Lean status: positive words proved (`positive_word_sharp`); mixed-sign homogeneous not proved.
