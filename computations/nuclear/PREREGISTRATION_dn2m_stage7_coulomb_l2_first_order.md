# Preregistration: dn2m stage 7, the Coulomb l² correction at first order (`qou-dn2m`)

- **Date (UTC):** 2026-12-18, committed before the run.
- **Requested by:** Carl's own tap "Derive a Coulomb l² correction" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM8fvwcyxri4sfhUQMtRhpak).
- **Status:** a derivation and its check. Nothing is wired; a model change needs the owner's later tap.

## Derivation

Inside a uniform charged ball (charge (Z−1)e, radius R_C) a proton feels
`V_C(r) = V_C(0) − κ_C r²`, with `κ_C = (Z−1)αħc / (2R_C³)`.

The constant V_C(0) shifts every level equally. The `−κ_C r²` term shifts level (n_r, l) at first order by `−κ_C⟨r²⟩_{n_r l}`. The l² strength is the weighted (2l+1) slope in L = l(l+1) within a shell, in ħω units, so

  **ΔD_C = (κ_C/ħω)·S_N[⟨r²⟩]**, where `S_N[x]` is the weighted L-slope of x across the shell.

1. **Lemma (harmonic oscillator).** `⟨r²⟩_{n_r l} = b²(N + 3/2)` with `N = 2n_r + l`. This is the virial theorem, and it is independent of l, so `S_N = 0` and ΔD_C = 0. A Coulomb parabola gives an l² term only through the well's anharmonicity.
2. **The finite well.** S_N[⟨r²⟩] uses the nuclear well's own eigenfunctions. These are the P1 wells of stage 6⁗ (Coulomb flattened to its constant), so the first-order shift is evaluated on the unperturbed problem.

## Check (stated before the run)

- **C1:** for ¹²⁰Sn, ¹⁷⁰Yb, ²⁰⁸Pb and ²³⁸U (proton Fermi shells), compare `D_P1 + ΔD_C` against stage 6⁗'s P0 (the full Coulomb). The relative miss in the excess, `(ΔD_C − (D_P0 − D_P1))/(D_P0 − D_P1)`, is reported.
- **Reading:** first order is adequate if the miss is within ±30 %. Otherwise the second-order term (wavefunction change) matters, and that is reported.
- **Unbound levels:** where a P1 Fermi-shell level is unbound, ⟨r²⟩ is not defined at first order. It is then reported as missing, not replaced with a box state.

No AME value is read.
