# The conductance of the vacuum: does its response fix alpha?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing ... conductance of the vacuum. has to be repsonsive to when charge is added... rebound/backscatter on vaccumm to compensate?"*
Follows `2027-01-02-strength-at-a-length.md`.

## 1. Rules, fixed before the derivation

K is the coefficient of the term of light, K = K₀ + χ. K₀ is a term of its own, χ is the response of charged strands. 1/alpha = 4πK at long wavelength.
- **S1:** the vacuum responds, χ ≠ 0. **S2:** the vacuum's conductance is only its response, K₀ = 0.

- **C1, compensation.** The share of an added charge that the response compensates is written down. It is checked whether S2 makes it full.
- **C2, the premise of Landauer.** The premise is: the wave admittance of the vacuum 1/Z₀ is a conductance of Landauer, (e²/h) Σ Q² T. I check it for (a) what each quantity means, (b) whether one is real loss and the other storage, (c) whether the conditions of Landauer's formula hold (two reservoirs, a fixed number of channels), (d) whether a page states it. If it fails, that is said, and everything after it is only a conditional bound and no result.
- **C3, the count.** Fixed now: each charged Dirac fermion of three generations, colour 3, counted once for spin up and down and once for antimatter: weight 4 Q² per Dirac field. No W and no Higgs in this count. T ≤ 1. Only the upper bound is reported. No T is chosen.
- **C4, many passes.** I check whether "one pass per factor in length" is option R with other words. The size of one tick must cancel in the result, or it is a free choice and is named.
- **C5, W and Higgs.** The sign of their part is checked with their return legs (antimatter) kept. The sign counts, not the wish to rescue K₀ = 0.
- **C6, one crossing.** I look for a page with the share passed and returned at a crossing. A T counts only if it follows from a rule with T + R = 1 and 0 ≤ T ≤ 1, or the missing premise is named. More than one rule is possible; then all are given, and none is compared with alpha.
- **C7.** No comparison with the measured alpha beyond the bound in C3.

## 2. Is the added charge compensated in full? (C1)

Without the response the force goes as Q/K₀, with it as Q/(K₀ + χ). So the response takes away the share **χ/(K₀ + χ)** (Lean, `compensated_share`).
- *Full compensation in the sense of a conductor* is χ → ∞: no force is left.
- *S2, K₀ = 0:* the share is 1, and yet a force Q/χ is left (Lean, `no_own_term`). The reason is that the force without a response would be infinite. So S2 does not contradict itself, and it does not make the vacuum a conductor.
- The strength of the force is then fixed by χ alone. So S2 needs the value of χ, and that is the question of sections 3 to 5.

## 3. Is the vacuum's wave admittance a conductance of Landauer? (C2)

In units, yes: alpha = Z₀/(2R_K) with R_K = h/e² (used in the audit of 2026-12-24) gives 1/alpha = 2 (1/Z₀)/(e²/h). If 1/Z₀ = (e²/h) Σ Q² T, then 1/alpha = 2 Σ Q² T.

**As a premise, it does not hold.** Three reasons:
1. *Different things pass.* Landauer counts charged particles that go from one reservoir to another. 1/Z₀ tells how much field energy a light wave carries for a given field. No charge passes. An endless line does take energy away from its source, so "stores" alone is not the full contrast; the point is that light and not charge passes.
2. *There is no open channel.* All charged particles have a mass. Below twice the smallest mass no pair can be set free. So Landauer's conductance of the empty vacuum at small voltage and long distance is **zero**, while its response χ is not zero.
3. *The number of channels is not fixed.* Landauer's number belongs to a wire with a countable set of channels. In three dimensions their number grows with the cross-section measured in wavelengths, so a length comes in.

No page states the premise. `incoherent-transmission-premise` speaks of a scatterer and its carriers, and `incoherent-transmission-composition` says that it "says nothing about which physical systems compose incoherently".

**So this way ends here.** What follows from the premise all the same is only a conditional bound.

*The count of C3:* Σ Q² = 3 (1 + 3 (4/9 + 1/9)) = 8 over the Dirac fields, and 4 · 8 = 32 with spin and antimatter. With T ≤ 1 (item 5 of `incoherent-transmission-composition`) this gives 1/alpha ≤ 64. The measured value is 137. So the premise with one pass is also **refuted by the number**, for every choice of T.

## 4. Many passes (C4)

What does hold is the relation between loss and response (Kramers and Kronig, textbook). Above the threshold, the share of light that turns into pairs gives a conductivity that grows in proportion to the frequency, with a pure number in front: Σ N Q² times a constant. The response χ is the sum of this over all frequencies divided by the frequency squared. That is a **logarithm**, the same one as in option R.

So with one pass for each factor e^t in length:

1/alpha(λ_e) − 1/alpha(l₀) = (response per tick) × (number of ticks), response per tick = (2/(3π)) · 8 · t for charged fermions, number of ticks = ln(Λ)/t, up to the thresholds S.

- The size t of the tick cancels (Lean, `tick_size_cancels`). One factor of q for each tick, t = ln q, is allowed, and adds nothing.
- **This is exactly option R.** The matter fixes the response per tick. The number of ticks is the missing number.
- *S2 in this form* is condition (ii) of the earlier note: K = 0 at the first tick.

## 5. Do W and the return legs rescue K₀ = 0? (C5)

**No.** The return leg of antimatter is already in the sum: W⁺ and W⁻ are counted together.
- Each charged particle has two parts. For bosons the motion weakens the charge and the spin strengthens it; for fermions both signs are reversed. For spin 1 the spin part wins with the sign that strengthens; for spin 0 and 1/2 the sum weakens, so the vacuum compensates (textbook).
- For the weak charge, per unit of ln(length) and divided by 2π: W −22/3, three generations +4, Higgs +1/6. The sum is **−19/6**. It is negative with every return leg kept.
- So with K = 0 for the weak part at the short end, its inverse strength would be negative at once. That holds at leading order and for a start above the weak scale.
- The sign would turn only with six generations or more: 4/3 for each generation gives −1/2 with five and +5/6 with six. The book has three.
- For the strong charge it is the same: −11 + 4 = −7.
- The electric charge *alone* has the sum +11/3, so it alone would allow K = 0. But it is a mixture that contains the weak part.

**Number of ticks:** no page gives a first and a last tick. This is the same gap as before, the ratio of the two lengths.

## 6. What is returned at one crossing? (C6)

The book gives two answers, for two different readings.

**(a) The crossing as a random step: fixed by q.** `hecke-crossing-stochastic-tick` and `exclusion-forces-convention-d`: σ/q is a step of an exclusion process.

| Direction | passes | is returned |
|---|---|---|
| with the preferred direction | 1 | 0 |
| against it | q⁻² | **1 − q⁻²** = (q − q⁻¹)/q |

- There is no free number. Against the preferred direction, returned over passed is q² − 1 (Lean, `return_ratio`).
- *But it is not a T of Landauer.* His T is the same in both directions, otherwise a current flows with equal reservoirs. Here the directions differ, by the factor q².
- "Returned" means that the particle stays on its place in this step. No wave goes back.

**(b) The crossing with a phase: one free number.** `baxterised-hecke-ybe` has R(u) = (u − u⁻¹)σ + u⁻¹h. For real q and a phase u = e^(iθ), after division by uq − u⁻¹q⁻¹:

T = 4 sin²θ / (4 sin²θ + h²), returned share = h² / (4 sin²θ + h²), with h = q − q⁻¹.

- The two add up to 1 (Lean, `pass_and_return`), and it is the same in both directions. This is a true backscatter. It vanishes at q = 1 if sin θ ≠ 0. At θ = 0 and q ≠ 1 everything is returned.
- θ is free. In scattering it stands for the relative speed of the two particles. No page fixes it for two charges. That u is a phase is an added reading too; the page takes any unit.
- It is for two strands with two states each, and not for two charged lines. Lines cross by a pure factor, and nothing is returned.

None of these was compared with alpha.

## 7. Verdict

| Question | Answer |
|---|---|
| S1, the vacuum responds to a charge | **yes**, textbook; it depends on the matter |
| S2, the vacuum has only its response | consistent for charged fermions alone; **excluded** with the full Standard Model (leading order, start above the weak scale) |
| 1/Z₀ is a conductance of Landauer | **no**; one pass is also excluded by the number (≤ 64) |
| Many passes | **option R again**: the number of ticks is missing |
| Returned share at a crossing | **yes**: 1 − q⁻² as a random step; h²/(4 sin²θ + h²) with a phase, θ free |

**Option S does not give alpha.** The owner's picture is right as a description: the vacuum answers a charge and takes part of it back. But the answer per tick is fixed by the matter, and how many ticks there are is not.

**What is new and useful:** the backscatter at a crossing has an exact formula on the book's own pages. It vanishes at q = 1 (with a phase: if sin θ ≠ 0). If a page fixed θ for two charges, there would be a number to test.

## 8. Checks and scope

- Lean: `QOU/Electromagnetism/VacuumResponse.lean`, five exact steps, no `sorry`, no measured value.
- From memory and not opened: Landauer's conditions, the relation of Kramers and Kronig, the coefficients of the running, and the split into motion and spin.
- By hand: the amplitudes of R(u) on two places with one particle, and the three reasons in section 3.
- One comparison with the measured value, the bound of C3.
