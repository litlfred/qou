Everything described so far is mathematics. The words *electron*,
*proton*, *mass* and *binding energy* name constructions inside the
model, and a statement about them is a statement about those
constructions. The physical content of the paper is located in one
place: where a quantity computed in the model is set beside a measured
one — the CODATA fundamental constants, the Particle Data Group
tables, the AME2020 atomic-mass evaluation. Those comparisons are the
empirical claims, and the [Physical Observations](#chap:observations)
chapter collects them.

Three measured numbers are admitted, and only three. The count comes
from the state space. Bring's surface, the genus-four state space, has
first cohomology $H^1 = 2W$, two copies of one four-dimensional
representation $W$. Passing from the algebra to real numbers at the
archimedean wall is conjectured to leave exactly three real choices
open: the scale and the modulus of one plane in $W$, and one further
scale orthogonal to it, belonging to the meson sector, whose
hyperbolic volume is zero. That gives $2 + 1 = 3$, and each choice is
fixed by one measurement
([calibration–cohomology alignment](#conj:calibration-cohomology-alignment)).
This is a conjecture, not a theorem: no proof is on record, and a
faithful Lean statement needs the Hodge structure of $H^1$, which
Mathlib does not yet provide. The claim that these three inputs are
enough for every other number is a second conjecture
([three calibration inputs](#conj:three-calibration-inputs)). The
three calibrations are:

- **CAL-1.** The electron mass $m_e$ fixes the unit of mass, the
  *scale*.
- **CAL-2.** The proton-to-electron mass ratio $m_{\mathfrak{p}}/m_e$
  fixes the aether parameter $q_0 \approx 1.10997858$, the *modulus*,
  through the proton pin above. The older muon relation
  $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_q^2$ is kept as a labelled
  calibration, not a derivation, and $m_\mu/m_e$ is scored as a
  forward comparison at $q_0$
  ([which pin the numbers use](#rem:epistemic-status-of-calibrations)).
- **CAL-3.** The charged-pion mass $m_{\pi^\pm}$ fixes the one
  remaining *orthogonal* class, the meson scale.

Nothing else is fitted. In particular no object — a knot, a partition,
a truncation order — is chosen because it reproduces a measured value;
such a choice would be a fourth calibration in disguise
([calibration discipline](#def:three-calibration-discipline);
[epistemic status of the calibrations](#rem:epistemic-status-of-calibrations)).
Because $m_e$ sets the unit by fiat, an absolute mass in MeV carries no
information beyond the dimensionless ratio behind it, so the
comparisons are made on ratios, binding energies, decay $Q$-values and
mass splittings; the same boundary separates dimensionless $\mathbb{Q}(q)$
clock grains and state-space moduli from empirical Compton and SI
Planck length bridges ([stratified spacetime, length, and distance scales](#rem:spacetime-length-distance-layers)).

The standard applied to each comparison is strict: a prediction is
counted as meeting its target only when its residual is below one
hundredth of the experimental uncertainty. The observations chapter
reports every residual against that standard, including the misses,
which at present are the majority. A derived quantity that misses is
reported as a miss rather than tuned away, because only an untuned
model can be corrected by what its errors teach.
[Table](#tbl:intro-sm-26-parameters) groups all twenty-six parameters of
the Standard Model (including massive neutrinos) against these three
calibration pins, recording which relations are proved algebraically,
which are conditional on named hypotheses, and which are open.
