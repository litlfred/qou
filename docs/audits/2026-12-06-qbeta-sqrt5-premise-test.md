# Is the needed Q_β multiplier exactly √5? Premise test (2026-12-06)

Thread "Derive Q_beta factor 2.2360". Scope (a), probe only, nothing wired, nothing Derived. Probe and preregistration:
`computations/probes/qbeta_sqrt5_premise/` (`PREREGISTRATION.md` written before the run; `probe.py`, `result.json`, `probe_out.txt`).
mpmath at 40 digits, no float64 arithmetic (float() only to print gaps).

## Literature and corpus first
- Corpus: `2026-12-05-qbeta-needed-multiplier-sqrt5-flag.md` (M = 2.23601155, nearest simple constant √20/2, chance count 0.0035);
  `2026-12-05-s5-five-fold-action-braids-suq2.md` Parts G, J, N, O (Galois-odd part of the Markov factor is exactly zero; no
  orbit ratio matches; nearest q-deformation √[5]_q = 2.2848, 0.049 away).
- Held papers: Edie-Michell–Morrison 1710.07362 (the four braidings of Fibonacci, s a complete invariant) and
  Calegari–Morrison–Snyder 1004.0665 (read in Part N). Neither gives a real-q normalisation of a Markov weight-trace.
- **Not checked:** Morrison's thesis (arXiv 0704.1503, skein conventions of diagrammatic U_q(sl_n)). It is not in `library/`, and
  arxiv.org answers 403 through this container's proxy, so it could not be ingested or opened. The skein-convention check the
  Yang–Baxter table was waiting on is therefore still open (it needs the PDF supplied into `uploads/`, or network access to arxiv.org).

## Results (proton q₀ = 1.10997858275138, canonical tower-summed U-1 E₀, Markov V³ flavour value)
| Test (bar fixed before the run) | Result | Verdict |
|---|---|---|
| T1 uncertainty: gap over combined error > 5 | M = 2.2360115527; √5 − M = 5.64e-5 (rel 2.52e-5). Error: target 6.4e-8 (m_n−m_p ±5e-8 MeV), target-version spread 1.65e-7 (corpus 0.78233343 vs CODATA-2022 0.78233356), pin spread 9.2e-9. Gap is **106×** the combined relative error | PASS: M ≠ √5 at measurement |
| T2 definition grid (5 E₀ × 2 ε): exactly one cell within 1e-3 | Only canonical·Markov (−2.5e-5). Others: class unit +0.99 %, order-zero +8.6 %, tower-summed +7.5 %, electron-log +228 %; per-state cells 0.82–0.89 (−60 %) or 2.71 (+21 %) | PASS: coincidence is specific to the one owner-ruled cell |
| T3 exact √5 needs a different q₀ | q* = 1.1100137957 (first-order shift +3.17e-5 relative; residual at q* 4.7e-10, no root-finder); the muon–proton pin spread is 1.16e-8, so **2700×** the pin spread. d ln M/d ln q = 0.795 | PASS: exact √5 requires leaving the pinned anchor |
| T4 a single ladder rung closes it | (M/√5 − 1)/u² = −0.348 (u = 0.00852). c₂u² = −7.26e-5, c₃u³ = −1.24e-6, both off by more than 10 % of the gap | PASS: no single corpus rung |
| T5 q-dependence | M(1.001) = 2.0434, M(1.01) = 2.0614, M(1.05) = 2.1362, M(q₀) = 2.2360, and M(1⁺) = 2.04131777 = (Q/m_e)/(3/4) | M varies with q |

## Reading
1. **M is not √5.** Against measurement the miss is 106 times the error, so "the multiplier is exactly √5" is excluded (scope (a)
   for this normalisation; not a statement about any other quantity). The 2.5e-5 agreement is a near coincidence, not an equality.
2. **A structural, q-independent √5 is excluded outright.** M(q) is not constant: it runs 2.0413 at q → 1⁺ to 2.2360 at q₀
   (the classical value 2.0413 is just (Q_exp/m_e)/(3/4), the empirical ratio over the classical 3/4). Whatever normalisation the
   corpus needs must be a q-dependent object with value 2.23601 ± 6e-8 at q₀ and about 2.0413 at q = 1.
3. **A q-deformation of √5 at the root of unity cannot land here.** The root-of-unity √5 (q = e^{iπ/5}, Fibonacci) and the real
   substrate q₀ are different points of the same family (S5 audit Parts E–F). The Galois-odd part of the Markov factor vanishes
   there (Part O). The 2.5e-5 closeness would have to come from a deformation that stays within about ħ_q⁴ of √5 at q₀ where
   ħ_q = 0.0993, and the three q-deformations tried in Part O miss by 0.05 to 0.8.
4. **The ruled cell is the only near hit.** Changing E₀ to any other of the five forms moves M by ≥ 1 % away from √5, and the
   per-state cells are not near it. So the flag audit's coincidence disappears under every other defensible choice of unit, which
   is what a chance match looks like; it does not prove chance (the family of five units is mine, not a derived list).
5. **What would count as a derivation.** A normalisation N(q) written down before evaluating it, with N(1) = 2.0413 only if that
   is also derived (it is not: it uses the empirical Q), or equivalently an object equal to √5·(1 − 2.52e-5) at q₀ within 6e-8 and
   shifting by 3.2e-5 under the pinned anchor. Nothing in the corpus supplies one, and the ladder's first rung (−1·u² = −7.3e-5)
   is three times too large.

## Verdict
Negative, scope (a): the premise "the Q_β Markov multiplier is √5" is excluded as an equality and unsupported as a structure.
Open and unchanged: the missing factor itself (the main cubic part, dim W, or the assembly; flag audit addendum), the y₃ positivity gap,
and the Yang–Baxter table per braid word (waits on the Morrison thesis skein convention and on the S5 thread).
Nothing wired, no Lean class (a conditional class would only restate the numerical gap).
