# Preregistration: dn2m stage 7′, the full first-order P0 − P1 perturbation (`qou-dn2m`)

- **Date (UTC):** 2026-12-18, committed after stage 7 and before this run.
- **Stage 7's outcome:** C1 failed. The parabola term alone gives the wrong sign, ΔD_C < 0, against a measured excess > 0. Near threshold the low-l levels extend outward and have the larger ⟨r²⟩, so the inverted parabola lowers them most and *reduces* the l splitting.
- **What stage 7 left out:** P0 and P1 differ by more than the parabola. Taking P0 − P1 and dropping the constants:

  `δV(r) = −V_C(0)·f(r) + [V_C(r) − V_C(0)]`

  Here f is the normalised fold shape. The first term is the corpus depth rule `V_p = E_F,p + B/A + V_C(0)`: the proton nuclear well is deeper by V_C(0), so that the proton Fermi level sits at −B/A despite the Coulomb potential. This is the corpus analogue of the optical-model Coulomb correction to the proton depth. Stage 6⁗ labelled P1 − P0 as "the Coulomb shape", but it also contains this depth term. That label is corrected here.
- **Derivation, first order:**

  `ΔD = −(1/ħω)·S_N[⟨δV⟩] = (V_C(0)/ħω)·S_N[⟨f⟩] − (1/ħω)·S_N[⟨V_C − V_C(0)⟩]`

  The depth part and the Coulomb part are reported separately.
- **Check C1′:** the relative miss of ΔD against D_P0 − D_P1, for the same nuclides and the same P1 eigenfunctions. First order is adequate within ±30 %.
- **Unbound levels:** handled as in stage 7 (reported missing). Nothing is wired, and no AME value is read.
