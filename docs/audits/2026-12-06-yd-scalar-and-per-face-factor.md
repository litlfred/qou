# Y-Delta scalar and the per-face factor z_D (exact Kauffman-bracket / Potts test)

Scope (a). Probe: `computations/probes/yd_star_triangle/`. Exact sympy in q, mpf (60 dps) at q0. Nothing wired, nothing Derived.

## Disclosure
No preregistration file was committed first: the exact Potts form was found while exploring the Hecke test, and I did not write the preregistration retroactively. The predictions I held going in were (P1) star equals triangle times a scalar for equal-handed crossings, (P2) the scalar is z_D. **P1 was wrong** (see 1 and 2).

## Literature first
Corpus: PR 12264 (fresh-strand star, A<=5), PR 12291 (star = one fresh crossing x two edge letters), PR 11113 / `kennelly-duality/findings.md` (Y-Delta commutes with duality, c -> 1/c), `potts_star_triangle_condition_probe.py` (condition v1 v2 v3 = Q(Q+v1+v2+v3)), thread note `/mnt/project-files/yd-rmatrix-lit/findings.md` (Kennelly rescales the weighted tree count by S = c1+c2+c3; arXiv:2005.10288). Not read this session: Kauffman bracket section of arXiv:0710.4152, Wu RMP 1982, Kauffman-Lins.

## Setup
sigma = q - e, delta = q + 1/q, Q = delta^2. Tait/Potts edge weight of a crossing: v(sigma) = -delta/q, v(sigma^-1) = -delta q. Star with weights x_i, boundary spins a,b,c, summed centre spin: Z_Y(p) = sum_s prod(1 + x_i delta(s,s_i)). Triangle: prod(1 + y_ij delta_ij). Y = W * Delta needs W = Q + sum x, y_ij = x_i x_j / W, and the closing condition x1 x2 x3 = Q (Q + sum x).

## Results (probe `yd_exact_probe.py`, witness `yd-exact.witness.json`)
1. **Equal-handed star fails exactly.** For (sigma,sigma,sigma) and (sigma^-1 x3) the closing condition has residual -(q-1)^2 (q+1)^2 (q^2+1)^3 / q^6 (and /q^4): zero only at q = +-1. So at q0 there is **no** scalar W and triangle of any weights with star = W * triangle. This is the exact reason the equal-handed fresh-strand star of PR 12264 is not a clean per-face step (its e = 0.48 to 0.70). It also matches the Hecke test (`star_vs_triangle.py`): conditional expectation of the star over the fresh strand, in H_4 -> H_3, is proportional to no triangle word of any order or handedness (0 of 48 star words x 48 triangle words), and in the TL quotient (`tl_blocks.py`) the trivial-block and 2-block ratios disagree.
2. **Every mixed-handed star closes identically in q.** All six mixed patterns satisfy the condition, and the triangle weights are themselves crossing weights. Example (sigma, sigma, sigma^-1): W = -(q^2+1)/q^2 = v(sigma), triangle letters (sigma, sigma^-1, sigma^-1). Example (sigma, sigma^-1, sigma^-1): W = -(q^2+1) = v(sigma^-1), triangle (sigma, sigma, sigma^-1). So Y-Delta in Kauffman-bracket form is exactly Reidemeister III on the Tait graph (the equal-handed braid word is the mixed Tait pattern, because shading flips the weight), and **the scalar is exactly one crossing weight**.
3. **The scalar is 1/z_D up to a crossing unit.** At q0: W = -1.811653754365758058132215, z_D = 0.6126880371464652515958299, and W z_D = -q0 = -1.109978582751380807591669 (exact: delta/q * q^3/(q^2+1) = q). So Z_Delta = Z_Y / W = (z_D / (-q)) Z_Y: the triangle equals the star times z_D, up to the framing unit -1/q. This is a derivation, in the Potts normalisation, that **z_D is the inverse Y-Delta scalar**, for admissible (mixed-handed) stars.

## What this does and does not give
- Gives: a geometric reason z_D appears per triangle: replacing a star (fresh centre vertex) by a triangle divides by the Y-Delta scalar, W = Q + sum x, which equals one crossing weight and equals -q/z_D.
- Does **not** give: the exponent n_t/n_e. (i) The relation is Delta = (z_D/(-q)) * [star with summed centre], not Delta = z_D * [rest]; the star's own value is not neutral (conditional expectation of the 3-crossing star is not a single Markov step, Hecke test above). (ii) The unit -1/q and the change of writhe between star and triangle are not translated into the TL/Markov normalisation of PR 12264; this needs its own check. (iii) Shared edges: one Y-Delta per face is not independent when faces share edges (the same obstruction PR 12291 reports: two private edge letters per face). (iv) Only a local identity; no global face count.
- Interaction with the user direction "all braid relations act": the Hecke relation, R-II (checked in `hecke.check`), braid R-III (checked) are all used in the Hecke test; the Y-Delta identity above is the Tait form of R-III. SU(4) channels were not tested separately.
- Interaction with the Kennelly note (response unchanged, S rescales the tree count, Y has n_t = 0 and Delta has n_t = 1): in Potts form the rescale is Q + sum x = W, identical in role to the Kennelly S, which supports using W (not the triangle count) in any Y-Delta-consistent share. Not tested against the share candidates.

## Next, not done
Translate -1/q and the writhe change into the Markov-trace normalisation and test on a closed A<=5 complex that Z_Delta/Z_Y = z_D (-1/q)^k with k fixed by writhe; then decide whether a share defined through W (response-matrix style) reproduces n_t/n_e or replaces it.
