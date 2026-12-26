---
# qou-4rhd
$schema: bean/1.0.0
title: 'GAP: one-loop β₀ is derived only up to the cited 11 and only at n_f = 6'
status: todo
type: task
created_at: 2026-12-26T12:21:47Z
updated_at: 2026-12-26T12:21:47Z
parent: qou-8lxd
---

**No-go (scope a), recorded 2026-12-26 by thread "Attack the α_s conditional".** The ask: the one-loop β₀ from the derived colour and flavour count, with no measured inputs. main at 2026-12-26 already holds every piece that can be derived, and the rest cannot come from the braid side as it stands.

Write 3β₀ = 11·C_A − 4·T_F·n_f (cleared Gross–Wilczek–Politzer form). By input:

1. **Derived (on main).** N = 3, C_A = 3, 3C_F = 4, 2T_F = 1 follow from the N34 volume pin Λ³W ≅ 1 alone (`QOU.EightfoldWay.CasimirBetaZeroAndFanoColourBridge.betaZero_provenance_factorization`, PR #15173, sorry-free). The generation count N_gen = 3 is a conditional theorem (`BringPrymRiemannRochGenerations`, on the null-homologous premise, owner ruling 2026-12-25). So with all six quarks, n_f = 2·N_gen = 6 and 3β₀ = 33 − 4·N_gen = 21.
2. **Cited, not derived: the 11.** It is the 4D spin-1 loop factor 12s² − 1 at s = 1 (Nielsen–Hughes; `HeatKernelBetaSignReflectionPositivityAndFramingV3.clearedSpinLoopFactor`). The counter-witness `matterOnlyCounterBetaZeroSplit` shows the volume pin fixes the Casimirs and leaves this numerator free, so no group-theoretic datum determines it. Deriving it needs a 4D gauge-loop computation (d = 4 is the reopened choice N63, gluon spin 1 is not derived on the braid side), which no Hecke/braid construction on main supplies. The braid-only β₀ maps of #8804 §52 all missed (scope a), and "n_f cannot enter a three-strand word" (qou-0wfc).
3. **Measured: the active n_f at a scale.** β₀ at a given scale uses the number of quarks lighter than that scale, so it needs the quark mass thresholds. Those are measured or Selected inputs, not derived. The full count n_f = 6 is derivable, but the n_f = 3, 4, 5 regimes used for α_s(M_Z) are not.
4. **No running variable** (qou-abzr: no candidate t, n or κ gives log running with a C_A vs T_F n_f split).

**Conclusion:** on main, β₀ is derived only up to the cited numerator 11 (and d = 4), and only at the full n_f = 6. Any β₀ at the scales that set α_s also needs measured thresholds. No Lean added: the split and the counter-witness are already on main, and restating them would add nothing. This is an absence result over the routes on main, not a proof that no route exists. It would reopen if any of the following were derived on the braid side: the spin-1/d = 4 loop factor, a heat-kernel a₂ coefficient on the colour object, or the threshold masses.

Open conjecture-class gap: keep todo, never close.

### Update (2026-12-26T12:45Z)
The 11 is pinned to d = 4, given a spin-one gluon. On branch `claude/gauge-loop-eleven-dimension-2026-12-26` (commit 6fcd8086b30, no PR yet: waiting for a card), the new file `QOU/EightfoldWay/GaugeLoopElevenDimension.lean` checks lean-direct with exit 0, no sorry, standard axioms. Derived for every d over any commutative ring: tr(J^{ab}J^{cd}) = 2(δ_ad δ_bc − δ_ac δ_bd) for the so(d) vector generators, and tr(E²) = −4ΣF² for antisymmetric F, so the paramagnetic coefficient does not depend on d. With the cited a₂ coefficients 1/12 and 1/2 (Gilkey, Vassilevich) and two FP ghosts: 2N = 26 − d, so N = 11 ⇔ d = 4. Who owns d = 4: N63 is the power-counting cut D ≤ 4, not the spacetime dimension. The spacetime 4 comes from N64 (Bring's A4* lattice) plus GK dim 4 of Vac⊗Vac̄. No open bean claims N63. The gap stays open: d = 4 and spin one are premises, not derived.

### Update (2026-12-26T17:20Z): state after the d = 4 work; what is missing
PR #19874 (merged): N = 11 ⇔ d = 4 for a spin-one gluon (`GaugeLoopElevenDimension`). The d = 4 side (qou-8w53) now has no untried route on main (heat-trace 0 at q > 1, PR #19900; log-scale degree 4, PR #20059, recorded but not adopted per owner tap 16:36Z). So the 11 stays cited. **No untried route remains on main.** Missing, any one of which would reopen this: (a) d = 4 derived (see qou-8w53 items a–c); (b) gluon spin one derived on the braid side; (c) a heat-kernel a₂ coefficient computed on the colour object itself rather than cited from Gilkey/Vassilevich; (d) a running variable (qou-abzr); (e) derived quark thresholds for the n_f = 3, 4, 5 regimes.
