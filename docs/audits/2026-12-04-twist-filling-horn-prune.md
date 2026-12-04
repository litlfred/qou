# Twist knots on one horn: Neumann–Zagier deficits order and prune the twist family (Dec 4 2026)

Requested by Carl (horn survey option C, "try all"; "prove the hypothesis", "wire up when proved", "recompute").

## Result

The twist knot `K_n` is the `(1, n)` filling of one cusp of the Whitehead link `W`
(`4₁ = K_1`, `5₂ = K_{−2}`, `6₁ = K_2`, `7₂ = K_{−3}`, …). Everything reduces to **one
complex variable**.

1. **Deformation curve (Lean, Core, exact).** With cusp 0 complete, the four Whitehead shapes are
   `z, 1/(2−z), 1−1/z, (z−2)/(z−1)`. Cusp-1 holonomies: `m = (z−2)/(z(z−1))`, `l = (z−1)⁻⁴`.
   With `w = z − 1` the filling `m·lⁿ = 1` is the polynomial
   `w^(4n+1)(w+1) = w − 1`. `w = i` (the complete point) solves it for every `n`.
   `4₁`: `(w²+1)(w⁴+w³−w²−w+1)`; `5₂`: `(w²+1)(w³−w−1)(w³−w²+1)` (plastic cubic).
   File: `QOU/Core/WhiteheadDeformationCurve.lean`.
2. **Volume in one variable (Lean, Transcendental).** By the cyclic symmetry of `D`,
   `ΣD = 2D(z) + 2D(z − 1)`, so `Vol(K_n) = 2D(1 + w_n) + 2D(w_n)` at the geometric root.
   File: `QOU/Transcendental/BraidKnotOctonion/TwistFillingVolume.lean`.
3. **Neumann–Zagier form (Lean, Core).** Cusp shape `2+2i`; `Q(1,n) = ((2c−3)²+1)/4` with `c`
   the crossing number; `(1+i)((1+2n)+2ni) = 1+(4n+1)i`, `|4n+1| = 2c−3`. `Q` is strictly
   increasing in `c`, so the `Q`-order is `4₁, 5₂, 6₁, 7₂, 8₁, …`. File: `QOU/Core/TwistFillingQuadratic.lean`.
4. **Pruning (Lean, conditional).** Under the named hypothesis `NZDeficit` (effective NZ:
   `|4G − V(n) − π²/Q| ≤ C/Q²` for `Q ≥ Q₀`): strict volume order, positivity of the deficit,
   and the census cut `Q ≤ (π² + C/Q₀)/(4G − V*)` for every twist knot of volume `≤ V*`.
   File: `QOU/Transcendental/BraidKnotOctonion/TwistFillingHornPrune.lean`. Not an axiom.

## Probe (computations/probes/twist_filling_horn/)

`twist_filling_horn.py --cmax 60 --snappy`: one-variable volumes agree with SnapPy to every printed
digit for `c = 4 … 60`. Deficit expansion:

`4G − Vol(K_c) = π²/Q + π⁴/(12 Q²) + O(Q⁻³)`,  `Q = ((2c−3)²+1)/4`.

`(deficit − π²/Q)·Q²` runs 4.88 (4₁), 7.21 (5₂), … 8.1166 (c = 60) → `π⁴/12 = 8.11742`;
the next coefficient is ≈ −2.9 (not yet identified).

## Why `π⁴/12` (derivation, to be formalised)

Write `w = i eˣ`, `x = a + ib`. Then `(w−1)/(w+1) = i·exp(−i gd x)` (gd = Gudermannian) and the
filling equation is exactly `(4n+1)x + i·gd(x) = 2πi`. From `dD(z) = log|z| d arg(1−z) − log|1−z| d arg z`:

`dV = −2 (Im gd(x) db + a d Re gd(x))`.

If `gd(x) = x` this integrates to `V = 4G − |x|²`; and `|x|² = 4π²/(k² + 1) = π²/Q` at the filling
(`k = 4n+1`). The correction `gd(x) − x = −x³/6 + …` gives `−b⁴/12` with `b² ≈ π²/Q`, hence `π⁴/(12Q²)`.
Numerically `V(x) − 4G + |x|² = O(|x|⁴)` (probe).

## Proof programme for `NZDeficit` (explicit `C`, `Q₀`)

A. `HasDerivAt` for `t ↦ V(i e^{t x₀})` (Lobachevsky chain rule; reuse `LobachevskyDerivative`,
   `KummerRadial` ray pattern).
B. Complex bounds `|gd x − x| ≤ K₁|x|³`, `|sech x − 1| ≤ K₂|x|²` on `|x| ≤ r`.
C. Root location: contraction for `x = (2πi − i(gd x − x))/(k + i)` on a ball of radius `~2π/|k|`.
D. Assemble: `|4G − V − π²/Q| ≤ C/Q²` for `Q ≥ Q₀`; small `c` (4₁, 5₂) separately from the exact
   constants already in qou.

## Literature

Neumann–Zagier 1985 (`neumann-zagier1985`); Futer–Kalfagianni–Purcell 2008; Chen–Zhu 2023 (twist knots,
fixed p); Ge–Meng–Wang–Yang 2024 (five-tet Whitehead triangulation); Panitch–Romo 2026 (fixed four-tet
Whitehead triangulation, no uniformity in p); J. Murakami 2025 (double twist). None of them gives the
one-variable reduction or a bound uniform in the twist number.
