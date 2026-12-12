# Deuteron on the ruled cup-cap bond: the -99.7 % row is stale, and one weight near-matches in a non-adopted unit

**Date:** 2026-12-12 · issue #13740 · scope (a), nothing wired, no Conditional row · prereg [`PREREGISTRATION.md`](../../computations/probes/deuteron_cupcap_weight/PREREGISTRATION.md) (committed before the run) · probe [`probe.py`](../../computations/probes/deuteron_cupcap_weight/probe.py), output `probe.out.txt` / `.out.json`, mpmath 80 dps.

## Literature and corpus
Bond ruling and exact reads (`BondWordOptions.lean`, `2026-11-29-bond-word-options-formalised.md`), chain additivity (`2026-12-11-cupcap-cycle-term.md` result 1), C1 comparison (`2026-12-07-deuteron-skein-vs-producers.md`), Ocneanu weights (Jones 1987; Wenzl 1988), pairing thread #12121, beta thread PR 13738.

## Findings
1. **The -99.7 % row scores the superseded bond.** ACCURACY §3.2a and §5.1 priority 7 use the γγ bond V(2)³ (0.0064 MeV). The owner ruled e = q − σ on 2026-12-07. For one bond the Markov read is exactly 1/[2], so B(²H) = U ln[2]_q whatever the nucleon cells. With the E0-tower unit that is **2.9532 MeV, +32.76 %**; with E0 order zero +31.45 %; with the adopted unit U-1 (m_e/f) 3.1439 MeV, +41.33 %. The row is therefore not "no word right under both exchange readings" for e: its size is set by the unit and the bond, and the exchange-sign question does not enter a single bond.
2. **Weight test (12 cells, 4 weights × 3 units).** Only w = y_(2) = [3]/[2]² = 0.752702 comes near: −0.074 % in the E0-tower unit, −1.06 % in order zero, **+6.38 % in U-1**. y_(1,1) (−65 to −67 %) and the production share 1/2 (−29 to −34 %) fail. One cell of twelve is under 1 %, in the unit that is not the adopted one.
3. **Generalisation fails by exactness.** Chains are additive, so any single-bond weight gives B₃/B₂ = 2 and B₄/B₂ = 3 against AME 3.813 and 12.720 (prereg P3, predicted).
4. **Link to the unlike-bond share (PR 13738).** Production ²H is 1.139 MeV (−48.79 %) at lone-edge share 1/2 and 2.278 MeV (+2.41 %) at share 1. The beta thread's unlike share 1 therefore also moves the deuteron to +2.4 %, the same direction.

## Verdict
y_(2) is a **near-match with no derived map** (the log of a loop value is not a natural place for a Markov weight, and e kills the symmetric block (2)), seen before the prereg, one cell of twelve, absent in the adopted unit, and non-extensive. Scope (a) Reading; not wired, and a Conditional row would need a compiled Lean class first. What is established: the −99.7 % row needs re-scoring on e (an owner call, since it changes a scored row), and the unit (E0-tower vs U-1) moves the deuteron by 10 %, which is larger than any weight effect.

## Open for the owner
Re-score ACCURACY §3.2a/§5.1 priority 7 on the ruled bond e? Default: no change; the row stays on V³ with this audit linked.

## Addendum: the spin-versus-isospin map is not derived (relay from the pairing thread, PR 13746)
The y_(2) cell is consistent only if the H₂ Markov shape tracks spin (deuteron = spin triplet, so (2)). If it tracks isospin, the weight is y_(1,1) and the result is 0.730 MeV (−67 %, cell W4). The identity y_(2) = [3]/[2]² holds for any sl₂ doublet, so it does not say which label the shape carries. The map is underived; the near-match stays a Reading.

## Addendum 2: can the weight be derived? No, and it double-counts (owner "can we derive", 2026-12-12)
1. **The weight is already inside the exact bond read.** On H₂ the Markov trace is τ = y_(2) χ_(2) + y_(1,1) χ_(1,1). The cup–cap e = q − σ has χ_(2)(e) = 0 and χ_(1,1)(e) = [2], so τ(e) = y_(1,1)[2] = 1/[2] (checked: y_(1,1)[2] = 1/[2] at q₀). That is `tr2_cupcap`. So B = −U ln τ(e) = U ln[2] already carries both sector weights. A further factor y_(2) on the log has no place in the trace and would count the sectors twice. The 0.07 % cell has no derivation.
2. **The sector the bond projects on is (1,1), not (2).** e/[2] is the projector onto the antisymmetric strand pair. If one did weight a sector-resolved log, the natural weight is y_(1,1) (cell W4, −67 %), the wrong one for the near-match.
3. **Spin and isospin give opposite shapes for the same state.** `spinReading_eq_flavourReading` (Lean, `SpinReadingSWaveIsospin.lean`): on an s-wave pair the deuteron is spin triplet and isospin singlet at once, so the strand-exchange label is (2) if the strands carry spin and (1,1) if they carry isospin. This is the G5 reading, which stays an owner decision ("Keep G5 open", 2026-12-07).
Conclusion: from the corpus the value is E0 ln[2] = 2.953 MeV (+32.8 %), derived from the ruled bond with nothing added. What is missing is a −24.7 % factor (AME/value = 0.7533), and no corpus object supplies it. Closing it needs a new object, not a weight.
