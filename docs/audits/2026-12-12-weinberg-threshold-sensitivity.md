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
