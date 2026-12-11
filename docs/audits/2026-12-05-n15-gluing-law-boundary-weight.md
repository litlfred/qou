# N15 trace layer against the gluing law of PR 12006 (2026-12-05)

Question: does the gluing law det(L - t) = det(int1 - t) det(int2 - t) det(Lambda1 + Lambda2)
give a handle on the N15 layer choice (classical Tr/2 against quantum trace on V_1)?
Exact, no measured values.

## Literature (pointers; not re-opened this session)
Schur determinant formula; Kron (1939); Dorfler-Bullo (2013). Same sources as the
Kron/Schur note of this thread.

## Result (scope a, negative)
The only place a trace layer can enter a network is the boundary metric M_B in the
generalised problem det(L - t M). The gluing law holds for every positive diagonal M_B:
det(L - tM) = det(int1 - t) det(int2 - t) det(Lambda1 + Lambda2 - t M_B).
Checked exactly (sympy, symbolic weights, two triangles glued at a vertex with boundary
weight m): probe `computations/probes/gluing_boundary_weight_probe.py` prints True.
So the law is valid whichever layer is supplied (m = 1 classical, m = another value),
and the poles depend on m. The law therefore cannot select the layer. It preserves
whatever it is given, as with the Kron and Y-Delta moves.

## Reading
A handle would need the layer to be forced by a closure property, as the quantum trace
was in `StrandRemovalForcesQuantumTrace`; the commutative network has none. N15 stays
open: the layer, and then the constant (1/2, 1/[2]_q or 1), are owner/derivation inputs.
Not claimed: any statement about the noncommutative (matrix-weighted) glued setting.
