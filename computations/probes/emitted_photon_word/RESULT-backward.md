# Result, part 2: the isospin split, and working backwards

2026-12-27. Plan: `PREREGISTRATION-backward.md`. The two targets are kept apart.

* **T-paper**: what leaves is the photon of `def:photon`, which commutes with isospin.
* **T-phys**: what leaves has isospin 0 and 1 only. A physical photon must satisfy this; satisfying it does not make a photon.

## A. The isospin split

| linked γγ words | number | isospin 0 and 1 | isospin 1 only | isospin 0, 1, 2 | isospin 3 |
|---|---|---|---|---|---|
| up to 14 crossings | 1337 | 895 | 68 | 374 | 0 |
| 16 crossings | 6032 | 3707 | 324 | 2001 | 0 |
| with mirror vertices, up to 8 crossings | 184 | 148 | 6 | 30 | 0 |

Every linked word carries isospin 1. T-phys passes for 963 of 1337 words, and for 4994 of 7369 up to 16 crossings.

**The shortest is `V₂³ = (σ₂σ₃⁻¹)³`, 6 crossings**: the cube of the γγ vertex, as in the decay word `V₁³`, moved over by one strand.
It joins one nucleon strand, the lepton strand and one photon strand.

**The pass is mostly automatic.** In 852 of the 963 words only one photon strand, taken by itself with the other four, is linked to them;
one strand of isospin 1/2 changes isospin by at most 1. In 3 words two are; in 108 none is by itself (`one_strand_count.py`). So T-phys says little about a photon.

## B. Backwards

**What drops out.** Braids inside the nucleon group or inside the photon group, before or after, change nothing. So the nucleon word plays no
part in the question.

**Operators.** Those commuting with isospin on the seven strands form a space of dimension 429. For 298 dimensions the photon strands leave with isospin 0
only, for 379 with 0 and 1 only. So **sums of words can reach T-paper**, already without any link: decay word times photon. The
question is about single words.

**Conditions near `q = 1`.** Let `l_{ab}` be the linking number of strands `a`, `b`; `a, b, c` the nucleon strands, 3 the lepton, `j ≠ k` photon strands. Up to second
order in `q − 1`, T-paper requires, for every word of any length:

1. `l_{aj} l_{3k} = 0`;
2. `l_{a3}(l_{bj} − l_{cj}) = 0` for `{a,b,c} = {0,1,2}`;
3. `2 l_{aj}` equals a number that measures the triple linking of `a`, 3 and `j` (equations in the output file).

T-phys requires only `l_{aj} l_{3k} + l_{ak} l_{3j} = 0`. There is no condition at first order.

The conditions do not force the photon strands to be unlinked, against the expectation written down before (75 %). In (3) a link is balanced by a
triple link, so this expansion gives no proof that T-paper is impossible.

**Longer lists.** No linked word meets T-paper:

| list | words | linked and decaying | T-paper |
|---|---|---|---|
| γγ words of 16 crossings | 14157 | 6032 | 0 |
| all braids of at most 7 crossings, up to braids inside the groups | 5860 | 3208 | 0 |
| the same, 8 crossings | 26652 | 17392 | 0 |

The second and third lists are not restricted to γγ words, so the γγ rule is not what prevents an exact photon there. The conditions of B3 were
not used as a filter: they remove under a tenth of the words, and the full lists were short enough.

## What this does not show

There is no proof for words of every length. A pass of T-phys is not a photon: nothing here ties the isospin 1 part to electric charge. "Split" and other
zeros are modulo a prime at one or two random `q`, not proofs; a "not zero" is a proof. Choices as in part 1: the duals cross nothing, the lepton strand is a second copy of `V`.
