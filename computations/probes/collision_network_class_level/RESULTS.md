# Collision network at class level: results (2026-12-20)

Run after the preregistration (commit 13d3284e8fe). Script `class_level_probe.py`, output
`class_level_probe.out.json`; exact rationals, `q = 6/5`.

| Word | representatives | distinct `R_eff`, weights `q, 1/q` | distinct `R_eff`, signed (Goldman–Kauffman) | signed `R_eff` |
|---|---:|---:|---:|---|
| `W(3,3;1)` | 174 | 24 | 1 | −322 |
| `W(3,3;2)` | 215 | 32 | 1 | −145/81 |
| `W(3,3;3)` | 256 | 40 | 1 | −838/905 |

- **H1 pass.** With `q, 1/q` conductances the effective resistance changes under `σᵢσᵢ⁻¹`
  insertions and braid relations: it is a property of the written word, not of the braid.
- **H2 pass.** With signed conductances (sign of the crossing times the shading side) every
  representative gives the same value: a braid-level invariant, as Goldman and Kauffman prove for
  tangles.
- **H3 (recorded).** The class-level resistances are negative, and their size falls as the bond
  power grows (322, 1.79, 0.93). Negative conductances have no Thomson energy principle, so the
  word-level "the current crowds into the bond (93.5 %, 95.8 %, 96.9 % of the power)" statement has no
  class-level counterpart: power shares are not defined.
- **H4.** Reidemeister II puts the two new edges in series (even generator) or in parallel (odd
  generator); they cancel exactly when `c(σ⁻) = −c(σ⁺)`, and with `c(σ⁺) = a`, `c(σ⁻) = −b` only when
  `a = b`. So `q` can enter a class-level conductance only as an overall scale, which multiplies
  every `R_eff` by `1/a` and changes nothing above.

**Not preregistered, noted only.** Dropping the shading side (sign of the crossing alone) is also
invariant on these representatives, and gives the simpler values −2, −1, −2/3, i.e. `−2/m`. Which
sign rule is the right one for closed links (Goeritz form) is not tested here.

**What this means for the figure.** The current collision-network figure (word-level weights, power
shares) shows a word-level quantity. A class-level figure can show the signed network and `R_eff`,
but not a current-crowding picture. That choice is the owner's.
