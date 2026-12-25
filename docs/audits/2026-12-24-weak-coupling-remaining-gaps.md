# Weak couplings: what follows from stated assumptions, and what does not (gap 12, qou-wk5c)

Continues [the premises note](2026-12-24-weak-coupling-premises.md) and corrects its section 4 (see section 2 below).
No scored value, paper text or conjecture changes. The formulas were derived by hand and compared with the measured
values before the check script and this note were written, so this is not a blind test.

Lean: [`NucleonBraidStatistics.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/NucleonBraidStatistics.lean)
and `equal_steps_equal_moduli` in
[`CabibboTwoSectorTexture.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CabibboTwoSectorTexture.lean).
Exact check: [`statistics_check.py`](../../computations/probes/nucleon_covariant_one_body/statistics_check.py).

| Gap | Was | Is now |
|---|---|---|
| Mirror braid statistics | postulate | forced, for generic q, once the spin-flavour part is symmetric |
| Magnetic operator | undeformed operator, assumed | a reading without conventions: moments per unit of conserved charge |
| Factor [3]/[2]^2 in g_A | an assumed weight | not derived; the inputs of section 3 already fix g_A without it |
| Mixing steps | open | still open; equal steps in a sector are excluded |

## 1. Statistics: opposite braiding is forced

Spin and isospin can braid equally or oppositely, and each crossing can fix the nucleon or change its sign. In the
spin-1/2, isospin-1/2 block, for generic q:

| | crossing fixes the state | crossing changes its sign |
|---|---|---|
| equal braiding | none (`same_fixed_eq_zero`) | one, u x w - w x u (`same_sign_unique`) |
| opposite braiding | one, the nucleon (`mirror_fixed_unique`) | none (`mirror_sign_eq_zero`) |

At q = 1 all four cases have one solution, so classically the braiding cannot be read off.

- A totally antisymmetric colour part leaves the spin-flavour part symmetric. Then only opposite braiding works. The
  premise is now "colour is antisymmetric and the whole state is fermionic", the standard one.
- The other solution has axial coupling -2/([3] - 1), which is -1 at q = 1 (`skew_axial_over_charge`).
- "Generic" means that 2, [2] and q - 1/q are units. Colour itself is not braided in this calculation.

## 2. Magnetic moments: a reading without conventions

The premises note excluded the covariant operator because its proton and neutron elements are in the ratio -q^2.
That holds only if the elements are read as absolute numbers. The isospin charge has the same -q^2 pattern, so
**the coupling per unit of isospin charge is equal and opposite for proton and neutron**, under either coproduct.
This is the reading already used for g_A/g_V. With S = 1 and g = ([3]^2+1)/([3]([3]-1)) it gives (`moment_ratio`)

mu_p/mu_n = (1+3g)/(1-3g) = -(4[3]^2 - [3] + 3)/(2[3]^2 + [3] + 3).

| At q0 | mu_p/mu_n | against -1.459898 |
|---|---|---|
| scored row, undeformed operator | -1.49292 | -2.26 % |
| per unit charge | -1.50630 | -3.18 % |
| classical | -1.5 | -2.75 % |

The signed errors follow the scored row's convention. The reading is better founded and fits less well. It assumes that
the isoscalar moment is normalised by the total spin, and that u and d have magnetons in the ratio of their charges.
Closing the row needs a further effect: a different u and d magneton, or two-strand currents.

## 3. The axial coupling, and which inputs the paper already gives

*Corrected 24 December: an earlier version listed all inputs as assumptions. Several are already in the paper.*

| Input | Status |
|---|---|
| Three quark strands, uud and udd | given: named choice N26, `def:quark`; the content is derived (N4) |
| Isospin 1/2 per strand | given: the two weights of V, `def:quark` |
| Colour part antisymmetric | given: N34, which now includes N30 |
| Fermi statistics of the whole state | the exclusion principle is a cited premise, stated for strand pairs; using it on three quarks extends it |
| The weak current acts on one quark at a time | given at the level of the action: row 14 of the Standard Model table is a one-quark term, and the power-counting cut N63 excludes a separate two-quark term |
| Equal axial and vector strength on one quark | given: only the left-handed quark is in the weak doublet (row 14, `prop:odd-strands-force-chirality`) |
| Spin 1/2 per strand | used by the paper (Dirac quark fields, `def:constituent-magnetic-moment`), not derived; `prop:spin-not-from-so3-frame` shows that the colour sheets do not give it |
| Spin braids at the same q, and the currents are covariant for it | **assumed here** |
| Total spin 1/2 with no orbital motion | **assumed here** |
| No extra current produced by the binding of the quarks | **assumed here** |

With all of these, section 1 fixes the braiding, the state is unique (`mirror_fixed_unique`), and
g_A = ([3]^2+1)/([3]([3]-1)), which is **1.65007 at q0, +30.6 % from the lattice value 1.263**. No parameter is left.
So the last three rows of the table are where a derivation of g_A has to look.

The scored row multiplies 5/3 by [3]/[2]^2. That factor does not follow from this table. None is proposed here: looking
for an expression equal to it would be a fit.

## 4. Mixing: equal steps are excluded

If each sector uses one step size for 1-2 and 2-3, then |V_us| = |V_cd| = |V_cb| = |V_ts| exactly, for any complex
steps (`equal_steps_equal_moduli`). Measured: 0.225 against 0.042. The 19 December audit records that the coupling
from Bring's own A5 Clebsch gives every allowed hop the same size. So that coupling alone cannot supply the steps, for
|V_cb| as well as for CP violation. The steps have to come from something that tells the generations apart, which in
the standard texture is the ratios of quark masses, and the
paper's strange-quark ratio is conditional on the kaon-pion pair (N40), which it now labels a fit (qou-mk34).

The pure-q0 steps of the paper's CKM comparison (|V_us| = 0.2203) are labelled Selected and are not a derivation.

## 5. What is not derived

1. The last three rows of the table in section 3, spin 1/2 per strand, and any reason for the factor [3]/[2]^2.
2. The step sizes of the mixing texture (free factor F9, marked open in the paper). Three generations and the mixing
   matrix itself are in the paper; its size is not. So |V_us| and |V_ud| have no derived value.
3. Why u and d have magnetons in the ratio of their charges.

## Literature
- Quark-model reduction of g_A by relativistic spin effects: Brodsky and Schlumpf 1994 (`brodsky-schlumpf1994`).
- Texture mixing from mass ratios: Gatto, Sartori and Tonin 1968 (`gatto-sartori-tonin1968`).
