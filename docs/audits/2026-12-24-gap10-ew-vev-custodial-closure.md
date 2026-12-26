# Gap #10 — Custodial $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ Resolution of the Electroweak VEV ($+8.92\,\sigma$) Loop Sign & Global Cubic Uniqueness (2026-12-24)

**Status:** Pure `[CommRing R]` / `[IsStrictOrderedRing R]` Lean theorem module + 85-dps certified `flint.arb` & SymPy witness. **Zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`). Production constant `ewLoopSign := 1` on `main` is **not** silently flipped here (respecting owner ruling 2026-12-19 12:16Z); instead, this audit and Lean module formally discharge the exact two algebraic obstructions that caused the 2026-12-19 switch from $\sigma = -1$ (`-29.22 ppb`, `-0.114 σ`) to $\sigma = +1$ (`+2294.15 ppb`, `+8.92 σ`), formalizing Fallback #1 (`VevLoopOverCustodialRDoublet`) of [`docs/audits/2026-12-19-vev-loop-sign-plus.md`](2026-12-19-vev-loop-sign-plus.md).

---

## 1. Origin of the $+8.92\,\sigma$ ($+2294.15\;\mathrm{ppb}$) Discrepancy

At the proton-pinned substrate parameter $q_0$ (`q_at(105)`), the Bring–Schwinger electroweak VEV fixed point is
$$
  N_v \;=\; \frac{1}{\alpha_v} \;=\; \underbrace{q_0 \frac{[2]_{q_0}}{2}[4]_{q_0}[6]_{q_0}[8]_{q_0} + \frac{1}{\pi}}_{T_{\mathrm{EW}}(q_0)} \;+\; \sigma\,\alpha_v\,H(q_0)\bigl(1 - h_0^2 \alpha_v\bigr),
  \qquad H(q_0) = \frac{[2]_{q_0}}{8\pi}, \qquad h_0 = q_0 - q_0^{-1}.
$$

Evaluated in 100-dps rigorous `flint.arb` ball arithmetic (serialized at 85 dps, zero float64, zero fitted parameters; comparison against PDG 2024 $G_F = 1.1663787(6)\times 10^{-5}\;\mathrm{GeV}^{-2}$, i.e. $v_{\mathrm{exp}} = 246.21965079(63)\;\mathrm{GeV}$, $1\sigma_{\mathrm{exp}} = \pm 257.21\;\mathrm{ppb}$):

| Branch | $\sigma$ | $N_v = v/m_p$ | $v_{\mathrm{weak}}$ (GeV) | Residual (ppb) | Tension ($\sigma_{\mathrm{exp}}$) | $G_F$ Residual (ppb) | $y_e$ Residual (ppb) | Cubic Roots on $(0, \infty)$ |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| Active (`main`, 2026-12-19 ruling) | $+1$ | `262.418778554387` | `246.220215660` | **`+2294.15`** | **`+8.920 σ`** | `-4588.29` | `-2294.15` | **2 positive roots** (spurious $\alpha_2 \approx 285.61$) |
| Tree + zero-mode only | $0$ | `262.418473706851` | `246.219929630` | `+1132.47` | `+4.403 σ` | `-2264.94` | `-1132.47` | 1 root (linear) |
| **Custodial $\mathrm{SU}(2)_R$ closure** | **$-1$** | **`262.418168858606`** | **`246.219643599`** | **`-29.22`** | **`-0.114 σ`** | **`+58.44`** | **`+29.22`** | **Globally unique on all of $\mathbb{R}$** ($3cT - H > 0$) |

Key quantitative takeaways:
1. The tree + zero-mode baseline sits at $+1132.47\;\mathrm{ppb}$ ($+4.40\,\sigma$) above $v_{\mathrm{exp}}/m_p$, while the one-loop Schwinger/Habiro amplitude is $\alpha_v H(1 - h_0^2\alpha_v) = 1161.69\;\mathrm{ppb}$ ($4.52\,\sigma$).
2. The exact `[CommRing R]` identity `ewCubic_sign_flip_difference_identity` shows that flipping $\sigma: +1 \to -1$ shifts $N_v$ by $-H\bigl((\alpha_+ + \alpha_-) - c(\alpha_+^2 + \alpha_-^2)\bigr) = -0.0006096958$ (`-2323.37 ppb`), collapsing the discrepancy by **`78.51×`** from `+2294.15 ppb` (`+8.92 σ`) down to **`-29.22 ppb` (`-0.114 σ`)** — **8.8× inside** the experimental $1\sigma$ uncertainty ($\pm 257.21\;\mathrm{ppb}$) — and simultaneously restoring the electron Yukawa $y_e$ from `-2294 ppb` to `+29.22 ppb`.
3. The two-loop contraction term $c\alpha_v^2 H$ is only $0.194\;\mathrm{ppb}$ ($7.5\times 10^{-4}\,\sigma$), and the midpoint average $\tfrac{1}{2}(N_+ + N_-) - T_{\mathrm{EW}}$ is $-3.54\times 10^{-10}$ (`-1.35 ppt`), confirming that the $+8.92\,\sigma$ gap is **100% caused by the loop-sign obstruction** rather than missing higher-loop terms.

---

## 2. Literature Foundation: Why the Two 2026-12-19 Obstructions Were Artifacts of Omitting Custodial $\mathrm{SU}(2)_R$

Two algebraic no-go theorems on `main` blocked $\sigma = -1$ on 2026-12-19:
- **Obstruction 1 (`VevDoubletLoopClosure.eps_closure_hypercharge`):** Closing a doublet loop through the axiom-5 volume form $\varepsilon : V \otimes V \to R$ (`loopEps = -[2]_q`) violates hypercharge invariance if $U(1)_Y$ acts by a uniform scalar $u \cdot \mathrm{id}_V$ ($u^2 = 1$).
- **Obstruction 2 (`VevPivotalTwist.higgs_twist_eq_quark_cube`):** Moving the sign into a monoidal pivotal twist $c \in \mathrm{Aut}_\otimes(\mathrm{id}) \cong Z(G_{\mathrm{SM}})$ (Bartlett, arXiv:1502.02882 §5.2) forces $c_H = c_Q^3$ when $H$ is modelled inside $Q_L^{\otimes 3}$, so keeping the N13 quark-strand Markov trace $c_Q = +1$ forces $c_H = +1$.

In Standard Model electroweak physics, however, the Higgs sector possesses an exact global **custodial symmetry** $G_{\mathrm{cust}} = \mathrm{SU}(2)_L \times \mathrm{SU}(2)_R$ broken spontaneously to the diagonal $\mathrm{SU}(2)_V$ (protecting $\rho = m_W^2 / (m_Z^2 \cos^2\theta_W) = 1$ at tree level):
- **Sikivie, Susskind, Voloshin & Zakharov (1980)**, *Nucl. Phys. B* **173**, 189 (*Isospin breaking in technicolor models*): the Higgs doublet is rewritten as the $(2_L, 2_R)$ bidoublet $\Phi = (\tilde{H}, H)$ with $\langle \Phi \rangle = \frac{v}{\sqrt{2}} \mathbf{1}_2$, breaking $\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \to \mathrm{SU}(2)_V$ with Goldstone coset $S^3$.
- **Pati & Salam (1974)**, *Phys. Rev. D* **10**, 275; **Mohapatra & Pati (1975)**, *Phys. Rev. D* **11**, 566; **Marshak & Mohapatra (1980)**, *Phys. Lett. B* **91**, 222: hypercharge is $Y = T_3^R + \tfrac{1}{2}(B - L)$. Because $\Phi$ has $B - L = 0$, $U(1)_Y$ acts on the custodial doublet $V_R$ via the **traceless Cartan generator** $T_3^R = \mathrm{diag}(+1/2, -1/2)$, i.e. $\mathrm{diag}(u, u^{-1}) \in \mathrm{SL}_2$, NOT as a uniform scalar $u \cdot \mathrm{id}$.
- **Furey & Hughes (2022)**, arXiv:2210.10126 §3 eq. (19) (already in `folio/references/furey-hughes2022.json`): the single SM Higgs doublet in $\mathbb{H}$ transforms as a $(2_L, 2_R, 1_c)$ bidoublet under $\mathfrak{su}(2)_L \oplus \mathfrak{su}(2)_R$.
- **Peskin & Takeuchi (1992)**, *Phys. Rev. D* **46**, 381; **PDG 2024 Electroweak Review** (*Phys. Rev. D* **110**, 030001): custodial symmetry protects $v = (\sqrt{2} G_F)^{-1/2}$ and $\rho = 1$, with breaking controlled strictly by $y_t \neq y_b$ and $g'$.

---

## 3. Lean 4 Formalization (`QOU.StandardModel.ElectroweakVevCustodialClosure`)

Pure Stage T2 over `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ/ℂ/ℚ`):

1. **Obstruction 1 Discharged (`epsBilinear_cartan_hypercharge_invariant`, `custodial_em_dichotomy`):**
   On $V_R$, $Y = T_3^R$ acts as `cartanHypercharge u ui = diag(u, ui)` ($u \cdot u_i = 1$). The $q$-antisymmetric $\varepsilon_R$ bilinear form $B_\varepsilon(v, w) = -q v_0 w_1 + v_1 w_0$ satisfies $B_\varepsilon(D_Y v, D_Y w) = (u u_i) B_\varepsilon(v, w) = B_\varepsilon(v, w)$ identically for **every** unit $u$. Its closed loop is `loopEps q qi = -(q + qi) = -[2]_q`, giving $\sigma_{\mathrm{vev}} = -1$. Meanwhile, an electrically charged EM loop transforms by a uniform scalar $u_Q \cdot \mathrm{id}$ ($u_Q^2 - 1$ cancellable), forcing $B_{\mathrm{EM}} = 0$ and leaving only the pivotal `ev` closure $+[2]_q$ ($\sigma_{\mathrm{EM}} = +1$).
2. **Obstruction 2 Discharged (`custodial_bidoublet_from_yukawa_bilinear`, `custodial_yukawa_invariant`, `baryon_number_obstruction_for_Q3`, `custodial_right_parity_separates_higgs_and_quark`, `custodial_coset_involution_unique`):**
   `Q_L^{⊗3}` carries $B - L = 3 b_Q \neq 0$ (baryonic), whereas the Yukawa-coupled Higgs bidoublet $\Phi \subset \bar{Q}_L \otimes Q_R$ carries $B - L = 0$. Under any central element $(a_L, a_R, \omega, t) \in Z(\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R \times \mathrm{SU}(3)_c \times \mathrm{U}(1)_{B-L})$, $\omega$ and $t$ cancel identically in $\bar{Q}_L \otimes Q_R$, giving $c_\Phi = a_L a_R$. The unique Goldstone-coset parity $(a_L, a_R, \omega, t) = (1, -1, 1, 1) \in Z(\mathrm{SU}(2)_L \times \mathrm{SU}(2)_R)/Z(\mathrm{SU}(2)_V)$ preserves $c_{V_L} = 1$ (N13 Markov trace $+[2]_q$), $c_{Q_L} = 1$, $c_{\Lambda^3 Q_L} = 1$, and Yukawa $\bar{Q}_L \Phi Q_R = 1$, while setting $c_{V_R} = c_\Phi = -1$ ($\sigma_{\mathrm{vev}} = -1$).
3. **Global Cubic Uniqueness Dichotomy (`ewCubic_minus_secant_sos`, `ewCubic_minus_strictMono_global`, `ewCubic_minus_unique_root_global`, `ewCubic_plus_spurious_sign_change`):**
   Via the exact division-free sum-of-squares identity
   $$
     12 c H \bigl(c H(\beta^2 + \alpha\beta + \alpha^2) - H(\beta + \alpha) + T\bigr) \;=\; \bigl(3 c H(\beta + \alpha) - 2 H\bigr)^2 + 3 c^2 H^2 (\beta - \alpha)^2 + 4 H(3 c T - H),
   $$
   the custodial $\sigma = -1$ cubic is **globally strictly monotone on all of $R$** whenever $c > 0, H > 0, 3 c T > H$ (at $q_0$: $3 c T - H = 34.3279 > 0$), so it has a **unique real root and zero spurious roots**. By contrast, $\sigma = +1$ unconditionally undergoes a second sign reversal (`ewCubic_plus_spurious_sign_change`), producing the unphysical root $\alpha_2 \approx 285.614$.
4. **Named Custodial Fallback (`VevLoopOverCustodialRDoublet`, `custodial_vev_discharges_signs`):**
   Formalizes the fallback class of `2026-12-19-vev-loop-sign-plus.md` (`§3b-cond`, zero global instances) and proves it discharges $\sigma_{\mathrm{vev}} = -1 \wedge \sigma_{\mathrm{EM}} = +1 \wedge a_L = 1 \wedge a_R = -1$ with zero tension against hypercharge or N13.

---

## 4. Verification & Reproducibility

- **Lean compile:** `scripts/lean-direct-cone.sh QOU.StandardModel.ElectroweakVevCustodialClosure` (0 errors, 0 warnings, 0 `sorry`).
- **85-dps certified witness:** `python3 -u computations/standard_model/electroweak_vev_custodial_closure_probe.py` → `computations/standard_model/electroweak-vev-custodial-closure.witness.json` (17/17 assertions `allPassed: true`, `python-flint` `arb` 100-dps compute / 85-dps output + SymPy exact 0 defects).
- **Owner decision gate:** Ready for owner review to reinstate `ewLoopSign := -1` under `VevLoopOverCustodialRDoublet` (collapsing Gap #10 from `+8.92 σ` to `-0.114 σ`, `78.5×` improvement).
