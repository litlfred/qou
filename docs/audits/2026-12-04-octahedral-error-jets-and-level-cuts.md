# Octahedral error jets and per-level cuts: Borromean rings and Whitehead octahedron

Date: 2026-12-04. Follows `2026-12-04-tetrahedra-folding-level-cut.md` (4₁, PR #11408).
Ask (Carl, via the project coordinator): carry the 4₁ per-tetrahedron closed-form error
jets over to the Borromean rings (shape ζ₄) and the Whitehead cuts, which use the same
multi-window squeeze. Closed-form bounds, no ε–δ, sorry-free Lean, transcendental parts in
`QOU/Transcendental/`.

## Literature first

- Thurston's notes, ch. 6: the Whitehead link complement is one regular ideal octahedron and
  the Borromean rings complement is two. Each octahedron is four ideal tetrahedra of shape
  `i = ζ₄`, so `Vol = 4G` and `8G`, one Catalan `G = Im Li₂(i)` per tetrahedron.
- Faddeev quantum dilogarithm, one per tetrahedron, `ħ`-expansion
  `Σ_n ħ^{2n−1} B_{2n}(1/2)/(2n)! · Li_{2−2n}(x)` (Andersen–Kashaev arXiv:1109.6295,
  Garoufalidis–Kashaev arXiv:2008.12465). Cited, not formalised (as for 4₁).
- Garoufalidis–Lê (Geom. Topol. 15, 2011, App. A) and van der Veen (arXiv:math/0611181):
  the volume conjecture for the Borromean rings and the Whitehead chains. Already proved
  sorry-free in qou (`BorromeanVolume.lean`, `WhiteheadChainVolume.lean`).
- `Li_{−m}(i)` and the zigzag numbers: `Σ A_m x^m/m! = sec x + tan x` (OEIS A000111).

## New: closed-form jets at the octahedral shape (`QOU/Core/OctahedralShapeDilogJet.lean`)

No ℝ, no limits; any characteristic-zero field with a square root `ι` of `−1`.

Unlike `ζ₆` (4₁), the three shape parameters of a `ζ₄` tetrahedron differ:
`z = i`, `z′ = 1/(1 − z) = (1 + i)/2`, `z″ = 1 − 1/z = 1 + i`. Which one enters depends on
the quad choice of the state integral, so the file covers all three.

| m | `Li_{−m}(i)` | `Li_{−m}(1 + i)` | `Li_{−m}((1 + i)/2)` |
|---|---|---|---|
| 1 | −1/2 | −1 − i | −1 + i |
| 2 | −i/2 | 3 − i | −3 − i |
| 3 | 1 | −1 + 11i | −1 − 11i |
| 4 | 5i/2 | −45 − 25i | 45 − 25i |
| 5 | −8 | 239 − 181i | 239 + 181i |
| 6 | −61i/2 | 483 + 2039i | −483 + 2039i |
| 7 | 136 | −16801 − 3109i | −16801 + 3109i |
| 8 | 1385i/2 | 89715 − 131545i | −89715 − 131545i |

- At `z = i`: `Li_{−m}(i) = i^{m+1} A_m / 2`, `A_m` the Euler zigzag numbers (alternating
  permutations). Odd `m` are tangent numbers, even `m` secant numbers. The only denominator
  is 2, because `1 − i` has norm 2.
- At `z″ = 1 + i`: `1 − z″ = −i` is a unit, so the values are Gaussian integers.
- At `z′ = (1 + i)/2`: again Gaussian integers, equal to `(−1)^{m+1}` times the conjugates of
  the `z″` values (inversion, since `1/z″ = conj z′`; the mechanism is `inversion_parity`).

Per-tetrahedron jet at `z = i`, order `ħ^{2n−1}` (`jetAtI_two … _five`):
`−7i/11520`, `−31i/387072`, `−7747i/309657600`, `−20221i/1401421824`. All lie in `ℚ·i`.
The link totals (4 tetrahedra for the Whitehead octahedron, 8 for the Borromean rings) are
signed sums of these; the signs and shape choice per tetrahedron come from the gluing and are
not derived here.

## New: per-level cuts through the multi-window squeeze

Same shape as `KashaevLevelCut` (4₁). `E(N) = masterErr N`.

`QOU/Transcendental/BraidKnotOctonion/BorromeanLevelCut.lean`, for every `N ≥ 6`
(`volBorromean_mem_level_cut`):

    (2π/N) log⟨𝓑₃⟩_N − (2π/N) log N − 2S(N) − 24E(N)  ≤  8G
      ≤  (2π/N) log⟨𝓑₃⟩_N + 2S(N) + 24E(N) + (12π/N) log 2,

`S(N) = borromeanSlack N`. The new step is the right side: the mean value theorem for the
Borromean functional `G(a) = −4 cl(2a) + cl(4a − 2π)` on `[7π/12, 3π/4]`, where
`G′ ≤ 8 log 2`, pays for the grid offset `3π/4 − ⌊3N/4⌋π/N ≤ 3π/(4N)`.

`QOU/Transcendental/BraidKnotOctonion/WhiteheadLevelCut.lean`, for `N = 2M + 1`, `M ≥ 4`
(`volOctahedron_mem_whitehead_level_cut`):

    (2π/N) log P_M − (2π/N) log N − W(N) − 10E(N)  ≤  4G
      ≤  (2π/N) log P_M + W(N) + 10E(N) + (3π/N) log 2,

`W(N) = whiteheadSlack N`, `P_M` van der Veen's positive sum (Whitehead chains with `b ≥ 2`
belts; the Whitehead link proper has a phase sum and is not covered). Same MVT step for
`WF(y) = 2 cl(2y) − 2 cl(2y + π)` on `[π/6, π/4]`, `WF′ ≤ 4 log 2`.

`#print axioms` on all four headline theorems: `propext, Classical.choice, Quot.sound` only.

## Probe (numerical, not a proof)

`computations/probes/octahedral_level_cut/level_cut_table.py` (mpmath, 40 digits):

| N | Borromean: scaled − 8G | L_N − 8G | R_N − 8G |
|---|---|---|---|
| 96 | 0.358 | −25.4 | 26.1 |
| 384 | 0.123 | −8.93 | 9.15 |
| 1536 | 0.0394 | −2.88 | 2.94 |

| N | Whitehead: scaled − 4G | L_N − 4G | R_N − 4G |
|---|---|---|---|
| 97 | −0.0445 | −10.5 | 10.2 |
| 385 | −0.0113 | −3.70 | 3.60 |
| 1537 | −0.00283 | −1.19 | 1.16 |

Both bands hold. They are wide (about 70× the true gap for Borromean, 400× for Whitehead)
because the multi-window squeeze charges `24E(N)` resp. `10E(N)` with `E(N)` the crude
k-uniform Riemann error; the 4₁ level cut is about 10×.

**Observation for the Whitehead sum (numerics only, not a theorem).**
`log P_M − N·4G/(2π) + log 2` times `N` tends to `0.523598…` at `N = 97, 385, 1537, 6145`
(`0.52364, 0.52360, 0.523599, 0.5235988`), which matches `π/6 = 0.5235988`. So numerically

    P_M ≈ (1/2) · exp(N·4G/(2π) + π/(6N)),

with **no** power-of-`N` prefactor (unlike 4₁'s `N^{3/2}`). If proved, it gives an `O(1/N²)`
sharp band for `4G` from the Whitehead sum, far tighter than the cut above. Not adopted;
it is a lead for a `KashaevSharpBand`-style follow-up.

## Not done

- The sharp band (peak + Gaussian tails) for Borromean and Whitehead, as `KashaevSharpBand`
  did for 4₁.
- Deriving which shape parameter and sign each tetrahedron carries in the Whitehead and
  Borromean state integrals (needed to sum the per-tetrahedron jets into a link jet).
- Optimal truncation of the divergent ħ-series (open for 4₁ too).
- No change to q₀, any pin or any axiom.

## Follow-up (Carl 18:45–18:50Z): the Whitehead closed form, h-adically and through U_q(su₂)

**Exact identity? No.** `P_M` is an algebraic number in `ℚ(ζ_N)⁺` (`P_1 = 2√3`,
`P_2 = (5 + 7√5)/2`), while `½·exp(2NG/π + π/(6N))` is not; the ratio is `1.0118` at
`N = 3` and `1.000098` at `N = 17`. PSLQ finds no product formula in the `log 2 sin(jπ/N)`.
So the closed form is an asymptotic expansion, not an identity.

**Exact pieces (Lean, `WhiteheadSharpConstant.lean`, sorry-free).**
- `whiteheadDen_eq_sqrt`: for `N = 2M + 1`, `∏_{j=1}^{M} 2 sin(jπ/N) = √N` (half of
  `∏_{j=1}^{N−1} 2 sin(jπ/N) = N`, folded by `j ↦ N − j`).
- `whiteheadTerm_eq_sqrt_mul_qbinom_sq`: `S_{M,k} = √N · [k+M choose M]_q²` at `q = e^{iπ/N}`
  (balanced quantum integers of `U_q(su₂)`), so `P_M = √N · Σ_{k=0}^{M} [k+M choose M]_q²`.
  At `q = 1` this is `Σ_k C(M+k, k)²`, the Apéry-type sum with no closed form.

**Formal h-adic expansion** (`h = π/N`; Euler–Maclaurin on `log 2 sin` with Bernoulli
corrections, then Laplace; sympy script in the probe folder). With `[k+M choose M]_q` the
term-log is exactly `(2/h)[L((k+½)h + π/2 − h/2) − L((k+½)h)]` plus Bernoulli terms
`B_{2r} h^{2r−1}/(2r)! · f^{(2r−1)}`, `f = log 2 sin`, `L′ = f`, and `−½ log N` from the exact
half-product. The Gaussian width gives `+½ log N`, so they cancel, and

    log P_M = 2NG/π − log 2 + h/6 + 17h³/1440 + h⁴/64 + 437h⁵/24192 + O(h⁶),   h = π/N.

(exact rational coefficients from `whitehead_laplace_series_exact.py`, which works in exact
rational arithmetic; `whitehead_series_check_h5.py` confirms the `h⁵` coefficient numerically:
`r/h⁵ = 0.01817` at `N = 769` against `437/24192 = 0.018064`.) Split by origin: the peak term
(the dilogarithm factors' Bernoulli jets) gives only **odd** powers, `−h/12 + h³/720 − h⁵/6048`;
the Gaussian (Wick) sum gives `h/4 + h³/96 + h⁴/64 + 441h⁵/24192`. So the even orders come
from the Gaussian alone, as the 4₁ note found for `ω₂`.

The `−log 2` is `½ log 2` from the Gaussian (`Φ″(π/4) = −2`) plus `½ log 2` from the
half-cell shift `h/2` at `3π/4` (`log 2 sin(3π/4) = ½ log 2`). Numerics agree: what is left after the `π/(6N)` term, times `N³`, is `0.367` at
`N = 1537` against `17π³/1440 = 0.366`.
This is a formal derivation, not a Lean proof; the rigorous version needs the
`KashaevCSigma`/`KashaevFullSum` machinery ported to this sum.

**Link to the per-tetrahedron jets.** The `1/N` coefficient equals four times the real part
of the per-tetrahedron Faddeev `ħ¹` jet at shape `i`: with `ħ = 2πi/N`,
`Re(4 · (−1/24) · ħ · Li₀(i)) = π/(6N)`. For 4₁ the same count (two tetrahedra at `ζ₆`)
gives `9π/(36√3 N)` against the true Garoufalidis–Zagier `11π/(36√3 N)`. At `N⁻³` the bare
octahedral count gives `−28π³/(1440 N³)` against `+17π³/(1440 N³)`. So the `1/N` match is
an observation, not a decomposition: inside the q-binomial sum the same `h/6` arises as
`−h/12` from the peak term (the Bernoulli `B₂` jets of the dilogarithm factors at
`z = e^{2ix}`, `x = π/4, 3π/4`, i.e. `z = ±i`, plus the half-cell shift) and `+h/4` from the
Gaussian (Wick) sum around it (`decomp.py`).


**Glued jets in the q-binomial picture.** `log S_{M,k} = 2 log|(q;q)_{k+M}| − 2 log|(q;q)_k|
− log|(q;q)_M|` at `q = e^{2πi/N}`. At the saddle the three Pochhammer endpoints sit at
`q^{k+M} = −i`, `q^k = i` and `q^M = −1`. The `−1` factor is exact (`√N`, no volume), and the
`±i` factors carry the octahedral dilogarithm, each with its Bernoulli jet
`−Re[B_{2r}/(2r)! · ħ^{2r−1} · Li_{2−2r}(z)]` (Euler–Maclaurin at integer points; `f = log 2 sin`,
`f^{(2r−1)}(x) = −Re[(2i)^{2r−1} Li_{2−2r}(e^{2ix})]`). So the link jet is: these endpoint
jets at `z = ±i` (closed forms in `ℚ(i)` from `OctahedralShapeDilogJet`), plus the
Gaussian moments of the Laplace sum. Both are exact rationals times powers of `π/N`.

## The Borromean sum, same method

`log(term_l) = 8 s(l) − 2 s(2l+1−N) − 2 log N` (the reflected denominator, `s(N−1) = log N`).
Saddle `x = lπ/N = 3π/4`, second point `2x − π + h` near `π/2`, Hessian `−8`. Euler–Maclaurin +
Laplace in exact rationals (`borromean_laplace_series_exact.py`), `h = π/N`:

    log ⟨𝓑₃⟩_N = 4NG/π + (3/2) log N − 2 log 2
                 + 25h/48 + 9h²/64 + 6173h³/46080 + 317h⁴/2048 + O(h⁵),

i.e. `⟨𝓑₃⟩_N ~ (N^{3/2}/4) · e^{N·8G/2π}`. The `N^{3/2}` is the same power as 4₁'s
(`+log N` from the three `½ log N` endpoint constants and the `−2 log N`, `+½ log N` from the
Gaussian); the one-loop constant is `1/4` where 4₁ has `3^{−1/4}`. Numerics
(`borromean_series_check.py`, N = 64…512) converge to `25/48`, `9/64`, `6173/46080` at each
order. Here the peak is not inversion-symmetric (the second point carries a `+h` shift), so
the peak term has even orders too. Formal derivation, not a Lean proof.

## Sharp band for the Whitehead sum (Lean, `WhiteheadSharpBand.lean`, sorry-free)

Human statement (Carl's semantic-equivalence rule): for `N = 2M + 1`, `h = π/N`,
`k₀ = ⌊M/2⌋`, `G = Cl₂(π/2)`, `P_M = whiteheadKashaev N M`, and any window `W` with
`k₀ + W ≤ M`, `2(Wh)² < 1` and positive lower factor, for `M ≥ 7`:

    c_N − e_N + log(L_W/√(N/2))  ≤  log P_M − 2NG/π + log 2  ≤  c_N + e_N + log(U_N/√(N/2)),

with every quantity a closed form:
`U_N = 4 + √(π/(κ_N h))`, `κ_N = sin 2σ/sin²σ = 2cos(h/2)/(1+sin(h/2))`, `σ = π/4 + h/4`;
`L_W = √(π/b_W) − 2T_W − 2`, `b_W = 2h/(1 − 2(Wh)²)`, `T_W = e^{−b_W(W+1)²}/(b_W(W+1))`;
`c_N = whCentre M` (explicit, `O(1/N)`) and `e_N = whPeakErr M` (explicit, `O(1/N²)`).
Both logs are `O(N^{−1/2})`, so `log P_M = 2NG/π − log 2 + O(N^{−1/2})` and
`fourG_mem_whitehead_sharp_cut` gives a cut for `4G` of width `O(N^{−3/2})`.
Axioms: `propext`, `Classical.choice`, `Quot.sound`.

How it is proved:
1. **Term pin** (`abs_log_whiteheadTerm_sub_main_le`): `log S_{M,k} = log g_{k+M} − log g_k − ½ log N`
   exactly, then `log_kashaevProd_asymptotic` (from `kashaev_log_sum_asymptotic`) at `k` and
   `k+M`. No `masterErr` anywhere.
2. **U_q(su₂) step.** At `q^{2N} = 1`, `[k+M+1] = [M−k]`, so the recurrence collapses to
   `[k+M choose M]_q = [M choose k]_q`: `whiteheadNum_succ_mul` (exact ratio) and
   `whiteheadTerm_reflect` (`S_{M,k} = S_{M,M−k}`). The sum is exactly symmetric about `M/2`.
3. **Strong log-concavity with explicit constants.** `log S_{k+1} − log S_k = 2ψ(t_k)`,
   `ψ(t) = log sin(σ−t) − log sin(σ+t)`, `ψ′(t) = −sin 2σ/(sin²σ − sin²t)`. Hence
   `ψ(t) ≤ −κ_N t` for all `t` (global Gaussian majorant) and `ψ(t) ≥ −2t/(1−2τ²)` for
   `t ≤ τ` (Gaussian minorant in the window).
4. **Gaussian sums** (`MathlibExt/GaussianSumBounds.lean`): Riemann sums against
   `∫₀^∞ e^{−ax²} = ½√(π/a)`, with the tail `∫_T^∞ ≤ e^{−aT²}/(aT)`.
5. **Peak value** (`abs_log_whiteheadPeak_sub_le`): Taylor of `Λ` at `π/4` and `3π/4`
   (`Λ(π/4) = G/2`, `Λ(3π/4) = −G/2`) gives `log S_{k₀} = 2NG/π − ½ log 2 − ½ log N + c_N ± e_N`.
   The `−½ log N` (half-product `√N`) cancels the Gaussian width `√(N/2)`.

Numbers (`computations/probes/octahedral_level_cut/whitehead_sharp_band_table.py`,
`W = ⌊√(N log N)⌋`):

| N | lower | true | upper | 4G cut width |
|---|---|---|---|---|
| 129 | −1.350 | 0.0041 | 0.411 | 8.6e−2 |
| 513 | −0.288 | 0.0010 | 0.225 | 6.3e−3 |
| 2049 | −0.105 | 0.00026 | 0.118 | 6.8e−4 |

The lower factor is positive from about `N = 129`; below that only the upper band applies.
For comparison the `WhiteheadLevelCut` width is at least `(2π/N)·log N` (`0.023` at
`N = 2049`), so the sharp cut is about 35× tighter there and the ratio grows like `√N/log N`.

Open: the remaining `O(N^{−1/2})` comes from comparing sums with integrals (the `−2`
and the `+4`); Poisson summation (exponentially small error) and the quartic curvature
term would bring the band to the formal series' `h/6 + O(h³)`. The odd Laplace terms
vanish identically by step 2.

## Sharp band for the Borromean sum (Lean, `BorromeanSharpBand.lean`, sorry-free)

Axioms: `propext`, `Classical.choice`, `Quot.sound` only.

**Human statement** (`borromeanKashaev_band`). Let `N ≥ 48`, `h = π/N`, `G = Cl₂(π/2)`
(Catalan's constant), and `⟨B⟩_N = Σ_l T_l` the Borromean Kashaev sum of
`BorromeanVolume.lean`. Let `W` be a window with `l₀ + W + 1 ≤ N`, `N ≤ 2(l₀ − W) + 1`,
`(τ + h)² < 2`, `τ + 2h ≤ π/2` (`τ = 2(W+1)h`, `l₀ = ⌊(3N−1)/4⌋`) and `L_W > 0`. Then

    c_N − e_N + log(L_W/(√N/2)) ≤ log⟨B⟩_N − 4NG/π − (3/2) log N + 2 log 2
                                ≤ c_N + e_N + log(U_N/(√N/2)),

with `c_N = borCentre N`, `e_N = borPeakErr N`, `U_N = borUpper N`, `L_W = borLower N W`
all closed-form (sines, cosines, logs, exponentials, square roots of `N`, `W`, `π`).
`eightG_mem_borromean_sharp_cut` multiplies by `2π/N`: `8G` (two regular ideal
octahedra) lies in an explicit interval of width `O(N^{−3/2})`.

Proof steps:

1. **Exact term identity.** `log T_l = 4 log g_l − log g_{2l+1−N} − 2 log N`
   (the full product `∏_{j<N} 2 sin(jπ/N) = N`).
2. **Exact step.** `log T_{l+1} − log T_l = 2φ(u_l)`, `u_l = (2l+2−N)h`,
   `φ(u) = 4 log(2cos(u/2)) − log(2 sin u) − log(2 sin(u+h))`.
3. **Derivative.** `−φ′(u) = 1/sin u + cos(u/2+h)/(cos(u/2) sin(u+h))` (two cotangent
   identities). So `−φ′ ≥ 1` everywhere, `−φ′ ≥ 2 − 3h` for `u ≤ 2π/3`,
   `−φ′ ≤ 2/(1 − (τ+h)²/2)` within `τ` of `π/2`, and `φ(π/2) = −log cos h ∈ [0, 1/cos h − 1]`.
4. **Gaussian sums** on both sides of `l₀` (`u_{l₀} − π/2 ∈ [0, 3h/2]`), reusing
   `GaussianSumBounds.lean`. The drift `φ(π/2) ≠ 0` costs the factor `e^{2ηN}`, `η = 1/cos h − 1`,
   which is `1 + O(1/N)`.
5. **Peak value** (`abs_log_borromeanPeak_sub_le`, `N ≥ 12`): Kashaev pins at `l₀` and
   `i₀ = 2l₀+1−N`, Taylor of `Λ` at `3π/4` and at `π/2` (`Λ(π/2) = 0`). The linear terms
   cancel exactly against `2θ₀ − θᵢ` offsets, leaving
   `log T_{l₀} = 4NG/π + log N − log 2 + c_N ± e_N`, `e_N = O(1/N²)`.

Numbers (`computations/probes/octahedral_level_cut/borromean_sharp_band_table.py`,
`W` chosen to maximise the lower end; every constant as defined in Lean):

| N | lower | true | upper | 8G cut width |
|---|---|---|---|---|
| 48 | −2.705 | 0.0347 | 1.381 | 5.3e−1 |
| 128 | −0.848 | 0.0129 | 0.671 | 7.5e−2 |
| 512 | −0.327 | 0.0032 | 0.322 | 8.0e−3 |
| 2048 | −0.147 | 0.0008 | 0.168 | 9.6e−4 |
| 8192 | −0.070 | 0.0002 | 0.086 | 1.2e−4 |

The band holds on both sides from `N = 48`. The true value tracks `25h/48` from the
formal series. For comparison the `BorromeanLevelCut` width is at least
`(2π/N)·log N + (12π/N)·log 2` (`0.036` at `N = 2048`), so the sharp cut is about 37×
tighter there and the ratio grows like `√N·log N`.

Open: as for Whitehead, the remaining `O(N^{−1/2})` is sum-versus-integral (the `+4`,
`−3` and the `N e^{−2hW′(W′+1)}` tail); Poisson summation and the cubic/quartic
curvature terms would bring it to the series `25h/48 + 9h²/64 + …`.
