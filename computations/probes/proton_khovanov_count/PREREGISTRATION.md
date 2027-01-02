# Preregistration: is F_Bor a graded Euler characteristic, and does the muon obey the same rule? (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows `2026-12-26-proton-slope-from-gluing`. The constant 12 is not touched.

**Known, used without computing.** The unnormalised Jones polynomial J of a link is the graded Euler characteristic of its Khovanov complex C (Khovanov 2000). For a non-split alternating link the homology is thin and fixed by J and the signature (Lee, arXiv:math/0201105).
C is a complex of graded modules over `B_c = Z[x_1..x_c]/(x_i^2)`, one x per component, and `[2]^c` is the graded count of B_c. `[n]!/q^(n(n-1)/2)` in `p^2` counts the cohomology of the flag variety Fl_n.
V closes to the unknot, V^3 to the Borromean rings.

**Rule sought.** `slope(w) = v(w) G(w) Vol(4_1)/hbar^2`, where G(w) is the Euler characteristic of a complex K(w) built the same way for both words, and v(w) is a whole number.
The muon check: K(V) must collapse to one term, G(V) = 1 with v(V) = 1. The proton needs `v G = 2 F_Bor`.

**Rules for G, with n = 3 strands and c = number of components of the closure.**

| rule | G(w) |
|---|---|
| R1 | J / [2], reduced |
| R2 | J |
| R3 | J / [2]^n, normalised per strand |
| R4 | J / [2]^c, normalised per component |
| each with S0 no factor, Sn `[n]!/q^(n(n-1)/2)`, Sc `[c]!/q^(c(c-1)/2)` | |

**Pass for G.** `G(V) = 1` and `G(V^3) = F_Bor` as identities in q. **Pass for the slope.** In addition v(V) = 1 and v(V^3) = 2 from one definition of v. The definitions available are the bundle volumes of the last audit (1 and 3, 2 and 6, 1 and 1, 2 and 2, 1 and 0)
and the readings of the 2 on main: crossings between two strands (K3), rotations of the word (K7), dimension of the (2,1) block, site-bond count (each pair of parts counted twice).
**No-go** if the muon fails, or if no v gives 1 and 2.

**Disclosure.** I noticed before writing this that R4 with Sc should pass for G, because c = 1 for V and c = 3 for V^3. So its pass is an observation and not a blind success, and it is one of 12 rules. I expect v to fail.
A check I have not computed: the same rule on the tau connector `s0^3 s1^-1`.
