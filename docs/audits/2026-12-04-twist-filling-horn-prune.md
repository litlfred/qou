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

## `NZDeficit` is proved (Lean, `TwistFillingNZ.lean`, sorry-free, standard axioms only)

Carl: "prove the hypothesis", "wire up when proved", "recompute".

A. `hasDerivAt_D_comp`: `d/dt D(γ) = log|γ| Im(γ′/(γ−1)) − log|1−γ| Im(γ′/γ)` on the upper half plane,
   from `KummerRadial.kummer` and `Li₂′ = −log(1−z)/z`.
B. `norm_sch_sub_one_le`: `|sech y − 1| ≤ 4|y|²`; `norm_ell_sub_le`: `|ℓ(y) − iπ/2 − iy| ≤ 4|y|³` (`|y| ≤ 1/4`).
C. `hasDerivAt_Vx_ray` (Schläfli-type identity on the ray) and `volume_quadratic_bound`:
   `|V(x) − V(0) + |x|²| ≤ 16|x|⁴`.
D. `exists_filling_root`: Banach contraction for `x = (2πi − φ(x))/(k + i)` on `|x| ≤ 1/4`, `k² + 1 ≥ 800`;
   `fillRoot_polynomial`: the root gives `w = i eˣ` with `w^(4n+1)(w+1) = w − 1`.
E. `nz_twist_bound`, `nzDeficit_twist`: **`|4G − V(n) − π²/Q| ≤ 2500/Q²` for every `Q ≥ 200`**
   (`Vx_zero`: `V(0) = 4·Cl₂(π/2) = 4G`).

Wired (`twist_crossing_bound`, `twistVol_lt`): unconditional census cut
`(2c−3)² + 1 ≤ 4(π² + 12.5)/(4G − V*)` for `Q ≥ 200`, and `V(n) < Vol(W)` for `Q ≥ 260`.

Recompute (`twist_filling_horn.py --cmax 60 --snappy`): all 45 rows with `Q ≥ 200` sit inside the proved
bound; certified cuts `V* = 3.6 → c ≤ 20`, `3.65 → c ≤ 41`, `3.66 → c ≤ 77`. The probe's actual
last-kept crossing at `V* = 3.65` is 28: the proved constant 2500 is loose against the true ≈ 8.12
(`π⁴/12`). Tightening it (sharper sech/ℓ constants, second-order term) is the next step.

Scope: `V(n)` is defined as the Bloch–Wigner volume at the contraction root. Identification with the
hyperbolic volume of the filled manifold is Thurston's hyperbolic Dehn filling (cited, not used in proofs);
`c < 15` (`Q < 200`, i.e. 4₁ … 14₁) is outside the proved range.

## Literature

Neumann–Zagier 1985 (`neumann-zagier1985`); Futer–Kalfagianni–Purcell 2008; Chen–Zhu 2023 (twist knots,
fixed p); Ge–Meng–Wang–Yang 2024 (five-tet Whitehead triangulation); Panitch–Romo 2026 (fixed four-tet
Whitehead triangulation, no uniformity in p); J. Murakami 2025 (double twist). None of them gives the
one-variable reduction or a bound uniform in the twist number.
