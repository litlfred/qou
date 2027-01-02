# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 3 Pre-Registration: Left–Right Chiral Scale $M_R$ & Half-Tick ($s^2 = q$) Spectral Measure

Date: 2027-01-02. Branch: `claude/fsc-phase3-lr-halftick-2027-01-02`. Work item: `qou-vwl3`.
Status: **Pre-registration committed BEFORE any Phase-3 symbolic or numerical evaluation.** No page text, no `ACCURACY.md` edits, no Lean builds.

## 0. Scope & Strict Anti-Fit Protocol

Phases 1 and 2 (merged in PR `#22924`) proved that no current QOU axiom derives $\alpha_{\mathrm{EM}}(0)$ in the minimal 1-Higgs Standard Model and isolated the lone remaining RG/BSM frontier to two coupled questions:
1. **Part I (Left–Right scale $M_R$):** Can QOU axioms derive an intermediate Left–Right scale $M_R$ (replacing the fitted $k = 14$ in `left-right-one-coupling-comparison.md`) whose 1-loop and 2-loop gauge unification simultaneously matches $1/\alpha_{\mathrm{EM}}(0) = 137.035999177(21)$, $\sin^2\theta_W(M_Z) = 0.23122(4)$, $\alpha_s(M_Z) = 0.1180(9)$, and the Super-K proton decay bound $\tau_p(p \to e^+\pi^0) > 2.4 \times 10^{34}\;\mathrm{yr}$?
2. **Part II (Half-tick $s^2 = q$ spectral measure):** Can the QOU axioms force a half-tick proper-time / spectral measure ($s = q^{1/2}$, yielding $f_0 = 2/\ln q_0 = 19.168$ or $1/(\sqrt{q_0}-1) = 18.672$), and what exact $(1/\alpha_{\mathrm{EM}}(0),\, \sin^2\theta_W(M_Z),\, M_U,\, \tau_p)$ does coupling that $f_0$ with each Part-I $M_R$ predict (with **zero** electroweak coupling inputs)?

**Strict Rules (P3-G1 to P3-G4):**
- **P3-G1 (Zero fitting & zero circularity).** No exponent $k$, threshold shift, Yukawa ratio $x/y_t$, or prefactor may be tuned to approach $137.036$. Note explicitly where `higgs-pair-scale.md` (`def:higgs-pair-scale`) and `majorana-exponent-free.md` already proved what is derived vs assumed.
- **P3-G2 (Pure exact arithmetic).** Every script uses exact `sympy` / `fractions.Fraction` algebra with closed-form display evaluation only (zero `mpmath`, zero `mp.dps`, zero `float64`, zero `nonexact-compute` crossings).
- **P3-G3 (Proton-decay falsifier pre-registered).** For every candidate Left–Right unification point $(M_U, \alpha_U)$, compute the standard $SO(10)$ / gauge-boson dimension-6 proton decay lifetime estimate
  $$\tau_p(p \to e^+\pi^0) \approx \frac{M_U^4}{\alpha_U^2\, m_p^5}\, \mathcal{C}_{\mathrm{had}}^{-1}$$
  (calibrated to standard benchmark $\tau_p \approx 2.4 \times 10^{34}\;\mathrm{yr}$ at $M_U = 4.6 \times 10^{15}\;\mathrm{GeV}$, $\alpha_U^{-1} = 40$, scaling strictly as $(M_U / 4.6\times 10^{15}\;\mathrm{GeV})^4 (\alpha_U^{-1}/40)^2$, matching `2026-12-24-wave11-proton-decay-and-seesaw-scale.md`). Any candidate with $\tau_p < 2.4 \times 10^{34}\;\mathrm{yr}$ is flagged **PROTON-DECAY EXCLUDED**.
- **P3-G4 (Three-tier verdict).** Each sub-test is classified strictly as **DERIVED**, **REDUCED TO NAMED PREMISES**, or **NO-GO PROVED**.

---

## Part I — Exhaustive Audit of Candidate Left–Right Breaking Scales $M_R$ & Scalar Contents

### I.1 Pre-registered Left–Right Scalar Contents (`SU(3)_c x SU(2)_L x SU(2)_R x U(1)_{B-L}`)
We test ALL THREE physically consistent QOU Left–Right scalar contents (with $N_g = 3$ generations; $b_{1,\mathrm{eff}} = \frac{3}{5} b_{2R} + \frac{2}{5} b_{BL}$):
1. **Model HP `(0,1,1,0)` — Higgs-Pair Model (`def:higgs-pair-scale`, Hall–Harigaya 2018/2019):**
   $H_L(1,2,1,1) \oplus H_R(1,1,2,1)$, **no** bidoublet.
   Exact 1-loop slopes: $b_3 = -7$, $b_{2L} = b_{2R} = -\frac{19}{6}$, $b_{BL} = \frac{9}{2} \implies b_{1,\mathrm{eff}} = -\frac{1}{10}$.
2. **Model DD `(1,1,1,0)` — Bidoublet + Doublet Pair (`left-right-one-coupling-comparison.md`, `higgs-bidoublet-vacuum.md`):**
   $\Phi(1,2,2,0) \oplus H_L(1,2,1,1) \oplus H_R(1,1,2,1)$.
   Exact 1-loop slopes: $b_3 = -7$, $b_{2L} = b_{2R} = -\frac{17}{6}$, $b_{BL} = \frac{9}{2} \implies b_{1,\mathrm{eff}} = +\frac{1}{10}$.
3. **Model DT `(1,1,0,1)` — Bidoublet + Triplet Pair (Mohapatra–Senjanović Type-I seesaw):**
   $\Phi(1,2,2,0) \oplus \Delta_L(1,3,1,2) \oplus \Delta_R(1,1,3,2)$.
   Exact 1-loop slopes: $b_3 = -7$, $b_{2L} = b_{2R} = -\frac{7}{3}$, $b_{BL} = 7 \implies b_{1,\mathrm{eff}} = +\frac{7}{5}$.
   (Plus full closed-form 2-loop gauge matrix $B_{ij}^{\mathrm{LR}}$ for all three models — Hall 1981 / Machacek–Vaughn 1983 exact 2-loop LR gauge matrix!)

### I.2 Pre-registered Non-Fitted Candidate Scales for $M_R$
All candidates are fixed BEFORE computing any $\alpha_{\mathrm{EM}}(0)$:
- **M1 (Higgs-quartic instability scale $\lambda_{\mathrm{SM}}(M_R) = 0$ from `def:higgs-pair-scale` / `higgs-pair-scale.witness.json`):**
  - M1a: 2-loop witness value $\log_{10}(M_R/\mathrm{GeV}) = 10.542604$ ($3.488 \times 10^{10}\;\mathrm{GeV}$, QOU $\alpha_s = 0.11795$);
  - M1b: 3-loop NNLO witness value $\log_{10}(M_R/\mathrm{GeV}) = 10.792604$ ($6.203 \times 10^{10}\;\mathrm{GeV}$, QOU $\alpha_s = 0.11795$);
  - M1c: 2-loop witness value $\log_{10}(M_R/\mathrm{GeV}) = 10.415191$ ($2.601 \times 10^{10}\;\mathrm{GeV}$, QOU $\alpha_s = 0.117702$).
- **M2 (Pure QOU geometric-mean hierarchy scales — ZERO free exponents!):**
  - M2a: EW–Planck geometric mean $M_R = \sqrt{M_Z M_{\mathrm{Pl}}} = 1.055 \times 10^{10}\;\mathrm{GeV}$;
  - M2b: VEV–Planck geometric mean $M_R = \sqrt{v_{\mathrm{weak}} M_{\mathrm{Pl}}} = 1.734 \times 10^{10}\;\mathrm{GeV}$;
  - M2c: Proton–Planck geometric mean $M_R = \sqrt{m_p M_{\mathrm{Pl}}} = 3.385 \times 10^9\;\mathrm{GeV}$.
- **M3 (Type-I Seesaw self-consistency scales $M_R = m_{D,3}^2 / \sqrt{\Delta m_{31}^2}$, $\sqrt{\Delta m_{31}^2} = 0.050\;\mathrm{eV}$ — diagnostic consistency check, NOT zero-input):**
  - M3a: $m_D = m_\tau(q_0) = 1.77686\;\mathrm{GeV} \implies M_R = 6.314 \times 10^{10}\;\mathrm{GeV}$;
  - M3b: $m_D = \sqrt{q_0}\,m_\tau(q_0) \implies M_R = 7.009 \times 10^{10}\;\mathrm{GeV}$;
  - M3c: $m_D = m_t = 172.69\;\mathrm{GeV} \implies M_R = 5.964 \times 10^{14}\;\mathrm{GeV}$.
- **M4 (Inverse exact unification benchmark):**
  For each of Models HP, DD, DT, compute the EXACT $(M_R^*, M_U^*, \alpha_U^{-1,*}, f_0^*, \tau_p^*)$ required to match ALL THREE measured couplings $(\alpha_{\mathrm{EM}}(0), \sin^2\theta_W(M_Z), \alpha_s(M_Z))$ simultaneously at both 1-loop and 2-loop, and compare against M1–M3 and against the Phase-2 half-tick $f_0$ candidates!

### I.3 Two Independent Zero-Fit Tests for Every Pair (Model $\in \{\mathrm{HP, DD, DT}\}$, Candidate $M_R \in \{\mathrm{M1\text{–}M3}\}$)
- **Test 3A (Zero-$f_0$ Elimination):** Fix $(\alpha_s(M_Z), \sin^2\theta_W(M_Z), M_R) \implies$ predict $(1/\alpha_{\mathrm{EM}}(0),\, M_U,\, \alpha_U^{-1},\, f_0,\, \tau_p)$ at 1-loop and closed-form 2-loop.
- **Test 3B (Zero-Electroweak-Input Test — Coupling Part I + Part II!):** Fix ONLY $(\alpha_s(M_Z),\, M_R,\, f_0^{\mathrm{half-tick}})$ (zero $\alpha_{\mathrm{EM}}$ and zero $\sin^2\theta_W$ input!), solve $1/\alpha_3(M_U) = \frac{8}{\pi} f_0$ for $M_U$, and run $\alpha_1, \alpha_2$ DOWN through $M_R$ to $M_Z$ and $q^2 = 0 \implies$ **simultaneously predict $(1/\alpha_{\mathrm{EM}}(0),\, \sin^2\theta_W(M_Z),\, M_U,\, \tau_p)$**!

---

## Part II — Axiomatic Derivation Audit of the Half-Tick ($s^2 = q$) Spectral Measure

**Pre-registered structural questions (H1–H4):**
- **H1 (Where does $s = q^{1/2}$ genuinely enter QOU axioms?):**
  Audit `def:super-time` ($T = q^{(D^2-1)/2} = s^{D^2-1}$, half-integer power $q^{3/2} = s^3$ on the fundamental spin-1/2 strand $V$ with $a=1$), `2026-12-11-half-power-survey.md` (owner ruling: remove $q^{1/2}$ in classes (a)/(b), keep ONLY in class (c): framing/double cover/modular double), and `2027-01-02-two-gears-and-the-trilogarithm.md` §3 (Dirac square root $D = \sqrt{\Delta}$ halving the Laplacian step).
- **H2 (Sign/Direction Test of $D = \sqrt{\Delta}$ in the Spectral Action $\operatorname{Tr} f(D/\Lambda)$ vs $\operatorname{Tr} f(D^2/\Lambda^2)$):**
  Test algebraically whether replacing $u = x^2$ ($D^2/\Lambda^2$ vs $D/\Lambda$) with unit clock step $\Delta(\ln x) = \ln q$ multiplies $f_0$ by **$2$** ($\alpha = 1/2$, $2/\ln q = 19.168$) OR by **$1/2$** ($\alpha = 2$, $\frac{1}{2\ln q} = 4.792$)!
  Specifically: prove the exact Jacobian relation between $x$-ticks ($\Delta\ln x = \ln q$) and $u = x^2$-ticks ($\Delta\ln u = 2\ln q$) in the Mellin/Laplace representation of $\operatorname{Tr} f(D^2/\Lambda^2)$, so we verify whether the Dirac square root $D = \sqrt{\Delta}$ actually goes in the **RIGHT** direction ($2/\ln q$) or the **WRONG** direction ($1/(2\ln q)$)!
- **H3 (Measure-Normalization Obstruction Test):**
  Even if the discrete proper-time grid is $t_k = s^{-k} = q^{-k/2}$ (two ticks per factor of $q$, from $T = s^{D^2-1}$), test whether dropping the Riemann step $\Delta(\ln t) = \frac{1}{2}\ln q$ to obtain $f_0^{\mathrm{disc}} = \frac{2}{\ln q}$ (or the Bose sum $1/(s-1) = 1/(\sqrt{q}-1)$) is forced by any QOU axiom, or represents an independent choice of action normalization (equivalent to multiplying the spectral action by $1/\Delta(\ln t)$).
- **H4 (Exact Residual & Proton-Decay Confrontation):**
  Test BOTH half-tick candidates ($f_0 = 2/\ln q_0 = 19.1680$ and $f_0 = 1/(\sqrt{q_0}-1) = 18.6723$) against the exact 1-loop and 2-loop required $f_0^*$ of Models HP, DD, and DT in Test 3B. Record exact percentage residuals in $1/\alpha_{\mathrm{EM}}(0)$ and $\sin^2\theta_W(M_Z)$, plus $\tau_p$ vs Super-K $2.4\times 10^{34}\;\mathrm{yr}$.
