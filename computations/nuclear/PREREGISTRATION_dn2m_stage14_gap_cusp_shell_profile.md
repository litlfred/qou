# Preregistration: dn2m stage 14, shell cusp at the magic numbers from the derived gaps (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~20:32Z, committed before any run.
- **Requested by:** the standing pick "Derive what you can" on card cmsg_01CLiYvjTLE97k3bqmy2GDQMC8XJXNXufBu8BNVpmY5ZwY, "Yes: gap cusp + derived profile" (coordinator relay, 20:27Z).
- **Production is not changed.** The run uses the stage-11 probe copy of main's producer with a new mode.

## Derivation

- **Gaps (no parameter):** Δ(m_c) = min(e above) − max(e below), the gap in ħω between the spherical Nilsson subshell centroids at (1, C_K, D_Thomas) on either side of the closure m_c. This is the quantity `n50_thomas_in_seven_magic_chamber` proves positive and main's witness records. It is computed for m_c = 28, 50, 82, 126, 184; the centroid list runs to an occupancy of 196.
- **Cusp (Strutinsky, one level across the gap):** next to a closure, each added (or removed) nucleon sits half a gap above (or below) the smooth Fermi level. So the shell binding changes at the rate −½Δ(m_c)·ħω(A) per nucleon on both sides of the closure. ħω(A) is production's oscillator quantum at the nucleus's own A, which makes the shell table A-dependent.
- **Profile (arm gapHO, primary):** within a shell m₀ < m₁ (N, Z ≥ 28), `amp(f)·[P(f) + a·g₀(f) + b·g₁(f)]` with P(f) = 1 − 6u_HO(1 − u_HO) from stage 12, g₀ = −f(1 − f)² and g₁ = f²(1 − f). Main's skew is the special case a = b = k. a and b are fixed per nucleus, with no freedom, so that the slope in M at m₀⁺ is −½Δ(m₀)ħω(A) and the slope at m₁⁻ is +½Δ(m₁)ħω(A). Where a gap is not available (m₁ = 258), that end keeps the uHO slope (a or b = 0).
- **Arm gapF (diagnostic):** the same with P(f) = 1 − 6f(1 − f).
- **ref:** main, which must reproduce its witness.

## Reported, no selection

The stage-11 table (binding 2548, Q_α 1051, A≥150, 150–209, Q_β 1013, WKB 6, ²¹⁰Po), the derived gaps in ħω and in MeV at A = 208, and the cusp coefficients a and b at ²⁰⁸Pb.

## Readings stated before the run

- **(a)** Q_α ≤ 1.25 × 17.93 % and WKB ≤ 2 × 1.35 dex, with binding on scale: the gap cusp supplies what k = 4 carries.
- **(b)** Otherwise, record what it supplies. k_skew = 4 stays selected.
