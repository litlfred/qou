# Which difference between the muon and the proton could carry the gap? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26: *"Keep exploring"* (11:52Z), *"Keep siblings occupied"* (12:11Z). Follows [the hyperfine audit](2026-12-26-mu-p-muonium-hyperfine.md).
[Preregistration](../../computations/probes/mu_p_word_differences/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_word_differences/probe.py),
[output](../../computations/probes/mu_p_word_differences/probe.out.txt). Nothing is wired and no pin moves.

## Result

**None of the thirteen differences listed passes both tests.** A mechanism must have the right size on the muon, 2.1e-7 within a factor of 10 when its coefficient is 1. It must also act on the proton with at most 0.67 % of that strength
([volume audit](2026-12-26-mu-p-volume-q-dependence.md), conditional on Form C).

- **Three differences spare the proton exactly:** linking numbers, chirality and decay. The first two are at least 30,000 times too large. Decay is 10¹¹ times too small.
- **Three have the right size:** functions of the charge at order `α³`, electromagnetic binding `α² m_e/m`, and weak dressing `G_F m²`. They reach the proton with a share of 1, 0.11 and 79, and the limit is 0.0067.
- **The rest fail the size test,** and one of them, depth in the commutator series, spares the proton well enough (share 0.002).

## The words

Electron `σ₀σ₁σ₀`, muon `σ₀⁴σ₁⁻¹`, proton `V³` with `V = σ₀σ₁⁻¹`. The muon's connector `μe⁻¹` is conjugate to `V`. The word `V²` closes to the figure-eight knot, and is not the muon word.

## The no-go for each

| # | difference | muon | proton | why it fails |
|---|---|---|---|---|
| 1 | writhe | 3, as for the electron | 0 | relative to the electron it does nothing to the muon |
| 2 | linking numbers | one pair, linking 2 | all 0 | starts at `h²`: 0.087, 400,000 times too large |
| 3 | permutation | a transposition | identity | feeds only signs and whole numbers, so 0 or of order 1 |
| 4 | components of the closure | 2 | 3 | each gives `[2]/2 − 1`: 50,000 times too large, share 1.5 |
| 5 | chirality | chiral | its trace equals that of its mirror image | the mirror-odd part is 0.0065 to 0.56: 30,000 times too large or more |
| 6 | depth in the lower central series | linked | commutator of full twists | the muon's trace already moves at first order: 0.72 |
| 7 | length in connectors | 1 | 3 | dies out as `((3+√5)/2)⁻ⁿ`: 0.38 on the muon, share 0.15 |
| 8 | symmetry order of the link | 8 (4₁) | 48 (Borromean) | whole-number ratios, not small |
| 9 | colour | none | three, singlet | every group factor is 1 on the muon |
| 10 | charge | 1 | 1 | share 1 at every order |
| 11 | electromagnetic binding | `α² m_e/m_μ` = 2.6e-7 | `α² m_e/m_p` | right size, share 0.11 |
| 12 | weak dressing | `G_F m_μ²` = 1.3e-7 | `G_F m_p²` | right size, share 79 |
| 13 | decay width over mass | 2.8e-18 | 0 | far too small |

Rows 10 to 13 use measured constants to compare scales. They are not proposals for the model. Rows 11 and 12 assume the same coefficient on both particles.
In row 11 the size agrees with the gap to 22 %. That is no evidence: the tabulated muon mass is the mass of a free muon, with the binding already removed.

## What the list shows

The muon differs from the electron already at first order, since their linking numbers are 2 and 1. So every invariant that tells the muon apart from the proton starts to act at order `h` or `h²`.
A correction of 2.1e-7 is of order `h⁹` to `h¹¹`. It would need all lower orders to cancel, on the muon alone. No symmetry of the muon word is known that does this, because the word has less symmetry than the proton's and not more.

**Correction to the preregistration.** It said that only `h⁹` and `h¹⁰` lie in the window. The computation adds `h¹¹`. No row depends on it.

## Scope

- The list covers the differences named in the request (closure, symmetry, centre, confinement, dressing) and those I could add. It is not proved complete. The centre enters through the writhe, since a full twist acts on each block by a power of q.
- The tests take each leading term with coefficient 1, as fixed beforehand. A mechanism whose coefficient is itself of order 1e-5 is not excluded, but then the coefficient is what has to be explained.

## Literature

Symmetry groups of 4₁ (order 8) and the Borromean rings (order 48): standard tables (Kodama and Sakuma 1992; Henry and Weeks 1992). First-order terms of the Jones polynomial are the linking numbers: Murakami 1986.
I cite these from memory and did not look them up again. No literature search beyond the repository was made for this list.

## What this leaves

On the muon side, no mechanism built from the words, their traces or a dressing of either particle remains among those listed. The next useful step is the one in the sibling thread: whether `m_μ/m_e = Vol(4₁)/ħ²` is exact at all, or the leading term of something else.
