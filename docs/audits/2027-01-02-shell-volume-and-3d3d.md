# Triage: `conj:two-bridge-shell-volume` and `conj:mirror-3d-3d-correspondence` (2027-01-02)

Thread "Lean the volume, spectral-sequence and faithfulness leads". Claimed in the conjecture-drain claims file. No page is changed here.

## Literature first

- Lackenby, as quoted by Marché: `v₃ (n − 2)/2 ≤ Vol(p, q) ≤ 16 v₃ (n − 1)`, where `n` is the length of the continued fraction.
- Futer's appendix to Guéritaud (2006) gives the sharper bounds that the block already uses.
- J. Marché, *A formula for the volume of two-bridge knots*, arXiv:2403.07133 (2024). It gives a closed formula for the Bloch invariant through Fox derivatives. The sum runs over `j ≤ (p − 1)/2`, and the formula states no locality in the word and no average.
- Baker–Futer–Purcell–Schleimer, *Large volume fibred knots of fixed genus*, Math. Res. Lett. 31 (2024). It treats special two-bridge families only.
- The searches (Jan 2 2027) found no result on the average, or the limiting distribution, of two-bridge volumes over a shell `q < N`. There are distribution results for other two-bridge invariants: signature (CLT, arXiv:2604.21107), braid index (arXiv:2401.08388) and crosscap number (arXiv:2501.03099).
- Dimofte–Gaiotto–Gukov (2014); Terashima–Yamazaki (2011). Chung–Dimofte–Gukov–Sułkowski, *3d-3d correspondence revisited* (arXiv:1405.3663): the theory `T_DGG[M]` misses the abelian flat connections, in particular the trivial one.

## `conj:two-bridge-shell-volume`: a genuine open question; keep it a conjecture

Checks of the statement:
- The statement is correct as written.
- The torus links are exactly `q ≡ ±1 (mod N)`.
- The constants `2 v₃ · 12 log 2/π² = 1.7108` and `2 v₈ · 12 log 2/π² = 6.1757` check out.
- Porter's theorem is the right input for the mean of `n` at a fixed denominator.

Proposed reduction (not proved) to two inputs:
1. **Quasi-locality of the volume along the Farey word.** `Vol(b(N, q)) = Σᵢ f(a_{i−k}, …, a_{i+k}) + ε_k · n + O(1)`, with `ε_k → 0`. On main, the angles of the layered triangulation are the unique maximiser of a strictly concave volume functional (`word_hyperbolic`). So the input needs a decay estimate for how far a change of one letter moves the optimal angles. That estimate is the open geometric step.
2. **Pattern frequencies at a fixed denominator** (Bykovskii, Ustinov: statistics of finite patterns of partial quotients of `q/N` with `N` fixed). These are cited results from number theory.

With 1 and 2 the limit exists, and `c_SB` is the Gauss-measure mean of `f` times `12 log 2/π²`. Input 1 is where the work is. Its Lean counterpart would be a sensitivity bound for the maximiser on main's angle structures. That is a research project, not a drain item.

## `conj:mirror-3d-3d-correspondence`: the quantitative row compares two different sectors

The block's only quantitative claim is: "the Borromean Markov-trace coefficient `h⁴ = −3/4` reappears as the four-loop term of `Z_{T[B₃]}`".

- The `h⁴` coefficient is a Taylor coefficient at `q = 1`. The factor `1/4 = [2]_q^{-2}|_{q=1}` in `prop:borromean-h4-categorical-derivation` shows this. Taylor coefficients at `q = 1` are finite-type invariants, the expansion around the **trivial** flat connection, and they are rational.
- The loop expansion of the `S³_b` partition function and of the state integral of `T_DGG[M]` is around the **geometric** flat connection. It is `exp(−Vol/ħ-type) · (1-loop torsion) · (1 + Σ aₙ ħⁿ)`, with `aₙ` in the trace field. By CDGS, `T_DGG[M]` does not even contain the trivial connection.
- So the row compares the trivial sector with the geometric sector, and the equality can't hold in the form stated. A correct comparison would use the trivial-connection (Ohtsuki / Kontsevich-integral) series, which is what the framework's `h`-expansion already is.

Proposed verdict: turn the quantitative row into a remark that names the sector. Keep the qualitative DGG statement, a cited physics conjecture with partial mathematical proofs (invariance of the state integral), as the cited open problem. The page change needs Carl's card.

A cross-check of the trivial-sector reading: the Jones polynomial of the Borromean rings is `−t³ + 3t² − 2t + 4 − 2t⁻¹ + 3t⁻² − t⁻³`. At `t = e^h`, divided by `V(1) = 4`, its `h²` coefficient is `1/4` and its `h⁴` coefficient is `−35/48`. Both are rational, as every trivial-sector coefficient is. The framework's `−3/4` uses its own Markov normalisation and variable, so no match of values is claimed here.
