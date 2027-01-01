Part 1 is the congruence $a - b = 0$ in $\mathbb Z/3$ (`neutral_iff_mod`) together with additivity of the difference
(`triality_add`, `neutral_add`). For part 2, $m + 3n \equiv m + 3n' \pmod 3$ (`decomposition_neutral`). Conversely, if
$a \equiv b \pmod 3$ and $a \le b$, take $m = a$, $n = 0$ and $n' = (b - a)/3$, and symmetrically when $b \le a$
(`neutral_decomposition`). The cases in part 3 are decided by computation (`single_quark_not_neutral`,
`diquark_not_neutral`, `four_quark_not_neutral`, `tetraquark_neutral`, `pentaquark_neutral`). For part 4, $\mathbb Z/3$ is a
field and $2 \ne 0$ there, so $2x = 0$ exactly when $x = 0$ (`trialityWeighted_eq_zero_iff`,
`identification_invisible_to_selection_rule`).
