# Results, Addendum A: values vs gradients on the 2-division ring walk

Run after the addendum commit. Fraction only. `python3 probe_boundary.py` in this directory.

| check | result |
|---|---|
| B1 down–up elimination exact for both boundary types | holds |
| B2 Neumann data equal to the Dirichlet solution's own boundary currents give the same interior up to a constant | holds |
| B3 uniform currents ±1/5 give a different interior from values 1/0 | holds: 9 distinct ratios of potential differences |

The Dirichlet solution's boundary currents are not uniform: 877, 404, 142, 404, 877 on arc A
and −1096, −128, −256, −128, −1096 on arc B (units 1/615). They sum to 2704/615 on arc A,
which equals the minimum energy, as current times unit voltage should.

Meaning. "The two words fix the values" and "the two words fix the currents" are two
different boundary problems. They agree only when the currents are the Dirichlet-to-Neumann
image of the values. The walk is exact under either; which boundary the braid words set is a
modelling choice, not something this computation decides.
