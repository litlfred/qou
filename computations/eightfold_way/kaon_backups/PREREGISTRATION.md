# Preregistration: kaon selection N40, the backup routes (2026-12-12)

Bean qou-mk34. Coordinator thread card "Which route should close the kaon selection
m_K^2/m_pi^2 = [3][4]?" (eightfold thread). Owner standing rule (2026-12-06): after the chosen
option, run the OTHER options as backups and report each. `def:mass-identity` stays the trace;
every outcome below is Conditional or negative, nothing is wired, no datum is adopted.

Target (kept OUTSIDE every search space, used only as the final comparison): [3]_q[4]_q,
equal to 12 at q = 1. The measured ratio is not used.

## Option 1, mass functional beyond the trace (new part only)
Prior work covered monodromy trace, dilatation, determinant, Alexander and Burau on the clasp
pair (3,3), (3,5) (PREREGISTRATION_nontrace_meson_masses.md) and any-word traces at q = 1
(round 2, section 3). Untried here: the **q-derivative energy** U_w = -q d/dq log T_D(w) and the
**normalised logarithmic derivative at q = 1**, on the convention-D trace
T_D = [4] chi_(3) + [2] chi_(2,1) of H_3(q).
- Words: the clasp family beta(n1,n2) = s1^n1 s2^-n2 s1 s2^-1, 1 <= n1,n2 <= 7.
- Test A: for the owner pair (pi, K) = ((3,3), (3,5)), is U_K/U_pi (or its square, or inverse) = 12?
- Test B (selection count): over all ordered pairs of family words, how many give ratio exactly 12?
  A nonzero count with a pair not singled out by the corpus is a selection, not a derivation.
Pass: Test A true. Selection verdict if only Test B is nonempty.

## Option 2, rank-3 generation factor (Conditional candidate)
Add a generation module G = rank 3 under a third quantum group U_q(sl_3)_gen (candidate datum,
adopted by nobody). Search space: all irreps (a; (b1,b2); (c1,c2)) of
U_q(sl_2) x U_q(sl_3)_col x U_q(sl_3)_gen with cost a+b1+b2+c1+c2 <= 3, q-dimension
[a+1] * [b1+1][b2+1][b1+b2+2]/[2] * (same for c).
- Test C ("generation tag" rule): kaon channel = pion channel tensored with G, everything else
  equal. Ratio is dim_q(G) = [3]. Pass only if equal to [3][4].
- Test D (selection count): the number of ordered pairs (X,Y) in the search space with
  dim_q X / dim_q Y = [3][4] exactly, versus the number of ordered pairs. A pair count above 1
  means the datum does not select.
- Test E: does any rule that does not name 12 or [4] produce a [4]? (CORRECTED in the audit: [4] already occurs in octet-type isotypes.)

## Option 3, keep Selected
Not a probe. Record: selection, GMOR import named (Gell-Mann-Oakes-Renner 1968, Weinberg 1977,
Okubo 1962), `def:mass-identity` unchanged, bean qou-mk34 stays open. Written in the audit.

## Disclosure
Test C's value [3] is visible without computing. The probe is run to make the count in D exact and
to show E, not to discover C.
