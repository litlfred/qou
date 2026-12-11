# Preregistration: dn2m stage 6, the well depth from one radius (`qou-dn2m`)

- **Date (UTC):** 2026-12-11, written and committed before the projection below is run at the new radius.
- **Requested by:** Carl's own tap "Derive the well depth" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM4ArqZeqp5Du2tw2zFiZjMZ).
- **Context:** stage 5 (exploratory) found the corpus folded-Yukawa well too shallow. Its depth is E_F + B_pre/A ≈ 24 + 8 MeV, so the Fermi shells are unbound, and the l² strength cannot be read there.

## 1. The derivation (a consistency argument, not a fit)

The two corpus objects use different radii:
- The oscillator's ħω in production arm_4 and in the dn2m stages is `ħω = (5/4)(ħc)²/(m r₀²)·(3/2)^{1/3}·A^{−1/3}`, with `r₀ = r0_fcc = (3/(4π√2))^{1/3}·(3/2)·λ̄_π = 0.829 λ̄_π`. This is the Bohr–Mottelson relation. It sets the oscillator's mean-square radius equal to that of a uniform sphere of radius `r₀A^{1/3}`.
- The shell-term well (`nuclear_shell_term.py`) instead uses `R = λ̄_π A^{1/3}` and the density `ρ = 3/(4πλ̄_π³)`.

If the oscillator and the well describe one nucleus, they share one radius. So the well is rebuilt at:
- `R = r0_fcc·A^{1/3}`;
- `ρ = 3/(4π r0_fcc³)`;
- `E_F = (ħc)²k_F²/(2m_p)`, with `k_F = (3π²ρ/2)^{1/3}` and m_p the predicted proton mass.

Everything else is the corpus rule unchanged:
- `V₀ = E_F + B_pre/A`, where B_pre is production's own pre-shell binding (`strong_contact_budget_mev − coulomb_energy_mev`);
- fold range λ̄_π/2;
- no Coulomb and no asymmetry in the well, as in the corpus.

Nothing is chosen by its miss, and no AME value is read.

## 2. Checks (reported; none reads data)

Test nuclides: ⁴⁸Ca, ⁶⁰Ni, ¹²⁰Sn, ¹⁷⁰Yb, ²⁰⁸Pb, ²³⁸U.

- **W1 (bound Fermi shell):** for each species, the oscillator shell holding the M-th particle has all its l-levels below 0 MeV in the new well.
- **W2 (chamber):** `D_F` is the weighted (2l+1) l(l+1)-slope of the Fermi shell's levels, in ħω(A) units. Is `D_F` inside the magic-number chamber (0.020137, 0.025560) at C_K? It is reported per nuclide and species.
- **W3:** `D_N` for every bound shell, and how `D_F` depends on A.
- **W4 (information):** V₀ compared with the textbook ≈ 50 MeV (Bohr–Mottelson Vol. I, §2-4). This is information only, never a selector.

**Outcome rule:**
- If W1 and W2 both hold for all test nuclides, an A-dependent `D_F(A)` is defined. A scored stage, with D binned in A, then goes to the owner on a card.
- If W1 fails, the depth is still too shallow and this is reported.
- If W2 fails, D_F is derived but breaks the magic numbers. That is reported, and nothing is scored.
