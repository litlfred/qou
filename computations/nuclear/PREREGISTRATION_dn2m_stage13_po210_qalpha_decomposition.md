# Preregistration: dn2m stage 13, decomposition of Q_α(²¹⁰Po) between the selected and derived shell profiles (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~20:26Z, committed before any run.
- **Requested by:** Carl's tap "Decompose 210Po's Q_α by term" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMGPpLps5NGcRx4TYGcvrdZn).
- **Kind:** a diagnostic. No new arm, no number changes, and production is unchanged.

## What is printed (arms ref = main k = 4, and uHO from stage 12)

The nuclides are the six WKB emitters' parents and daughters: ²¹⁰Po→²⁰⁶Pb, ²¹²Po→²⁰⁸Pb, ²¹⁴Po→²¹⁰Pb, ²²²Rn→²¹⁸Po, ²²⁶Ra→²²²Rn, ²³⁸U→²³⁴Th. For each nuclide, both arms give:

1. the table values sh_tbl[Z] and sh_tbl[N] and their shell index and f;
2. θ₂², sh_sph, sh_d = sh_sph·e^{−θ₂²}, db_def, and which branch of the floor `max(sh_sph, sh_d + db_def)` is taken;
3. tot_def_sh and the full binding.

For each emitter: Q_α in both arms, AME Q_α, and ΔQ split into the Z-table part, the N-table part, and the attenuation/floor part.

## Readings stated before the run

- **Z side vs N side:** ΔQ(²¹⁰Po) is carried mainly by the Z table (Z = 82 → 84) or by the N table (N = 124 → 126).
- **Profile vs floor:** the carrier is the table shape itself, or the floor switching branch between arms.

The carrier is reported as the part with the largest |share| of ΔQ.
