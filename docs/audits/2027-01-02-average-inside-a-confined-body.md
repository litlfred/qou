# When is the average automatic? Averages inside and between confined bodies

Bean `qou-flv1`. A research note. No page of the book and no number changes. It follows [one crossing rule for every body](2027-01-02-one-crossing-rule.md).

**Asked by** the owner, 2027-01-02, verbatim.
10:31Z, on "the average can stay only as a named exception for nuclei": *"can it happen at the GS confinement level?   before that we need to do all the ocmbinat choices of combining input/output strands as the replacement for average... we did something like this ialready"*.
10:32Z: *"and if confined within a leval (e.g. nucleon, molecule, brick) then you can just do simple average b/c you dont need to worry abuot strand interaction below the confinemnet levle... they are autmoatically averages"*.

Notation: `h = q − q⁻¹`, `[2] = q + q⁻¹`, `[3] = q² + 1 + q⁻²`, `σ² = hσ + 1`. `P` is the projection of a product of strands onto a body `B`.

## Answer

Two averages have to be kept apart.

1. **The average over the inside of a confined body is automatic.** If the body has only scalar endomorphisms, every process inside it is its trace average times the identity. Nothing is chosen. This is the owner's second message, and it is a theorem.
2. **The average over the two directions, `½(σ + σ⁻¹)`, is automatic exactly when the full turn of the two whole bodies is trivial.** Then over, under and their mean are the same map. This is so when one of them is neutral, that is, a copy of the empty strand in all labels that are kept. It is also so for two independent strands whose full turn is 1.
3. **For proton and neutron neither average comes for free.**
   - *Inside:* automatic only if the nucleon, with spin and place, is one state with scalar endomorphisms. On the flavour label alone it has two inner states, and the mean over them is a choice. The book does not prove that a nucleon is one such state.
   - *Directions:* not automatic. The colour of a nucleon is neutral, its flavour label is not. It becomes automatic one level up, for a body of total isospin 0, and spin 0 if spin is kept. The alpha particle in that state is the example, and so is anything built from such bodies.
4. **The sum over all ways of joining strands, with the right weights, is a multiple of the projection `P`.** So the first message and the second describe one operation: joining the strands in all ways is confining them.
5. **For one contact between two nucleons the replacement is `a + bS`,** with `S` the crossing of the two nucleons, the same for pp, nn and pn, once the inner state is fixed.

## 1. Inside one body

| Statement | Lean |
|---|---|
| If `P f P = cP` then `τ(Pf) = c τ(P)` for every trace `τ`. So `c` is the trace average of the process `f`, where `τ(P)` is a unit | `inner_value_is_trace` |
| `P σ⁻¹ P = P σ P − hP` for every body | `direction_gap` |

The first needs "only scalar endomorphisms" as its hypothesis. That is what *confined at this level* means here. It is a definition; the book does not prove it for a nucleon. It needs no order of the words. [The note of 2026-12-12](2026-12-12-basis-free-confinement-level-literature-and-statement.md) explains why the filtration by words of a Gröbner-Shirshov basis cannot serve: it depends on the order and does not match the blocks. Its own basis-free level is a candidate and is not used here.

**The second line is the limit of "automatic".** One crossing and its inverse keep the distance `h` inside every body. The inner average does not make them equal. Between two colour singlets on six strands, one contact crossing gives `q³/[3]` and its inverse `q⁻³/[3]`, and the difference is `h` (exact at three values of `q`).

## 2. Two whole bodies

| Statement | Lean |
|---|---|
| Over equals under exactly when the full turn is trivial | `over_eq_under_iff` |
| A copy of the empty strand passes over and under alike, past every `Y` | `neutral_over_eq_under` |
| The mean is one of the two values only if they are equal | `eq_of_mean_eq` |
| For copies of a Hecke strand, over equals under only if `h = 0` | `label_over_ne_under` |

Two colour singlets: the nine crossings give `q³` over and `q⁻³` under. With the unit that makes the volume form trivial both are 1, as the theorem says.

Two limits:

- **Scalar is not enough.** If the two bodies together have only scalar endomorphisms, the full turn is a number. It is 1 for a copy of the empty strand. For electric charge it is a phase `u^(2xy)`, and over and under differ.
- **"Neutral" depends on the labels that are kept.** A nucleon is neutral for colour, an alpha particle for colour, isospin and spin, in the state of total isospin 0 and spin 0 and with place left out. That is one channel of its four nucleons, not all of them. Both carry charge.

## 3. Two bodies with a label: proton and neutron

`F ⊗ F` has two channels, isospin 0 and 1, so an inner average gives `a + bS`. On the label, with the mean over the two inner states of each nucleon:

`b = ((q² + q⁻²)/(2[3]))²`, and `a = q − c(1 + k) − k²q` with `c = [2]/(2[3])`, `k = (q² + q⁻²)/(2[3])`. At `q = 1`: `a = 4/9`, `b = 1/9`.

`b` is known from [the contact note](2026-12-27-contact-between-nucleons.md), section 1. Checked again here, with `a`, at three values of `q`.

- **The direction changes only the constant:** `σ⁻¹` gives `(a − h) + bS` and the mixed letter `(a − h/2) + bS` (Lean `direction_gap_label`). The part that exchanges proton and neutron is the same for all three.
- **It is the same letter for pp, nn and pn.** Nothing singles out pn.
- **It is not a crossing.** A letter `a + bσ` satisfies the braid relation only if `a b (a + bh) = 0` (Lean `affine_letters_braid`), which fails at the three values. It is an amplitude of one contact.
- **The inner state matters.** If in both nucleons the two quarks away from the contact are paired, the contact gives `S` itself. If the pairs touch each other, it gives a number. The mean over the inner states is forced only when the nucleon, with spin and place, is one state with scalar endomorphisms. On the label alone it is a choice: two inner states exist.

## 4. Joining strands in all ways

- For two strands the two ways are `1` and `σ`. With weight `q` their sum `1 + qσ` is a multiple of a projection (Lean `symmetriser_sq`). With weight `−q⁻¹` it is a multiple of the projection on the antisymmetric states. The multiples are `1 + q²` and `1 + q⁻²`, and they must be units. The mixed letter is not of this kind: its square is the number `([2]/2)²`.
- For `n` strands the sums over all `n!` ways are the symmetriser and the antisymmetriser, again multiples of projections. This is now proved for every `n`, over every commutative ring (Lean `SumOverJoinings.joinings_strand`): the sum is `q^(−n(n−1)/2) [n]!` times the projection. For colour the second one projects on the baryon. It is the projection of a body only if the body has that shape; on a shape where one crossing acts by `q` the antisymmetric sum is zero, where `[2]` is a unit (`joinings_mul_other`). A nucleon label, of shape (2,1), needs its own Young idempotent.
- If the determinant is trivial, the antisymmetric part is a copy of the empty strand (`joinings_volume`), so it passes over and under alike (`neutral_projection_over_eq_under`).
- Six strands join into two colour singlets in 5 independent ways.

**The earlier work.** [The probe of 2026-12-05](2026-12-05-input-alignment-averaging.md) counted the ways to join three strands to three: 6 for a single edge, 3 in an oriented cell. The outcome: under one of two readings the count gives 1 for a single bond and ½ in bulk. The prediction registered beforehand was the other reading. The audit did not adopt the one that matches, because that would be choosing by the target. The count does not derive the share ½, the intermediate value 0.90, the pairing or the asymmetry. Its second round gave like to unlike `4/5` against `0.7881` in the table, which is not a match. So it counted shares of a bond; it did not replace the crossing. What replaces it is `P`, as above.

## 5. What this means for the question

The word of an atom has one letter between neighbouring nucleons. The general rule leaves two readings of that letter. Both are the same for pp, nn and pn.

*What does the one letter between a proton and a neutron stand for?*

- **1. Two whole nucleons passing (recommended).** The letter is `σ`, as for pp and nn, up to one common unit. That unit changes the value of a word by a power of itself, the same for all pairs; here it is taken as 1. It is a crossing, and no inner state has to be chosen. The simple average is used only where the full turn is trivial, for example past a neutral body; there it is automatic. Cost: the 1D chain no longer binds the deuteron (−0.254 MeV in place of 0.446; both with quarks by `σ`, the old value is 2.071), and the β baselines made from these letters become 0. These numbers come from the flavour audit, still [a draft](https://github.com/litlfred/qou/pull/22783); the checker passed its audit and plan at `4299ecb986` (2027-01-02, 09:59 UTC), but did not then check the sorting of the pages, the page-scan script, the literature, or two of the listed faults.
- **2. One contact of two quarks, averaged over the inside.** The letter is `a + bσ`. It is not a crossing. The mean over the two inner states is itself a choice. The effect on the numbers is not computed.
- **3. Keep the present average as a named exception for proton-neutron pairs.** The proton-neutron letter and its numbers stay as they are. This also holds while there is no answer.

All of this assumes that the flavour label `F` of N71 crosses like `V`, and leaves out spin, place and charge. This question replaces the one in section 5 of the earlier note.

**State on 2027-01-02.** The question was put to the owner and is not decided. So option 3 holds for now.

## Checks

- Lean: [`QOU/StandardModel/ConfinedBodyAverage.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/ConfinedBodyAverage.lean), over a commutative ring; the statements of section 2 hold in any braided category.
- `python3 computations/audits/confined_body_average.py`: rational numbers at `q = 3/2, 2, 5/3`.
- **Not in Lean:** that two bodies with a two-dimensional endomorphism ring give `a + bS` (used as a hypothesis); the formulas for `a` and `b`; that the alpha particle is a copy of the empty strand.

## Literature

That a simple object has scalar endomorphisms (Schur), and that a transparent object has trivial full turns (Müger), are standard. Cited from memory; not opened for this note.
