---
# qou-7l3e
$schema: bean/1.0.0
title: 'Lean: cable-closure trap identity τ₆((x⊗y)R33) = z³τ₃(x·y·Δ₃²)'
status: completed
type: task
parent: qou-splp
created_at: 2026-12-01T00:09:28Z
updated_at: 2026-12-01T09:07:00Z
---

Requested by the M_tower lead (2026-12-01). Route (from F8): prove the B₆ word identity on BraidGroup words, i.e. (x⊗y)·R33 is conjugate to a triple stabilisation of x·y·Δ₃²; then apply the abstract Markov axioms three times. Needs an H₆ Markov-trace interface. Evidence: numerical, PR #10540 (f10j_cable_probe.out.txt: τ₆((x⊗y)·R33) = z³·τ₃(x·y·Δ₃²) exactly for pn, pp, nG, GG; 'trap confirmed').

## Closed 2026-12-01

Proved in Lean, #10574 merged (ec06109fd), CableTrap.lean `cable_trap`, for any trace satisfying the abstract Markov axioms; an instance for the corpus H₆ trace is a follow-up.
