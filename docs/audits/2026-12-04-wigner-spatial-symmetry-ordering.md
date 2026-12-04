# Wigner's spatial-symmetry ordering from the model's pair force (gap G5 input)

**Date:** 2026-12-04 · **Issue:** #11221 · **Builds on:** #11188 (p-shell exchange sign), #11212 (stabilizer, negative).
**Pre-registration:** [`preregistration.md`](../../computations/probes/wigner_ordering/preregistration.md), committed alone first (`5e70563b7`).
**Probe:** [`wigner_ordering_probe.py`](../../computations/probes/wigner_ordering/wigner_ordering_probe.py) → `.out.txt`, `wigner-ordering.result.json`. mpmath 40 dps, 11 s, **10/10** checks pass.
**Lean:** [`QOU/Nuclear/WignerContentOrdering.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/WignerContentOrdering.lean). lean-direct exit 0 (`-DautoImplicit=false -s 65536`, restored cache); `#print axioms` on all seven theorems: `propext, Classical.choice, Quot.sound`, no `sorryAx`.

## Result

Inside the reading #11188 uses (inert 0s core, 0p valence shell, contact pair force with the V(2)³ channel
weights), **Wigner's ordering is derived, not assumed.** In the SU(4) limit it is an exact identity plus a
content inequality. With the model's actual weights (SU(4) broken by about 40 %), the ground state of every
(A, T_z) sector, A = 5..16, still has at least 95.7 % weight on the most symmetric allowed spatial diagram.

What stays assumed is the reading itself: that the bond letter acts through a contact force on 0p orbitals.
Outside a 0p shell there is no theorem, and the literature has none for three dimensions either.

## 1. Literature (read first)

- **Wigner 1937** (Phys. Rev. 51, 106). With spin-isospin independent forces and *equal exchange integrals* the
  energy is `−a Σ P^r_ij`; the most symmetric `f` lies lowest iff `a > 0`. Both conditions are assumed.
- **Frobenius; Jucys 1974; Murphy 1981.** The class sum of transpositions acts on the Specht module `S^f` as the
  content sum `Σ_{b∈f} c(b)`, `c = column − row`. Hecke analogue: the sum of multiplicative Jucys–Murphy elements
  acts as `Σ_b q^{2c(b)}` (library `arxiv-2507.19896v1`).
- **Lieb & Mattis 1962** (Phys. Rev. 125, 164). For a symmetric Schrödinger operator the fully symmetric state is the
  absolute ground state (positivity). The full dominance ordering `E(f) < E(g)` for `f > g` is proved only in one
  dimension. So in three dimensions Wigner's ordering is not a general theorem.
- **Elliott 1958** (Proc. R. Soc. A 245, 128). In the 0p shell, U(3) ⊃ SO(3); Majorana exchange is diagonal in `f`.
- **Corpus.** `isobar_ground_state_chain` uses Lieb–Mattis for isospin, not for spatial symmetry. No earlier
  derivation of the spatial ordering (docs/audits, computations/probes, library/INDEX.md).

## 2. Derivation

A pair force diagonal in the pair orbital angular momentum, weights `(c₀, c₁, c₂)` on `L = 0, 1, 2`, decomposes
exactly as `S_ij = α + β P^r_ij + γ l_i·l_j` (eigenvalues of `P^r`: 1, −1, 1; of `l·l`: −2, −1, 1), with
`γ = (c₂ − c₀)/3`, `β = (c₀ + c₂ − 2c₁ − γ)/4`, `α = c₀ − β + 2γ` (Lean `pair_decomposition`). Summing over pairs,
in the SU(4) limit `w₁₀ = w₀₁ = w`:

`E(f, L) = −w [ α n(n−1)/2 + β Σ_{b∈f} c(b) + (γ/2)(L(L+1) − 2n) ]`.

| force | `(c₀, c₁, c₂)` | `β` | `γ` | `−γ/β` |
|---|---|---|---|---|
| contact (the #11188 reading) | (1, 0, 2/5) | 2/5 | −1/5 | 1/2 |
| spatial exchange (arm X of #11188) | (1, 0, 1) | 1/2 | 0 | 0 |

So the spatial symmetry enters **only through the content sum**, and the content sum is strictly increasing along
every elementary dominance step (Lean `energy_lt_boxMove`, for any strictly increasing box weight). Wigner's
ordering then needs two conditions, both checkable:

1. **Attraction:** `w β > 0`. For the contact force this is `w̄ = (w₁₀ + w₀₁)/2 > 0`. The V(2)³ weights are
   `0.0079585` and `0.0034676`, both positive.
2. **The `L` term does not overturn it:** `−γ/β < r*`. Over the whole 0p shell `r* = 5` (attained at n = 5,
   `[4,1]` against `[3,1,1]`). The contact force has `1/2`.

If either fails the ordering can reverse; with `w < 0` the least symmetric diagram is lowest.

## 3. Checks (all preregistered, 10/10)

| check | result |
|---|---|
| W1 operator identity `H_SU4 = −[α n(n−1)/2 + β ΣP^r + (γ/2)(L² − 2n)]`, `L²` from ladder operators, n = 1..12 | max error 1.3e−39, both forces |
| W1b spectrum of `ΣP^r` = set of contents of allowed `f` (≤ 3 rows, ≤ 4 columns), n = 1..12 | exact |
| W2 SU(4)-limit ground lies in the most symmetric allowed `f`, n = 1..12 | both forces |
| W2′ contact force inside the threshold, `1/2 < r* = 5` | yes |
| W3 full dominance ordering `E_min(f) < E_min(g)` for every allowed `f > g` | 0 reversed pairs, both forces |
| W4 model weights: `f_max` weight in each sector's ground, and `f_max` = SU(4)-limit ground `f` | min 0.9566 (A = 9, 11, T_z = ½), 1.0 (to 15 digits) in 15 of 27 sectors |

Ground diagrams `f_max`: `[1], [2], [3], [4], [4,1], [4,2], [4,3], [4,4], [4,4,1], [4,4,2], [4,4,3], [4,4,4]` for
n = 1..12 valence nucleons (A = 5..16), the textbook supermultiplet assignment.

## 4. Labels

- **Derived:** the pair decomposition, the `E(f, L)` identity, the content-sum ordering (classical and Hecke
  `q > 1`), the threshold lemma. No input data; Lean over a generic ordered field.
- **Derived within the Reading:** that the model's p-shell force satisfies both conditions, so G5's use of
  Wigner's diagram (#11212, P4–P5) needs no extra assumption beyond #11188's reading.
- **Reading (unchanged):** that the bond letter acts as a contact force on 0p orbitals.
- **Not derived:** any ordering beyond the 0p shell (no general 3D theorem, Lieb–Mattis); the size of the T = 1
  splitting (still 122× short, #11188).

## 5. Consequence for G5

#11212 showed the stabilizer argument needs Wigner's ordering and picks the wrong spin without it. With this
result that input is no longer an independent assumption inside the p-shell reading: the ordering follows from the
weights being attractive. G5 stays **Conditional** on `SpinReadingPShellPair` (#11199), which is about which
channel carries the larger weight, not about spatial symmetry. No class is added, nothing is wired, no scored value
moves.
