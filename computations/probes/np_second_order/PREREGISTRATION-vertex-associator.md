# Preregistration, part 4: vertex operators and the associator (2026-12-08)

Owner 00:37Z: *"Check vertex operators and associator"*. Nothing wired. CODATA values are comparison targets only.
The remainder in absolute terms: `m_n − m_p` needs `+0.01724 MeV = +0.03374 m_e`, a relative `+1.351 %`, second order in `q − 1`.

## V. The noncommutative charge vertex (PR #13044, `BraidedChargeInsertion.lean`)

The braided non-adjacent charge pair `Q₁₃^{1±}, Q₁₃^{2±}` gives connected terms, in units of `m_e`, with closed forms
`±2q^a(q−1)³(q+1)³/(3(q²+1)³)` (single crossings) and `−(q−1)⁴(q+1)⁴/(6q²(q²+1))` (bar-symmetric average).

* **V1.** At q₀ every single form is at most `1.2·10⁻³ m_e` and the average about `1.8·10⁻⁴ m_e`: 28× to 190× short of `0.0337 m_e`.
* **V2.** Order: the singles are `O((q−1)³)` and the average `O((q−1)⁴)`. A relative second-order remainder on a cell of size `2m_e` is `O((q−1)²)` in `m_e`. So no charge-vertex term has the order of the remainder, whatever its coefficient.
* **V3.** These are electromagnetic insertions; the literature sign of the EM part of `m_n − m_p` is negative (Borsanyi et al. 2015), so a positive remainder would also need the opposite sign.

## A. The associator

The cell is built from strict Jimbo `R`-matrices (trivial associator). By Drinfeld–Kohno (Drinfeld, Leningrad Math. J. 1 (1990) 1419; Kohno 1987) the KZ category with the Drinfeld associator `Φ_KZ = 1 + O(ħ²)` is braided-equivalent to `Rep U_q(sl₂)` with trivial associator, through a twist `J` of weight zero.

* **A1 (theorem).** Conjugating by an invertible `J` does not change a trace: `tr(J·X·J⁻¹) = tr X`. Lean, ring-first (`J·Ji = 1`, `Ji·J = 1`).
* **A2 (reading).** `J` has weight zero, so it preserves each nucleon weight space; the plain trace `t` of `V³` on a weight space, the quantum dimensions `[2]`, and the tower are then the same in either gauge. So the associator's second-order term `Φ_KZ − 1`, although second order, contributes **zero** to the cell. Prediction: the associator is not the source.

## Disclosure

The V1 sizes were read from the PR #13044 table (at q_μ, which differs from q₀ by 10⁻⁸) before this file was written; the probe recomputes them at q₀.
