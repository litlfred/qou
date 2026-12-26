/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseOfTetrahedron.GoodPhase

/-!
# The phase of a tetrahedron

`phase y = ∑ l θ - 2 gvol y`, the sum over the six edges of the length times the exterior angle, minus twice the
volume. By Schläfli's formula its derivative in an edge is the exterior angle there, it is invariant under the
symmetries of the tetrahedron, and it has the limit `π (f + a + c)` at a flat tetrahedron: it is the function in
the asymptotics (`phase_isPhase`).
-/
