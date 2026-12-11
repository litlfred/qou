# Star-triangle (Y-Delta) for the Tait-edge Potts weights (2026-12-05)

Question (from the PR 12006 / 12022 thread): does the Y-Delta move hold for the
weights v_e = -q^s [2]_q with Q = [2]^2, and at which q? If only at special q it
would single out a choice. Exact symbolic check, no measured values.

## Literature (pointers; not re-opened this session)
Baxter, *Exactly Solved Models* (star-triangle for Potts); Wu, Rev. Mod. Phys. 54
(1982) (Potts model, Y-Delta); Kauffman bracket and Reidemeister III.

## Result
1. Star to triangle for the Q-state Potts model (edge variable v = e^K - 1): the
   triangle weights exist iff v1 v2 v3 = Q (Q + v1 + v2 + v3), with
   v_ij' = v_i v_j / (Q + v1 + v2 + v3) and overall factor Q + v1 + v2 + v3.
   (Derived with sympy; probe `potts_star_triangle_condition_probe.py`.)
2. With v_i = -x_i t, x_i = q^{s_i}, t = [2], Q = t^2, the condition is
   t = x1 + x2 + x3 - x1 x2 x3.
3. Convention [2] = q + q^-1 (probe `potts_star_triangle_tait_weights_probe.py`,
   s_i in -2..2): it holds IDENTICALLY in q exactly when two of the three
   Goeritz weights are +1 and -1 (the third is arbitrary); otherwise only at
   q^2 = 1. Convention [2] = q^(1/2) + q^(-1/2): only q = 1 for these ranges
   (two further isolated real roots appeared at s = (-2,-2,1), (-1,2,2); they are
   not structural and were not pursued).
Reading: the identical case is the Kauffman-bracket Reidemeister III (a crossing
and its mirror in the star), so Y-Delta is the RIII move already built into the
weights; it is not an extra condition on q.

## Verdict
No selection of q: Y-Delta holds for all q on the RIII-type triples and only at
q = 1 otherwise. Scope (a) negative for singling out an electroweak choice; the
RIII-type triples are a consistency check on the weights. The convention q = A^2
and [2] convention remain unfixed upstream (PR 12022), so the second case is
convention-dependent.
