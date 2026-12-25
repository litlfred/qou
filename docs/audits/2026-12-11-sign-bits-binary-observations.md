# Sign bits χ and C: coaction, positivity, and yes/no observations (addendum to qou-pm7s)

Addendum to [`2026-12-04-one-ordering-sign-bits.md`](2026-12-04-one-ordering-sign-bits.md).

**Owner questions (Carl, 2026-12-11):**
- 15:48Z: "chiral orientation choices from frame coaction?"
- 15:52Z: "dlex plus stabilty / quantum pressure--> choices on lepton / sqrt?"
- 15:57Z: "what about something saying that beta decay happens, which means q was bigger than one", "So it's still a choice, but to hide to an observation" (read: *tied* to an observation).
- 15:58Z: "Tied to a binary operation either bit K happens or it doesn't" (read: a binary *observation*).
- 15:59Z: "Like the observation of the outcome of a process, so it gets closer to the braided monoid description?"

**Owner cards:**
- "Record in sign-bits audit + Lean" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMULGzH9DohNNeSj9iUfEb8n).
- "Yes: exact sign lemma + named hypothesis" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHBNwgrLCYbzdEuCdTMGDwZ).

**Status.** Nothing is adopted. The count of the 2026-12-04 ruling "Two bits, record both, adopt none" was superseded on 2026-12-18 (owner, *"do it"*): C is the N37 convention up to an inner Weyl element, and one deck bit is left, which N26 and `def:three-calibration-discipline` already choose (2026-12-19). See [One bit, not two](2026-12-04-one-ordering-sign-bits.md#one-bit-not-two-2026-12-18). The direction ε of the trace-to-mass map f in §3 below is the vacuum-passivity sign of N24 (merged into N18), so β⁻ decay fixes the product of ε and the deck bit. Each test below was written down before it was run. The preregistrations are in the project files, under `chiral-bits-coaction-2026-12-11/`.

**Lean.** `QOU/StandardModel/TauPositivityThreshold.lean`. It has no sorry and depends only on the standard axioms (propext, Classical.choice, Quot.sound). It uses no measured value.

## Literature first

- **Perron–Frobenius.** Perron (1907), Frobenius (1912): a positive matrix has a positive dominant eigenvalue. Criterion S below (all traces of powers positive) is a positivity requirement of that kind. It is weaker than, and not the same as, Osterwalder–Schrader reflection positivity.
- **Jones–Ocneanu trace and the Temperley–Lieb quotient of H₃.** Jones (1987), Ann. Math. 126. The irreducible weights are the quantum dimensions [4] and [2].
- **Parity violation in β decay.** Wu et al. (1957), Phys. Rev. 105, 1413. V−A structure (one handedness): Feynman–Gell-Mann (1958), Sudarshan–Marshak (1958). Negative neutrino helicity, measured in electron capture on ¹⁵²ᵐEu: Goldhaber–Grodzins–Sunyar (1958), Phys. Rev. 109, 1015.

## 1. Frame coaction, jet ϖ and vertical splitting π_V: fix neither bit

**Criterion.** A datum can fix a bit only if it is not invariant under the involution that flips that bit.

- **C (√−1, flipped by ι ↦ −ι).**
  - The coaction δ_X, the jet ϖ and the calculus Λ¹ = A⁺/I are Hopf-level data over ℤ[q^±]. None of them carries ι.
  - The only i in the corpus is the one adjoined in `R[i, q^{±1}]` (prop:categorical-coordinate-ring). Its universal property treats i and −i alike.
  - So conjugation fixes all of these data, and C is invisible to them.
  - What does see C is the glued Temperley–Lieb braiding β_{[a],[b]} = ι^{(a+1)(b+1)} σ_{a,b} (PR #13460). Conjugation multiplies it by (−1)^{(a+1)(b+1)}.
- **χ (flipped by the mirror C ↦ C^rev).**
  - The coaction, ϖ and π_V do not use the braiding, so the mirror fixes them.
  - d_q = T_q d with T_q = q⁻¹π_H + π_V satisfies T_{q⁻¹} = q(π_H + q⁻¹π_V). So inverting q is the same as swapping H and V, up to the unit q.
  - The pair (π_V, d_q) therefore *restates* χ as the convention "q⁻¹ weights the horizontal part". It does not derive χ.
- **Dirac grading γ ↦ −γ.** The coaction and ϖ are even, so they cannot pick a chirality.

## 2. Transfer-matrix positivity: C never, χ through τ above a threshold

**Criterion S.** Read a lepton word w as a transfer matrix. Its partition functions are Z_n(w) = tr(wⁿ) in the TL quotient of H₃ at a real q > 1, with weights [4] on the trivial irrep and [2] on the 2-dimensional irrep. Call w *stable* if Z_n(w) > 0 for every n.

**Setup.** On the 2-dimensional irrep, σ_i ↦ q·Burau(t = q⁻²), with eigenvalues {q, −q⁻¹}.

- **C: blind.** Every Z_n is real. The quantum pressure depends on ρ = |ψ|² only. So conjugation fixes both.
- **Electron σ₀σ₁σ₀: blind.**
  - On the 2-dimensional irrep its eigenvalues are ±1. On the trivial irrep it is q^{±3}.
  - Both orientations are stable for every q > 0.
  - This falsified the preregistered prediction that every odd word would select.
- **μ = T(2,4) and the Hopf/meson word σ²: blind**, as expected for even words (`even_word_blind`).
- **τ = σ₀⁶σ₁⁻¹: selective above q*.**
  - On the 2-dimensional irrep: det τ = −1 (`tau_det`), and tr τ = −(q⁷ − q⁵ + q³ − q + q⁻¹ − q⁻³ + q⁻⁵ − q⁻⁷) (`tau_tr`).
  - The mirror σ₀⁻⁶σ₁ has the bar trace (`mirror_tr`).
  - Its negative eigenvalue reaches −q⁵ (the trivial value) exactly where q²·χ_τ(−q⁵) = −(q² − 1)(q¹² − q¹⁰ − q⁶ − q² + 1) vanishes (`tau_threshold`).
  - The octic factor is q⁶(y³ − y² − 3y + 1) with y = q² + q⁻² (`threshold_palindromic`). Its root is q* ≈ 1.22725.
  - For q > q*, the negative eigenvalue dominates, so Z_n(τ) < 0 for all sufficiently large odd n. The first failing n is large just above q*: none below 400 at q = 1.228, n = 27 at q = 1.25, n = 9 at q = 1.3, n = 5 at q = 1.4. Z₃ itself turns negative only for q ≳ 1.4172. All of this is numerical; Lean proves only the threshold identity and the witness below.
  - Witness at q = 2: tr τ = −13107/128 and Z₃(τ) < 0 (`tau_Z3_neg_at_two`), while Z₃ of the mirror is positive (`mirror_Z3_pos_at_two`). Stability of the mirror for all n at q = 2 (its positive eigenvalue ≈ 102 dominates) is not proved in Lean.
  - For 1 < q < q*, both orientations are stable. This was checked numerically for n ≤ 39 at q = 1.01 and 1.1.
- **Remark, not used in any proof.** The paper's pin q₀ ≈ 1.110 lies below q*. So at the pin, S selects nothing for any lepton word.

## 3. β decay as a binary observation for the q-versus-q⁻¹ bit

**The trace difference.** The neutron–proton Markov trace difference of the [Habiro ladder bridge](2026-06-01-habiro-ladder-bridge.md) is Δtr_M = tr_n − tr_p. Writing s = √q:
- 4q²(q+1)·Δtr_M = N(s), with N(s) = −(s² − 1)·P(s) (`deltaNum_factor`);
- P(s) = s⁸ + 2s⁷ + 2s⁶ + 2s⁵ + 4s⁴ − 2s³ + 2s² − 2s + 1 is positive for s > 0 (`octic_pos`);
- hence N(s) > 0 ⇔ q < 1, and N(s) < 0 ⇔ q > 1 (`deltaNum_pos_iff`, `deltaNum_neg_iff`).

So the sign of the n–p trace splitting is exactly the side of 1 on which q lies.

**The observation.** "The free neutron β-decays" requires m_n − m_p > m_e > 0.
- The trace-to-mass map f of the ladder bridge is still open. Only its direction ε = ±1 enters here.
- The named hypothesis is `NeutronBetaDecays s ε`, with fields `direction : ε = 1 ∨ ε = −1` and `decays : 0 < ε·N(s)`.
- The conditional theorem `side_of_one_of_decay` gives:
  - q > 1 if mass decreases with the trace (ε = −1);
  - q < 1 if mass increases with the trace (ε = 1).
- **Model assumption, stated.** The field `decays` reads sign(m_n − m_p) as ε·sign(Δtr_M). That assumes the nucleon masses depend on the trace alone, through a strictly monotone f, with no electromagnetic or other separate term. Under that assumption, β decay (m_n − m_p > m_e > 0) implies 0 < ε·N(s); it is an implication, not an equivalence.
- No number enters. The bit becomes "the neutron decays: yes or no", once the direction of f is derived. That derivation is open.
- **Electromagnetic term (added 2026-12-18).** The "no separate term" assumption can be relaxed in one direction. `neutronBetaDecays_of_split_with_em`: if m_n − m_p = c·(ε·N(s)) + e with c > 0 and e ≤ 0, a positive split still gives 0 < ε·N(s). The neutron–proton Coulomb difference is non-positive (`neutron_minus_proton_coulomb_charge_splits_negative` in PR #15383), so it is such an e.

**Since 2026-12-17: the direction is a named premise, not yet derived.** PR #15383 (`QOU/StandardModel/NeutronProtonTraceToMassSignLockN5N26.lean`) works with a different trace: the channel fidelities X_uud, X_udd at the two-row Markov parameter z = q³/(1+q²), with 4(q+q⁻¹)²(X_uud − X_udd) = (q − q⁻¹)((q² + 1 + q⁻²)² + 1). It has the same sign pattern as N(s) here: neutron minus proton is negative exactly when q > 1. Its direction comes from vacuum passivity (N18 + N24: excitation energy strictly decreasing in fidelity). That is the ε = −1 case here. Together with the non-positive Coulomb term, β decay then selects q > 1. That premise sits in the class `N5TraceOnlyNucleonMassPremise`, which has no global instance. So the direction of f is now isolated as one named premise, the same in both traces, but it is still a premise. The N5 row of the named-choices table still lists it as pending.

## 4. Other rows that a yes/no process outcome could tie

**Form.** Each observation splits into two parts:
- (i) a channel statement in the braided category: a Hom-space or a closed diagram is non-zero;
- (ii) at most one sign on the ring of masses. That sign is the bit.

**Candidates, none adopted.**

| Row | Bit | Binary observation | Part (i) / part (ii) |
|---|---|---|---|
| Gm orientation, q > 1 (sign table) | χ | free neutron β-decays | Hom(n, p⊗e⊗ν̄) ≠ 0 / sign Δtr_M |
| ε in GMO, Λ/Σ⁰ order (sign table) | χ | Σ⁰ → Λγ occurs | Hom(Σ⁰, Λ⊗γ) ≠ 0 / m_Σ⁰ > m_Λ. A second observation of the same bit, so it serves as a check |
| N5 lepton ladder orientation (positive T(2,2g)) | χ | as for Gm | same bit |
| N32 antiparticles at q⁻¹ | χ | CPT: m(p̄) = m(p) | consistency check, not a selection |
| Chirality eigenline, Bring orientation, Stokes ±i (sign table) | C | parity is violated with one handedness (Wu 1957; V−A 1958) | non-zero amplitude for one handedness, zero for the other / none |
| N8 neutrino framing ±1 | C (with χ) | the neutrino has negative helicity (Goldhaber 1958); the β⁻ antineutrino is right-handed by CPT | which framing appears in Hom(n, p⊗e⊗·) / helicity sign |
| Hypercharge sign Y with T₃ order (sign table) | C | the neutrino is electrically neutral | with Q = T₃ + Y, neutrality fixes T₃ = −Y for the neutrino (Y = −½, T₃ = +½), i.e. which member of the lepton doublet is neutral |
| Product χ·C (pion row) | χ·C | π⁰ → γγ occurs | even-word grading. A check, not a new bit |
| N24 tower term attractive (one sign bit) | own | the deuteron exists (n + p → d + γ occurs) | Hom(n⊗p, d⊗γ) ≠ 0 / binding sign |
| N34 W not self-dual | structural | baryon number: p̄ ≠ p and no colour-singlet qq | Hom(W⊗W, 𝟏) = 0 / none |
| N37 matter = even part, charge sign | convention | none: naming only (N41 merged) | — |
| N12/N15, N18/N20, N26, N28, N43, N44, N46, N47, N50–N54 | — | no yes/no process fixes these; they are structural premises or numerical selections | — |

So the two bits χ and C could each be tied to one binary observation: neutron β decay and the handedness of weak decays. The other χ and C rows then become checks, each true or false in the model. N24 has a binary observation of its own, the existence of the deuteron.

Adopting any of these as a named hypothesis in production is the owner's call.
