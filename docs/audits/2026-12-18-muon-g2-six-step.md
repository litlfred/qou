# Muon g − 2: the six-step brief, two no-gos, and what the 2025 review bears on qou

2026-12-18. Owner request (verbatim): "there is also the muon anonomly..."; follow-up on
Hertzog–Hoferichter (arXiv:2512.16980): "deep analysis... what it bears on muon. do we have
muon quantum momentum properly defined? what can QOU explain? what can QOU derive (in a
proper q-version) of the 'miracles'?" and "can we use the article to close gaps? doe it
provife hints". Owner card 19:31Z: "Both": record the negatives in a PR and run the
class-function attack.

Probes, preregistrations and reports: `computations/probes/muon_g2_2026_12_18/`.
Lean: `QOU/StandardModel/LeptonGFactorTree.lean` and
`QOU/StandardModel/LeptonGFactorClass.lean`. Both pass lean-verify and are sorry-free.

## 1. The problem in physics terms

a_μ = (g_μ − 2)/2. These are the numbers in D. W. Hertzog and M. Hoferichter, *The anomalous
magnetic moment of the muon: status and perspectives*, Ann. Rev. Nucl. Part. Sci. 76 (2026)
1–27, doi:10.1146/annurev-nucl-102422-040841, arXiv:2512.16980 (Table 2):

- experiment (E989 + E821): 116 592 071.5(14.5) × 10⁻¹¹, which is 124 ppb;
- SM (WP25, with lattice HVP): 116 592 033(62) × 10⁻¹¹;
- difference: Δa_μ = 38(63) × 10⁻¹¹.

There is no significant anomaly. The open puzzle is now inside the SM: lattice HVP disagrees
with the e⁺e⁻ → hadrons data, where CMD-3 and KLOE differ by about 5σ in the ρ region.

## 2. Math statements

(a) **Trace response.** g is the linear response of a lepton's trace to the magnetic direction
of the photon class 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹.

(b) **Periods.** The QED coefficients Aₙ are periods. A₁ = 1/2, A₂ = 197/144 + ½ζ(2) +
3ζ(2)ζ(1̄) + ¾ζ(3), and A₃ are ℚ-combinations of level-2 multiple zeta values.

(c) **Dispersive positivity.** a_μ^HVP is a positive functional of the hadronic spectral
measure. It is a moment problem, and LP/SDP duals bound it.

## 3. Results

**Is the muon magnetic moment defined in qou? No.** Before this audit no block, Lean
declaration or ACCURACY row defined g or g − 2 (probe `magnetic_moment_definition`,
2026-12-03). This audit tests the two natural trace definitions, and both fail:

1. **Representative response** ρ(ℓ) = m(ℓV)/m(ℓ), with V = σ₀σ₁⁻¹ (A1).
   - Proved: ρ(e) = 1 for every q and every trace, because σ₁⁻¹(eV)σ₁ = e follows from the
     braid relation alone (`LeptonGFactorTree`).
   - The muon does not get 1: ρ(μ) − 1 = (q⁶−1)(q¹⁰+1)/(q²(q²+1)(q⁸+q⁴−q²+1)), which is
     0.338 at q₀. The reason is that the closure of μV has linking number 1, while the closure
     of μ has linking number 2.
   - The one-photon dressing gives c(e) = 0 identically, and c(ℓ) = 0 at q = 1 for every
     two-component lepton. So no choice of loop measure produces a Schwinger term.
   - The value depends on the representative of the photon class.
2. **Class-level responses** (A1′): a projection to the centre, finite quotients of B₃,
   SL(2, ℤ/N) averages, and GDH-type spectral functionals. None gives a non-vacuous,
   lepton-universal g = 2.
   - **No-go** (`class_response_universal_forces_scalar`): every trace-linear magnetic response
     that is the same for e and μ comes from a scalar vertex. The electron pins the (3) block,
     because its (2,1) character vanishes, and the muon pins the (2,1) block.
   - Every trace annihilates [X,[X,V]] (`character_double_commutator`).
   - The quadratic bar-unitary response passes only vacuously (`quadratic_response_unit`).

   Conclusion: a lepton g in qou needs a structure beyond the trace of the lepton word. A
   helicity or chirality grading is the candidate, and it is tied to the open chirality bit
   (qou-h0zz). This is scope (a): it rules out these definitions, not g − 2 in qou.
3. **Periods** (A2). A₂ and A₃ lie in the level-2 MZV span, which needs the N = 2 cyclotomic
   associator, not Φ_KZ. Closed braids have rational Kontsevich integrals (Le–Murakami), so a
   lepton trace cannot produce ζ(3) or ln 2. Nothing in qou selects the coefficients. This is a
   re-expression only.

## 4. What the review bears on qou

**4.1 The measured a_μ uses m_μ/m_e as an input.** The review's Eq. 10 is
a_μ = R′_μ · (μ′_p/μ_B) · (m_μ/m_e). The ratio R′_μ is measured, and the other two factors are
CODATA 2022 constants. With qou's mass ratio, which is 211.2 ppb high, the extracted a_μ moves
by +211 ppb, i.e. +24.6 × 10⁻¹¹. Then Δa_μ = 62.6(63) × 10⁻¹¹, under 1σ. **So g − 2 does not
test qou's mass ratio.** Through QED, the same ratio moves a_μ^SM by only 3.8 × 10⁻¹³: the
review's 0.765 857 420(8) carries the mass-ratio error, and its derivative is ≈ 1/3 per unit of
ln(m_μ/m_e).

**4.2 The decisive test is muonium.** CODATA's m_μ/m_e comes from the muonium ground-state
hyperfine splitting. The Fermi energy scales as ν_F ∝ (m_e/m_μ)(1 + m_e/m_μ)⁻³, so
d ln ν / d ln(m_μ/m_e) = −1 + 3/(r + 1) = −0.98556. qou's ratio therefore predicts ν_Mu lower
by 208.2 ppb, which is −929 Hz on 4 463 302 765(53) Hz (LAMPF 1999).

This restates the 211 ppb gap as one observable: about 930 Hz in the muonium hyperfine line,
against roughly 53 Hz from experiment and roughly 85 Hz from theory. The review expects
future muonium experiments (MuSEUM at J-PARC, Mu-MASS at PSI) to bring the external constants
to about 10 ppb. Exact arithmetic is in `computations/probes/muon_g2_2026_12_18/muonium_mass_ratio_shift.py`.

**4.3 The five "miracles" (§2.1 of the review), read as qou statements:**

| Miracle | What it is | qou status |
|---|---|---|
| 1. The muon exists and lives 2.2 μs | τ_μ = 192π³/(G_F² m_μ⁵) × (1 + small) | The muon's existence is in qou as the T(2,4) lepton word. Absolute τ_μ needs an absolute mass, which qou excises. A ratio test is available: B(τ → eνν̄)·τ_μ/τ_τ = (m_τ/m_μ)⁵ × (1 + known corrections), from qou's lepton ratios. Not done here. |
| 2. ω_a = −a_μ qB/m: the Thomas term cancels at g = 2 | BMT kinematics: for g = 2, spin precesses with the momentum | q-version (open): g = 2 says the spin holonomy is the **spin lift** of the orbital holonomy in SL(2, ℂ). Thomas precession is the holonomy of boosts in hyperbolic velocity space, so a_μ measures the failure of the lift. This links to the spin-lift signs proved for the 4₁ holonomy (`Fig8ExactTorsion.tr_meridian_*`). It is a research path, not a result. |
| 3. Magic γ = √(1 + 1/a_μ) | Algebra once a_μ is given | Trivial once a_μ is defined. Not available. |
| 4. The muon is its own polarimeter | V − A decay asymmetry (Michel parameters ρ = δ = 3/4, ξ = 1, η = 0) | Needs the weak vertex and the chirality bit (qou-h0zz), both open. |
| 5. Proton NMR co-magnetometer | μ′_p/μ_B input | qou has only the ratio μ_p/μ_n (−1.4929, 2.26 % off), with no absolute scale. |

**4.4 Other open gaps.** The review gives nothing for:
- the Park class instance;
- the α_EM two-loop: a_e is CODATA α's source, so using it would be circular;
- the N-table rows.

HVP also feeds the hadronic running of α and of sin²θ_W, so the e⁺e⁻ versus lattice puzzle
also matters to the sin²θ_W(M_Z) thread.

## 5. Literature and prior art to track

- Hertzog–Hoferichter 2026 (above).
- WP25: R. Aliberti et al., Phys. Rept. 1143 (2025) 1, arXiv:2505.21476.
- E989 final: arXiv:2506.03069.
- Laporta–Remiddi, Phys. Lett. B379 (1996) 283.
- Laporta, Phys. Lett. B772 (2017) 232.
- Schnetz, arXiv:1711.05118 (Galois coaction on g − 2).
- Broadhurst–Delbourgo–Kreimer, hep-ph/9509296.
- Broadhurst–Kreimer, hep-ph/9504352 and hep-th/9609128.
- W. Liu et al. (LAMPF muonium HFS), Phys. Rev. Lett. 82 (1999) 711.

Full list: `computations/probes/muon_g2_2026_12_18/literature.md`.

## 6. Status of each claim

| Claim | Status |
|---|---|
| ρ(e) = 1 (every trace, every q) | proved (`LeptonGFactorTree`) |
| Class-response no-go; double-commutator lemma; vacuity lemma | proved (`LeptonGFactorClass`) |
| ρ(μ) formula; c(e) ≡ 0; c(1) = 0 for two-component leptons | exact computations in ℚ(q) (probes); not in Lean |
| Sensitivity bounds; the muonium −929 Hz restatement | exact arithmetic (probe); uses measured values only as comparison targets, never in a proof |
| g = 2 as the spin lift of the orbital holonomy | open research path; not stated as a result |

## 7. Follow-ups (owner card 20:05Z, "Yes, one PR")

Files: `computations/probes/muon_g2_2026_12_18/followups/` (the preregistration was written before
any of these were computed) and `QOU/StandardModel/SpinLiftKinematics.lean` (lean-verify exit 0,
sorry-free, T2).

- **τ/μ lifetime.** In lepton-universality ratio form, the qou lepton masses enter τ_τ only
  through m_τ/m_μ.
  - qou's Koide-derived m_τ/m_e = 3477.442306, together with its m_μ/m_e, shifts the
    predicted τ_τ by −304 ppm against CODATA m_τ (0.11σ) and by −110 ppm against PDG m_τ (0.04σ).
  - It passes, but the test has little power: τ_τ and B_e are known only to about 0.2 %.
- **g = 2 as a spin lift (miracles 2 and 3).**
  - `precession_gamma_cancels`: ω_s − ω_c = −(g/2 − 1)·qB/m for every γ.
  - `magic_gamma`: a(γ² − 1) = 1 is the condition that the electric-field term vanishes.
  - `spin_vector_equivariant`: (Aψ)(Aψ)ᵀ = A(ψψᵀ)Aᵀ.
  - `spin_vector_sign`: −A moves the spin vector as A does.

  So the vector sees only the image of the lift, and the kinematics fixes no value of the
  anomaly g/2 − 1.
- **q-weight candidate g = [2]_q.** It gives a = w/2 = 5.448e-3 at q₀, which is 4.67× a_μ and
  4.70× a_e. The value is not O(α) and is the same for every lepton. This is negative (preregistered).
