# Result — μ₃ probes rerun on the signed cyclic Markov trace (convention D)

- Bean: `qou-8jq2`. Owner ruling 2026-12-22 18:07Z: "Signed cyclic, rerun under D".
- Preregistration: [`mu3-signed-trace-rerun.prereg.md`](mu3-signed-trace-rerun.prereg.md),
  committed alone before any rerun (commit `736eda2077f`).
- Trace object: `tr_M(w) = Σ_{λ⊢9} y_λ(q₀) χ_λ(w)` (signed, bare character).
  Convention D, `z_D = q³/(q²+1)` = 0.612688037146465251595829863946 at the
  proton pin. Shared helper: [`_mu3_signed_trace.py`](_mu3_signed_trace.py).
  The weights come from `schur_principal_mpmath.y_lambda_at_q0_mpmath`, `z_D`
  from `closed_form_tau_M.markov_z`, and the gate from the production
  `tr_m_wenzl_bridge_mpfr.tr_M_via_wenzl_bridge_mpfr`. Neither the weights
  nor `z_D` was re-derived.
- Every witness records `trace_object: "signed cyclic tr_M"` and
  `trace_convention: "D"`.
- Arithmetic: mpmath and MPFR throughout, at 30–85 dps depending on the
  probe. Values are quoted to 20 significant digits where the witness holds
  them.

## Summary

| Probe | Prereg verdict | μ₃ conclusion |
|---|---|---|
| `mu3_frechet_perblock` | **PASS** (all predictions exact; four gates pass) | survives |
| `mu3_abs_choice_robustness` | **PASS** | survives |
| `mu3_anchor_consistency` | **PASS** | survives |
| `mu3_door_budget` | **PASS** | survives |
| `mu3_target_frame_robustness` | **PASS** on the μ₃ side; c₃ was not predicted | target survives; the frame verdict flips (see below) |
| `mu3_target_robustness_audit` | **PASS** on the μ₃ side; c₃ was not predicted | survives; r* moves |

**The μ₃ conclusion survives.** Under the signed trace, Δ²g > 0
(supermodular, door CLOSED) for both T and ³He, at both pins. The
adjacent-pair cluster cl₃ stays negative while the target μ₃ is positive, so
the pairwise route still cannot supply μ₃. No weight is negative under D, so
re-weighting stays foreclosed. Only magnitudes move.

**A correction to the "5–8 %" in the brief.** That figure was measured under
convention C. Under D the two traces differ by 43 % (T) and 48 % (³He) of the
`|χ|` value, which is 77 % and 94 % of the signed value. The committed audit
cells already showed this before the rerun, and the preregistration predicted
it exactly.

## Per probe

### 1. `mu3_frechet_perblock_probe.py`

Gates: linearity, factorisation, production tr_M (max |Δ| 8.7e-50 for T and
9.7e-50 for ³He) and the signed baseline all pass.

| Quantity | Old (`\|χ\|`, D) | New (signed, D) | Predicted | Pass |
|---|---|---|---|---|
| Δ²g T | 0.073589402987155901854 | 0.041666624687916328323 | 0.041666624687916328323 | ✓ |
| Δ²g ³He | 0.069581811491642747609 | 0.035842101144852218884 | 0.035842101144852218884 | ✓ |
| cl₃ T (MeV) | −0.30804386944020143899 | −0.17441571441500325834 | same | ✓ |
| cl₃ ³He (MeV) | −0.29126816612828593809 | −0.15003436741366698652 | same | ✓ |
| blocks with y_λ < 0 | 0 / 30 | 0 / 30 | 0 | ✓ |
| regime tally T | obeying 19, violating 3, amplifying 8 | obeying 4, violating 1, amplifying 9, negative-base 16 | not predicted | — |
| regime tally ³He | obeying 20, violating 1, amplifying 9 | obeying 5, violating 1, amplifying 9, negative-base 15 | not predicted | — |
| Fréchet-violating blocks T | (2,1⁷), (5,3,1), (7,1,1), all with y = 0 | (5,1⁴), y = 0 | not predicted | — |
| Fréchet-violating blocks ³He | (7,1,1), y = 0 | **(8,1), y = +0.016638** | not predicted | — |

**New finding (not predicted).** Under `|χ|`, every Fréchet-violating block had
`y_λ = 0`, so none of them moved the total. Under the signed trace, ³He's
two-row block (8,1) is Fréchet-violating **and carries weight**:
Δ²χ = −0.22226, Δ²_λ = −0.0036980. This is the interfering weighted block that
`Mu3BlockwiseExclusion.submodular_needs_interfering_block` requires. It
exists, but the other four weighted blocks outweigh it, so the total stays at
+0.035842. Blocks with χ_∅ < 0 now occur, and they sit outside the
damping-coordinate class. The probe labels them `negative-base` rather than
classifying them. The new label is reported in the witness.

### 2. `mu3_abs_choice_robustness_probe.py`

The signed column is now canonical and `|χ|` is the comparison column. Gates:
production tr_M (≤ 3.1e-30 at 30 dps), the signed baseline and the `|χ|`
baseline all pass.

| Quantity | Old | New | Predicted | Pass |
|---|---|---|---|---|
| canonical Δ²g T / ³He | `\|χ\|`: 0.0735894… / 0.0695818… | signed: 0.041666624687916328323 / 0.035842101144852218884 | same | ✓ |
| comparison column | raw χ | `\|χ\|`, bit-identical to the old canonical column | — | ✓ |
| \|abs − signed\| / \|abs\| T / ³He | 0.4337958592 / 0.4848926698 | 0.4337958592 / 0.4848926698 | unchanged | ✓ |
| \|abs − signed\| / \|signed\| T / ³He | — | 0.7661474511 / 0.9413429813 | 0.7661474511 / 0.9413429813 | ✓ |
| blocks with χ_∅ < 0, T / ³He | 16 / 15 | 16 / 15 | 16 / 15 | ✓ |
| door verdict | CLOSED both readings | CLOSED both readings | CLOSED | ✓ |

The old docstring and printout said "~8 %". That was a convention-C number,
and it has been replaced by the measured values.

### 3. `mu3_anchor_consistency_probe.py`

Production gates pass at both pins (≤ 2.3e-39).

| Quantity | Old (`\|χ\|`) | New (signed) | Predicted | Pass |
|---|---|---|---|---|
| Δ²g T, pure proton = mixed | 0.073589402987155901854 | 0.041666624687916328323 | same | ✓ |
| Δ²g T, pure muon | 0.073589426942809622488 | 0.041666641857083155127 | same | ✓ |
| Δ²g ³He, pure proton = mixed | 0.069581811491642747609 | 0.035842101144852218884 | same | ✓ |
| Δ²g ³He, pure muon | 0.069581829865670338669 | 0.035842115074072454386 | same | ✓ |
| muon-vs-mixed relative shift T / ³He | 3.255e-7 / 2.641e-7 | 4.121e-7 / 3.886e-7 | 4.12e-7 / 3.89e-7 | ✓ |
| door verdict, all three readings | CLOSED | CLOSED | CLOSED | ✓ |

### 4. `mu3_door_budget_probe.py`

The production gate passes (≤ 5.2e-41) and the ceiling bound holds.

| Quantity | Old (`\|χ\|`) | New (signed) | Predicted | Pass |
|---|---|---|---|---|
| P T / ³He | 0.073589402987… / 0.069581811491… | 0.041666624687916328323 / 0.035842101144852218884 | = signed Δ²g | ✓ |
| N, blocks with y < 0, ceiling | 0, 0, 0 | 0, 0, 0 | 0, 0, 0 | ✓ |
| max\|χ\| T / ³He | 6.8237118010281332948 / 7.6077607651805428006 | unchanged | unchanged | ✓ |

### 5. `mu3_target_frame_robustness_probe.py`

μ₃, ρ_grad, ρ_strong, the spread factors, the amplifications and the
ρ_strong knob are **bit-identical** to the old witness (✓, as predicted).
Only fields built on c₃ changed. c₃ is now computed live. Every Borromean and
intra word passes the production gate.

| Quantity | Old | New |
|---|---|---|
| c₃ (MeV) | 0.297 (literal) | **0.19152882449155428204** (T 0.17040061, ³He 0.21265704) |
| gap factor μ₃/c₃, corpus G | 1.58508 | **2.45795** |
| gap factor range over the baselines | 1.585 – 2.737 | 2.458 – 4.244 |
| μ₃ baseline-class spread | 1.72654 | 1.72654 (unchanged) |
| model ρ_grad_G(3) + c₃ | 3.639031 | 3.5335599 |
| miss Δ / % of B(³H)/B(²H) | 0.17377 / 4.558 % | 0.27924 / 7.324 % |
| `baseline_spread_exceeds_the_gap` | True | **False** |

**This verdict flips.** With the legacy c₃, the 1.6× gap sat below the 1.73×
baseline spread, so it read as baseline-relative. With the signed-D c₃, the
gap (2.46×) exceeds the spread. By this probe's own preregistered rule, the gap
is no longer explained away by the baseline choice. The signs (μ₃ > 0,
μ₄ < 0) stay robust.

### 6. `mu3_target_robustness_audit_probe.py`

c₃ is evaluated at the muon pin, the same pin as the canonical μ₃ here, and
its value is 0.1915289702 MeV. All μ₃-side fields are bit-identical (✓).

| Quantity | Old | New |
|---|---|---|
| r* = μ₃/c₃ (canonical) | 1.58504 | **2.45788** |
| r* band over the isospin-corrected family | [1.50, 1.71] | **[2.33, 2.66]** |
| "honest target" | r* ≈ 1.6 ± 0.1 | r* ≈ 2.46 ± 0.2 |
| μ₃, condition number, family spread | 0.47075552, 8.0993, 1.1428 | unchanged |

**Where the c₃ move comes from.** On the Borromean words, signed tr_M equals
the `|χ|` sum under D: every weighted χ is positive there. So the move from
0.297 to 0.1915 comes from convention C → D, not from `|χ|` → signed. The D
producer `borromean_h9_magnitude_lift_probe.py` already records 0.19152882449155
(witness regenerated 2026-12-19). It agrees with the value computed here to
the float64 limit of its kernel. The 0.297 literal in these two probes was
stale even before this ruling.

## Paper content that these witnesses feed

I grepped `folio/quantum-observable-universe/**/*.md` and `*.ts` for every
changed number: 0.297, 1.585, 0.4708, 0.308, 0.2913, 1.769, 1.405, 0.0736,
0.0696, 0.1744, 0.1500, 0.1915, 3.639, 1.726, 2.458, the [1.50, 1.71] band,
"1.6×" and "0.63 μ₃".

| File:line | Text | Affected? |
|---|---|---|
| `mass-theory/delta-lambda-value-vs-magnitude.md:3` | "the light-nuclide magnitude deficit ($r^\ast \approx 1.585$ at the deuteron)" | **Yes.** This is r* = μ₃/c₃ with the legacy c₃ = 0.297. On the signed-D trace, r* = 2.458. Not edited (owner decision). |
| `notation/notation-collisions.md:18` | defines cl₃ = −𝔈₀Δ²g, "μ₃ > 0 ⟺ Δ²g < 0" | No number. The sign statement still holds. |
| `nuclear-interactions/helium4-derived-nf.md:10` | "− 0.297 L₋" | No: an unrelated NF coefficient. |
| `appendix-standard-model/sm-params-intro.ts:36` | "sin²θ₁₂ = 0.2978" | No: unrelated. |
| `appendix-surreals/archimedean-functor-trace-commutativity.md:65` | "≈ 1.6×" (⁶Li/⁷Li undershoot) | No: a different quantity. |
| other hits for 0.150, 0.170, 0.191, 0.308 | atlas tables, PMNS, Hartree, G-route | No: coincidental digits. |

No paper content was edited. Outside the scope of this grep, 29 Lean files
under `folio/quantum-observable-universe/lean/` mention 0.297 or 1.585 in
comments or constants, for example `BorromeanMagnitudeLift.lean`,
`Mu3BaselineFragility.lean` and `DeltaLambdaRStarOrderBounds.lean`. They are
listed for follow-up, not audited here.

## Follow-ups (not done here)

1. **`convention_systematic_audit_probe.py`.** Its docstring says the
   trace-object effect is "0.0000 %", but its own witness says 0.434 (T). It
   still labels `|χ|` as `CANON`. It is the independent producer of the
   baselines, so it should be relabelled to signed.
2. **Other μ₃-arc producers still on `|χ|`** or on the 0.297 literal:
   `triangle_bond_submodularity_probe.py` (uses `expect_d`, the `|χ|`
   baseline), `a3_precision_order_decomposition_probe.py`,
   `a4_precision_order_decomposition_probe.py`, `habiro_magnitude_a3_probe.py`,
   `vassiliev_magnitude_a3_probe.py`, `s5so3_wlambda_borromean_lift_probe.py`,
   `borromean_sublink_channel_sum_probe.py`,
   `borromean_two_moment_consistency_probe.py` and
   `a3_magnitude_berezinian_crossterm_probe.py`.
3. **Paper line `delta-lambda-value-vs-magnitude.md:3`** (r* ≈ 1.585). It
   needs an owner decision.
