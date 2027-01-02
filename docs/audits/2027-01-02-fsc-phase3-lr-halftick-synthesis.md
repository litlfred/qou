# Fine-Structure Constant ($\alpha_{\mathrm{EM}}$) Derivation — Phase 3 Synthesis: Left–Right Chiral Scale $M_R$ & Half-Tick ($s^2 = q$) Spectral Measure

Date: 2027-01-02. Branch: `claude/fsc-phase3-lr-halftick-2027-01-02`. Work item: `qou-vwl3`.
Pre-registration committed BEFORE evaluation: [`docs/audits/2027-01-02-fsc-phase3-lr-halftick-preregistration.md`](2027-01-02-fsc-phase3-lr-halftick-preregistration.md) (commit `9785791e6f3`).
Reproducible pure-exact script: [`docs/audits/scripts/fsc_phase3_lr_halftick_audit.py`](scripts/fsc_phase3_lr_halftick_audit.py) (zero `float64`, zero `mpmath`, zero `mp.dps`; verified exit 0, exact Machacek–Vaughn 1-loop & 2-loop gauge RGEs).

---

## 1. Executive Verdict

| Frontier Tested | Classification | Exact Finding |
| :--- | :--- | :--- |
| **Part I — Left–Right Scale $M_R$ in Model DD `(1,1,1,0)` (Bidoublet + Doublet pair)** | **NO-GO PROVED** | **Every** pre-registered non-fitted candidate `M1a–M3b` is **PROTON-DECAY EXCLUDED** ($\tau_p \in [2.8\times 10^{14},\, 3.5\times 10^{33}]\;\mathrm{yr} < 2.4\times 10^{34}\;\mathrm{yr}$) AND undershoots $1/\alpha_{\mathrm{EM}}(0) = 137.036$ by $-2.86\%$ to $-25.5\%$. (`M3c` $m_t$-seesaw overshoots by $+66.2\%$.) |
| **Part I — Left–Right Scale $M_R$ in Model DT `(1,1,0,1)` (Bidoublet + Triplet pair)** | **NO-GO PROVED** | Exact 2-loop inverse unification itself is **PROTON-DECAY EXCLUDED** ($\log_{10} M_U^* = 15.3519$, $\tau_p^* = 1.60\times 10^{33}\;\mathrm{yr}$, $15\times$ below Super-K). Every candidate hitting $<2\%$ (`M1a`, `M1c`, `M2a`) is proton-decay excluded; every candidate passing Super-K (`M1b`, `M2b`, `M3a`, `M3b`) overshoots by $+5.80\%$ to $+8.32\%$. |
| **Part I — Left–Right Scale $M_R$ in Model HP `(0,1,1,0)` (Higgs-pair `def:higgs-pair-scale`, no bidoublet)** | **REDUCED TO 6 NAMED PREMISES + $\pm 6\%$ SENSITIVITY** | The **only** LR content where non-fitted $M_R$ hits $<1\%$ AND clears Super-K: `M1a` (2L $\lambda_{\mathrm{SM}}(M_R) = 0$) gives $1/\alpha_{\mathrm{EM}}(0) = 137.868$ (`+0.607%`, $\tau_p = 2.06\times 10^{38}\;\mathrm{yr}$), and `M2a` ($\sqrt{M_Z M_{\mathrm{Pl}}}$, underived diagnostic coincidence) gives $137.241$ (`+0.150%`, $\tau_p = 8.00\times 10^{37}\;\mathrm{yr}$). **Not a derivation:** (i) 3L NNLO shift (`M1b`, $+0.25\;\mathrm{dex}$) blows the prediction to `145.874` (`+6.45%`) and $\Delta\alpha_s = -0.00025$ (`M1c`) drops it to `133.800` (`-2.36%`); (ii) `higgs-pair-scale.md` itself lists **6 underived premises** ($SO(10) \to \mathrm{HP}$ via $210$, light-pair fine-tuning, full $\Lambda^\bullet V$, bosonic statistics, dim-5 fermion masses, and absence of a bidoublet); (iii) Test 3A still **consumes PDG $\sin^2\theta_W(M_Z) = 0.23122$ as an input** to eliminate $f_0$. |
| **Part II — Half-Tick ($s^2 = q$) Spectral Measure ($f_0 = 2/\ln q_0$ or $1/(\sqrt{q_0}-1)$)** | **NO-GO PROVED** | Blocked on **four independent grounds** (H1–H4): (1) **Exact wrong-direction Jacobian** — putting unit clock step $\Delta(\ln x) = \ln q$ on the Dirac square root $D = \sqrt{\Delta}$ yields $\Delta(\ln u) = 2\ln q$ on $u = D^2$, giving Poisson factor **$1/(2\ln q_0) = 4.7920$** (factor $1/2$ *smaller*, hitting the QCD Landau pole!), NOT $2/\ln q_0 = 19.1680$; (2) dropping the Riemann step $\Delta(\ln t) = \frac{1}{2}\ln q$ to get $2/\ln q$ is an unforced action rescaling; (3) `2026-12-11-half-power-survey.md` restricts $q^{1/2}$ to Class (c) framing/double-cover (`def:super-time`), not spectral-action measure; (4) **Quantitative miss in Test 3B (zero EW inputs):** because both $f_0 = 18.6723$ and $19.1680$ lie strictly ABOVE exact 2-loop $f_0^* \in \{18.1086\,\mathrm{(HP)},\, 17.6575\,\mathrm{(DD)},\, 16.9793\,\mathrm{(DT)}\}$, **every** zero-EW-input prediction overshoots $1/\alpha_{\mathrm{EM}}(0) = 137.036$ by **$+2.30\%$ to $+11.25\%$** (even though $\sin^2\theta_W(M_Z)$ hits within $0.14\%\text{–}0.37\%$ on HP). |

**Master 3-Phase Closure Verdict (Phases 1 + 2 + 3 combined):**
Across **all 13 distinct pre-registered routes** (Phase 1 Leads A–E, Phase 2 Portals 1–4, Phase 3 Parts I & II), **no current QOU axiom set derives $\alpha_{\mathrm{EM}}(0) = 1/137.035999177$ without at least one unproved external premise or free coupling constant**. The single closest non-fitted RG mechanism in the entire corpus is `def:higgs-pair-scale` (Model HP + $\lambda_{\mathrm{SM}}(M_R) = 0$ + $\sin^2\theta_W(M_Z)$ input), which lands at $+0.61\%$ at 2-loop but carries $\pm 6\%$ 3-loop/threshold sensitivity, 6 underived $SO(10)$/boson/fine-tuning premises, and does not eliminate electroweak input unless $f_0$ is separately fixed to $18.109$ (which no canonical $q_0$-measure hits).

---

## 2. Exact Machacek–Vaughn 1-Loop & 2-Loop LR Beta Coefficients & Witness Cross-Check

All beta coefficients in [`fsc_phase3_lr_halftick_audit.py`](scripts/fsc_phase3_lr_halftick_audit.py) are generated symbolically from Dynkin indices $(S_2, C_2)$ via the exact Machacek–Vaughn (1983) formula and assert-verified against the Standard Model (`b_SM = [41/10, -19/6, -7]`, `B_SM = [[199/50, 27/10, 44/5], [9/10, 35/6, 12], [11/10, 9/2, -26]]`). For $G_{\mathrm{LR}} = U(1)_{B-L} \times SU(2)_L \times SU(2)_R \times SU(3)_c$ with $SO(10)$-normalized $Q_{B-L} = \sqrt{\frac{3}{2}}\frac{B-L}{2}$, $N_g = 3$ generations (including $\nu_R$), and $b_{1,\mathrm{eff}} = \frac{3}{5} b_{2R} + \frac{2}{5} b_{B-L}$:

| Model | Scalar Content | 1-Loop $b_{\mathrm{LR}} = (b_{BL}, b_{2L}, b_{2R}, b_3)$ | $b_{1,\mathrm{eff}}$ | 2-Loop $B_{\mathrm{LR}}$ |
| :--- | :--- | :--- | :--- | :--- |
| **HP `(0,1,1,0)`** | $H_L(1,2,1,1) \oplus H_R(1,1,2,1)$ | $\bigl(\tfrac{9}{2},\, -\tfrac{19}{6},\, -\tfrac{19}{6},\, -7\bigr)$ | $-\tfrac{1}{10}$ | $\begin{pmatrix}\tfrac{23}{4}&\tfrac{27}{4}&\tfrac{27}{4}&4\\ \tfrac{9}{4}&\tfrac{35}{6}&0&12\\ \tfrac{9}{4}&0&\tfrac{35}{6}&12\\ \tfrac{1}{2}&\tfrac{9}{2}&\tfrac{9}{2}&-26\end{pmatrix}$ |
| **DD `(1,1,1,0)`** | $\Phi(1,2,2,0) \oplus H_L \oplus H_R$ | $\bigl(\tfrac{9}{2},\, -\tfrac{17}{6},\, -\tfrac{17}{6},\, -7\bigr)$ | $+\tfrac{1}{10}$ | $\begin{pmatrix}\tfrac{23}{4}&\tfrac{27}{4}&\tfrac{27}{4}&4\\ \tfrac{9}{4}&\tfrac{61}{6}&3&12\\ \tfrac{9}{4}&3&\tfrac{61}{6}&12\\ \tfrac{1}{2}&\tfrac{9}{2}&\tfrac{9}{2}&-26\end{pmatrix}$ |
| **DT `(1,1,0,1)`** | $\Phi(1,2,2,0) \oplus \Delta_L(1,3,1,2) \oplus \Delta_R(1,1,3,2)$ | $\bigl(7,\, -\tfrac{7}{3},\, -\tfrac{7}{3},\, -7\bigr)$ | $+\tfrac{7}{5}$ | $\begin{pmatrix}\tfrac{115}{2}&\tfrac{81}{2}&\tfrac{81}{2}&4\\ \tfrac{27}{2}&\tfrac{80}{3}&3&12\\ \tfrac{27}{2}&3&\tfrac{80}{3}&12\\ \tfrac{1}{2}&\tfrac{9}{2}&\tfrac{9}{2}&-26\end{pmatrix}$ |

### Part I (M4) — Exact Inverse Unification Benchmarks & Cross-Check vs 85-dps Witness

Solving for exact 3-coupling unification at $(M_R^*, M_U^*, \alpha_U^{-1,*})$ from PDG 2024 inputs ($\alpha_{\mathrm{EM}}^{-1}(M_Z) = 127.951$, $\sin^2\theta_W(M_Z) = 0.23122$, $\alpha_s(M_Z) = 0.1180$) using closed-form Hall / Langacker–Polonsky 2-loop gauge RGEs (3-step Picard at 40-digit exact display) and cross-checking against the corpus's 85-dps numerical ODE witness [`computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json`](../../computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json):

| Model | Order | $\log_{10}(M_R^*/\mathrm{GeV})$ | $\log_{10}(M_U^*/\mathrm{GeV})$ | $\alpha_U^{-1,*}$ | Required $f_0^* = \frac{\pi}{8}\alpha_U^{-1,*}$ | $\tau_p^*(p\to e^+\pi^0)$ | Super-K ($>2.4\times 10^{34}\;\mathrm{yr}$) |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **HP `(0,1,1,0)`** | 1-loop | `10.1115` | `16.9872` | `47.0237` | `18.4662` | $6.59\times 10^{39}\;\mathrm{yr}$ | PASS |
| **HP `(0,1,1,0)`** | **2-loop** | **`10.5248`** | **`16.4678`** | **`46.1131`** | **`18.1086`** | **$5.30\times 10^{37}\;\mathrm{yr}$** | **PASS** |
| **DD `(1,1,1,0)`** | 1-loop | `10.6655` | `16.4815` | `45.7264` | `17.9567` | $5.91\times 10^{37}\;\mathrm{yr}$ | PASS |
| **DD `(1,1,1,0)`** | **2-loop** | **`11.0172`** | **`16.0214`** | **`44.9643`** | **`17.6575`** | **$8.25\times 10^{35}\;\mathrm{yr}$** | **PASS** |
| *(DD QOU 85-dps witness)* | *2L+Yukawa* | *`11.0013`* | *`16.0295`* | *`44.9819`* | *`17.6644`* | *$8.89\times 10^{35}\;\mathrm{yr}$* | *(diff: $0.016\;\mathrm{dex}$, pure $y_t^2$)* |
| **DT `(1,1,0,1)`** | 1-loop | `10.1115` | `15.7594` | `43.8741` | `17.2293` | $7.03\times 10^{34}\;\mathrm{yr}$ | PASS |
| **DT `(1,1,0,1)`** | **2-loop** | **`10.5013`** | **`15.3519`** | **`43.2375`** | **`16.9793`** | **$1.60\times 10^{33}\;\mathrm{yr}$** | **EXCLUDED ($15\times$ below Super-K)** |
| *(DT QOU 85-dps witness)* | *2L+Yukawa* | *`10.4828`* | *`15.3563`* | *`43.2456`* | *`16.9825`* | *$1.67\times 10^{33}\;\mathrm{yr}$* | *(diff: $0.018\;\mathrm{dex}$, pure $y_t^2$)* |

**Two immediate structural conclusions from M4:**
1. **Model DT (Mohapatra–Senjanović bidoublet + triplet Type-I seesaw) is ruled out by Super-K proton decay at 2-loop**, because the large $B-L$ beta coefficient ($b_{BL}=7$, $B_{BL,BL}=\frac{115}{2}$) drags $M_U^*$ down to $2.25\times 10^{15}\;\mathrm{GeV}$ ($\tau_p^* = 1.60\times 10^{33}\;\mathrm{yr}$).
2. **All three exact 2-loop $f_0^*$ values (`18.1086`, `17.6575`, `16.9793`) sit strictly BELOW both Phase-2 half-tick spectral candidates** ($1/(\sqrt{q_0}-1) = 18.6723$ and $2/\ln q_0 = 19.1680$), by $3.1\%$ to $12.9\%$. Notice why Phase 2 appeared close (`18.64` vs `18.67`): Phase 2 quoted the **1-loop** `left-right-one-coupling-comparison.md` estimate with a different $\alpha_s$; exact 2-loop running shifts $f_0^*$ downward by $-0.36$ to $-0.30$ across all three models, opening a clean gap below $18.6723$.

---

## 3. Part I (Test 3A) — Zero-$f_0$ Elimination from Pre-Registered Non-Fitted $M_R$ Candidates

**Self-correction of a display typo in the pre-registration document:** Lines 44–45 of [`2027-01-02-fsc-phase3-lr-halftick-preregistration.md`](2027-01-02-fsc-phase3-lr-halftick-preregistration.md) wrote mental-arithmetic preview values $1.055\times 10^{10}\;\mathrm{GeV}$ (`M2a`) and $1.734\times 10^{10}\;\mathrm{GeV}$ (`M2b`), each off by $\sqrt{10}$ (from writing $\sqrt{91 \times 1.22 \times 10^{19}} = \sqrt{1.11 \times 10^{20}}$ instead of $\sqrt{1.11 \times 10^{21}}$). The script [`fsc_phase3_lr_halftick_audit.py`](scripts/fsc_phase3_lr_halftick_audit.py) evaluated the **exact algebraic formulas** defined in the pre-registration:
- `M2a`: $\sqrt{M_{Z,\mathrm{QOU}} M_{\mathrm{Pl}}} = \sqrt{91.0565 \times 1.22089\times 10^{19}} = 3.3342\times 10^{10}\;\mathrm{GeV}$ ($\log_{10} = 10.5230$),
- `M2b`: $\sqrt{v_{\mathrm{EW}} M_{\mathrm{Pl}}} = \sqrt{246.219644 \times 1.22089\times 10^{19}} = 5.4828\times 10^{10}\;\mathrm{GeV}$ ($\log_{10} = 10.7390$),
- `M2c`: $\sqrt{m_p M_{\mathrm{Pl}}} = 3.3846\times 10^9\;\mathrm{GeV}$ ($\log_{10} = 9.5295$, unchanged).
No other files or witnesses were affected by this display slip.

Fixing QOU dressed $\alpha_s(M_Z) = 0.11824$ (`thm:alpha-s-dressed`), PDG $\sin^2\theta_W(M_Z) = 0.23122$, and each pre-registered non-fitted $M_R$ (eliminating $f_0$), the exact 1-loop and closed-form 2-loop predictions for $1/\alpha_{\mathrm{EM}}(0)$ (CODATA target: `137.035999177`) are:

### 3.1 Model HP `(0,1,1,0)` — Higgs-Pair (`def:higgs-pair-scale`, no bidoublet)

| $M_R$ Candidate | $\log_{10}(M_R/\mathrm{GeV})$ | 1L $1/\alpha(0)$ | **2L $1/\alpha(0)$** | **2L Error** | $\log_{10} M_U$ | Required 2L $f_0$ | $\tau_p$ (yr) | Super-K |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `M1a`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11795$) | `10.5426` | `152.062` | **`137.868`** | **`+0.607%`** | `16.614` | `18.250` | $2.06\times 10^{38}$ | PASS |
| `M1b`: HP $\lambda(M_R)=0$ (3L NNLO est) | `10.7926` | `160.599` | **`145.874`** | **`+6.449%`** | `17.911` | `19.563` | $3.65\times 10^{43}$ | PASS |
| `M1c`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11770$) | `10.4152` | `147.711` | **`133.800`** | **`-2.362%`** | `15.955` | `17.583` | $4.45\times 10^{35}$ | PASS |
| `M2a`: $\sqrt{M_Z M_{\mathrm{Pl}}}$ *(underived diag.)* | `10.5230` | `151.392` | **`137.241`** | **`+0.150%`** | `16.512` | `18.147` | $8.00\times 10^{37}$ | PASS |
| `M2b`: $\sqrt{v_{\mathrm{EW}} M_{\mathrm{Pl}}}$ | `10.7390` | `158.768` | `144.154` | `+5.194%` | `17.632` | `19.281` | $2.73\times 10^{42}$ | PASS |
| `M2c`: $\sqrt{m_p M_{\mathrm{Pl}}}$ | `9.5295` | `117.465` | `105.818` | `-22.78%` | `11.439` | `13.004` | $2.09\times 10^{17}$ | **EXCL** |
| `M3a`: Seesaw $m_\tau^2 / 0.05\;\mathrm{eV}$ *(diag.)* | `10.8003` | `160.863` | `146.122` | `+6.630%` | `17.951` | `19.604` | $5.31\times 10^{43}$ | PASS |
| `M3b`: Seesaw $q_0 m_\tau^2 / 0.05\;\mathrm{eV}$ *(diag.)* | `10.8456` | `162.410` | `147.576` | `+7.692%` | `18.187` | `19.843` | $4.78\times 10^{44}$ | PASS |
| `M3c`: Seesaw $m_t^2 / 0.05\;\mathrm{eV}$ *(diag.)* | `14.7755` | `296.613` | `276.076` | `+101.5%` | `39.119` | `41.006` | $1.10\times 10^{129}$ | PASS |

**Why Model HP is REDUCED TO 6 NAMED PREMISES + $\pm 6\%$ SENSITIVITY (NOT derived):**
1. **Extreme amplification of $M_R$ uncertainty ($\partial (1/\alpha(0)) / \partial \log_{10} M_R \approx +32.0$ per dex!):** Shifting $\log_{10} M_R$ by just $+0.25\;\mathrm{dex}$ (the exact 2-loop $\to$ 3-loop NNLO shift `M1a` $\to$ `M1b` documented in `higgs-pair-scale.witness.json`) moves $1/\alpha_{\mathrm{EM}}(0)$ by **$+8.01$ (`+5.84%`)**, from `137.868` to `145.874`; shifting $\alpha_s$ by $-0.00025$ (`M1c`) shifts it by `$-4.07$` (`-2.97%`) to `133.800`. The `+0.61%` hit of `M1a` sits inside an irreducible $\sim \pm 6\%$ theoretical error bar (compared to CODATA's $1.5\times 10^{-10}$ relative precision).
2. **Six already-documented underived premises in [`higgs-pair-scale.md`](../../folio/quantum-observable-universe/content/standard-model/higgs-pair-scale.md):** `def:higgs-pair-scale` openly records that obtaining Model HP requires assuming (i) $SO(10)$ broken by a $\mathbf{210}$ multiplet, (ii) fine-tuning the light $H_L \oplus H_R$ pair to $M_R$ while decoupling the bidoublet $\Phi$ (breaking direct compatibility with `higgs-bidoublet-vacuum.md`!), (iii) full $\Lambda^\bullet V$, (iv) bosonic statistics, (v) dimension-5 fermion mass generation (since no bidoublet Yukawas exist), and (vi) exact gauge-threshold matching at $M_R$ and $M_U$.
3. **Diagnostic coincidence `M2a` ($\sqrt{M_Z M_{\mathrm{Pl}}}$):** While `M2a` (`10.5230`) lies astonishingly within $0.0018\;\mathrm{dex}$ of HP's exact 2-loop $M_R^* = 10.5248$ (giving `137.241`, `+0.150%`), **no QOU axiom equates $M_R$ to $\sqrt{M_Z M_{\mathrm{Pl}}}$**. Under the anti-fit discipline, this must be classified strictly as an unproved numerical coincidence unless a gravitational/seesaw axiom derives it independently.
4. **Still requires $\sin^2\theta_W(M_Z) = 0.23122$ as an input:** Eliminating $f_0$ consumes the empirical weak mixing angle; removing that input (Test 3B below) requires fixing $f_0$ independently.

### 3.2 Model DD `(1,1,1,0)` — Bidoublet + Doublet Pair (`left-right-one-coupling-comparison.md`)

| $M_R$ Candidate | 1L $1/\alpha(0)$ | **2L $1/\alpha(0)$** | **2L Error** | $\log_{10} M_U$ | Required 2L $f_0$ | $\tau_p$ (yr) | Super-K |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `M1a`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11795$) | `134.159` | `125.927` | `-8.107%` | `14.343` | `15.949` | $1.30\times 10^{29}$ | **EXCL** |
| `M1b`: HP $\lambda(M_R)=0$ (3L NNLO est) | `140.380` | `131.856` | `-3.780%` | `15.243` | `16.863` | $5.81\times 10^{32}$ | **EXCL** |
| `M1c`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11770$) | `130.988` | `122.912` | `-10.31%` | `13.885` | `15.485` | $1.80\times 10^{27}$ | **EXCL** |
| `M2a`: $\sqrt{M_Z M_{\mathrm{Pl}}}$ | `133.671` | `125.463` | `-8.445%` | `14.272` | `15.878` | $6.71\times 10^{28}$ | **EXCL** |
| `M2b`: $\sqrt{v_{\mathrm{EW}} M_{\mathrm{Pl}}}$ | `139.046` | `130.583` | `-4.709%` | `15.050` | `16.667` | $9.56\times 10^{31}$ | **EXCL** |
| `M2c`: $\sqrt{m_p M_{\mathrm{Pl}}}$ | `108.947` | `102.094` | `-25.50%` | `10.732` | `12.287` | $2.78\times 10^{14}$ | **EXCL** |
| `M3a`: Seesaw $m_\tau^2 / 0.05\;\mathrm{eV}$ | `140.573` | `132.039` | `-3.646%` | `15.271` | `16.891` | $7.54\times 10^{32}$ | **EXCL** |
| `M3b`: Seesaw $q_0 m_\tau^2 / 0.05\;\mathrm{eV}$ | `141.700` | `133.116` | `-2.861%` | `15.435` | `17.057` | $3.47\times 10^{33}$ | **EXCL** |
| `M3c`: Seesaw $m_t^2 / 0.05\;\mathrm{eV}$ | `239.498` | `227.683` | `+66.15%` | `29.885` | `31.678` | $7.55\times 10^{91}$ | PASS |

**Verdict for Model DD: NO-GO PROVED.** Because DD requires $\log_{10} M_R^* = 11.0172$ ($1.04\times 10^{11}\;\mathrm{GeV}$), **every** physical non-fitted candidate `M1a–M3b` lies below $10^{10.85}\;\mathrm{GeV}$, simultaneously undershooting $1/\alpha_{\mathrm{EM}}(0)$ by $-2.86\%$ to $-25.5\%$ AND violating Super-K proton decay by $7\times$ to $10^{20}\times$.

### 3.3 Model DT `(1,1,0,1)` — Bidoublet + Triplet Pair (Mohapatra–Senjanović)

| $M_R$ Candidate | 1L $1/\alpha(0)$ | **2L $1/\alpha(0)$** | **2L Error** | $\log_{10} M_U$ | Required 2L $f_0$ | $\tau_p$ (yr) | Super-K |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `M1a`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11795$) | `152.062` | `138.639` | `+1.170%` | `15.580` | `17.204` | $1.35\times 10^{34}$ | **EXCL** |
| `M1b`: HP $\lambda(M_R)=0$ (3L NNLO est) | `160.599` | `146.715` | `+7.063%` | `16.695` | `18.333` | $4.39\times 10^{38}$ | PASS |
| `M1c`: HP $\lambda(M_R)=0$ (2L, $\alpha_s=0.11770$) | `147.711` | `134.531` | `-1.828%` | `15.014` | `16.631` | $6.85\times 10^{31}$ | **EXCL** |
| `M2a`: $\sqrt{M_Z M_{\mathrm{Pl}}}$ | `151.392` | `138.006` | `+0.708%` | `15.493` | `17.116` | $5.97\times 10^{33}$ | **EXCL** |
| `M2b`: $\sqrt{v_{\mathrm{EW}} M_{\mathrm{Pl}}}$ | `158.768` | `144.982` | `+5.798%` | `16.455` | `18.091` | $4.71\times 10^{37}$ | PASS |
| `M2c`: $\sqrt{m_p M_{\mathrm{Pl}}}$ | `117.465` | `106.168` | `-22.53%` | `11.122` | `12.683` | $1.07\times 10^{16}$ | **EXCL** |
| `M3a`: Seesaw $m_\tau^2 / 0.05\;\mathrm{eV}$ | `160.863` | `146.966` | `+7.246%` | `16.729` | `18.368` | $6.05\times 10^{38}$ | PASS |
| `M3b`: Seesaw $q_0 m_\tau^2 / 0.05\;\mathrm{eV}$ | `162.410` | `148.432` | `+8.316%` | `16.932` | `18.573` | $3.99\times 10^{39}$ | PASS |
| `M3c`: Seesaw $m_t^2 / 0.05\;\mathrm{eV}$ | `296.613` | `277.441` | `+102.5%` | `34.856` | `36.702` | $7.74\times 10^{111}$ | PASS |

**Verdict for Model DT: NO-GO PROVED.** Every candidate within $2\%$ of $137.036$ (`M1a`, `M1c`, `M2a`) is **PROTON-DECAY EXCLUDED**; every candidate clearing Super-K overshoots by $+5.80\%$ to $+102.5\%$.

---

## 4. Part I + II (Test 3B) — Zero-Electroweak-Input Confrontation

Fixing ONLY $(\alpha_s(M_Z) = 0.11824,\, M_R,\, f_0^{\mathrm{half\text{-}tick}})$ (zero $\alpha_{\mathrm{EM}}$ and zero $\sin^2\theta_W$ input!), solving $1/\alpha_3(M_U) = \frac{8}{\pi} f_0^{\mathrm{half\text{-}tick}}$ for $M_U$, and running $\alpha_1, \alpha_2$ DOWN through $M_R$ to $M_Z$ and $q^2 = 0$ at closed-form 2-loop:

### 4.1 Half-Tick Candidate A: $f_0 = 2/\ln q_0 = 19.167972$ ($\alpha_U^{-1} = 48.8108$, $\log_{10} M_U \approx 17.52$, $\tau_p \approx 9.6\times 10^{41}\;\mathrm{yr}$)

| Model | $M_R$ Candidate | Predicted $1/\alpha_{\mathrm{EM}}(0)$ | Error vs `137.036` | Predicted $\sin^2\theta_W(M_Z)$ | Error vs `0.23122` |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **HP** | `M1a` (2L $\lambda=0$) | `143.016` | **`+4.364%`** | `0.23199` | `+0.333%` |
| **HP** | `M1b` (3L $\lambda=0$) | `143.656` | **`+4.831%`** | `0.23089` | `-0.143%` |
| **HP** | `M2a` ($\sqrt{M_Z M_{\mathrm{Pl}}}$) | `142.966` | **`+4.327%`** | `0.23208` | `+0.371%` |
| **HP** | `M3a` ($m_\tau$ seesaw) | `143.675` | **`+4.845%`** | `0.23086` | `-0.158%` |
| **DD** | `M1a` / `M1b` / `M2a` / `M3a` | `144.738`–`145.378` | **`+5.621%` to `+6.087%`** | `0.23422`–`0.23558` | `+1.30%` to `+1.89%` |
| **DT** | `M1a` / `M1b` / `M2a` / `M3a` | `152.112`–`152.459` | **`+11.00%` to `+11.25%`** | `0.23198`–`0.23317` | `+0.33%` to `+0.84%` |

### 4.2 Half-Tick Candidate B: $f_0 = 1/(\sqrt{q_0}-1) = 18.672295$ ($\alpha_U^{-1} = 47.5487$, $\log_{10} M_U \approx 17.03$, $\tau_p \approx 1.0\times 10^{40}\;\mathrm{yr}$)

| Model | $M_R$ Candidate | Predicted $1/\alpha_{\mathrm{EM}}(0)$ | Error vs `137.036` | Predicted $\sin^2\theta_W(M_Z)$ | Error vs `0.23122` |
| :--- | :--- | :---: | :---: | :---: | :---: |
| **HP** | `M1a` (2L $\lambda=0$) | `140.236` | **`+2.335%`** | `0.23158` | `+0.156%` |
| **HP** | `M1b` (3L $\lambda=0$) | `140.876` | **`+2.802%`** | `0.23046` | `-0.329%` |
| **HP** | `M2a` ($\sqrt{M_Z M_{\mathrm{Pl}}}$) | `140.186` | **`+2.299%`** | `0.23167` | `+0.195%` |
| **HP** | `M3a` ($m_\tau$ seesaw) | `140.896` | **`+2.817%`** | `0.23042` | `-0.344%` |
| **DD** | `M1a` / `M1b` / `M2a` / `M3a` | `141.836`–`142.475` | **`+3.503%` to `+3.969%`** | `0.23362`–`0.23501` | `+1.04%` to `+1.64%` |
| **DT** | `M1a` / `M1b` / `M2a` / `M3a` | `148.708`–`149.054` | **`+8.517%` to `+8.770%`** | `0.23151`–`0.23274` | `+0.13%` to `+0.66%` |

**Key quantitative lesson from Test 3B:** Even though HP + half-tick $f_0$ reproduces $\sin^2\theta_W(M_Z) = 0.23122$ to $0.14\%\text{–}0.37\%$ with zero electroweak input and clears Super-K by $10^5\times$, it **systematically overshoots $1/\alpha_{\mathrm{EM}}(0) = 137.036$ by $+2.30\%$ to $+4.85\%$** (HP), $+3.50\%$ to $+6.09\%$ (DD), and $+8.52\%$ to $+11.25\%$ (DT) — because $\alpha_U^{-1}(f_0) = \frac{8}{\pi} f_0 \in \{47.55, 48.81\}$ exceeds the exact 2-loop unification coupling $\alpha_U^{-1,*} \in \{46.11, 44.96, 43.24\}$ by $+1.44$ to $+5.57$, pushing $M_U$ upward by $+0.56$ to $+2.17\;\mathrm{dex}$ and raising $\frac{5}{3}\alpha_1^{-1} + \alpha_2^{-1}$ rigidly above $140$.

---

## 5. Part II (H1–H4) — Four Independent Axiomatic Obstructions on Half-Tick ($s^2 = q$) Spectral Measure

1. **H1 (`def:super-time` vs `2026-12-11-half-power-survey.md` — Class (c) boundary):**
   In QOU, $s = q^{1/2}$ genuinely appears in `def:super-time` ($T = q^{(D^2-1)/2} = s^{D^2-1}$, giving $q^{3/2} = s^3$ on spin-$\tfrac{1}{2}$ $V$) and in the ribbon framing / modular double. The owner-approved ruling in [`docs/audits/2026-12-11-half-power-survey.md`](2026-12-11-half-power-survey.md) explicitly classifies $q^{1/2}$ into three regimes and restricts it strictly to Class (c) (framing / spin-$\tfrac{1}{2}$ double cover / modular double), prohibiting arbitrary $q^{1/2}$ insertions in spectral measures or normalization conventions. No QOU axiom places $s = q^{1/2}$ onto the proper-time integration grid of the Chamseddine–Connes spectral action.

2. **H2 (EXACT SYMBOLIC WRONG-DIRECTION JACOBIAN PROOF FOR $D = \sqrt{\Delta}$):**
   One might hope that taking the Dirac square root $D = \sqrt{\Delta}$ halves the step size and multiplies the Poisson spectral moment by $2$. **Exact calculus proves the exact opposite sign!**
   Let $x = |D|/\Lambda$ and $u = x^2 = D^2/\Lambda^2$, so $du/u = 2\,dx/x$.
   - If the QOU Reeb clock has **unit tick** $\Delta(\ln x) = \ln q$ on the linear Dirac spectrum ($x_k = q^{-k}$), then in the heat-kernel variable $u = x^2$, the induced grid is $u_k = x_k^2 = q^{-2k}$ with step $\Delta(\ln u) = 2\ln q$. Its unweighted Poisson spectral sum produces
     $$f_0^{\mathrm{Dirac\text{-}tick}} = \frac{1}{\Delta(\ln u)}\,f_0^{\mathrm{cont}} = \frac{1}{2\ln q_0} = \mathbf{4.7919930}$$
     — a factor of **$1/2$ SMALLER** than the unit-tick value $9.5840$ (and $3.8\times$ smaller than $f_0^* = 18.109$, yielding $\alpha_U^{-1} = 12.20$, below the QCD Landau pole!).
   - Conversely, obtaining $f_0 = 2/\ln q_0 = 19.167972$ requires $\Delta(\ln u) = \frac{1}{2}\ln q$ (i.e., $u_k = q^{-k/2} = s^{-k}$, corresponding to a *quarter-tick* $x_k = q^{-k/4}$ on linear $D$!). Thus $D = \sqrt{\Delta}$ **falsifies**, rather than derives, the $2/\ln q_0$ factor.

3. **H3 (Measure-Normalization Obstruction):**
   Even if an auxiliary axiom postulated a proper-time grid $t_k = s^{-k} = q^{-k/2}$ with step $\Delta(\ln t) = \frac{1}{2}\ln q$, the Riemann approximation to the Laplace/Mellin spectral action $\int_0^\infty t\,\tilde{f}(t)\,\frac{dt}{t}$ is $\sum_k t_k \tilde{f}(t_k)\,\Delta(\ln t) \to f_0^{\mathrm{cont}} = 1$. Obtaining $f_0 = 2/\ln q_0 = 19.168$ requires **omitting the measure factor $\Delta(\ln t) = \frac{1}{2}\ln q$** — which is algebraically identical to multiplying the entire spectral action $\mathfrak{S}$ by the unforced constant $2/\ln q_0$.

4. **H4 (Quantitative Failure Even Under Both Unproved Assumptions):**
   As proved in Test 3B (§4), even granting *both* the 6 underived $SO(10)$/HP premises of `higgs-pair-scale.md` AND the unproved half-tick $f_0 \in \{18.672, 19.168\}$, the zero-electroweak-input prediction misses $1/\alpha_{\mathrm{EM}}(0) = 137.036$ by **$+2.30\%$ to $+4.85\%$** (HP), $+3.50\%$ to $+6.09\%$ (DD), and $+8.52\%$ to $+11.25\%$ (DT).

**Verdict for Part II: NO-GO PROVED.**

---

## 6. Master 3-Phase Summary & Recommended Next Actions

Across all three pre-registered research phases (`#22924` + this PR):

| Phase | Scope Tested | Verdict |
| :---: | :--- | :--- |
| **Phase 1** | Lead A (Photon jet $W$ / Frobenius Gram / Koszul bicomplex), Lead B (Electron braid $\sigma_0\sigma_1\sigma_0$ / $H_6(q)$ Hopf closure), Lead C (Discrete $D$ / $a_4$ / $f_0$), Lead D (Spin-1/2 loop bound / Yekutieli holonomy), Lead E (Structural audit of $q[9]_q[10]_q$) | **NO-GO PROVED** for Leads A, B, D, E; **REDUCED TO 1 EXACT GAP** for Lead C ($f_0$) and turn duration $\nu$ |
| **Phase 2** | Portal 1 (11 canonical $q_0$ spectral filters & Poisson sums), Portal 2 (12 geometric/topological $\nu$ rules), Portal 3 (1-Higgs SM $\alpha_s$ unification elimination of $f_0$), Portal 4 (WRT / CS / Rogers $\mathrm{Li}_2$ / Bloch $\mathrm{Li}_3$) | **NO-GO PROVED** for Portals 1, 2, 3 (1-Higgs SM misses by $-2.84\%$ at 2L, $f_0 = 16.07$), and 4; isolated LR $M_R$ + half-tick $s^2=q$ as lone BSM frontier |
| **Phase 3** | Part I (Non-fitted LR $M_R$ across Models HP, DD, DT + Super-K $\tau_p$), Part II (Half-tick $s^2=q$ spectral measure H1–H4 + zero-EW-input Test 3B) | **NO-GO PROVED** for DD, DT, and Part II ($s^2=q$ measure); **REDUCED TO 6 NAMED PREMISES + $\pm 6\%$ SENSITIVITY** for HP (`def:higgs-pair-scale`) |

**Concrete Next Steps (held cleanly outside this PR):**
1. **Lean 4 formalization of the four exact algebraic no-go theorems** (once a host Lean build slot opens):
   - `SpinOneEmBetaNoGo`: exact $b_{\mathrm{EM}}^{(1)} = \frac{4}{3}N_g\sum Q^2 - \frac{11}{3} C_2(U(1))$ vs spin-1/2 screening ceiling;
   - `TwoStrandKoszulTorsionZero`: vanishing of the braided curvature/Koszul torsion on 2-strand photon jet;
   - `PhotonCurvatureGram`: exact signature $(2,1)$ & $q \to 1$ degeneracy of Frobenius/Markov Gram on $W = \mathrm{span}\{s_0, s_1, V\}$;
   - `ElectronVertexCollapse`: exact $H_3(q)$ / $H_6(q)$ collapse of the braided double-crossing Hopf exchange on $\sigma_0\sigma_1\sigma_0$.
2. **Taxonomy decision for the owner (not touched in this PR):** Because all 13 axiom-based derivation routes across Phases 1–3 either hit proved no-go theorems or reduce to unproved external premises, the corpus's classification of $\alpha_{\mathrm{EM}}$ (whether it remains a **4th input / bare spectral moment $f_0$** alongside CAL-1/2/3, or whether QOU adds a new axiom fixing $f_0$ / $M_R$ / $v$) is ready for an explicit owner ruling before any edit to `def:standard-model`, `sm-axioms-account.md`, or `ACCURACY.md`.
