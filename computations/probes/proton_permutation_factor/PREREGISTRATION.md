# Preregistration: is the permutation factor of F_Bor forced? (2026-12-26)

Beans `qou-ku91`, `qou-w9n2`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Follows `2026-12-26-proton-khovanov-count`. The factor is `L_c = [c]!/q^(c(c-1)/2) = sum over S_c of p^(2 length)`, p = 1/q, with c the number of components.

**Already on main, not retested.** `L_3` is the Schur element of the sign character, the scalar in `x^2 = L_3 x` for the monic singlet x, and the colour closure of x. The bar-invariant generator gives `[3]!` instead, with no `q^-3` (`ProtonNormaliserBarSchur`).
The singlet normalised to a projector gives 1, and the owner's card of 2026-12-15 records the monic singlet as a named choice. So no route through the norm of the symmetriser alone can count as forced unless a new input fixes the scale of x.

**Forced means:** a rule already on main, or true for any sum over orderings, with no free normalisation, gives `L_3` for V^3 and 1 for the muon connector (c = 1).

| # | candidate | how it would arise |
|---|---|---|
| P1 | norm of the symmetriser on c components | `x^2 = L x` |
| P2 | sum over orderings with the canonical trace | `sum_w t(T_w T_w^-1)` and `sum_w t(T_w T_{w^-1})` |
| P3 | sum over orderings of the closed strands | `sum_w tr(T_w b T_w^-1) / tr(b)` and `sum_w tr(T_w b T_{w^-1}) / tr(b)`, b = V^3 |
| P4 | closure with the singlet inserted | `tr(x b) / tr(b)` |
| P5 | identical components: symmetric functions of the c variables x_i | Hilbert series of invariants over that of all functions |
| P6 | labelled components: all functions over the symmetric ones | the inverse of P5 |
| P7 | the same module, no extra factor: `C tensor^L H*(Fl_c)` over `B_c` | needs `x_i^2 = 0` in `H*(Fl_c)` |

**No-go** if every candidate that gives `L_3` contains a normalisation or a choice that main does not fix.

**Disclosure.** By hand I expect P1 and P6 to give `L_3`, P2 to give 6, P5 to give `1/L_3`, and P7 to fail for c = 3. P3 and P4 I have not computed.
