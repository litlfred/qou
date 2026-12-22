# Preregistration: dn2m stage 11, arm_4 with the shell profile in the Fermi-momentum variable (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~20:17Z, committed before any run.
- **Requested by:** Carl's tap "Probe arm_4 with derived k ≈ 0.8" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMSNn59MmHMF2m2U1Tycoesh).
- **Production is not changed.** A probe copy of main's producer is used; nothing is adopted without Carl's tap.

## Arms (only the spherical shell table changes; everything else is main's arm_4)

- **ref:** main's table, `amp(f)·[(1 − 6f(1−f)) − 4 f(1−f)(1−2f)]` for N, Z ≥ 28 (the shells 28–50 onward, where main applies the skew). It must reproduce main's witness (binding 0.5571 %, Q_α 17.93 %), or the run is void.
- **u (primary, derived):** `amp(f)·[1 − 6u(1−u)]` with u = (M^{1/3} − m₀^{1/3})/(m₁^{1/3} − m₀^{1/3}). This is the symmetric profile written in the Fermi-momentum variable (k_F R ∝ M^{1/3}), with no k at all. The amplitude interpolation stays linear in f, as in main.
- **k0 (control):** the skew set to 0, which is main's `sh_tbl_sym`.
- **kproj (diagnostic):** the polynomial skew with the per-shell projections of the u profile recorded in stage 10 (1.16, 0.99, 0.86, 0.76, 0.68 for 28–50, 50–82, 82–126, 126–184, 184–258). It is shown only to check that the u arm and its polynomial stand-in agree.

## Reported, side by side, no arm chosen by its miss

The binding 2548 median and the Q_α 1051 median, Q_α for A < 150, A ≥ 150, 150–209 and ≥ 210, and the Q_β 1013 unified median.

## Readings stated before the run

- **(a)** If the u arm stays within the same error scale as ref on binding and Q_α (owner rule 2026-12-04), the selected k_skew = 4 has a derived replacement. Adopting it would still need Carl's tap.
- **(b)** If the u arm loses clearly against ref (Q_α 1051 > 1.25 × ref), k = 4 is carrying content that the Fermi-momentum variable does not supply. That is recorded, and nothing is changed.
