# Preregistration: dn2m stage 12, shell profile periodic between oscillator closures, shifted by the spin-orbit intruders (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~20:25Z, committed before any run.
- **Requested by:** the standing pick "Derive what you can" on card cmsg_01CLiYvjTLE97k3bqmy2GDQM7deBZSGhnKHURdW8wrpiHj, option "Derive the N=126 part from spin-orbit" (coordinator relay, 20:21Z).
- **Production is not changed.** The run is a probe copy of main's producer (the stage-11 file, new mode). No arm is chosen by its miss.

## Derivation (no parameter)

- The oscillator closures are 20, 40, 70, 112, 168, 240.
- The spin-orbit term lowers the top-j level of shell N+1 (j = N + 3/2, degeneracy 2N + 4) into shell N. This moves each closure up by that degeneracy: 40 + 10 = 50, 70 + 12 = 82, 112 + 14 = 126, 168 + 16 = 184. The shell between the real closures m₀ < m₁ therefore holds the oscillator shell between M₀^HO = m₀ − I₀ and M₁^HO = m₁ − I₁, with I = 2N + 4 for the intruder of each closure (I₀ = 8, 10, 12, 14, 16 at m₀ = 28, 50, 82, 126, 184; I₁ the same at m₁).
- Assumption: the shell oscillation is periodic in the Fermi momentum of the oscillator count, u_HO = (M_HO^{1/3} − M₀^{HO 1/3})/(M₁^{HO 1/3} − M₀^{HO 1/3}). The intruder count moves linearly across the shell, so M_HO = M − [(1 − f) I₀ + f I₁].
- **Profile (arm uHO):** `amp(f)·[1 − 6u_HO(1 − u_HO)]` for N, Z ≥ 28. The amplitude stays linear in f, as in main. Below 28 the table is main's, unchanged.
- For the 28–50 shell the oscillator closure is 20 + 8 = 28 (f7/2 intruder) and 40 + 10 = 50, so I₀ = 8 and I₁ = 10.

## Arms

ref (must reproduce main) and uHO. Stage 11's u arm is shown beside them for comparison.

## Reported, no selection

The same table as stage 11: binding 2548, Q_α 1051, A≥150, 150–209, Q_β 1013, WKB 6, ²¹⁰Po.

## Readings stated before the run

- **(a)** Binding and Q_α stay on main's error scale (Q_α ≤ 1.25 × 17.93 %), and the WKB median ≤ 2 × 1.35 dex. Then the intruder shift supplies the N = 126 behaviour that k = 4 carries. Adoption would still need Carl's tap.
- **(b)** Otherwise, record what the intruder-shifted profile does supply, and k_skew = 4 stays selected.
