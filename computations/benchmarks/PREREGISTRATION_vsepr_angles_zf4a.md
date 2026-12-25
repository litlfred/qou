# Preregistration: AXnEm bond angles vs CCCBDB (bean qou-zf4a)

Committed 2026-12-19 before any comparison value was read into a script. Milestone qou-zfm0.

## Route (the existing Table 3.3b model, `computations/crystal_lattice_geometry.py`, unchanged)

Points-on-a-sphere with Coulomb kernel, bonds weigh q0, lone pairs q0^3 (q0 the proton pin), exact stationary angles
for AX4 (arccos(-1/3)), AX3E1 (C3v Cardano root) and AX2E2 (C2v cubic root), as in `master_atlas_jacobian_80dps.py`.
**Status: Conditional/Selected as in Table 3.3b.** The model sees only (bonds, lone pairs, row); the ligand does not enter.

Rows >= 3 have two readings, **both reported, neither chosen by its miss** (the H2S sp3/pure-p switch stays Selected):
- Hyb: the row-2 hybridised VSEPR angle.
- PureP: theta = 90 deg + f_s (109.4712 - 90) deg with f_s = (1/sqrt 5)/(n-1)^2 (Bring residual mixing), n = row.

## Molecule list (fixed now; only the three exact classes)

- AX4E0: CH4, SiH4, GeH4
- AX3E1: NH3, PH3, AsH3, NF3, PF3, NCl3, PCl3
- AX2E2: H2O, H2S, H2Se, OF2, Cl2O, SCl2

## Comparison target

NIST CCCBDB (SRD 101), experimental geometry, the X-A-X angle listed there (https://cccbdb.nist.gov/expgeom2x.asp),
one value per molecule; if CCCBDB lists none, the molecule is reported as unscored. Comparison only.

## Pass tests (fixed now)

- Per molecule and reading: |theta_pred - theta_obs| <= 2 deg.
- Reported: the count of passes per class and reading, and every signed residual. Expected: halides miss, since the
  ligand does not enter the model; this is stated now, not found later.
