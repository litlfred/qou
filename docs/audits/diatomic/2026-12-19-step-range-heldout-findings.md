# Findings: Morse range = q-spiral period step, held-out (scope a, negative)

Preregistration `2026-12-19-step-range-heldout-preregistration.md` (pushed before any page was fetched). Probe `computations/probes/diatomic_step_range_heldout_score.py`.
Pages: NIST Huber-Herzberg constants, fetched 2026-12-19 into `computations/data/nist-stepheld/` (raw). SiS has no constants section and SeSi has no X row, so both are dropped with that reason; the other eight are scored.

| molecule | pbar | R obs = w_e x_e / B_e | R pred | error |
|---|---|---|---|---|
| CSe | 3 | 8.45 | 13.95 | -39.4 % |
| GeO | 3 | 8.83 | 13.95 | -36.7 % |
| OSe | 3 | 9.54 | 13.95 | -31.6 % |
| GeS | 3.5 | 9.65 | 17.94 | -46.2 % |
| OSn | 3.5 | 10.49 | 17.94 | -41.5 % |
| GeSe | 4 | 14.12 | 22.42 | -37.0 % |
| SSn | 4 | 9.92 | 22.42 | -55.7 % |
| SeSn | 4.5 | 11.32 | 27.41 | -58.7 % |

**0 of 8 pass at 20 %; P1 fails; P2 holds** (every error is negative, observed ratio below prediction). The rule that range equals the period step is refuted as a
period-only rule: the observed ratio is nearly flat (8 to 14) across pbar 3 to 4.5 while the rule rises 14 to 27.

Erratum to the preregistration table: R_pred at pbar 3.5 is 17.94, not 17.62 (arithmetic slip); the scoring used the correct formula and the verdict is unchanged
(the miss is 30 to 60 %, far outside 20 %).

Scope (a): this period-step reading, alone, does not carry to heteronuclear p-block dimers. With the Kratzer (3), contact-plus-range (9), Morse period rules and now this, none of the
single-number or period-only ranges has passed a held-out set; the observed w_e x_e/B_e plateaus near 8 to 14 for periods 3 and above and 7 to 12 in period 2. The gap note stands.

## Owner questions
- Is there a different angle on the molecular Morse range you want tried (for example a derived link between the nuclear strand length and the Bohr scale), or should qou-zf3c rest on the gap note? Default if unanswered: the range hunt stops and the bean stays open.
