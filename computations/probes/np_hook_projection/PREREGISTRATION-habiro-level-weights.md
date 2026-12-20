# Preregistration: Habiro level weights for the tower (2026-12-13)

Owner, this thread: "Literature first" (16:44Z), then "go" (16:46Z). Source read: Habiro 2008,
*A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres*, Invent. Math. 171,
arXiv math/0605314 (open access), §6.1, Lemma 6.1, eq. (6.2):

    V_n = Σ_{i=0}^{n} [n+i+1 choose 2i+1]_q · P_i ,   P_i = Π_{j<i} (V_1 − v^{2j+1} − v^{−2j−1}),

the expansion of the colour-`n` (spin n/2) module in Habiro's cyclotomic level basis `P_i`. Masbaum 2003
(held, `agt-v3-n1-p17-p`) gives the skein version. Scope (a); nothing wired; no weight adopted.

**Reading.** Level `i` of our jet tower is Habiro's level `P_i`; the level weight is the coefficient of
`P_i` in `V_n` over the coefficient of `P_0`:

    w_i(n) = [n+i+1 choose 2i+1] / [n+1],   i = 0..n   (finite tower, zero above i = n).

Choice of `n` is not free; two readings, fixed now:
- **H1, n = 1**: the nucleon core sits in the (2,1) block, which is spin 1/2. `w = (1, 1/[2])`.
- **H2, n = 3**: three strands, top colour spin 3/2. `w = (1, [5]/[2], [6]/[4], 1/[4])`.

Quantum integers in `q` (`[k] = (q^k − q^{−k})/(q − q^{−1})`); a second spelling in `v = q^{1/2}` is not
tried (Habiro's `v` is our `q` under the corpus convention `[2] = q + q^{−1}`; recorded, not varied).

**Disclosed before scoring.** Rough mental estimate only: H1 has `w₁ ≈ 0.50`, so it lowers the cell
(≈ −1.8 %). H2 has `w₁ ≈ 2.6` (classical 5/2), so it should land a few tenths of a percent above target.
Part 4 found that only `w₁` matters at this order. **Prediction: H1 miss (below), H2 near but above;
a hit (within 0.1 % of `T_need`) is not expected.** Even a hit would not be adopted without a derivation
of why the tower level is Habiro's level and why `n = 3`.

Decoys: `x → c·x`, `c ∈ {0.5, 0.7, 1.3, 1.5, 2}`; also `n = 2, 4, 5` reported as controls (not readings).
