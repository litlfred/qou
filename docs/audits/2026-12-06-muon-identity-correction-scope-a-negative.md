# Muon side of the 11.614 ppb pin split: no derived correction of size 2.1e-7 exists in the corpus (scope a)

Companion to [`2026-12-06-proton-muon-neutron-error-decomposition.md`](2026-12-06-proton-muon-neutron-error-decomposition.md) (PR 12445), section 6 step 1, muon side.
Probe: `computations/probes/muon_identity_correction/muon_identity_correction_probe.py`, output `probe.out.txt` (mpmath 50 dps, no float64). Nothing fitted, selected or wired. No Lean class written: there is no derived candidate to axiomatise.
Model register: "muon" names M(q) = Vol(4_1)/hbar_q^2; physics enters only at the CODATA 2022 comparison row.

## Result

At the proton pin the identity needs a relative change of **-2.1121e-7** (CODATA 2022 / M0 - 1). Every derived correction the corpus produces is 5 to 7 orders of magnitude larger, and the largest derived term has the opposite sign.

| derived candidate | relative size | / needed |
|---|---|---|
| hbar-derivative readout of the 4_1 Kashaev series, one-loop term (3/2) hbar_q/Vol | +7.32e-2 | 3.5e5 |
| same, through loop order 3 (Ohtsuki rungs 11/72, 697/10368, 724351/11197440, certified in 2026-11-28 audit) | +7.277e-2 | 3.4e5 |
| (log q / hbar_q)^2 - 1, the two hbar's of K4b | +1.09e-1 | 5.2e5 |
| log readout Vol/hbar_q against M0 (order mismatch) | -0.90 | 4.3e6 |

The loop series converges (orders 1 to 3 move the total by 2.4e-5 relative), so the gap is not a truncation effect: the derived series sits at +7.3 %, not near 2e-7.

## Corpus-grep (literature first)

- `docs/audits`: `2026-11-20-lepton-self-energy-front.md` (Kashaev loop terms are positive, sum +4.555e7 ppb, wrong sign, scope b), `2026-12-05-mu-p-positive-dressing-no-go.md` (positive bar-even Laurent dressings of M, S or F_Bor push the wrong way; signed lifts open), `2026-12-06-kashaev-4_1-explained-and-proved.md` (K1-K4), `2026-12-05-mass-accuracy-gap-status.md` row m_mu/m_e (no corpus object supplies 2.1e-7), `2026-11-28-all-orders-kashaev-saddle-and-generic-knot-cuts.md` (loop coefficients).
- `computations`: `audits/scripts/mu_p_carrier_order_window_probe.py`, `probes/probe_mup_dressing_vs_even_kernel.py`, `test_muon_wenzl_closure.py`.
- `library`: arxiv-math-0008027v1, arxiv-1002.0126v1, arxiv-1202.6268v2, arxiv-1905.02045v3, arxiv-1511.05628v1, milnor-1982: all give Vol(4_1) and the Kashaev asymptotics; none gives a real-q mass correction (ocr/ tier not separately searched here; the cited documents are in sections/).
- `beans/defs`: **not searched**: the beans mount was unavailable in this session (`mount-fsh-guts` reported it). Absence in beans is unmeasured.

## Scope

(a): the derived series, read through the one readout that has the right order (the hbar-derivative), does not reproduce a 2.1e-7 correction. Not a structural exclusion: signed lifts, non-Laurent functions and corrections that are not a one-slot dressing remain open (see the 2026-12-05 no-go). Scale ratios of the needed 2.112e-7 against alpha powers are orientation only and none is chosen.

## Next

The only open muon-side lever is a derivation of the real-q continuation of the Kashaev series (K4a: q0 is not a root of unity), where the hbar_q versus log q mismatch of +10.9 % is the live structural question, not a 2e-7 term. No Conditional row proposed.
