# The half-amplitude rule has no independent support: consistency check on the strand-pair range (bean `qou-mbfv`)

**Date:** 2026-12-06 · follows the [Yukawa r_s audit](2026-12-06-bond-length-strand-yukawa-rs.md) (PR #12372) · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_length_half_rule_consistency/PREREGISTRATION.md) (committed alone first) · **Probe:** `half_rule_probe.py`, witness `half_rule.witness.json` (mpmath 40 dps). Scope (a). A **selection-hazard check only**; d = 1.4935 is not proposed and nothing is wired.

## Literature first
The half-value radius of an e-folding profile is τ ln 2 (Bohr–Mottelson Fermi shape). No held paper supplies a half rule for a strand.

## Result
The same rule applied to the other corpus ranges gives half-value lengths 0.6931 (single strand, τ = 1), 0.3466 (pair bond, τ = 1/2, = r_s by construction), 0.2310 (triple, τ = 1/3), 0.1733 (quad). Against seven corpus-ruled lengths (a = 1/2, contact 1, d = 3/2, R_N = 3/4, c_fcc = 0.829, R_cell/2 = 0.4145, and r_s(3/2) = 0.3481):
- **H1/H2 held.** The only pair within 3 % is the pair-bond half-value against r_s(3/2) (−0.43 %): the construction itself, not an independent match. The other 27 pairs have no hit; chance expectation over the 28 pairs is 0.73.
- **H3 held (exact).** e^{−2a} = 1/e ≠ 1/2, so a itself is not the half-value of the bond it parametrises (a ln 2 ≠ a); the rule is not self-consistent with the corpus's own range.
- **H4 reported.** 1 hit against 0.73 expected, and that one is the target.

## Reading
The 0.4 % agreement of the half-amplitude reading with d = 3/2 is a single, isolated near-coincidence: no second corpus length is reproduced by the same rule, and the rule contradicts the definition of the range a. It stays a recorded selection hazard. d = 3/2 remains asserted; the strand tube radius remains the open datum; ε remains U-1.
