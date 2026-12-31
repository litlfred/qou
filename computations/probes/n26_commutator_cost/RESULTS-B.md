# Results — N26 step B: the all-colour slot cost of the two words

Preregistration: `PREREGISTRATION-B.md` (commit 215b4cc300). Witness: `all-colour-cost.witness.json`.
Producer: `all_colour_cost_probe.py`. Bean `qou-p9vd`.

## Outcome: in the full sum the 12-crossing word costs less than the Borromean word.

Slot cost C(W) = Σ_{k≥1} w_k (f(1) − f(x_k(W))), truncated at K = 20:

| q | C(Borromean) | C(12-crossing) | difference | tail bound f(1)·T(20) |
|---|---|---|---|---|
| 1.11 | 0.545729 | 0.293591 | 0.252138 | 3.71 × 10⁻⁵ |
| proton pin | 0.545366 | 0.293472 | 0.251893 | 3.71 × 10⁻⁵ |

The difference is about 6,800 times the tail bound, so the registered criterion is met at both
values of q: **least cost does not select the Borromean word among zero-linking depth-two words**;
a longer word of the same kind is cheaper by nearly a factor of two.

Where the difference comes from (proton pin): colours 1 and 2 contribute almost nothing; in colour 3
the Borromean word is cheaper (0.0067 against 0.0118); from colour 4 on the Borromean word's x_k
collapses (0.35, 0.024, 0.0006, …) and it pays nearly the full slot cost w_k·f(1) in each colour,
while the longer word's x_k decays slowly (0.73, 0.50, 0.38, …). Colours 4 to 8 carry most of the
difference.

## Checks

- The slot function was computed two ways (the logarithm sum and the alternating series from
  f′(x) = Σ (−x)ⁿ/[n+1]_q); they agree to 2 × 10⁻⁸¹ at x = 0.1, 0.5, 1.
- The arb radius of every x_k is below 10⁻⁸⁷; f is 1-Lipschitz, so this does not affect the digits
  shown.
- f(1) = 0.82305 at the proton pin.

## Disclosure

The producer was run twice: once as registered, and once more after the two-form consistency
assertion on f was added. The numbers are identical. No word, colour range or value of q was
changed after seeing a result.

## What this does not say

- It is an evaluation at two values of q with a rigorous truncation bound, scope (a); nothing is
  proved for other q.
- It compares the Borromean word with one longer word. It does not find the cheapest word, and it
  does not say the Borromean word is wrong: only that "least cost in this chart" cannot be the
  reason for choosing it.
- The chart is the provisional production chart, whose orientation and sign are adopted, not
  derived. In the opposite sign convention the order of the two costs reverses.
- It does not derive the commutator rule, the zero-linking premise or the dictionary.
