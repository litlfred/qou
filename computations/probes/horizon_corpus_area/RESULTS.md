# Results: a horizon area from corpus objects (bean `qou-slfm`, 2026-12-27)

Pre-registration: [`PREREGISTRATION.md`](PREREGISTRATION.md), commit `bafa157ac4`, pushed before
the Lean file and the probe were written. Every prediction held.

## Verdict

**Scope-(a) negative.** The class now has content, and the five corpus areas named in advance
all fail it, at every `q > 1`, not only at the pinned `q₀`. Whether some other corpus area passes
is open. No ingredient is excluded: the negative is about these areas, alone.

## What is proved (Lean, `QOU/Core/HorizonCorpusArea.lean`, no `sorry`, axioms `propext`,
`Classical.choice`, `Quot.sound` only)

| theorem | statement | ring |
|---|---|---|
| `laws_with_fixed_area_iff` | with `A` given first, the three laws have a solution iff `A(N) = 4 ħ G c⁻³ N s` for all `N` | any commutative ring |
| `laws_with_extensive_area_iff` | for `A(N) = N a₀`: iff `a₀ = 4 ħ G c⁻³ s` | any commutative ring |
| `corpusConjecture_iff` | the restated class `LCQHorizonCorpusAreaConjecture` (corpus `ħ_q, c_q, G_q`, area `N a₀`) has an instance iff `a₀ = 4 q s` | any commutative ring, `q, q−1, 2q−1, 2π` units |
| `corpusConjecture_false_of_le` | no instance when `q > 1`, `4 s > 1` and `a₀ ≤ q` | ordered field |
| `corpusArea_candidates_le` | C1–C5 are all `≤ q` for `q > 1` | ordered field |
| `corpusArea_candidates_refuted` | so C1–C5 all fail, for every `q > 1` | ordered field |
| `coneDiscArea_never` | an `N²` area (C6, the disc swept by the causal cone) never satisfies the laws, for any `s` | commutative ring, `2` a unit |

`4 s > 1` is a hypothesis, not a measured input: the Catalan singlet rate is `s = ln 2 ≈ 0.693`
(`tlSingletDim_even`), and `ln [2]_q ≥ ln 2` for `q > 0`.

## Numbers at the proton pin (probe, 80 dps; witness `horizon-corpus-area.witness.json`)

`q₀ = 1.10997858275…`, Planck area `ħ_q G_q / c_q³ = q₀`, `ln 2 = 0.693147…`.
The entropy each area would need, `s = a₀ / (4 q₀)`:

| candidate | `a₀` | `s` needed | needed / `ln 2` |
|---|---|---|---|
| C1 one-step cone radius, squared | `q⁻²` | 0.18281 | 0.264 |
| C2 one null step, radius × Reeb time | `q⁻¹ ħ_q` | 0.02011 | 0.029 |
| C3 unit Reeb circuit, squared | `1` | 0.22523 | 0.325 |
| C4 cone radius × unit width | `q⁻¹` | 0.20291 | 0.293 |
| C5 one corpus Planck area | `q` | 0.25000 | 0.361 |

None of C1–C5 has a root `q > 1` of `a₀(q) = 4 q ln 2` (P2), and every ratio lies in
`[0, 0.40]` (P4). Each corpus area is too small by a factor 2.8 to 34.

Comparison areas (they bring in a number from outside the corpus, so they are not candidates):

| comparison | `a₀` | root `q` of `a₀ = 4 q ln 2` | offset from `q₀` |
|---|---|---|---|
| solid angle `π` | `π` | 1.13309 | +2.08 % |
| solid angle `2π` | `2π` | 2.26618 | +104 % |
| solid angle `4π` | `4π` | 4.53236 | +308 % |
| LQG spin-½, `γ = ħ_q` | `4√3 π ħ_q` | 1.17624 | +5.97 % |
| LQG spin-½, `γ = q − 1` | `4√3 π (q−1)` | 1.14598 | +3.24 % |

The `π` row lands 2 % from `q₀`. That is not support: `π` is not a corpus area, and picking the
comparison that lands nearest `q₀` would be selection against the target.

## What the literature says (read first)

* Ashtekar–Baez–Corichi–Krasnov (gr-qc/9710007) and Kaul–Majumdar (gr-qc/0002040): LQG has an
  independent area (the area operator), and still needs one fitted number, the Immirzi
  parameter, to make the coefficient 1/4. Kaul–Majumdar call it "fitted".
* Frodden–Ghosh–Perez (arXiv:1110.4055) and Jacobson (gr-qc/9504004): the local first law has
  exactly the shape of the class's laws 2 and 3. That shape alone fixes 1/4 only after `A` is
  given; it is why the original class was empty.
* Carlip (gr-qc/0005017): 1/4 from the Cardy formula, with the area entering through a central
  charge — again an independent input.

All five are ingested under `library/`.

## What this does not settle

* A corpus area larger than `q` per puncture (for example one carrying a factor like `4π`) is not
  excluded. None is known in the corpus; finding one is the open item.
* The original class `LCQHorizonPunctureAreaConjecture` is left in place (shown empty on
  2026-12-23). Retiring it to fsh-guts needs the owner's consent.
