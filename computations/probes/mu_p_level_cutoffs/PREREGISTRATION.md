# Preregistration: level cutoffs the theory already supplies (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 11:07Z: *"Work derivation."*

**What was known when this was written.** The gap had already been restated as a cutoff: the muon law alone would need level 176 (175 to 177), and a cutoff shared with the proton 155.
So this list is not blind. The protection is the rule for entering it: a cutoff is listed only if a file in the repository states it for a reason that does not mention the muon gap, and it is listed with that file's own number.
No new cutoff is invented, and none is dropped because of its size.

**What a cutoff does.** `1/ħ² = Σ (n+1) pⁿ`, `p = 1/q`, is the count over the cone ℕ² (`prop:muon-cone-bloch-mass`). Two shapes of truncation:

- by degree, `n < N`: relative loss `p^N (1 + N ħ)`;
- by square, `a, b < N` (the shape used in `rem:hbar-square-cone-jackson`): relative loss `2 p^N − p^(2N)`.

The proton law contains the same `Vol(4₁)/ħ²`, so a cutoff on this count acts on both unless its reason tells the two apart.

## The list

| # | cutoff, and its own reason | source | level N | tells muon from proton? |
|---|---|---|---|---|
| 1 | block energies of `H_3(q)`: three partitions of 3 | `def:confinement-level` | 3 | no, both are three-strand words |
| 2 | lepton ladder stops at genus 3 | `thm:lepton-seifert-cutoff-and-boson-bar-plancherel-order` | 3 | it speaks of leptons only |
| 3 | genus ideal `u⁵ = 0` on Bring's surface | `prop:genus-filtration-ideal` | 5 | no |
| 4 | Reshetikhin–Turaev level 4 (candidate) | audit 2026-05-24-rt-level-selection | 5 colours | no |
| 5 | torus knots with `m + n ≤ 9` | `def:knot-particle-generation` | 9 | no |
| 6 | Reshetikhin–Turaev level 9 (candidate) | same audit | 10 colours | no |
| 7 | steps per Planck time, `1/ħ` | `prop:reeb-operations-per-planck` | 10 or 11 | no |
| 8 | smallest term of the figure-eight ε-series, `2 Vol/h` with `h = log q` | audit 2026-12-18-fourone-eps-jet-truncation | floor of `2 Vol/log q` | no |
| 9 | root of unity matched to q, `2π/log q` | audits 2026-07-17-murakami, 2026-12-06-kashaev | 60 or 61 | no |
| 10 | SI Planck length below the electron Compton length, one level per factor q | `rem:spacetime-length-distance-layers` for the ratio; reading a level as a length is **my** step, not the file's | floor of `log_q` of the ratio | no |

Listed without a level, because the source gives none:

- the jet cutoff `(q−1)^(N+1) = 0`: N is free, and at real q > 1 the hypothesis is false;
- the mass tower over jet levels: its limit is N → ∞;
- the cascade cutoff `q^N ≤ Re^(3/4)`: depends on a flow scale no particle supplies;
- the brane-tower level `n_⋆`: refuted in audit 2026-05-11;
- the row bound (r = 2, or 3 for colour): bounds rows of a partition, not the degree;
- confinement thresholds `h² ≥ 1` and the golden value: bounds on q, not on a level.

## Reading, fixed now

A row survives only if its loss lies within the muon gap (2.11e-7, σ 2.2e-8) **and** its reason acts on the muon and not on the proton. For rows with two integers both are reported.
Expectation: every level up to 61 loses more than 1 %, row 10 loses far too little, so no row survives.
