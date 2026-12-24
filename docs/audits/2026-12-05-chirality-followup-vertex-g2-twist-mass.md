# Chirality follow-up: weak-vertex placement, G2 twist and the isospin slope, weighted mirror mass (2026-12-05)

Follows `2026-12-05-chirality-audit-beta-binding-mass.md` (PR 12165). Scope (a); nothing wired; no measured value
chooses anything. Three preregistered probes (each `PREREGISTRATION.md` committed with the probe):
`computations/probes/{weak_vertex_placement, g2_twist_isospin_slope, chirality_audit/PREREG_mass_weights.md}`.

## 1. Weak-vertex placement and g_A as a J-inserted trace ratio
**Corpus rules read, and what they fix.** The vertex is one-sided: `W_L = q^-1 J`, `W_R = q J` (OneSidedWeakVertex), and
`W - s = -h P_L` (WeakVertexLeftProjector), so a left-handed current is `P_L = (1 -/+ J)/2`: V is the identity insertion and
A is `J`. n and p share the core word `V^3 = (s0 s1^-1)^3`, with n -> p a relabel and no fold (folding-word record). That fixes
*what* is inserted and *into which word*; **no corpus rule fixes the slot or the generator.** So all 14 placements were
enumerated before computing: generator g in {0,1}, slot k in 0..6.

| result (exact; q = 11/10 shown only as an illustration) | value |
|---|---|
| local one-sided ratio `(W_R - W_L)/(W_R + W_L)` | exactly `h/[2]`, any placement; zero at q = 1 (0.0950 at q = 11/10) |
| `rho = f(J inserted)/f(V^3)`, all 7 slots with generator 0 | identical: 0.49059 |
| `rho`, all 7 slots with generator 1 | identical: 0.50141 |
| `rho` at q = 1 | 1/2 for both |
Predictions P1-P3 held. So: (i) the slot does not matter (cyclicity), only the generator does, giving a **spread of two values,
0.4906 and 0.5014, 2.2 % apart**; (ii) `J` is bar-invariant, so `rho` is mirror-even and equals 1/2 classically. The only
chirality-odd part of the V-A structure is the scalar `h/[2]` (about 0.095), and it is placement-independent. I did not compare
to any measured g_A and no placement is selected. Consequence: the corpus's one-sided vertex gives an axial-to-vector ratio whose
odd part is small and whose even part is classical, so it is not a candidate for the large g_A / Q_beta gaps either; the
spin-isospin matrix element (`5/3` family, `2026-12-05-ga-np-folding-qwigner-eckart.md`) remains a different object from `J`.

## 2. The G2 twist T(T+1) as the missing isospin slope of the beta step
Corpus: block scalar `q^{2c}`, `4T(T+1) = d^2 + 2|d|` on the lowest block, step `4d / 0 / 4d-8` (IsospinCasimirTwist, sorry-free);
lowest block is the ground-state reading S2, conditional on `TwistGroundState` with no instance (G5); PR 12085 leaves the scale
underived, PR 12133 found 0 hits in 42 Casimir-ratio trials. Probe on the 1009 beta- transitions: remainder
`r = need - model - Pauli` against three one-scale shapes (twist `s(d)`, twist with 1/A, classical `(4d-4)/A`).

| sample | C0 s(d) | C1 s(d)/A | C2 (4d-4)/A | with intercept (post hoc), best R^2 |
|---|---|---|---|---|
| all 1009, no intercept R^2 | -0.112 | -0.126 | -0.106 | 0.025 |
| odd A (501) | -0.176 | -0.170 | -0.150 | 0.036 |
Predictions: P2 held; **P1 and P3 failed** (A-independent twist is not worse than the 1/A version; fitted scales negative).
Reading: after the Pauli ladder there is no isospin-slope left for any of these shapes to explain (R^2 below 0.04 even with an
intercept), so the twist is **not** the missing piece of the beta-Q slope in the present model; the Pauli ladder has already taken
the asymmetry. This is a scope-(a) negative about these three shapes at one scale each, not an exclusion of the twist.
**Conditional-row assessment: not a candidate.** A row needs a compiled Lean class that states the claim, and the claim needs a
derived scale and a trace-to-energy map; neither exists (G5 open, PR 12085 scale 122x short), and the data give it no support.
Nothing to ask before wiring.

## 3. Mirror test with strand weights and framing
Jimbo R on `(C^2)^3`, `K = diag(q, 1/q)`, framing correction from the K-partial-trace scalars (`a' = q^2`, `b' = q^-2`), weight
sectors nu = 2 (uud) and nu = 1 (udd). Electron (s1 s2 s1) and trefoil differ from their mirrors in the total and in both
sectors (Q1 held, Q3 held: all vanish at q = 1). **Q2 failed**: V^3 is mirror-even in the total and in each sector separately.
So the braid mirror does not split p from n; the n-p sign bit is the *bar* involution with u <-> d, not crossing reversal.
This agrees with the chiral-holonomy result (no braid word separates T_z = +mu from -mu) and with Route A (mirror = T).

## What changed in the table of PR 12165
- g_A row: placement-independent odd part `h/[2]`; slot irrelevant; generator spread 2.2 %; even part 1/2.
- G2 twist row: no support for the shape in the remaining beta step; not a Conditional candidate.
- Mass row: the weighted electron and trefoil traces are mirror-odd in every sector; V^3 is even in every sector.
