# Preregistration: the binding cost read on a strand of degree k

Written and committed before `strand_binding_cost_probe.py` is run (2027-01-01). Research only: no page,
witness, production number or ruled choice changes. Nothing is compared with a measured value.

## Setting

`Y` is a Hecke strand of degree `k`: its crossing is `r g`, `g` with eigenvalues `q` and `-1/q`. `D_mu(k)` is the
quantum dimension of the channel `mu` (hook-content formula at `[k]`). For a word `W` on `n` strands and colour
`j` (each strand coloured by `S^j Y`), with channel traces `t_mu` and multiplicities `d_mu`,

    x_j = (Sum_mu D_mu t_mu)^2 / ((D_(j))^n Sum_mu D_mu t_mu^2 / d_mu),
    cost = Sum_j w_j (f(x_j) - f(1)),   w_j = D_(j) / [k]^j     (one-row tower),

with the production slot function `f`. At `k = 2` this is the formula of `def:mass-tower-colour-fidelity`.

## Words (fixed now; all of them are reported)

Production three-strand words `p`, `n` (cell P, `atom_braid_word_3A`), `G` = (s0 s1^-1)^3 (cell G), and the
electron word `E` = s0 s1 s0. Averaged letters are read as production reads them: half the sum of the unframed
crossing and its inverse. The unframing of `S^j Y` is `q^-(j k + j(j-1))` against `g`.

## Checks (pass / fail stated before running)

- C1. At `k = 2` the engine reproduces the witness `M_by_K` of `p`, `n`, `G` to 1e-30 for `K = 1..20`.
- C2. Column removal: for three strands the channel `mu` with `m` full columns at colour `j` is the two-row
  channel `mu - (m,m,m)` at colour `j - m`, each crossing multiplied by `-1/q`, for every braid word. Tested
  against an independent seminormal model of `H_6(q)` cut by three symmetrisers, colour 2, exact rational `q`.
- C3. `Sum_mu D_mu d_mu = (D_(j))^3` at `k = 2, 3, 4`.
- C4. `0 <= x_j <= 1`.

## Reported whatever they are

1. Exact rational functions of `q`: `x_1` at `k = 2` and `k = 3` for the four words, and the share of the channel
   `(1,1,1)` in numerator and denominator.
2. At the pin `q0` of `_li_2_q_util.load_q_50dps` (proton pin): cost at `k = 2` and `k = 3`, `K = 20`, with the
   exact tail bound `f(1) Sum_{j>K} w_j`.
3. The quark strand `W (x) F` with colour in the singlet, (i) averaging the crossing of `F` only, (ii) averaging
   the whole crossing.

No reading is preferred by its number. Which strand a word is read on is argued from the definitions only.
