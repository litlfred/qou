# sin²θ_W threshold: how sharply a derived log-period must be pinned (scope a)

Date 2026-12-12. Beans `qou-mr0u`, `qou-d69e`. Thread "Close the Standard Model derivations".
No candidate is selected here. No measured value enters any statement; the PDG value appears only
as the comparison boundary.

## Literature first

Georgi–Quinn–Weinberg, PRL 33 (1974) 451 (one-loop running from `sin²θ_W = 3/8`); Amaldi–de Boer–Fürstenau,
PLB 260 (1991) 447 (minimal non-SUSY running does not meet at one scale); Langacker–Luo, PRD 44 (1991) 817.
Held in the corpus: the 85-dps witness `computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json`
(four candidate periods, two low-end references). No paper in the corpus derives `ln(M_U/M_Z)` from a Hecke or Bring datum.

## Source data (witness, no recomputation)

`t = ln(M_U/M_Z)/(2π)` and `sin²θ_W(M_Z)` at the mesonic (`2m_π`) low end:

| candidate | t | sin²θ_W(M_Z) |
|---|---|---|
| Sweedler 4-hop | 0.92997 | 0.341966 |
| Bring genus 4 (`t = 4`) | 4 | 0.232731 |
| fibre-dressed `[2]_q²` | 4.04371 | 0.231173 |
| quantum genus `[4]_q` | 4.10968 | 0.228820 |

Baryonic (`m_p`) low end shifts each value up by 0.00104 to 0.00106.

## Result

1. Between the last three candidates, `d sin²θ_W / dt ≈ −0.0357` (−0.0357 and −0.0356 on the two intervals), so the
   one-loop map `t → sin²θ_W(M_Z)` is locally linear there.
2. To land inside the comparison uncertainty `4×10⁻⁵`, `t` must be fixed to `±1.1×10⁻³`, a relative `2.8×10⁻⁴` at `t ≈ 4`.
   To meet `σ/100` it must be fixed to `±1.1×10⁻⁵`, a relative `2.8×10⁻⁶`.
3. The three live candidates sit at `t = 4, 4.0437, 4.1097`, spaced `0.044` and `0.066` apart, i.e. 40 to 60 times the
   `4×10⁻⁵` tolerance. A principle that selects among them must therefore decide `4` versus `[2]_q²` versus `[4]_q` (integer
   versus q-integer count of the genus), not a fine correction.
4. The low-end convention (`2m_π` versus `m_p`) moves the answer by 0.00104, equal to `Δt ≈ 0.029`. It is a second,
   independent choice, and it is as large as the gap between candidates 2 and 3. Fixing `t` alone cannot reach the
   `σ/100` target.

## What this does and does not settle

Scope (a): the one-loop map is a one-parameter family in `t`, so the row is exactly as open as the derivation of `t`
and of the low-end reference. It does not exclude any candidate. The counting rule "genus 4 counted as an integer, as
`[2]_q²` or as `[4]_q`" is the same integer-versus-q-integer question that the generation count (`qou-x4qm`) and the
Koide quotient already use, so a rule fixed there would fix `t` here. That is a lead, not a derivation.

Next: preregister a test of whether the corpus's existing fibre-counting rule (which blocks use `[n]_q` for a count and
which use the integer) assigns the genus a unique reading, before any value is compared with data.

## Addendum: what corpus rule stands behind each candidate (measured by grep, 2026-12-12)

The only corpus rule that carries Bring's genus into a q-integer is `QOU.EightfoldWay.TorusGenusIndexReading`
(`genusIndex_reading`, `torusGenus_four_iff`): the 2-strand torus knot of genus `g` is `T(2, 2g+1)`, so genus enters
as the **index** `N = 2g + 1` of `[N]_q[N+1]_q`, giving `P_9` for the electromagnetic tree and `P_3` for the kaon/pion
core. That block calls itself a Reading, found with both targets known, so post hoc.

- No rule in the corpus sends genus 4 to `[4]_q` or to `[2]_q²`. Those two candidates are dressings with no stated
  counting rule behind them; neither follows from the `N = 2g + 1` reading, which would give `[9]_q[10]_q`-type products.
- `t = 4` reads the genus as the bare integer. It is the only candidate that uses the genus as the corpus states it,
  but the corpus never says the running period is a genus.
- So the integer-versus-q-integer question of point 3 has **no corpus rule on either side**; the rule that exists
  indexes by `2g + 1`. This ranks the candidates by derivational support only. It does not select `t = 4`: its
  sin²θ_W is 6534 ppm above the comparison value, and a candidate with no rule behind it is not thereby ruled out (scope a).

Blocked on: a stated rule for what the running period counts (strand pairs, genus handles, or Sweedler hops). That
is a modelling choice for the owner, not a computation.

## Addendum 2: all candidates as backups, third-coupling test (comparison boundary, scope a)

Each candidate fixes `α_U` and `t`; the one-loop strong coupling then follows with `b₃ = −7`:
`1/α_s(M_Z) = 1/α_U + b₃ t`, using the witness `1/α_U` (mesonic low end). Computed from the witness strings; not
written to a witness, no new producer.

| candidate | t | `1/α_s(M_Z)` | `α_s(M_Z)` | `M_U` (GeV, `M_Z = 91.19`) |
|---|---|---|---|---|
| Sweedler 4-hop | 0.92997 | 40.16 | 0.0249 | 3.1×10⁴ |
| genus 4 (`t = 4`) | 4 | 14.39 | 0.0695 | 7.5×10¹² |
| `[2]_q²` | 4.04371 | 14.02 | 0.0713 | 9.9×10¹² |
| `[4]_q` | 4.10968 | 13.46 | 0.0743 | 1.5×10¹³ |

Reading. All four candidates miss the measured `α_s ≈ 0.118` by the same large amount, as in the minimal non-SUSY
desert (Amaldi et al. 1991), and the three genus-like ones give `M_U ~ 10¹³ GeV`, below the scale usually required by
gauge-mediated proton decay in a one-step unification. So the third coupling does not discriminate among the three
backups; it excludes the **single-threshold** structure for all of them equally. That is a statement about the one-loop
single-stage form, not about any candidate's period (scope a): the corpus's two-stage form (`conj:two-stage-weinberg-chiral-threshold-rg`,
`qou-w5e5`) adds a second threshold `M_R`, and the weak-angle row cannot be closed independently of it.

Consequence for the plan: `qou-mr0u` and the `M_R(q₀)` half of `conj:two-stage-weinberg-chiral-threshold-rg` are one
derivation problem with two unknown scales. The next preregistered step is to state, before any comparison, which
quantity fixes `M_R` (the bar-chiral parity threshold) and test whether it shares a counting rule with `M_U`.

## Addendum 3: Sweedler-hop units, and why an integer hop count cannot close the row (scope a)

The two-stage witness (`computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json`, bean `qou-w5e5`)
already states its scales as Sweedler hops: `M = M_Z (q₀² − 1)^(−k)` with integer `k` (`M_R^{(k=12)}`, `M_R^{(k=14)}`,
the `NeutrinoUnknotSweedlerMassLift` exponents). In those units `ln(1/(q₀²−1)) = 1.46110`, and `k = 2π t / 1.46110`:

| candidate | t | k (hop units) |
|---|---|---|
| Sweedler 4-hop | 0.92997 | 4 (exact, by construction) |
| genus 4 | 4 | 17.205 |
| `[2]_q²` | 4.04371 | 17.393 |
| `[4]_q` | 4.10968 | 17.677 |

Only the first is an integer. The nearest integers `k = 17, 18` give `t = 3.952, 4.185` and, on the local slope of
Result 1, `sin²θ_W(M_Z) ≈ 0.2344, 0.2261` (linear estimate, not a witness value). Adjacent integer hop counts are
`0.0083` apart in `sin²θ_W`, about 200 times the `4×10⁻⁵` comparison tolerance. So **a rule that counts whole hops
cannot reach the comparison tolerance at one loop**, whatever integer it picks; the comparison value sits at a
non-integer `k ≈ 17.4` (between the `[2]_q²` and `[4]_q` rows). This is a granularity argument and uses the comparison
boundary only to place the target; it excludes the integer-hop rule for the single-stage period, not the genus
candidates, and not the two-stage form where `M_R` and `M_U` can both carry integer hops.

Ranking by support (not selection), after all three addenda: (1) `t = 4` has the only genus reading, but the corpus never
says the period is a genus; (2) `[2]_q²` and `[4]_q` have no counting rule; (3) integer-hop rules have a corpus rule
(the `M_R` exponents) and are excluded by granularity for the single period; (4) the two-stage form is the only
structure in which integer hops can combine, and its pair `(k_R, k_U)` is the open object.

## Addendum 4: preregistration for M_R, and the look-elsewhere count of the existing pair menu

**Preregistered before any comparison, scope (a), `selected = none`.**

*Question.* What fixes M_R(q₀), and does it share a counting rule with M_U?

*Admissible answers (stated before looking at sin²θ_W).* A rule counts only if it (i) names a corpus object that produces an integer or a closed-form scale, and (ii) is stated for M_R and M_U together, with k_R < k_U. The rule may not mention the measured sin²θ_W, α_s or any threshold-RG output. Existing corpus candidates for k_R: Type-B boundary pole squared Markov trace; k = 12 (`NeutrinoUnknotSweedlerMassLift`, 6 hops); k = 14 (7 hops); k = 15 (N_c·5 colour–Bring step). For k_U: k = 20 (lcm(4,5)), k = 21, the dim-5 seesaw scale. None of these is derived as a pair.

*Look-elsewhere count (read from `weinberg-two-stage-chiral-threshold.witness.json`, no re-run).* The witness holds 96 pre-existing (model, N_H, M_R, M_U) combinations. Their one-loop sin²θ_W at M_Z spans 0.22372 to 0.25310, a width of 0.0294. Of the 96, 19 lie within 0.003 of the comparison value, which is 19.8 %. A uniform spread over that range would put a window of width 0.006 at 20.4 %. The hit rate therefore equals chance, and landing near the comparison value is no evidence for any of the pairs. The α_s column spans 0.0701 to 0.1292 over the same menu.

*Consequence.* A pair (k_R, k_U) can only be supported by a derivation that fixes both integers (or both closed forms) from the Hecke structure. Choosing the pair by its sin²θ_W is selection against the target. The nearest pair in the menu (triplet seesaw, N_H = 2, k_R = 14, Λ_EWB) gives 0.231142, but the witness itself lists 18 other menu entries within 0.003.

*What would count as progress.* A statement that two of the existing scales (for example the k = 12 and k = 14 hop counts of the neutrino lift) are the same construction at two levels of a single tower, derived without reference to the threshold running. Nothing in the corpus states that today.
