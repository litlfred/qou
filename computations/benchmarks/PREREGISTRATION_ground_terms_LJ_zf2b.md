# Preregistration addendum: zf2b ground terms L and J (milestone qou-zfm0)

Written 2026-12-19, before any script computes L or J. This adds one route
to the zf2b row of `PREREGISTRATION_blocked_zfm0.md` and to
`PREREGISTRATION_ground_multiplicity_zf2b.md`. It moves no bar: the zf2b row
says "reported as a count; no bar", and that stands. The M+H1 multiplicity
result (35/36) is not re-scored.

## Observable

For each neutral atom Z = 1..36, the ground level written as
`(2S+1) L_J` with its parity. Four counts are reported, each out of 36:

1. L matches,
2. J matches,
3. parity matches,
4. full-level matches (2S+1, L, J and parity all equal).

All are dimensionless integers. The comparison values are the NIST ASD
ground-level strings already cited in `ground_multiplicity_zf2b.py` (same
query, same access date); no new data are fetched.

## Route M+H1+H2+H3 (one route)

Steps 1 to 3 are the M+H1 route, unchanged: Madelung order (Selected input),
inner shells first (Conditional on `conj:shell-filling-cost-separation`),
unpaired first (Conditional on `conj:shell-filling-pairing-gap`). The
predicted configuration has at most one open subshell, `l^N`.

4. **H2, largest L among the largest-S terms of `l^N`.** Status: **Selected
   input** (Hund's second rule; no QOU route). The terms of `l^N` are found
   by exact enumeration of the Slater determinants (M_L, M_S table), not by a
   formula.
5. **H3, the J of the ground level.** Status: **Conditional** on the named
   hypothesis H-zeta: the one-electron spin-orbit constant of the open
   subshell is positive, `zeta_nl > 0`. H-zeta is not derived in QOU. Given
   it, the rest is derived, not selected: on the stretched determinant
   `|L, M_L = L, S, M_S = S>` of the H1+H2 term the projection theorem gives
   `<sum_i zeta l_i.s_i> = zeta_LS * L * S`, so

       zeta_LS = zeta * (sum over electrons of m_l * m_s) / (L * S),

   computed in exact rationals from the determinant. The ground J is
   `|L - S|` when `zeta_LS > 0` and `L + S` when `zeta_LS < 0`; when L = 0 or
   S = 0 there is one J, `L + S`. The sign change past half filling comes
   out of this computation; it is not put in.
   Literature: E. U. Condon and G. H. Shortley, *The Theory of Atomic
   Spectra* (1935), ch. 7 (spin-orbit in LS coupling, inverted multiplets);
   R. D. Cowan, *The Theory of Atomic Structure and Spectra* (1981), §11.
6. **Parity** `(-1)^(sum of l over electrons)`. Derived (counting only).

## Diagnostic (unscored)

The same steps 4 to 6 run on the NIST ground configuration instead of the
predicted one. That uses a measured input, so it is reported separately and
not scored.

## Pass test

None, as the zf2b row says. The four counts and the list of misses are the
result. Cr and Cu stay in the denominator.

## Bean

qou-zf2b stays open after this run: H2 stays a selected input, H-zeta stays a
named hypothesis, and the two Phi_1 comparisons of
`rem:shell-filling-rule-aufbau-hund` are not touched.
