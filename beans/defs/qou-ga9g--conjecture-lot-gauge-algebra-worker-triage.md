---
# qou-ga9g
$schema: bean/1.0.0
title: 'Conjecture lot (gauge-algebra worker): triage and P/R work on 9 b9cj conjectures'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T03:49:03Z
updated_at: 2027-01-01T04:11:45Z
parent: qou-cj90
---

Lot assigned by swarm manager #2 (session_01EucfRmMzrEARLFNgZfhwsQ). Worker session session_01EucfRnCCGWZUbCXotSxFup, branch claude/conj-gauge-algebra-2027-01-01.

Triage (verdict codes of the lot brief; beans on open conjectures stay open):

- conj:sm-hypercharge-invariant: R. I3 is free, so the statement only says that two gauge-inequivalent states share a writhe. To prove: on the conjugation groupoid of a group it holds iff the exponent sum is not injective, so it is true for three strands and false for two. It says nothing about the weak hypercharge.
- conj:sm-colour-stabilizer-action: B. Cases are proved; what is missing is the choice of the three-strand module, which the owner keeps open (2026-12-14, 2026-12-18).
- conj:gauge-hecke-realization: R + P + X. The groupoid is not fixed. On the conjugation groupoid the statement is equivalent to one embedding of B_n, true for n = 3. The canonical map for n >= 5 is an open problem of the literature.
- conj:ckm-three-plus-one-lines: S/B. Missing: why the coupling exponent has positive trace (qou-juqp).
- conj:ckm-hodge-dual-coupling: S/B. Missing: why the up coupling is J times the down one (qou-jyhx). Page is held by open PR 21487.
- conj:c-from-color-flavor-swap: B, with a P part. W is undefined (qou-abke). C-invariance of every entry of W is more than the generator needs.
- conj:hecke-anyonic-aether: S. The algebra is provable; "every particle" is an identification.
- conj:baryon-number-superselection: D + S. Algebra in PostLandingSmClassDischarges and Cluster2BC. Their binding ceiling (total binding at most one proton mass) fails for heavy nuclei, 238U for example, where B = 238 = 1 mod 3; a weaker floor is enough.
- conj:inter-nucleon-color-tube: R/S. It offers two different cell weights, so it is not one statement, and the Lean class is an equation that defines the strong energy.

## Results (branch claude/conj-gauge-algebra-2027-01-01, commit fdd04fdac1, no PR)

Six Lean files, compiled with lean directly; axioms only propext, Classical.choice, Quot.sound. Five of the nine conjectures have a proved restatement or a proved limit; none of the nine is closed.

- sm-hypercharge-invariant: `hypercharge_exists_iff`, `conjugation_hypercharge_iff`, `braid_hypercharge`, `braidTwo_no_hypercharge`.
- gauge-hecke-realization: `realization_iff`, `braidThree_realization`, `cornerHom_injective`.
- baryon-number-superselection: `floor_of_total_binding`, `baryonMod_of_floor`.
- c-from-color-flavor-swap: `colourWeighted_eq_iff`, `signedSum_invariant_not_swapStatement`.
- hecke-anyonic-aether: `σ_sq_eq_one_iff`, `leftIdeal_of_unit_eq_top`.
- inter-nucleon-color-tube: `nearest_iff_not_opposite` (six FCC sites close a cavity).
- Not worked on, each blocked on a model choice: sm-colour-stabilizer-action, ckm-three-plus-one-lines, ckm-hodge-dual-coupling.

## Proposed page wording (each needs the owner's card; nothing applied)

Notation: BEFORE is the text on main at cd94015568, to be replaced by AFTER.

1. meqou-annexes/appendix-standard-model/sm-hypercharge-invariant.md (open PR 22336 rewrites this page, so apply it there or after it).
   BEFORE: "The conjecture therefore asserts precisely that the state space carries one more independent $\mathrm{U}(1)$'s worth of gauge-invariant data than the writhe provides."
   AFTER: "The converse also holds, because nothing here fixes $I_3$: for every gauge-invariant $Q$, such functions exist exactly when two gauge-inequivalent states have the same writhe. On the conjugation groupoid of the braid group, with the exponent sum as writhe, they exist on three or more strands and do not exist on two. The statement is therefore a property of the writhe and gives no evidence for a weak hypercharge; that would need $I_3$ to be fixed independently."

2. meqou-annexes/appendix-standard-model/gauge-hecke-realization.md (open PR 22323 rewrites this page).
   BEFORE: "And the gauge automorphism monoids of the state groupoid must first be identified with braid groups."
   AFTER: "And the state groupoid must first be fixed. If it is the conjugation groupoid of $B_n$, whose states are braids and whose arrows are conjugations, then the automorphism monoids of all states embed in $H_n(q)$ if and only if $B_n$ does; this is proved for $n = 3$ over $\mathbb{Z}[q, q^{-1}]$."

3. meqou-empirics/observations/baryon-number-superselection.md.
   BEFORE: "The other states with $B \equiv 1 \pmod 3$ have $B = -2$ or $B = 4$ so they carry at least two baryons or antibaryons."
   AFTER: "Every other state with $B \equiv 1 \pmod 3$ has $|B| \ge 2$. The proton is lowest in its residue class if it is the lightest state with $B = 1$ and every state with $|B| \ge 2$ weighs at least $|B|/2$ proton masses."
   Reason: the present sentence names only two of infinitely many values of B, and the Lean proofs in use assume that total binding is at most one proton mass for every state, which fails for heavy nuclei.

4. meqou-standard-model/nuclear-interactions/c-from-color-flavor-swap.md, item 1.
   BEFORE: "(the weights are flavor-conjugation invariant)."
   AFTER: "(the weights are flavor-conjugation invariant). This is more than the crossing needs: when $\sum W = 1$, and $2$ and $q - q^{-1}$ can be cancelled, the weighted crossing depends on $W$ only through the signed sum $\sum_{c_1, c_2} W_{c_1 c_2}\,\epsilon_{c_1 c_2}$. So $C$ leaves the crossing unchanged exactly when it leaves that sum unchanged, and this does not force the entries of $W$ to be invariant."

5. meqou-standard-model/nuclear-interactions/inter-nucleon-color-tube.md.
   BEFORE: "vanishing identically for all $A \le 7$ on $\Lambda_{\mathrm{FCC}}$ (and for all $A \le 5$ on any complex)"
   AFTER: "vanishing identically for all $A \le 5$ on any complex, and for $A = 6, 7$ on the packing used here, although six sites of $\Lambda_{\mathrm{FCC}}$ can already close a cavity,"
   Separate owner question: the page offers two different weights for a cavity. Until one is chosen it is two statements.

6. meqou-standard-model/nuclear-interactions/hecke-anyonic-substrate.md.
   BEFORE: "Exchanging two particles multiplies the wavefunction by a topological braiding matrix rather than a $\pm 1$ permutation sign."
   AFTER: "Exchanging two particles acts by $\sigma_i$, and $\sigma_i^2 = 1$ only when $q^2 = 1$, so away from $q = \pm 1$ the exchange is not a permutation sign."
   BEFORE: "The conjecture is that the entire particle spectrum of the aether realizes exactly as $H_n(R, q)$-modules."
   AFTER: "The conjecture is that the entire particle spectrum of the aether realizes exactly as $H_n(R, q)$-modules. It must still say which module belongs to which particle: the left ideal generated by the image of a braid is the whole algebra for every braid, so it does not tell two particles apart."
