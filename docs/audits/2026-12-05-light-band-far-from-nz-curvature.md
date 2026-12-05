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
