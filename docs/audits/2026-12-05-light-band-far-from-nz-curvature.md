# Light-band staggering far from N=Z: the model's mean curvature is zero, not small (bean `qou-r6r0`)

Diagnostic, scope-(a). Nothing wired. Preregistration `computations/probes/light_band_oes/PREREGISTRATION_FAR.md`
(committed before the run). Probe `far_curvature_probe.py`, witness `light-band-oes-far-curvature.witness.json`.
Follows D18/D19 in `2026-12-05-light-band-oes-smooth-curvature.md` (PR #11846).

## Literature first

Odd-even filters assume the smooth part has negligible second difference (Bender et al., EPJA 8 (2000) 59;
Satula et al., PRL 81 (1998) 3599), so the smooth curvature leaks into the signature. A liquid-drop symmetry
term a_sym (N-Z)^2/A has second difference 2 a_sym/A per direction; with the SEMF a_sym = 23.7 (comparison
value only, in no model arm) that is 1.40 MeV averaged over the far A 17-56 centres. Not re-verified from
source text in this session beyond the earlier audit; the symmetry-energy-contamination attribution to Bender
et al. stays unverified.

## Result (A 17-56, model strong part B_pred + E_C, second difference d2 = B(x-1)+B(x+1)-2B(x), MeV)

| group | direction | model mean d2 | model std d2 | AME mean d2 |
|---|---|---|---|---|
| near |N-Z|<=2 | N | -2.69 | 13.3 | -1.47 |
| near | Z | -2.97 | 13.2 | -1.80 |
| far  | N | -0.0003 | 5.6 | -0.46 |
| far  | Z | +0.36 | 7.2 | -1.39 |

Profile by N-Z (witness `profile`): the model's mean d2 along N is -1.0 at N-Z=-2, -4.7 at 0, -0.6 at +2,
then 0.05, 0.11, -0.13, 0.28 at +4..+10. Along Z it is -5.3 at 0 and about 0 (|d2| < 0.2) for N-Z >= 4.
AME stays at -0.4 to -0.7 along N and -1.3 to -2.6 along Z over the same range.

## What this means

The vanishing is a mean, not a pointwise flatness: far from N=Z the model's binding is on average
**linear** in N and in Z (mean d2 ~ 0), while each centre carries a large geometric jump (std 5.6-7.2 MeV)
that is uncorrelated with parity, so it cancels in the even-minus-odd signature. The model therefore has no
net symmetry-type curvature far from N=Z, whereas AME has -0.46 (N) and -1.39 (Z), and the SEMF-size
expectation is -1.40. The curvature the model does have sits at N=Z (d2 -4.7 / -5.3 at N=Z, against AME
-1.8 / -2.3), which is why D19 saw 2.7-3.3 near and 0.04 far.

| | prediction | measured | verdict |
|---|---|---|---|
| P36 | >= 60 % of far centres have |d2_model| < 0.1 | 1.0 % (N), 1.7 % (Z) | **failed** (flat in mean, not pointwise) |
| P37 | AME far mean -d2 within [0.5, 1.5] x mean 2 a_sym/A | 0.66 x | held |
| P38 | std near > 3 x std far | 2.4 x (N), 1.8 x (Z) | **failed** |

The preregistered mechanism (piecewise-linear bond count, kinks only near N=Z) is therefore only half
right: the mean is linear, but the scatter is large and present far from N=Z too, so "kinks live near N=Z"
is not supported. Why the mean bond count is linear in N far from N=Z is not diagnosed here. The 10.96 MeV
per (N-Z)^2/A bond curvature of PR #11262 does not show up in the far-group d2 of the production table, so
whatever supplies it in that diagnostic is not what the production B_pred uses at these nuclei (to be
checked in the producer, not assumed).

## Options for the owner thread

1. Leave open, record in `qou-r6r0` (default). Nothing changes.
2. Trace where the (N-Z)^2/A curvature of #11262 enters the production strong part and why it drops out
   far from N=Z (read-only audit of the producer, no model change).
3. Wire nothing; do not add a symmetry term to compensate: that would be fitting to the AME curvature.

## Option 2 follow-up (read-only audit): where the (N-Z)^2/A curvature goes (D21)

Preregistration `PREREGISTRATION_ISOBAR.md` (committed before the run); probe `isobar_slope_split_probe.py`;
witness `light-band-oes-isobar-slope-split.witness.json`. Pooled within-isobar slope of B on (N-Z)^2/A,
A 17-56, 40 isobars (slope in MeV per unit of (N-Z)^2/A; the 10.96 of PR #11262 is the all-A, all-|N-Z| value):

| | all | far (|N-Z| >= 4) | near (|N-Z| <= 4) |
|---|---|---|---|
| model | 6.97 | 5.84 | 33.97 |
| AME | 8.86 | 10.35 | 19.25 |

P39 (model far < 0.3 x all) **failed**: the model far slope is 0.84 x its all-points slope. P40 held (AME 1.17 x).
P41 held (near slope above all, 4.9 x, though more than 0.8 x by construction of the split).
So the isobar curvature is **not** missing far from N=Z; the model carries 5.84 there (AME 10.35).

**Why the fixed-Z curvature vanishes anyway (exact identity, descriptive, not preregistered).** At fixed Z,
x = (N-Z)^2/A has d2x/dN2 = 2(A-u)^2/A^3 = 8 Z^2/A^3 with u = N-Z. Far from N=Z this is 0.1-0.4 per A,
not the 2/A of the N=Z isobar picture. Projecting the pooled slopes onto the far centres gives mean d2 of
-0.25 (model slope) and -0.44 (AME slope); AME measures -0.46 along N, so for AME the symmetry-type slope
accounts for the whole fixed-Z curvature. The model's measured -0.0003 therefore means its other
N-dependence supplies about +0.25 that cancels the symmetry piece; with AME's slope (+2x) the gap would be
twice as large. The signature gap far from N=Z is thus (i) a model isobar slope about 0.56 x AME's and
(ii) a +0.25 MeV positive A-ladder curvature in the model that AME does not have, not an absent term.
Origin of (ii) is not diagnosed (candidates: surface/volume ladder of the FCC placement, E_C curvature).
Scope-(a): descriptive arithmetic on two slopes, no mechanism claimed. Nothing wired.
