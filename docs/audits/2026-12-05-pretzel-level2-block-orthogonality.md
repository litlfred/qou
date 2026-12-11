# The (−2,3,7) pretzel's level-2 block orthogonality: the GZ quadratic relation lifted to x ≠ 1 (2026-12-05)

**Beans** `qou-x3iv` (Part 19), `qou-m3ad`, `qou-gz37`. **Producer**
[`computations/probes/aomega_m3_pretzel_block_orthogonality_probe.py`](../../computations/probes/aomega_m3_pretzel_block_orthogonality_probe.py)
(3/3). **Lean** `QOU/Nuclear/PretzelLevelTwoOrthogonality.lean` (det = −1 over any
commutative ring, sorry-free). **Builds on**
[`2026-11-27-pretzel-level2-blocks-from-index.md`](2026-11-27-pretzel-level2-blocks-from-index.md)
(PR #9778, the six blocks).

## Literature

* Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity*
  (library `arxiv-2111.06645v3`) §3.3: the quadratic relation
  `Σ_σ Φ_σ(h) Φ_σ(−h) = 0`, checked for (−2,3,7) to `O(h³⁸)`; §5.1 eq
  (Orthogonality2): `Φ(h)ᵀ Φ(−h) = B̄`. Both are statements about the
  perturbative series at `x = 1`.
* Garoufalidis–Gu–Mariño, *Peacock patterns and resurgence* (library
  `arxiv-2012.00062v3`) eq (Wortho) and Thm 5.2(d): for 4₁ and 5₂ the
  descendant Wronskian of the holomorphic blocks satisfies
  `W(x;q) J W(x;q⁻¹)ᵀ ∈ GL(r, ℤ[q^±, x^±])`. This is the `q`-series form of the
  same relation, at general `x`. They do not treat (−2,3,7).
* Corpus: `aomega_m3_pairing_matrix_from_companion_probe.py` and
  `aomega_m3_wronskian_bar_involution_constraint_probe.py` looked for the
  pretzel's pairing matrix `J` by solving for it and recorded only a
  determinant condition. Here `J` is not solved for; it is read off the index
  factorisation.

## 1. Result

Insert the pole value `s^a` on the `q` side and `s̃^b` on the `q⁻¹` side of the
contour integrand (`s = q^{n/2} z`, `s̃ = q^{n/2}/z`). On the residues this gives
descendant blocks:

| family | `q`-side factor | `q⁻¹`-side factor |
|---|---|---|
| unit (argument `y = x` or `1/x`) | `(q^{−j}/y)^a` | `(q^{i}/y)^b` |
| doubled `(σ, ε)` | `(σ q^{−j/2})^a` | `(σ q^{i/2})^b` |

**G1.** The descendant fusion equals the exact descendant index
`I_{a,b}(m,ζ)` (insertion `q^{(a+b)n/2} z^{a−b}`) for seven `(m,a,b)`; the
residual scales as `q⁸`, the first omitted order of the exact `q⁷` series.

**G2.** At equal arguments the bilinear

```
O_ab(x) = Σ_α θ_α c_α B^α_a(x;q) B^α_b(x;q⁻¹),   θ = (x², x⁻², 1,1,1,1),  c = (1,1,½,½,½,½)
```

is independent of `q` and depends only on `a + b`. Its Laurent coefficients are
integers to `10⁻³⁰` at `q = 0.15` and `q = 0.27`, for all 36 entries with
`a, b ∈ {−3,…,2}`:

| `k = a+b` | −6 | −5 | −4 | −3 | −2 | −1, 0, 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|---|---|---|---|
| `h(k)` | `χ⁴−2χ²+2` | `χ³−χ` | `χ²` | `χ` | `1` | `0` | `1` | `χ` | `χ²+1` |

with `χ = x + x⁻¹`, the fundamental character.

**G3.** The 6×6 Hankel window `[h(a+b)]` has determinant `−1`, identically in
`χ` (Lean `orthogonalityWindow_det`, over any commutative ring). So

```
W(x;q) · diag(θ c) · W(x;q⁻¹)ᵀ ∈ GL(6, ℤ[χ]) ⊂ GL(6, ℤ[x^±]).
```

This is the rank-6, level-2 analogue of GGM (Wortho), and the `q`-series lift to
`x ≠ 1` of the GZ quadratic relation. The pairing is the index pairing itself:
no sign twist is needed (GGM's 4₁ needs `diag(1,−1)`; the level-2 weight ½ on
the doubled blocks plays that role here).

## 2. What it shows

* **The entries lie in `ℤ[χ_V]`, not in `ℤ[s]`.** `h(±3) = χ` is odd in `χ`.
  This is the third independent derivation of the Part 18 ring verdict (after
  the operator route `qou-lzzi` §5 and the explicit blocks): the pretzel's
  meridian grading is by the fundamental character, and the adjoint enters only
  as `χ² − 1`.
* **`h` is not symmetric under `k ↦ −k`:** `h(−4) = χ²` but `h(4) = χ² + 1`.
  So the matrix is not the bar-image of itself; the `q ↔ q⁻¹` asymmetry of the
  pairing is real.
* **The middle antidiagonals vanish** (`h(−1) = h(0) = h(1) = 0`) and
  `h(±2) = 1`, which is what makes the determinant a unit.

## 3. What is not established

* **`S⁺(x;0)` is still not extracted.** The orthogonality gives
  `W(x;q⁻¹)ᵀ = diag(θc)⁻¹ W(x;q)⁻¹ H(x)`, i.e. the `q⁻¹`-side blocks in terms of
  the `q`-side ones. That is the input needed to move between the four regions,
  but the region matrices `M_R(x;q)` still need the `q → 1` asymptotics of the
  six blocks matched to the `Φ_σ`. That is the next step.
* **Numerical certification.** The `q`-independence and the values `h(k)` are
  certified by an integer Fourier fit at two values of `q`; they are not
  proved. Only the determinant identity, given the `h(k)`, is in Lean.
* Entries with `|a|` or `|b| ≥ 3` and large `|a+b|` lose precision in the fit
  (the pole-value powers amplify the tails); only the window above is claimed.
