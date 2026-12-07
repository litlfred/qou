# Beta-decay accuracy on the contact-budget binding, and where the error sits (2026-12-05)

Scope (a): diagnostic and bookkeeping. **Nothing wired, nothing fitted, no number in ACCURACY.md changed.**
Preregistration (before the numbers): `computations/probes/beta_accuracy_table/PREREGISTRATION.md`.
Probe and witness: same directory (`beta_accuracy_table_probe.py`, mpmath 50 dps, no float64 arithmetic; AME2020 and
CODATA enter only as comparison values). Stacked on PR 12115 (contact-budget binding, wired Conditional) and PR 12127
(asymmetry on that base); the free-neutron and tau_n figures are read from the cited audits, not recomputed here.

## 0. Literature and corpus first
No external source fixes a number below; the physics context is the standard one: Q(A,Z) = Q_n + B(A,Z+1) - B(A,Z) in
the atomic frame (Wilkinson 1982; Czarnecki-Marciano-Sirlin 2018 for the neutron master formula; Weizsacker-Bethe-Bacher
symmetry energy, Wigner 1937 supermultiplet, odd-even pairing for the nuclear shapes). Corpus ledgers used:
`2026-12-04-accuracy-gap-campaign.md` (PR 11266), `2026-12-04-composite-qbeta-error-ablation.md`,
`2026-12-05-levers-on-the-charge-symmetric-base.md` (12110), `2026-12-05-pairing-scale-from-strand-network.md` (12123),
`2026-12-05-asymmetry-term-on-the-contact-budget-base.md` (12127), `2026-12-05-beta-residual-shell-locus.md` (12046),
`2026-12-05-qbeta-excess-e0-form-cannot-carry.md`, `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md`,
`2026-12-05-qbeta-required-phase-per-state.md`, `2026-12-05-tau-n-rc-ga-matrix.md`, `2026-12-05-shared-coupling-ledger.md`,
`2026-12-05-neutron-phase-space-factor.md`.

## 1. Composite beta- Q: one table, three binding bases (1009 transitions)
Exact frame: error = dQn + dDB, with dDB = (B_pred - B_AME)(Z+1) - (B_pred - B_AME)(Z). The three columns use the same
1009 transitions and the same free-neutron Q_n (0.349879 MeV, the value the scorecard composite row uses).
OLD = committed witness before 12115 (compact fill F1, Coulomb cell c = 1, stale). CAP = old cap rule re-run with the
current corpus Coulomb (the 23.78 % mean of PR 12115). NEW = contact budget, s = 1/2 at every contact (PR 12115).

| quantity | OLD | CAP | NEW |
|---|---|---|---|
| mean / median binding error of the parent (all of these 1009) | 27.6 % / 29.0 % | 22.4 % / 23.4 % | **5.8 % / 5.4 %** |
| composite Q: mean / median abs rel error | 608.8 % / 166.2 % | 409.3 % / 132.2 % | **405.0 % / 129.5 %** |
| same with the exact measured Q_n (binding alone) | 574.4 % / 156.4 % | 384.1 % / 124.0 % | 380.5 % / 121.4 % |
| predicted exothermic (of 1009) | 229 | 401 | 417 |
| share of squared error: dDB / dQn / cross | 92.1 / 0.2 / 7.7 % | 91.0 / 0.3 / 8.7 % | 91.0 / 0.3 / 8.7 % |
| rms of dDB (MeV) | 9.218 | 7.349 | 7.264 |
| mean of dDB (MeV, model minus AME) | -8.170 | -5.980 | -5.825 |

The OLD median with the ruled-cell Q_n (0.3254 MeV) is 166.8 %, which is Table 3.4b's production row, so the table
is reproduced. When this audit was written, that row in ACCURACY.md had not been regenerated after PR 12115 and still read
166.8 % / 228 of 1009. PR 12156 (merged 2026-12-05) regenerated it to **129.5 % / 417 of 1009**, the value the live
production binding gives here (Q_n sensitivity, NEW median: 129.7 % at 0.3254, 129.5 % at 0.3499,
119.9 % at the scored 0.948344, 121.4 % at the exact value).

**The finding that matters.** Binding error fell from 29 % to 5.4 % at the median, and the composite Q error fell only
from 166 % to 130 %. The contact budget itself (CAP to NEW) moved the composite median by 2.7 points; the Coulomb refresh
(OLD to CAP) moved it by 34. The reason is amplification: median parent binding is 955.6 MeV, median Q is 4.228 MeV
(ratio 226), so the Q error is a difference of two binding errors and only the *isospin-dependent* part of the binding
error survives the subtraction. A uniform deficit cancels; a wrong slope in Z does not. To reach 100 % on a typical
transition the binding difference must be right to 0.44 % of B; NEW's dDB rms is 7.26 MeV = 0.76 % of B.

### 1.1 What drives dDB in the NEW column
Pieces of the model's own step (mean over the 1009, MeV): AME dB +4.741; model strong budget +7.727; minus corpus Coulomb
-9.053; shell +0.242; model total -1.086. So the model's step is short by 5.83 MeV on average. (Measured Coulomb is not
separable from AME, so this reports the model's pieces against the total, not a measured Coulomb error.)

Diagnostic regression of dDB on four shapes (comparison only, never wired; coefficients are not parameters of the model):

| shapes included | rms of dDB left (MeV) | variance explained | coefficient(s) |
|---|---|---|---|
| none | 7.264 | 0 | |
| asymmetry (N-Z)^2/A alone | 3.605 | 75.4 % | 7.669 |
| + pairing delta/sqrt(A) | 3.458 | 77.3 % | 7.566, -5.958 |
| + Coulomb Z(Z-1)/A^(1/3) | 3.184 | 80.8 % | 11.125, -7.326, 0.166 |
| + constant | 3.103 | 81.8 % | 13.872, -8.034, 0.113, 3.329 |
| constant alone | 4.339 | 64.3 % | -5.825 |

Asymmetry and the mean offset are collinear on this set (neutron-rich parents dominate), so read the first row, not the
split between asymmetry and constant. About **18 % of the variance (3.1 MeV rms) is per-nuclide scatter** that none of the four
shapes touches; PR 12046 shows it is **not** concentrated near shell closures (near-magic share 0.43 against fraction 0.47).
The OLD column leaves 2.96 MeV after the same fit: the contact budget did not change the scatter floor.

By A band (NEW): n 37 / 180 / 493 / 299 for A 1-19 / 20-59 / 60-149 / 150-399; median error 66 / 82 / 119 / 315 %;
rms dDB 11.4 / 8.6 / 6.6 / 6.7 MeV; mean dDB -9.7 / -6.3 / -5.6 / -5.5 MeV. The absolute error is nearly flat in A; the
relative error rises because Q shrinks for heavy nuclei.

By parent parity (NEW): even-even parent (daughter odd-odd) n 188, mean dDB -4.66; odd-odd parent (daughter even-even)
n 320, mean -6.69; odd-A n 501, mean -5.71 MeV. The 2.03 MeV difference between the two even-A classes has the sign and
rough size of an absent odd-even pairing term (reading, not a derivation).

## 2. Free neutron
| item | value | source | status |
|---|---|---|---|
| scored Q_beta (per-state base, z_D, tower E0, U-1) | 0.948344 MeV, +21.22 % vs 0.782334 | 12061, ACCURACY 3.4 | Conditional (`conj:decay-energy-scale`) |
| excess on the scored base | +0.166 MeV (0.948344 - 0.782334) | same | |
| with order-zero E0 = m_e/(q(q-1)) | 0.873426 MeV, +11.64 %, +0.091 MeV | excess-e0-form audit | E0 swap alone cannot close it |
| residual factor after the E0 swap | 0.8957 needed; E0 forms span only 0.921-1.000 | same | scope-(a) negative for the E0 ingredient |
| needed multiplier on the Markov value | 2.2360116 vs per-state 2.7105 (ratio 0.82495) | sqrt5 flag audit | requirement, not a derivation |
| closeness to sqrt5 | 2.5e-5 relative; expected chance matches 0.0035 over a family I chose | same | **flag only, selection against the target, no credit** |
| where the excess can live | main part of epsilon = 99.6 % of |epsilon|; high-order "flow" part 0.4 % | same | dim W would need 3.349, or q-power 8.056, or cubic 10.4 % lower: none is a corpus object |
| N=1 ladder phase needed | -0.5963 rad vs largest derived candidate 0.0405 rad (z_D), 14.7x | required-phase audit | open, bean qou-pdix; N=2 cap 1-u^2 = 0.99993 is not the obstruction on this base |
| older reading kept for the record | ruled cell 0.325 MeV (-58.4 %); 9-strand KMS release 0.2887 MeV (-63.10 %) | ACCURACY 3.4 | Conditional, scored beside |

tau_n and the weak couplings:

| item | value | status |
|---|---|---|
| g_A form 5/3 ([3]/[2]^2) | 1.254504; -0.67 % vs lattice, -1.64 % vs PDG | Conditional; carries the Cayley link to V_us |
| g_A form shared-G (G = 3 - 4/[3]) | 1.268915; +0.47 % lattice, -0.51 % PDG | the two forms differ by 1.149 %; **which form is an owner call** |
| tau_n, bare f | 959.71 s, +9.26 % | Conditional |
| tau_n, with f_C | 929.82 s, +5.85 % (log attribution 5.689 %: V_ud -1.092, g_A +2.734, remainder +4.046) | Conditional |
| tau_n with the model-only (outer) radiative correction 1.5035 % | 5/3 form 916.05 s, **+4.29 %**; shared-G 898.91 s, **+2.33 %** | model-only column fails for both |
| tau_n with the Seng/CMS total 3.886 % | 895.04 s (+1.89 %); shared-G 878.29 s (-0.01 %) | **not evidence**: the 3.9 % is a theory-side input, 4 trials, chance of a hit about 8 % |
| inner correction Delta_R^V | not derivable; would need quark hypercharge Y = 1/3 | open (qou-serz, qou-jbnv); remaining miss equals this object |
| phase-space f | computed 1.688812853 vs literature 1.6887 (+6.7e-5); tau_n moves -0.016 % | derived inside its inputs; the miss does not live in f |
| V_ud | +0.55 % | Conditional |
| V_us | -9.24 % | open (the Cabibbo angle, PR 11986) |
| the g_A/V_ud/mu gap, shared G | needed G 5.22 % apart, inside the large-N_c band 1/N_c^2 = 11.1 % | scope-(a) negative for closing it |

## 3. Structural map: where the error lies
"Scale" means one number is off and everything proportional to it moves; "shape" means the dependence on (A, Z, N)
is wrong; "label" means an underived choice or convention; "measurement" means the comparison itself limits.

| class | item | size | source | status |
|---|---|---|---|---|
| scale | E0 unit (U-1): E0 = m_e/(q(q-1)) is a convention | forms span 0.921-1.000; free-n excess 11.6 % remains | e0-scale, excess audit | Reading; owner call (U-1) |
| scale | free-n base normalisation (Markov multiplier) | needed 2.2360 vs 2.7105 | sqrt5 flag, 12061 | Conditional; underived; flag only |
| scale | N=1 phase | -0.596 rad vs 0.04 | required-phase audit | open (qou-pdix) |
| scale | uniform strong deficit | was about x1.29; parent binding error 23.4 % to 5.4 % with the contact budget | 11266, 12110, 12115 | Conditional on `BondShareIsContactCount` (no instance) |
| scale | pairing size | shape matches, size short x30 | 12123 | scope-(a) negative; not derived |
| scale | SU(4) pair scale g; N-14 gap 122x short | g = E0 or eps are choices | nucleon-su4-scale-g audit | no corpus object fixes g (open, U-1) |
| scale | tau_n inner radiative part | about 2.4 % of the 3.9 % total | tau-n-rc-ga-matrix | open (needs Y = 1/3) |
| shape | asymmetry | model supplies 59/38/15/16 % of AME curvature at A 16-40/41-90/91-150/151+; cusp about 6x too big (-11.4 vs -1.78), quadratic -0.13 vs -1.52 | 12127 | scope-(a); SU(4)/Wigner Casimir fixes the shape but its scale is not derived |
| shape | pairing | absent; parity classes differ by 2.0 MeV | this audit, 12123 | open |
| shape | shell | folded-Yukawa term present (rms 1.3 MeV of dDB); residual not shell-localised | 12046 | Conditional term; scatter 3 MeV unexplained |
| shape | charge asymmetry of the strong term | N<Z error 103.7 % vs N>Z 12.2 % under production placement (562 nuclei, A 5-60) | 12045/12049 | diagnostic; placement is an owner call |
| shape | Coulomb | corpus cell c = q0^2 now; shape term worth 3.5 points of variance | 11819, 12115 | derived inside corpus |
| label | g_A form (5/3 vs shared G) | 1.149 % apart, tau_n 916.05 vs 898.91 s | shared-coupling ledger | owner call |
| label | bond share s = 1/2 at every contact | carries the whole 29 % to 5.4 % improvement | 12115 | Conditional; label, not derived |
| label | z_D (convention D) vs z = q; per-state normalisation | owner rulings | owner-rulings.md | ruled |
| measurement | tau_n bottle 878.4 s vs beam about 888 s | 1.1 %, inside the 1 % pass window | tau-n-rc-ga-matrix | comparison limit |
| measurement | PDG lambda includes delta_RC^lambda; QCD-only g_A 1.263 vs 1.2754 | 1.0 % | ga-vud scheme | comparison limit |
| measurement | composite Q values | keV-level AME errors against a 4.2 MeV median | AME2020 | not limiting |

## 4. What this says, and what I did not do
* The beta row is a binding-difference problem, not a free-neutron problem (91 % of squared error vs 0.3 %), and within
  the binding difference it is the **isospin slope**: asymmetry (75 % of variance), then pairing and Coulomb shape, with
  18 % per-nuclide scatter left over.
* The big win of 12115 (the uniform strong deficit) barely moves beta Q, because it largely cancels in the difference.
  The next accuracy gain for beta decay is the asymmetry shape (12127), not more binding scale.
* Not done: no term was added to production, no scale chosen by closeness, no correction applied to ACCURACY.md.
  The Table 3.4b production row (then 166.8 % / 228) has since been regenerated by PR 12156 to 129.5 % / 417.
* The probe fits are diagnostic regressions on the target; they say which shapes are missing, not what coefficients the
  theory should carry (anti-fit rule).
