# Results: Coulomb energy and charge radius on the FCC cluster sites (gap 3)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), pushed in a199edc2d before any code.
Scripts: [`sitesum.py`](sitesum.py), [`radii_probe.py`](radii_probe.py) (output [`radii.out.txt`](radii.out.txt),
witness `site-radii.witness.json`), `compensation_arm.py` (`compensation-*.json`). That script and its outputs stay on branch `claude/coulomb-site-sum-radii-2026-12-14` (commit eef3eb654) and are not on main: its isobar refit is a least-squares regression against AME, which the nonexact-compute ratchet does not admit without an owner card. Its numbers are quoted below as diagnostics.
Comparison data: Angeli–Marinova 2013, 905 ground-state radii with Z ≥ 2 (SHA-256 in the witness; the file
is not committed). Nothing is wired, nothing is fitted, and no measured value enters a model number or a proof.

## 1. Charge radius on the sites (no c, no fit)

R²_ch = R²_pt(A) + r_p², with R_pt the rms of the first A FCC sites at spacing d and r_p the named nucleon
spread premise. Relative error against measured radii, median signed / median |·| (%):

| arm | r_p (fm) | A 5–39 | A 40–99 | A 100–199 | A ≥ 200 | A ≥ 40 | ρ(err, A), A ≥ 40 |
|---|---|---|---|---|---|---|---|
| **Y½·D2 (main)** | 1.732 | +4.95 / 5.44 | +3.36 / 3.36 | +1.73 / 1.73 | +1.41 / 1.41 | **+1.96 / 1.96** | −0.53 |
| Y4·D2 | 0.841 | −8.05 / 8.05 | −3.86 / 3.86 | −2.91 / 2.91 | −2.22 / 2.22 | −2.80 / 2.80 | +0.44 |
| Y0·D2 (point) | 0 | −12.1 | −6.17 | −4.35 | −3.35 | −4.34 | +0.65 |
| Y½·D1 (d = λ̄_π) | 1.732 | −18.0 | −24.4 | −27.7 | −28.6 | −27.3 | −0.88 |
| Y½·D3 (d = q₀²λ̄_π) | 1.732 | −7.8 | −11.7 | −14.3 | −14.9 | −14.0 | −0.76 |

²⁰⁸Pb: Y½ 5.647, Y4 5.440, point 5.375, measured 5.501 fm. ⁴⁰Ca: 3.568 / 3.231 / 3.119, measured 3.478 fm.

* The radii pick out the N47 spacing d = (3/2)λ̄_π on their own: the other two spacings miss by 14–34 %. This
  is a test of d that uses no binding energy.
* The two spread premises bracket the data from above (Y½, +2 %) and below (Y4, −2.8 %), and they drift in
  opposite directions with A. The measured radii sit between a nucleon of size √6·λ̄_π/2 and one of size 4ƛ_p.
  No r_p is chosen from this (that would be selection).

## 2. Effective c as an output

c_E(A): the uniform-ball c with the same E_C as the site sum. c_R(A): the same for the radius. Y½·D2:

| A | 4 | 12 | 16 | 40 | 56 | 120 | 208 | 238 | 300 |
|---|---|---|---|---|---|---|---|---|---|
| c_E | 1.346 | 1.088 | 1.041 | 0.966 | 0.935 | 0.898 | 0.877 | 0.875 | 0.868 |
| c_R | 1.282 | 1.062 | 1.022 | 0.953 | 0.923 | 0.890 | 0.870 | 0.868 | 0.862 |

The site sum reproduces, with no free coefficient, the running that the earlier audit found the data need
(1.24 at A = 3 falling to 0.94 at A = 39 and 0.81–0.85 at A ≈ 210–238). The few-body end exceeds q₀² = 1.232
at A = 4 and the bulk end approaches c_fcc from above. So c is not a constant to derive: it is the uniform-ball
summary of a discrete charge distribution, and both the ruled q₀² (few-body) and c_fcc (bulk) are limits of it.

## 3. Mirror splits (Nolen–Schiffer caveat)

Same 36 pairs as #12608. A ≥ 7 median |err| / signed: Y½ 1.78 % / −0.62 % (reproduces #12608 S½), Y4 3.94 % /
+3.94 %, point 4.22 % / +4.22 %. A correct pure direct Coulomb should fall *short* by roughly 5–10 % (Nolen and
Schiffer 1969). Read that way, every arm's direct Coulomb is too strong for mirror splits, and the radius
comparison above is the cleaner test.

## 4. How production's compensating terms move (PR #14257, T5 format and T10 gap)

arm_4 with `ec_single_yukawa` replaced by the site sum everywhere, all other terms held:

| arm | E_C(²⁰⁸Pb) MeV | Binding median | ΔB A 57–150 | 151–208 | > 208 | Q_α | Q_β 1009 | κ_C (± se) | κ_S | g_v | g_s |
|---|---|---|---|---|---|---|---|---|---|---|---|
| C0 production (c = 1) | 674.4 | 0.556 % | +1.9 | +16.2 | +30.1 | 18.4 % | 9.63 % | +0.135 ± 0.003 | 0.112 | +0.519 | −2.39 |
| **X½ site sum, Y½·D2** | 781.0 | 4.41 % | −33.0 | −75.0 | −98.6 | 87.6 % | 34.2 % | **−0.020 ± 0.003** | 0.103 | −0.858 | +2.54 |
| X4 site sum, Y4·D2 | 797.0 | 5.42 % | −41.8 | −90.2 | −116.9 | 96.8 % | 42.3 % | −0.039 ± 0.003 | 0.108 | −0.933 | +2.51 |

(C0 reproduces T5 C0 exactly. g_v, g_s: dB = g_v·A + g_s·A^(2/3) over 2,150 measured bulk nuclides; κ and g
are diagnostics of the residual, not fits fed back into anything.)

* **The site sum fixes the Coulomb isobar slope.** Production's κ_C = +0.135 (Coulomb 14 % too weak, T9) goes to
  −0.020 ± 0.003 under X½: the Z-shape and strength are now within 2 %. The isobar refit's other coefficient
  κ_S hardly moves (0.112 → 0.103).
* **The compensation is now visible as a bulk term.** Without the weak Coulomb to hide it, the Z-independent part
  needs about 0.86 MeV per nucleon more volume binding and about 2.5·A^(2/3) MeV more surface cost (X½). That is
  the same pair T10 found at c_fcc (−0.99, +2.47), so the T10 reading carries over: a volume and surface change
  together, not one missing vertex class.
* Scored medians get worse, as predicted (and as the analysis said they must until the bulk terms are
  re-derived): binding 4.4 %, Q_α 88 %, Q_β 34 %.

## 5. Checks (as preregistered)

| | prediction | result |
|---|---|---|
| R1 | Y½ signed median A ≥ 40 in [+1, +6] % | **holds** (+1.96 %) |
| R2 | Y4 median \|err\| A ≥ 40 < 3 % | **holds** (2.80 %) |
| R3 | Y4 \|ρ\| A ≥ 40 < 0.4 | **fails** (0.44) |
| R4 | A 5–39 worse than A ≥ 40, every D2 arm | **holds** |
| R5 | model isotope slope > 1.5× measured | **fails narrowly** (1.48×: 0.0105 vs 0.0071 fm per nucleon, 60 chains) |
| R6 | c_E(208), Y½ in [0.84, 0.90] | **holds** (0.877) |
| R7 | X½ binding > 4 %, ΔB(A > 208) < 0, κ_C < 0.135, g_v < 0 | **holds** |
| R8 | Y4 mirror median between 1.78 and 4.22 %, signed > 0 | **holds** (3.94 %, +3.94 %) |

## 6. What this leaves open

1. The nucleon's own charge spread is the one premise left in the Coulomb sector. The data bracket it between
   the two candidates; neither is derived.
2. The bulk volume and surface terms must be re-derived together before any binding score can test the site sum
   (route 4 of the analysis). Until then binding and Q-value medians measure the compensation, not Coulomb.
3. The isospin-averaged model has R depending on A only, so it cannot produce isotope-shift kinks (R5).
