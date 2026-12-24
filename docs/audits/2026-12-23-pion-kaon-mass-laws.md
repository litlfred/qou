# Pion and kaon masses: what is derived, what is independent, what is contradictory

Date: 2026-12-23. Beans qou-hu7x and qou-mkem. Lean: `QOU/EightfoldWay/PionKaonMassLaws.lean`, sorry-free,
axioms `propext`, `Classical.choice`, `Quot.sound`. Measured values appear only in the section marked
*comparison*. Follows `2026-12-18-mk-mpi-six-step-attack.md` and `2026-11-27-mk-mpi-selection-status.md`.

Notation: `p0, pp, kp, k0` are the squared masses of π⁰, π⁺, K⁺, K⁰; `d = pp - p0` is the electromagnetic
shift, `ε` the kaon's share of it, and `2m_s = ρ(m_u + m_d)`.

| Question | Result | Lean |
|---|---|---|
| Form `B(m_a + m_b)` | **Derived** for the bar-even pair mass, with `B = κ`. **False** for the pair mass read at `q` alone, unless `q = q⁻¹` | `pair_even_form`, `form_of_even`, `pair_form_iff` |
| Strange ratio `ρ` | **Independent** of the word, the strand weights' form and the pair mass | `ratio_share_shift_free` |
| Reading as mass squared | **An extra input.** The form cannot hold for a mass and for its square | `square_not_form` |
| Laws with a strange ratio, `ε` free | **Excludes nothing** if `pp ≠ p0` over a field with `2 ≠ 0` | `laws_free_share` |
| Electromagnetic addend | **Contradicts** the conjecture at each share it names, if `d > 0` and `m_u ≤ m_d` | `share_gt_core`, `core_gt_shares` |

## 1. The word

π⁺ and K⁺ are both `σ₀²` (`def:pion`, `def:kaon`), so the relation `P² - (δ² - 2)P + 1 = 0` holds for both and
for π⁻ and K⁻, whose words are `P⁻¹`. It separates mesons from the electron, not the pion from the kaon.
It does fix the word part: `P + P⁻¹ = δ² - 2` is a scalar, so a linear reading that agrees on `P` and `P⁻¹` is
`(δ² - 2)/2` times its value at 1 (`word_part`). This lies in the vacuum ring and is the same for both mesons.
If masses came from the word alone, the laws would fail for every `ε ≥ 1` and `ρ > 1`
(`word_mass_refutes`, assuming `0 < p0 ≤ pp`).

## 2. The form of the laws

The pair mass is `S(a, b) = a·z + b·(z - h)`. Reading it at `q⁻¹` exchanges the strands (`pair_conj`), so the
antiparticle has the particle's mass, as N32 asks. This does not make `S` symmetric: at `q` alone,
`2(π⁺ - π⁰) = h(m_u - m_d)` with no electromagnetism (`pair_split`). The sum of the readings at `q` and `q⁻¹` is
`κ(a + b)`, and π⁰ then agrees with π⁺ (`neutral_even_form`). So the form follows from linearity in the
weights, N32 and bar-evenness. Bar-evenness of a mass is a premise in the paper
(`conj:bar-even-vertex-conjugate-mass` states it for Dirac pairs), not a theorem.

Three flavoured masses always fit the form (`three_masses_fit`); a fourth flavour gives the first test.

## 3. The content of the conjecture

For fixed `ρ` and `ε` the five laws are equivalent to one relation (`laws_iff`, with 2 a unit):

    k0 + kp = (ρ + 1) p0 + ε (pp - p0).

Without the strange ratio they are a change of variables, for every `ε` (`laws_without_ratio`).
The ledger row for `m_u/m_d` uses only the extraction, which does not use the strange ratio.

**The strange ratio is removed from the block** (owner card 2026-12-24). It stated `ρ = 3[3]²`, which the owner retired on 2026-12-18 in favour of
`ρ = 2[3][4] - 1`, and `prop:strange-ratio-from-kaon-pion-core` shows that the two disagree.

## 4. The electromagnetic addend

Let `kp = r·pp + e` with core `r = [3][4]`, read on the isospin average (`ρ = 2r - 1`). Then (`addend_eq`)

    2e = 2(ε - r) d - B(m_d - m_u).

With `B ≥ 0`, `m_u ≤ m_d` and `d > 0`, a positive `e` needs `ε > [3][4] ≥ 12`. The shares named by the conjecture, `1`,
`[3]/2` and `[2]`, are all smaller. So the positive addend `(α/π)·m_π²·(1 + log(1 + ħ_q))` cannot be the
electromagnetic shift of the conjecture. This settles its reading, not its form: no proof here excludes
an addend of another origin.

A shift that reads the word, the strand weights and the orientations, but not the generation, is equal on K⁺ and
π⁺ (`reading_eq`), which is Dashen's rule `ε = 1`. In that case a positive addend would make π⁺
lighter than π⁰ (`addend_neg_of_dashen`).

## What is missing

1. A rule that gives the strand weight of the strange quark, equivalently `ρ`. Nothing listed above sees the
   generation.
2. A reason that the pair mass is a mass squared.
3. A reason that meson masses are bar-even.
4. An electromagnetic coupling on the meson word that gives `d`. The size of `d` is free too
   (`ratio_share_shift_free`).

## Comparison (measured values, no selection)

With the PDG masses and the proton value of `q₀`, the relation of section 3 gives for `k0 + kp`:

| `ρ` | `ε = 1` | `ε = [3]/2` | `ε = [2]` | `ε` needed |
|---|---|---|---|---|
| `2[3][4] - 1 ≈ 24.0` | −7.0 % | −6.8 % | −6.7 % | 28.2 |
| `3[3]² ≈ 27.8` | +7.0 % | +7.2 % | +7.3 % | −26.3 |

Neither ratio meets the four masses at a named share. The core was selected against the charged ratio
`m_K±/m_π±`; read as the ratio without electromagnetism on the neutral pion, it misses.

## Literature

Dashen 1969 for the equal shift; Gell-Mann, Oakes and Renner 1968 for the form. Corrections to Dashen's rule are
computed on the lattice (arXiv:1604.07112, arXiv:1807.05556; FLAG 2024, arXiv:2411.04268). Witten, Phys. Rev.
Lett. 51, 2351 (1983), treats inequalities among hadron masses, the natural external source for `d > 0`. Of
these, only the search entries were seen in this session; no number is quoted from them.

## Paper change applied

`conj:chiral-light-quark-mass-laws` no longer states a strange ratio. What remains is satisfied by any four
masses (`laws_without_ratio`), so it defines the quark weights and predicts nothing by itself.
