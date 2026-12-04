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
