# Results (scope (a), nothing wired)

Preregistration commit `2266629b1`, pushed before computing. Producer `gg_trace_vs_contact_budget_probe.py`, witness `gg-trace-vs-contact-budget.witness.json`, 1/1 assertions. No new Hecke trials; the 8 rows come from the committed `h2-gg-atom` witness (V³ and V⁶ nucleons, T_w0 electron, bond K = V³, s = 4, 5, orders pe and ep). Proton pin, convention D.

| Quantity | Value |
|---|---|
| b_pair (production) | 2.2783 MeV |
| ²H contact budget (one edge at s = 1/2) | 1.1391 MeV |
| ²H AME | 2.2246 MeV |
| −ln ρ, pe, s = 4 | 0.002608 |
| −ln ρ, pe, s = 5 | 0.001504 (V³) / 0.001554 (V⁶) |
| −ln ρ, ep, s = 4 | 0.002608 |
| −ln ρ, ep, s = 5 | 0 (ρ = 1 to 20 digits) |

- Q1/Q2: the largest −ln ρ is 0.0026, so by the preregistered thresholds this is outcome (ii). The implied normaliser α = B/(−ln ρ) is about 853 MeV at s = 4, which is about 374 times b_pair, and 1431–1479 MeV (629–649 times b_pair) at s = 5 (pe). A natural normaliser would have to be hundreds of times the production pair weight.
- Q3: the trace ratio depends on the order and on the bond site (ep, s = 5 gives no drop at all). The γγ bond is not one number.
- V³ and V⁶ nucleons agree at s = 4 and differ slightly at s = 5.

## What it says
The γγ trace bond is about 0.26% at most. A Markov trace ratio alone does not give a deuteron-size bond; the contact count and the trace route are far apart unless an extensive normaliser (qou-brng) of order 10³ MeV is derived. This does not show the contact count is right: it shows the trace route does not currently reproduce it. Which of the cap, the weights or the braiding is wrong is NOT decided here.

## Not done
- ³H (nine strands, two bond sites) is a new compute and was not run.
- The colour-singlet weight (PR 12113: exactly 0 at z_D) is cited, not recomputed.

## Addendum: what a derived normaliser would need, and the face-port check (same day)
Scope (a); nothing computed beyond the numbers above except the ratios shown. Inputs: PR 12113 face-port audit (`2026-12-05-port-cap-is-the-valence-budget.md`).

**Does the face-port finding explain the factor 375–650?** No. The port accounting changes the weight on a contact by at most a small integer ratio: edge ports 3 → 6 (R-b), total ports 15 → 18, valence maximum 6. That is a factor of 2–3 at most, and the contact budget already took the factor 1/2 on the edge share. The needed factor is two orders of magnitude larger and has a different origin: it is between a trace ratio that is 1 − O(10⁻³) and a bond energy of order MeV.

**What a derived normaliser α (MeV per unit −ln ρ) must satisfy**, before any number is accepted:
1. Same α for every bond of every nucleus (extensive: B = α Σ_bonds −ln ρ), with α built only from m_e (CAL-1), q₀ and constants the corpus already derives. No α from B_AME.
2. A rule that fixes the bond site and the order (ρ = 0.9974 at s = 4, 0.9985 or 1 at s = 5; ep at s = 5 gives no bond). This must come from the γγ rule, not from choosing the row that fits.
3. α-free test first: the ratio B(³H)/B(²H) = 8.482/2.225 = 3.81 (AME) must come out of the trace ratios alone. The contact budget gives 6.0/1.14 = 5.3, a plain two-bond chain gives 2, and neither is 3.81. This needs the nine-strand ³H trace, which is not run.
4. Its size: α ≈ 853 MeV (s = 4) is about 1669 m_e; 1431–1479 MeV (s = 5) is about 2800–2900 m_e. A derived α has to land in that range, and a candidate that merely lands there is not evidence.

---
# CORRECTION and nucleus result (2026-12-05, later)

**The stage 1 section above is withdrawn.** Its rows come from `h2_gg_atom`, whose "atom" is a nucleon plus an electron; the bond joins two such atoms, so it is the **H₂ molecule**, not the deuteron. The comparison with B(²H) = 2.2246 MeV and the "α ≈ 853 MeV, 375–650 × b_pair" figures were a category error and say nothing about nuclear normalisation. Likewise the earlier addendum's "α ≈ 1669 m_e" target is withdrawn; its requirement list (items 1–3) stands.

## The preregistered α-free nucleus test (Addendum 2, commit 855c3a402)
Producer `gg_nucleus_h2_h3_probe.py`, witness `gg-nucleus-h2-h3.witness.json`, 6/6 checks, run time 2.3 s (6 and 9 strands, mpmath 40 dps, convention D, proton pin). C1: bare V³, V⁶ blocks reproduce the committed χ_(2,1) = 1.99418581298 and 1.97677705669 at level 3. C2: ratio with no bond = 1 on 6 and 9 strands. All 12 rows pass reading 3 at every level.

| row | ρ | −ln ρ |
|---|---|---|
| ²H, V³ blocks, bond V³ at s = 1 or 2 | 0.998497160633 | 0.001504 |
| ²H, V⁶ blocks, s = 1 | 0.998419677954 | 0.001581 |
| ²H, V⁶ blocks, s = 2 | 0.998447123544 | 0.001553 |
| ³H, V³ blocks, s = (1,4) | 0.996996579792 | 0.003008 |
| ³H, V⁶ blocks, s = (2,5) | 0.996896658513 | 0.003108 |

R = ln ρ(³H) / ln ρ(²H): **2.0000** in 9 of 12 rows (additivity defect 1e-41 to 1e-43), 1.9826 for V⁶ at (1,5) and 2.0140 at (2,4), 1.9981 for V³ at (2,4) (defect up to 5.7e-6).

**Outcome (ii).** The γγ V³ bond trace is additive over the two junctions of ³H: no cross term, R = 2.000, against AME 3.81 and the contact budget 5.3 (PR 12115). Scope (a): one construction (γγ nucleon Vᵐ, V³ bond at each junction, p and n the same word). It is a negative for this construction, not an exclusion of γγ bonds. It does show two things: (1) a pure Markov-trace bond cannot supply the ³H/²H jump from 2 to 3.81 because the trace ratios multiply exactly; the missing factor must come from a cell (face) term, which is what the contact budget has and the trace bond does not; (2) −ln ρ ≈ 1.5e-3 per bond is small, so any α derived from the trace bond must be about 1.5e3 MeV for ²H, which is the order the H₂ numbers also gave (about 1.4–1.5e3 MeV from 2.2246/0.0015), and this is not evidence for it.
