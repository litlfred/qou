# Is the reading-3 binding cap reached? The q = 1 answer (qou-brng)

Owner card (Carl, 2026-12-05 08:39Z): "Prove the cap is reached". Cap from PR 11711:
readout ≤ A·log₂(τ₃(V³)[2]³) − log₂[3A+1], which at q = 1 is n − log₂(n+1), n = 3A.

## Result

Human statement. At q = 1, a strand routing reaches the cap exactly when every non-trivial two-row
character vanishes. That happens only when n + 1 is a power of 2, by the binary routing with cycle lengths
1, 2, 4, …, 2^{k−1}. For a nucleus (n = 3A) that routing merges an odd number of times, while bond
words always merge an even number of times. **So at q = 1 no bond word reaches the cap, for any A.**

Proof sketch. The two-row characters of a routing with cycle lengths ℓ_i are χ_(n−k,k) = ψ_k − ψ_{k−1},
ψ_k = [t^k] Π(1 + t^{ℓ_i}) (k-subsets fixed). Reading 3 says ψ_k is non-decreasing up to n/2; the cap
needs all χ = 0, i.e. every coefficient 1, i.e. every 0..n is uniquely a subset sum of the ℓ_i: binary,
2^c = n + 1 (enumeration n ≤ 15 confirms: only n = 3, 7, 15). With n = 3A, 3 | 2^k − 1 forces k even
and n − k odd (Lean, `QOU/Nuclear/ReadingThreeCapParity.lean`: `even_of_three_dvd`, `odd_merges_at_cap`);
bond-vertex words are even permutations (`even_merges_of_vertex_word`, PR 11330).

Also confirmed: the max merge count of a reading-3 routing is n − ⌈log₂(n+1)⌉ for every n ≤ 15 (PR 9590).

## What it says at q0

Not settled. The q = 1 obstruction is a parity gap, so the q0 supremum over bond words is likely strictly
below the cap as well, but the q0 characters are not integers and the argument does not carry over. At
A = 2 the best q0 word found reads 2.96 against the cap 3.11.

## Literature

* Two-row characters as differences of fixed k-subset counts: James–Kerber, *The Representation Theory of
  the Symmetric Group* (1981), §2.3 (Young permutation modules M^(n−k,k)).
* Unique subset sums ⇒ binary: the uniqueness of base-2 representation.
* Cap: PR 11711; classical merge cap: PR 9590; parity of bond words: PR 11330.

Nothing fitted; AME not read.
