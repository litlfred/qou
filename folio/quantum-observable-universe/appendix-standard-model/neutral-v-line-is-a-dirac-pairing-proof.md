*Part 1* (`vacuum_neutral`, `setCharge_univ`, `omit_line_charge`). The empty sum is zero. The full wedge has charge $2y_V + 3y_W = 0$, so omitting line $k$ leaves minus its charge.

*Part 2* (`lepton_zero`, `lepton_one`, `dirac_nu_iff_neutral_vLine`, `dirac_e_iff_neutral_vLine`). By part 1 the members of $L$ have charges $-(h + y_V)$ and $-(-h + y_V)$; the vacuum pairing asks one of these to vanish. For $\Lambda^2V$, $2y_V - (h + y_V) = -h + y_V$ and $2y_V - (-h + y_V) = h + y_V$, so again a line of $V$ must be neutral.

*Part 3* (`integral_singlets_without_neutral_line`). Direct evaluation.

*Part 4* (`commutant_scalar`, `neutral_vector_iff`, `no_invariant_vector`). Applying the commutation to $(0, 1)$ and reading the first entry gives $b = a$. A charge-fixed vector needs $(h + y_V)v_0 = 0$ and $(-h + y_V)v_1 = 0$ with $v \ne 0$, which over a domain is the vanishing of the product. $E v = 0$ and $F v = 0$ force both entries to vanish.
