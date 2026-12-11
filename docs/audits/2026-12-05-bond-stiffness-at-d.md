# Stiffness of the strand-pair bond at d: an anti-spring, formal magnitude near the oscillator ħω, not derived (bean `qou-mbfv`)

**Date:** 2026-12-05 · follows PR #12063 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/bond_stiffness_at_d/PREREGISTRATION.md) (committed before code) · **Probe:** [`bond_stiffness_probe.py`](../../computations/probes/bond_stiffness_at_d/bond_stiffness_probe.py), witness `bond-stiffness.witness.json`. Scope (a); nothing wired. m_N/m_π = 6.72 and 41A^{−1/3} are comparison values only.

**Literature first:** Bohr–Mottelson ħω₀ ≈ 41A^{−1/3} MeV; Yukawa pion-exchange potential; Nolen–Schiffer/Auerbach for the Coulomb side; incompressibility K∞ ≈ 230 MeV is a bulk quantity, not a bond stiffness.

**Model.** Bond V(r) = −ε·exp(−2r/λ̄) (strand-pair amplitude, premise B1); |V''(d)| = 4ε e^{−2d/λ̄}/λ̄²; ħω = √(ħ²|V''|/μ) with μ = m_N/2 (premise B3, not derived).

| d | ε | ħω (MeV) | / 41A^{−1/3} at A = 3 (28.4 MeV) | σ₀/λ̄_π |
|---|---|---|---|---|
| 3/2 | m_πc² | 33.96 | 1.19 | 0.78 |
| 3/2 | ħc/d | 27.73 | 0.98 | 0.86 |
| d* = 1.4746 | m_πc² | 34.83 | 1.23 | 0.77 |
| d* = 1.4746 | ħc/d | 28.69 | 1.01 | 0.85 |

**Preregistered checks:** S1 held (V' > 0, V'' < 0 everywhere: the bond is an anti-spring, so a real ħω needs a repulsive partner that is not in the corpus; the number above is the formal magnitude of the curvature). S2 held (within a factor 1.5 of the oscillator value). **S3 failed**: the two unit choices differ by 18 %, not more than 30 %. **S4 failed**: σ₀ = 0.77–0.86 λ̄, above λ̄/2, so the zero-point spread is of the size of d.

**Reading.**
1. No derived stiffness. The single bond has no equilibrium, so "stiffness at d" is a formal curvature. Real ħω needs three things the corpus lacks: a repulsive partner, the energy unit ε (the U-1 problem), and the mass ratio.
2. The magnitude is nonetheless close to the empirical oscillator quantum (within 20 %, and 1–3 % for ε = ħc/d, the natural E = ħc/L map). With three named premises and one comparison mass this is order-of-magnitude agreement, not evidence; do not read it as confirming d.
3. S4 matters for A = 3: with σ₀ ≈ 0.8 λ̄ the localisation is not small, so the rigid-site picture (PR #11819) is not self-consistent at A = 3. But PR #12053 shows an isotropic spread only lowers the split; the missing piece is the anisotropic (s-wave) distribution, which a stiffness alone does not supply.

**Not established:** a repulsive core from the corpus; the unit ε; m_N/m_π. Next: derive any one of them.
