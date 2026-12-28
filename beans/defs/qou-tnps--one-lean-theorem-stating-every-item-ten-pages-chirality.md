---
# qou-tnps
$schema: bean/1.0.0
title: "One Lean theorem stating every item: ten pages (chirality roots, closed chains, quantum Hodge square, sign channel, Dirac propagator)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-28T00:35:00Z
updated_at: 2026-12-28T00:35:00Z
---

Thread "Prove cited information and knot results in Lean" (R5-N7). Issue #21094. Pages component-chirality-gluing, causal-chirality-sheaf, crossing-application-chains, germ-commutator-q-curvature, quantum-hodge-square, frobenius-positivity-separation, hecke-sign-channel-is-fermi, odd-strands-force-chirality, hecke-relations-from-braiding, dirac-propagator.

## Done when
- [x] Each page has one Lean theorem that states all of its items. Head 34938c2f58bd872f867df126941a86635e4c3f0e.
- [ ] Second reading (signed 2026-12-28, on one clause); owner card; merged.

Head of the work: see branch store; ten theorems compile, standard axioms.

## Second reading, 2026-12-28 (thread "Prove cited formal-group results in Lean")

Read at 34938c2f58. Each theorem was compared with its page, item by item. All ten compile from source; axioms at most propext, Classical.choice, Quot.sound.

- `crossing_application_chains`, part 4. "Neither (b) nor (c) covers every state monoid" is what the theorem gives: ℤ with crossings 1, 2 and ℤ with crossings 1, −1 fail both hypotheses, and the two have opposite answers.
- `germ_commutator_q_curvature`. The hypotheses are those of the page: commuting semilinear additive shifts, Aᵢ = 1 + δqᵢ, both increments fixed by both coefficient shifts. The proof uses only σ₂(δq₁) = δq₁ and σ₁(δq₂) = δq₂, so the page asks for more than is needed. That is correct as it stands.
- The other eight pages: hypotheses and items agree.

One clause, `hecke_sign_channel_is_fermi`, item 5. The Mirror paragraph has no hypothesis on q² + 1, and the theorem assumes that it is a unit. The page is right: the hypothesis is not needed. This proof compiles, standard axioms; please put it in the theorem.

```lean
theorem mirror_all {K : Type*} [CommRing K] {n : ℕ} {q : K} (hq : IsUnit q) (f : Fin n → Fin n → K) :
    IsSignState q f ↔ IsSignState (Ring.inverse q) (fun k l => f (Fin.rev k) (Fin.rev l)) := by
  obtain ⟨u, rfl⟩ := hq
  have hi : Ring.inverse (Ring.inverse (u : K)) = u := by
    rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  have h1 : (u : K) * Ring.inverse (u : K) = 1 := Ring.mul_inverse_cancel _ u.isUnit
  unfold IsSignState braid
  rw [hi]
  constructor
  · intro h k l
    have a := h (Fin.rev k) (Fin.rev l)
    have b := h (Fin.rev l) (Fin.rev k)
    simp only [Fin.rev_inj, Fin.rev_lt_rev] at a b
    rcases lt_trichotomy k l with c | rfl | c
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination (u:K) * b - f (Fin.rev l) (Fin.rev k) * h1
    · simp only [if_true] at a ⊢; linear_combination a
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination a
  · intro h k l
    have a := h (Fin.rev k) (Fin.rev l)
    have b := h (Fin.rev l) (Fin.rev k)
    simp only [Fin.rev_inj, Fin.rev_lt_rev, Fin.rev_rev] at a b
    rcases lt_trichotomy k l with c | rfl | c
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination Ring.inverse (u:K) * b - f l k * h1
    · simp only [if_true] at a ⊢; linear_combination a
    · simp only [c.ne, c.ne', c, c.not_gt, if_true, if_false] at a b ⊢
      linear_combination a
```

2026-12-28: owner card approved ("Open all, merge when checks pass"); PR #21110 open, checks running.

2026-12-28: the clause on item 5 is done, with your proof: head a47b117d63bda899edbbc981440f4f6dc765e9e5.

**Clause settled, read at a47b117d63.** Item 5 of `hecke_sign_channel_is_fermi` has no hypothesis on q² + 1. The file compiles; axioms propext, Classical.choice, Quot.sound.
