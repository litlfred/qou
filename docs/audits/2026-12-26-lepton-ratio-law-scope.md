# Does a mass ratio multiply under stacking, and why the muon and not the tau? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 11:07Z: *"Work derivation."* Follows [the writhe-rule audit](2026-12-26-mu-p-writhe-rule.md).
[Preregistration](../../computations/probes/mu_p_lepton_law_scope/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_lepton_law_scope/probe.py),
[output](../../computations/probes/mu_p_lepton_law_scope/probe.out.txt). Nothing is wired and no pin moves.

The law in question is `m_X/m_e = Vol(T)/ħ²`, with T the punctured-torus bundle of the ratio word `X e⁻¹`. For the muon it is the muon relation.

## Result

1. **The ratio does not multiply when braids are stacked, and it cannot.** The volume of a word equals the volume of its inverse. A multiplicative function with that property has square 1
   (Lean, `sq_eq_one_of_inverse_invariant`). The muon ratio is 207. So the assumption behind the writhe rule fails for the ratio as a whole. It can hold only for a separate power of q.
2. **The proton's `q⁻³` has a derivation that does not use stacking,** given that the normaliser counts states. See below. It explains the muon's missing power as well.
3. **The muon is the smallest case of the law, and the tau is out of its reach.** Mass grows by 16.8 from muon to tau, while the volume of a word is bounded by its number of blocks.
4. **The law fails for the electron itself.** The ratio word of the electron is trivial and has volume 0, while the ratio is 1. So the law is a statement about one connector and not a lepton family law.

## The power of q from counting states

Put `p = q⁻¹`. Then `1/ħ² = Σ (n + 1) pⁿ` counts the states of two q-commuting letters by degree. It starts with one state in degree 0. For n strands

  `q^(−n(n−1)/2) [n]! = Σ_{w ∈ S_n} p^(2ℓ(w))`,

which also starts with one state in degree 0, the identity permutation. `q^(−n(n−1)/2)` is the only power that does this. For n = 3 it is `q⁻³` (Lean on main, `CrystalNormalisationExponent.lean`).

So one condition, **each count starts with a single state in degree 0**, gives no power for the muon and `q⁻³` for the proton. The writhe rule agrees because the longest permutation has
length `n(n−1)/2`, which is the writhe of the half twist, and the electron word is the half twist on three strands.

**What this does not do.** The condition is a choice of convention: counting in q instead of `q⁻¹` would give `q³`. It applies to the normaliser only. The trace factor of `F_Bor` does not start in degree 0: it grows like `q⁴`.

## Why the muon and not the tau

A ratio word with s blocks `RᵃLᵇ` has `2v₃ s ≤ Vol < 2v₈ s`, where `v₃ = 1.0149` and `v₈ = 3.6639` (Guéritaud–Futer). The ruled muon and tau words have one block each: `RL` and `R³L`.

| | blocks needed | blocks in the ruled word |
|---|---|---|
| muon | 1, at the very bottom of the range | 1 |
| tau, no grading | 5 to 16 | 1 |
| tau, with `q²` | 4 to 13 | 1 |

One block gives mass ratios from 206.8 to 746. The muon takes the minimum, since the figure-eight has the least volume of all these bundles. The tau, at 3477, cannot be reached by any one-block word, whatever its exponents.
The sharper bound for the ruled word, `m_τ ≤ 2 m_μ`, was already on main (`2026-12-15-tau-connector-bound`, Lean `tau_le_two_mu`). I had not found it when I wrote the writhe-rule audit, whose tau failure repeats it.

## A count that stops

If the count `Σ (n + 1) pⁿ` stopped at a finite level, the muon ratio would drop, which is the direction of the gap. The missing part from level N on is `p^N (1 + Nħ)`.

| cutoff | level needed |
|---|---|
| muon law only | 176 (175 to 177 at 1σ) |
| shared with the proton law | 155, which leaves q 9.5σ from the α pin |

No reason for a level near 176 is known, so this is a description of the gap and not an explanation. A derived cutoff would have to give one of these three whole numbers, and act on the muon but not on the proton.

## Scope

Point 1 is a theorem for any function of the ratio word that ignores inversion. Point 3 is a theorem given the cited volume bound, for this law with the pole `1/ħ²`. A different pole order for the tau is a different law and is not excluded.
The counting condition is a characterisation, not a derivation from the axioms.

## Literature

Guéritaud, with an appendix by Futer, *On canonical triangulations of once-punctured torus bundles and two-bridge link complements*, Geom. Topol. 10 (2006), cited from memory for the block bound; SnapPy volumes for `RⁿLⁿ` up to n = 30 (7.284)
agree with the upper bound 7.328. Corpus: `2026-12-15-tau-connector-bound`, `CrystalNormalisationExponent.lean`, `ProtonSecondFunctional.lean` (`pointed_words_sum`, the finite count).
