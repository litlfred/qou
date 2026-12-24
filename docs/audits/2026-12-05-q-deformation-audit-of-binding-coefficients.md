# Which binding objects are q-deformed, and which are classical (2026-12-05)

**Issue:** #12142 · **Base:** PR 12115 (contact budget, merged into this branch) · **Preregistration (committed first):** [`PREREGISTRATION.md`](../../computations/probes/q_deformation_audit/PREREGISTRATION.md) · **Probe:** `q_deformation_audit_probe.py`, output `q-deformation-audit.out.json`. Scope (a) diagnostic, nothing wired, no parameter fitted. Probe run at q₀ = 1.1099785827513808 (proton pin), mpmath 50 digits; the shell term is excluded from every scored number.

## Literature first
q-deformed Coulomb or q-counting of charges is not a standard device. The nearest standard facts: the quantum Casimir of U_q(sl₂) is [T]_q[T+1]_q (Kirillov–Reshetikhin; Jimbo 1985), and for real q > 1 the quantum integer [n]_q = (qⁿ − q⁻ⁿ)/(q − q⁻¹) is the dimension of the (n−1)/2-spin representation and grows like e^{n ln q}. It is a representation-theoretic object, not a counting measure. Nuclear isospin Casimir T(T+1) and the Wigner SU(4) supermultiplet energy are the classical forms (Wigner 1937; Bohr–Mottelson vol. I). Not reopened here.

## Short answers to the owner's questions
1. **Do we need a quantum charge?** Not as a q-number replacing the count Z. Tested: [Z]_q[Z−1]_q over-predicts the mirror displacement by 2.3× at A 17–40 and by 24× at A 41–80 (median predicted/AME), because [Z]_q = 1.90·Z at Z = 20 and 17.6·Z at Z = 50. The Coulomb coefficient is already q-valued where it carries a scale (α_EM from q₀, the cell c = q₀², the q-Hankel shape for A ≤ 4). What is classical is the pair count Z(Z−1), the saturation law A^{1/3} and the uniform ball for A > 16. Production Coulomb is itself short by 22–24 % at A ≥ 17 (median predicted/AME 0.78 and 0.76), which is a radius-law problem (qou-usft), not a charge-count problem.
2. **Which pairing is absent?** The **like-pair (nn and pp, spin-0 isospin-1) odd–even term.** Production binding is smooth in N and Z parity. AME three-point staggering has magnitude 1.51 / 1.15 / 0.85 MeV at A 17–56 / 57–150 / 151–300 (all measured nuclei with both N±1 neighbours). The corpus already holds a Conditional q-valued candidate (`pauli_ladder_conditional.py`, P = −U₁ ln μ₊ = 1.2785 MeV per completed like pair, μ₊ = 0.7527) that is not in production: it gives staggering 0.64 MeV, which is 42 / 56 / 75 % of the AME amplitude with the right sign but no A-dependence (AME falls with A).
3. **Which asymmetric curvature?** The bulk **T_z² curvature**: at fixed Z, d²B/dN² over N−Z ≥ 4 chains is −0.62 / −0.30 / −0.16 in AME at A 17–56 / 57–150 / 151–300. Production base supplies −0.003 / −0.122 / −0.001 (cited from PR 11877, not recomputed). The classical Pauli ladder (PR 11262) supplies the rest in part. The q-Casimir [T]_q[T+1]_q **fits the light band and explodes at heavy A** (table below).
4. **Do we use the q-version everywhere?** No. The table below lists, object by object, which coefficients are q-numbers (they are, for the strong cell weights) and which are classical (counts, caps, the bond share ½, the shell term, the asymmetry ladder, Coulomb pair count and ball shape).

## Object table
`q` = value computed from q₀ or a q-integer/q-6j; `cl` = classical number or count; `cl→q?` = classical where the corpus gives a q-limit that reduces to it.

| object | production value | kind | q-version and effect |
|---|---|---|---|
| edge weight b_pair = m_e·(1+q)/ℏ_q³·b₁(k=2 Markov) | `tetrahedral_3d_simplicial_binding.py` | **q** (slot-1 q-6j Markov) | already q |
| like-edge ratio b_like/b_pair | `w_like_over_pn` | **q** | already q |
| face weight ρ_q1 = √([2][3]/[4]) | 0.9… | **q** (q-integers) | already q |
| tet weight ρ_q1², hinge η_TV = [2]²/([3]²[4]) | | **q** | already q |
| belt roof bonus (q + 1/q)·w_hinge | | **q**, with classical integer shell counts | already q |
| **edge bond share s** | ½ (PR 12115) | **cl→q?** s = z_D(q = 1) (PR 12136, exact) | **TS1** s = z_D(q₀) = q³/(q²+1) = 0.6127: median \|ΔB\|/B 10.8 → 3.2 %, mean 13.9 → 8.4 % over 435 AME nuclei A 2–60; ²H −48.8 → −37.3 %, ³H −29.8 → −21.3 %, ⁴He −28.7 → −23.7 %. **TS2** 1/[2]_q = 0.4973: no change (median 11.1 %) |
| port cap min(1, 3/deg) | 3 strands, degree integers | **cl** | no q-version defined; a count of ports, not a representation label |
| FCC placement, degrees, triangle/tet/hinge counts | integers | **cl** (combinatorial) | counts stay counts |
| lattice distance 1/d = √(2/d²) | | **cl** | used only in the retired lattice Coulomb column |
| Coulomb α_EM·ℏc | derived from q₀ | **q** | already q |
| Coulomb cell c in R = c λ̄_π A^{1/3} | q₀² | **q** (two meridian holonomy steps) | already q; A-dependence of c is the open radius law |
| Coulomb shape f | q-Hankel A ≤ 4, derived p-shell A 5–16, uniform ball ⅗ above | **q** for A ≤ 4, **cl** for A > 16 | none scored |
| **Coulomb pair count Z(Z−1)** | integers | **cl** | **TC1** [Z]_q[Z−1]_q, **TC2** 2·binom(Z,2)_q: ×2.3 at A 17–40, ×24 at A 41–80: rejected as particle counts |
| radius law A^{1/3} | saturation scaling | **cl** | open (qou-usft) |
| shell term (A ≥ 16) | folded Yukawa, range λ̄_π/2, E_F, l·s, Strutinsky, float64 | **cl** except C = −(q₀−1) and range from CAL-3 | not scored |
| **asymmetry (Pauli ladder, Conditional, not production)** | a_kin·4T²/A, a_kin = ε_F/3 from a classical Fermi gas | **cl** | **TA2** q-Casimir: see below |
| pairing | none in production | absent | Conditional P = −U₁ ln μ₊ exists (q) |
| pair weight y(1,1) = q²/(q²+1)² | 0.2473 | **q** (ruled Markov at z_D) | classical ¼ differs by 1.1 %; irrelevant against the ×30 size gap (qou-r6r0) |
| isospin twist −κT(T+1), κ = 2α ln q | ruled column | **cl** T(T+1) with q-valued κ | qou-o8lo: zero on the γγ braid channel |

## Scored trials (preregistered)
**TC, charge pair count** (36 odd-A mirror pairs, 5 ≤ A ≤ 80 in AME after the estimated-value filter; none above A = 80; median predicted/AME displacement):

| band | n | TC0 classical | TC1 [Z][Z−1] | TC2 |
|---|---|---|---|---|
| A 5–16 | 6 | 0.979 | 1.142 | 1.136 |
| A 17–40 | 12 | 0.784 | 2.310 | 2.297 |
| A 41–80 | 18 | 0.757 | 24.2 | 24.0 |

P-C held: TC1 worse than TC0 in every band at A ≥ 17 and growing with Z. Note the pair count differs from the 92 pairs quoted for PR 12049; this probe uses odd-A pairs with measured (not estimated) binding on both members.

**TA, asymmetry Casimir** (fixed-Z mean d²B/dN², step 2, N−Z ≥ 4; AME vs the ladder term alone; a_kin = 11.673 MeV, the value in the committed `pauli-ladder-conditional.witness.json`, FCC density, owner tap 2026-12-04 16:43Z; 140 / 874 / 862 chains):

| band | AME | TA0 T² | TA1 T(T+1) | TA2 [T][T+1] | TA3 [T]² |
|---|---|---|---|---|---|
| 17–56 | −0.623 | −0.413 | −0.380 | **−0.607** | −0.591 |
| 57–150 | −0.299 | −0.166 | −0.162 | −0.779 | −0.709 |
| 151–300 | −0.164 | −0.085 | −0.084 | **−3.586** | −3.231 |

Adding the cited production base (−0.003 / −0.122 / −0.001): TA0 totals −0.415 / −0.288 / −0.086 (67 / 96 / 52 % of AME); TA2 totals −0.610 / −0.901 / −3.586 (98 / 301 / 2 183 %). P-A held: TA1 does not change curvature (linear T term only); TA2 overshoots heavy A as [T]_q grows exponentially, and the light-band agreement is not evidence for q: with no sign of an exponentially growing term in AME (a_A rises only slowly) the same function fails at A ≥ 57. **Constant flag:** PR 11877 and the 2026-12-05 fixed-Z audit quote a_kin = 8.025 MeV (their ladder alone gives −0.289 / −0.114 / −0.058, which equals TA0 here times 0.6875 = 8.025/11.673), while the committed witness and module now give 11.677 MeV. The two differ by the density choice of the 16:43Z tap. Which one the asymmetry thread means is not settled here.

**TS, edge share** (A 2–60, 435 nuclei, corpus Coulomb, shell excluded): see the object table. **P-S was wrong**: I predicted s = z_D(q₀) would over-bind by ~22 %; the budget base is under-bound everywhere, so the larger share moves toward AME. Because this move improves accuracy, §NO FITTING applies: it is **not** evidence for the reading. The reading is that the ½ in PR 12115 is the classical limit of the ruled Markov weight (PR 12136, scope b); whether the share *is* a Markov weight at q₀ is the hypothesis, and it is not derived (the ½ also equals 6 ports / 12 contacts, a count). Not adopted; owner call.

**TP, pairing** numbers are in the short answers. P has no q → 1 limit (U₁ = m_e/f, f(1) = 0).

## Flagged classical-where-q-might-belong, ranked by what the audit supports
1. **Edge share ½ → z_D(q₀)** (TS1). Largest effect, theory-motivated limit, but also the one most exposed to the accuracy-as-evidence trap. Needs a Lean class naming the share as a Markov weight before any Conditional row.
2. **Asymmetry Casimir** T² → [T]_q[T+1]_q. Matches A 17–56, fails heavier. Do not wire; the T(T+1) form (TA1) is the classical shape AME prefers (PR 12127).
3. **Pairing:** nothing to q-deform in production (absent). The Conditional P is the only q-valued pairing object; its A-independence is the mismatch.
4. **Coulomb count Z(Z−1)** stays a count (negative).
5. **Port cap 3/deg**: classical, no candidate q-version proposed.

## Caveats and not done
Shell-excluded, A ≤ 60 for TS; mirror pairs top out at A = 80; TA uses the cited production curvature rather than a recompute; the ladder is the analytic T²-form, not the discrete level-filling `ladder_shift`. Gates (`precision-gates.sh`) not run to completion here.

## Update 2026-12-05 21:30Z: the share question after PR 12185
* **Lone edge:** PR 12185 (`tetra-stokes-bulk-share.md`, Stokes thread, scope b, derived) shows the Ocneanu trace gives one appended crossing exactly the Markov weight z_D = q³/(q²+1) = 0.6127. So "share = Markov weight" has a derivation **for the lone edge only**. Other cells perturb it by 0.2–1 % and the walk never exceeds z_D. The bulk limit is not computed, and 5/8 is not supported.
* **Few-body shares near 1 have no trace mechanism** (only the port cap). The post-hoc uniform share s\* of PR 12151 (0.98 at ²H falling to 0.614 at A ≥ 28) is therefore not explained by the lone-edge result for light nuclei. I have not rechecked it.
* **Effect on TS1 here:** the bulk match to z_D now has a derived lone-edge reading, but the Conditional row stays at ½ (owner card 2026-12-05 20:51Z, "Keep ½, search derivation first"). Any row needs a Lean class naming the share as the lone-edge Markov weight, and the corpus Coulomb column (the match does not hold on the lattice column, per the Stokes thread).
* **Literature (read in part, abstracts and opening sections only):** q-deformed sp(4) pairing and T² terms exist in nucl-th/0703068 with q fitted per (N, T₀); the q-Casimir [J][J+1] is standard in nucl-th/9512017, 9605013, 0311097, with both real-q (sinh) and phase-q (sin) forms. For a phase q, [n]_q is bounded, so the TC/TA exponential overshoot here is a property of real q > 1. Not tested: a phase-q trial.

## Uploaded literature read (21:40Z): does any paper FIX q or a share by a rule?

Verdict: no rule for our real-q share or Coulomb/Casimir q. One micro rule for a phase-q parameter exists.

| Paper | What it gives | Fixes q / share by a rule? |
|---|---|---|
| nucl-th/0703068 (Bahri, Sviratcheva et al., sp_q(4) pairing) | q-deformed pairing, T^2 | No. Per-nucleus kappa solved from E_exp; kappa=0 where model overbinds; strengths fixed. Fit. |
| nucl-th/9512017 (Bonatsos et al., review) | su_q(2) rotor, tau with q=e^{i tau} | One micro link: tau = sqrt(3/B), B = (8N^2+22N-15)-type function of valence pair number N (eq. 20.13, via hybrid model). tau falls toward midshell. It is a phase-q (bounded) parameter for rotational spectra, not our real q>1, and it was matched to fitted tau. Not transferable to binding. |
| nucl-th/9605013 (Minkov et al., beta/gamma bands) | su_q(2) band fits | No. tau fitted (Gauss-Newton). |
| nucl-th/0311097 (Bonatsos et al., Hamiltonians) | q-Casimir [l][l+1] expansions | No. Model-form choices, least-squares parameters. |
| math/0405508 (Geck-Lambropoulou, type B Markov traces) | Markov trace with free parameter z, uniquely fixed by z (and y_i in type B) | No. z is an input; the trace is determined once z is chosen. Supports "z_D is a choice, not forced", but gives no selection rule. |
| quant-ph/0603069 (Wocjan-Yard, Jones polynomial) | q = e^{2 pi i/l} root of unity, trace weights follow from q | Root of unity only (phase q). Our q0 is real, so no. |

Consequences for the audit: share row stays 1/2; no paper supplies a Markov-weight selection rule. Literature q is phase-type everywhere, which strengthens the earlier flag that the real-q>1 exponential overshoot is specific to our setting; a phase-q trial of [T][T+1] remains untested. Nothing wired.
