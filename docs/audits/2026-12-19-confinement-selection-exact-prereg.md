# Preregistration: exact port of the confinement-operator-selection producer

Date: 2026-12-19. Written before the first run.

**Question.** `computations/confinement-operator-selection.py` computes the
normal forms of the nine candidate confinement operators applied to the typed
quark crossings in float64. Do any of the values it records, or any figure the
paper displays from it, move when the computation is done exactly?

**Method.** `computations/probes/confinement_operator_selection_exact/probe.py`
repeats the same construction exactly. The construction is the candidate
operator times the crossings C(0,1;σ₀) C(0,2;σ₀) C(1,2;σ₁), with the crossing
for a u–u pair σ, for a d–d pair σ − h, and for a mixed pair σ − h/2. It is
reduced with the same rewriting rules, in sympy over Q(q). The probe then
evaluates at the proton q₀, read as an exact rational from the 50-digit string.
It recomputes nf, net, crossing energy, demand count and demand magnitude for
each candidate and nucleon. It also computes the characters χ_(3), χ_(2,1),
χ_(1³) and tr_M at z_D. There is no float64 anywhere; the readout is decimal
strings.

**Predictions.**
- P1. Every recorded witness value agrees with the exact value to better than 1e-12 absolute.
- P2. No figure displayed in `tbl:confinement-operator-selection-table1-data` or `-table2-data` changes at its printed precision (3 decimals).
- P3. The demand counts, which are sign tests on basis coefficients, are identical.

**What would count against.** A coefficient that is near zero in float64 and
changes sign exactly. That would change a demand count, and so the "Demand"
column and the minimum-action selection that reads it.
