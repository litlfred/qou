# Preregistration: handedness of the corpus energy-unit forms (E0 links, pass 2)

Issue #12625. The owner chose "PR + next pass" on a card, 2026-12-07 01:16Z. Written and pushed before `probe.py` exists. Scope (a), Conditional, nothing wired.
Comparison target only: `F_req = 0.824946708` (`computations/probes/neutron_vertex_factor/result.json`). Proton pin `derived_masses._q_0()`; sympy exact, mpmath at `set_compute_dps()`.

Dead routes not re-run (decomposition audit P2 and P4): numeric scores of step choices (D+, D-, h, harmonic, geometric) times E0 forms, and the network list including 1/q^2. This pass classifies **handedness exactly** and scores numbers only where stated below.

## Definition
For a unit form U(q) (in units of m_e), its **bar ratio** is rho_U(q) = U(q)/U(1/q), up to sign. A bar-covariant form has rho = 1. By PR #12641, the scored cell is m_e·S(q)·H(q) with S bar-invariant and H = 1/(1+hbar_q). The wired column needs bar ratio rho_canonical·q^-4, because (1+o)^-2 has bar ratio q^-4.

## T1 (exact classification)
Compute rho_U for every corpus unit form in `computations/qbeta/qbeta_e0.py` (order_zero, tower_summed, class_unit, canonical), for the tower read in each corpus step (Delta+, Delta-, h; `def:q-step`), and for the framing / writhe factor q^(-2w) of `def:mass-identity` (convention D, a = q^-2), w in {-2..2}. Also compute rho for tau_e (electron trace), which enters the log unit.
Prediction: within the unit forms and step choices, none has bar ratio rho_canonical·q^-4. The writhe shift w = +1 has bar ratio exactly q^-4, so it is the only corpus mechanism in this list that supplies the handed part of the wired column.

## T2 (invariant remainder, scored with a decoy null)
Given a writhe shift w = +1, the bar-invariant remainder needed is R = F_req·q^2. Family: ([2]/2)^a ([3]/3)^b with a, b in {0..3} (16 members). Report every member within 1 % of R, together with the decoy null: the same family scored against 2000 random targets drawn log-uniformly from [R/1.05, R·1.05], giving the hit rate per target.
Prediction: the family is dense at this scale, so hits occur at about the decoy rate. A hit is therefore not evidence, and none is selected.

## T3 (corpus search, reading)
Search the corpus for a stated writhe difference between the beta-decay channel and the electron class (`def:beta-decay-skein`, `def:mass-identity`, E0BraidClassUnit T12). Report what is found. No selection is made.

Failure of any prediction is reported as found.
