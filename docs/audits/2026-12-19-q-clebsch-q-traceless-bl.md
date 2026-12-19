# The q-Clebsch −q^{±4}[3]_q as the q-traceless B − L weight

First step on bean `qou-8jld` (prove or refute `conj:heavy-quark-yukawa-boundary-locks`), 2026-12-19. This derives the value of the Clebsch g from one structural hypothesis. It does not prove the locks.

## Literature first

- Classical: the Georgi–Jarlskog Clebsch −3 is the lepton entry of the traceless B − L generator diag(1, 1, 1, −3) of su(4) on the fundamental (Georgi–Jarlskog 1979). The corpus already has this as `georgi_jarlskog_BL_trace_zero`.
- Quantum trace: for U_q(sl_n), the trace that is invariant under the adjoint action is the quantum trace, weighted by q^{2ρ}. On the sl₄ fundamental the weights are (q³, q, q⁻¹, q⁻³).
- A web search for a q-deformed Georgi–Jarlskog Clebsch found no prior statement. The closest is a q-deformation treatment of SU(2)_L×SU(2)_R×U(1)_{B−L} (hep-th/9407162), which does not give this factor. A corpus grep found no prior derivation of the value −q^{±4}[3]_q.

## Result (Lean, `QOU/StandardModel/QTracelessBLClebsch.lean`)

The setting is a generic `[CommRing R]` with `q * qinv = 1`, with no division. The axioms used are `propext` and `Quot.sound`.

- `qTrace4_lepton_last`: the quantum trace of diag(1, 1, 1, λ) is q⁻³(λ + q⁴[3]_q).
- `qTrace4_lepton_first`: the quantum trace of diag(λ, 1, 1, 1) is q³(λ + q⁻⁴[3]_q).
- `lepton_last_iff` and `lepton_first_iff`: the matrix is q-traceless if and only if λ = −q^{±4}[3]_q.
- `end_slot_values_are_qClebsch`: the two end slots give exactly the two values in the conjecture's field `clebsch_eq`.
- `middle_slot_value`: a lepton in the second slot gives λ = −(q² + q⁻² + q⁻⁴). This is a different Laurent polynomial with the same classical value −3.

## Reading

Suppose the Georgi–Jarlskog Clebsch is the B − L weight of U_q(sl₄), made traceless with the quantum trace, with quark entries fixed at 1 and the lepton at an end of the weight chain. Then g = −q^{±4}[3]_q is forced, and the sign of the exponent is which end the lepton sits at. The conjecture states both the value and the sign freedom as hypothesis; here they become consequences of that one hypothesis.

Still open:
- why the lepton sits at an end slot and not a middle one: the classical limit cannot tell, since all give −3;
- why the B − L weight is the Clebsch at all, that is, where the 15 / 45 coupling of the second generation comes from;
- the locks y_b = y_τ, y_μ = −g y_s, y_d = −g y_e and the charm lock.

No row tier changes.

## Also in this branch

None. The compile break on main in `QuarkMassConditionalConjectures.lean` (a stale field name) is fixed separately on `claude/fix-quark-conditional-bridge-field-2026-12-19`.
