# Nucleon generator-assignment spread (scope a)

Preregistered in the docstring of `computations/probes/s5_averaging/nucleon_assignment_spread_probe.py` (P1-P4). No assignment was chosen: all 8 generator assignments x 2 Hopf orientations (16 readings) of `nuc11_constructed` are reported.

Literature: the Edie-Michell-Morrison and Calegari-Morrison-Snyder papers do not address nucleon words; nothing in them selects a generator assignment.

## Result (output: `nucleon_assignment_spread_out.txt`)
- net(Delta): 6 distinct values, -0.250674 to -0.204684 (spread 0.0460).
- net(n): 12 distinct values, 0.797566 to 1.022095.
- No quantity is assignment-independent (P2 false).
- Needed |eps| = 0.78233343/4.54503176 = 0.17212936; no reading is within 1e-3 of it (P3). Every reading is more negative than -0.2047.

## Scope
Scope (a): a closed-form census of the stated words, not a full multi-strand binding run. It says the assignment ambiguity alone moves net(Delta) by about 0.046, which is a systematic to carry, and that it does not reach the needed value. It does not exclude other ingredients.
Zamolodchikov/tetrahedron relation stays a named open class (needs a braided monoidal 2-category); the spread gives no sign that it is needed.
