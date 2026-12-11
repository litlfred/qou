# The bulk strong deficit is a per-contact term (2026-12-04)

Beans `qou-brng`, `qou-h1e0`. Diagnostic only: nothing is wired, nothing enters a
proof, and AME2020 values are the comparison boundary. Probe
`computations/probes/extensive_term_contact/` (preregistration written before the
full run; six nuclides were looked at first, which the preregistration says).

## Literature first

- **Linked-cluster theorem** (Goldstone, Proc. R. Soc. A 239, 267 (1957)): the
  ground-state energy is the sum of linked diagrams only, which is what makes it
  extensive. The production strong part, edges + faces + tetrahedra + hinges, is a
  truncated sum of this kind over connected cells.
- **Two-body normalisation does not fix the bulk** (Coester, Cohen, Day, Vincent,
  Phys. Rev. C 1, 769 (1970), doi:10.1103/PhysRevC.1.769): two-body potentials that
  agree on the two-body data give nuclear-matter binding spread along a line (the
  Coester line). The corpus bond weight `b_pair` is selected on the deuteron
  (`2026-12-04-binding-error-anatomy.md`, Target 1), so a bulk shortfall is what
  this literature predicts, not a surprise.
- **Contacts between clusters** (Hafstad and Teller, Phys. Rev. 54, 681 (1938),
  key `hafstad-teller1938`): binding of 4n nuclei beyond the alpha particles goes
  as a constant per alpha–alpha contact. Contact counting is a recognised shape.
- Volume and surface terms (Weizsäcker 1935, Bethe–Bacher 1936; keys
  `weizsacker1935`, `bethe1936`) are comparison only.

## Results (2484 rows, A >= 16, corpus Coulomb, production strong part)

Residual R = B_AME + E_C - B_strong.

| reading | result |
|---|---|
| P1 capped edge term flat per nucleon (< 3 %) | **fails**: spread 6.8 % (isospin mix varies); still nearly flat |
| P2 R tracks raw contacts E_raw better than A | **passes, weakly**: R^2 0.9801 vs 0.9790; w = 0.5775 MeV per contact |
| P3 R/A = m_V - m_S A^(-1/3) with m_S > 0 | **passes**: m_V 3.98, m_S 7.16 MeV |

Residual per raw contact, by band: 0.396 (A 16–40), 0.585 (41–100), 0.583
(101–160), 0.581 (161–300) MeV. Above A = 40 it is constant to about 1 %.

**What this says.** Above A = 40 the missing binding is a fixed amount per
nearest-neighbour contact, counted without the port cap. The production edge term
is capped by `min(1, 3/deg)`, so it saturates per nucleon and carries almost no
surface energy; the missing piece does not saturate and so carries its own surface
reduction (P3). The light band (A < 40) is the separate asymmetry/pairing problem
already on `qou-o16c` and `qou-r6r0`.

**Flagged, not adopted.** w / b_pair = 0.2535, close to 1/4, which is also the bulk
value of the port cap (3/12). Read literally, the missing term is a second copy of
the bulk edge weight placed on every contact without saturating at the surface.
Taking 1/4 from this number would be numerology; it is recorded so a derivation can
be checked against it.

## The Markov-lens lead (`qou-m1js`)

A spectral gap of the Doob-transformed W_lambda bond walk bounds how fast connected
correlations decay with distance. That makes a connected series converge and be
extensive, but it gives no sign and no size. It therefore cannot by itself supply
the 0.58 MeV per contact; at most it would certify that a per-contact term is the
leading connected piece. Scope (a): the lead does not close the deficit alone; it
stays useful as the convergence half of a derivation.

## What would close it

A corpus weight per contact that is not consumed by the strand-pair port budget.
The sl_3 web reading (`prop:ckm-web-port-cap-and-mode-sum`) caps *bonds* at 3 per
nucleon; a contact that does not use a strand pair (an exchange or colour-singlet
contact at the next order) is not limited by that cap. Deriving its weight from the
web, without reading it off the 0.58, is the open step on `qou-brng`.

> **Re-measured 2026-12-04 15:15Z after merging main's F1 fold ordering (PR 11289).** All
> numbers below are post-F1; the W6 heavy-band prediction moved from a narrow fail to a pass.

## Reading W6: bonds on the 6-port budget (preregistered addendum, 13:25Z)

`prop:ckm-web-port-cap-and-mode-sum` item 1 carries two vertex budgets: 6 fundamental
ports (density web) and 3 strand pairs (`cap(d) = min(1, 3/d)`). Its Lean
(`ckm_discharges_three_strand_port_cap`) bounds the bond sum by 3A under either.
For the strand-pair rule that bound is loose by 2: the same handshake gives 3A/2
(new sorry-free lemma `QOU.Nuclear.StrandPairCapHalfBudget.unorderedBondSum_le_three_halves`,
attained on K4). The 6-port budget allows 3A, and the density web's handshake cap is
exactly 3A. **So production bonds can use at most half of the bond weight the density
web's port budget allows.** In the bulk (degree 12) production uses 1.5 bond weights
per nucleon; the 6-port budget would allow 3.

W6 puts edges on the 6-port budget, `cap_edge = min(1, 6/d)`, and leaves faces,
tetrahedra and hinges on the 3-pair caps. Probe `w6_reading_probe.py`, witness
`w6-reading.witness.json` (2548 rows).

| | production | W6 |
|---|---|---|
| mean abs error | 30.8 % (these 2548 rows) | 7.3 % (median 5.2 %; 2229 within 10 %) |
| A <= 16 signed | +17.3 % | +49.4 % |
| 17–56 | −21.5 % | +12.9 % |
| 57–150 | −29.6 % | +5.8 % |
| > 150 | −34.4 % | +4.2 % |

Predictions: W6a (heavy within ±5 %) **holds** (+4.2 %; it failed narrowly at +5.3 % before main's F1 fold ordering); W6b (light band no
better) holds, much worse; W6c (residual keeps a positive surface coefficient) holds,
m_S 5.09, m_V 0.58 MeV. So W6 supplies the volume part of the deficit almost exactly
(residual volume 0.58 MeV per nucleon, against 3.98 before) and overbinds the surface,
because the 6-port cap still saturates per nucleon and cannot reproduce the unsaturated
shape found above. W6 is a reading of the proposition, not a derivation that a bond
draws one fundamental port rather than a strand pair; that rule is the open step.
Nothing is wired.

**Where W6's light-band overbinding sits.** Split by |N − Z|: A <= 16 is +11.8 % for
|N − Z| <= 1 (22 rows) and +66.2 % for |N − Z| >= 2 (49 rows); 17–56 is +9.4 % / +13.7 %;
57–150 is +7.3 % / +5.8 %; A > 150 (all |N − Z| >= 2) +4.2 %. So the +49 % is mostly the
missing asymmetry energy in neutron- or proton-rich light nuclei (bean `qou-o16c`, PR #11229),
on top of a uniform +5 % to +12 % overbinding.
