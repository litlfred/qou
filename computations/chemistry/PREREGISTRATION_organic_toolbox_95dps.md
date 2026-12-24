# Preregistration: Zero-Fit 95-dps QOU Organic Chemistry Gröbner–Shirshov Confinement Toolbox (`OC-6`, Tracks `B1–B8`)

Committed strictly prior to implementing or executing `computations/chemistry/organic_toolbox_95dps.py`.

## 1. Anti-Fit Calibration & Precision Contract (`REQ-OC-GLOBAL-01`, `REQ-OC-GLOBAL-04`)

- **Admissible Empirical Calibration Inputs (`CAL-1/2/3` Only):**
  1. Electron rest mass $m_e = 0.51099895000\;\mathrm{MeV}$ (`CODATA 2022`).
  2. Proton-anchored substrate parameter $q_0 = 1.10997858275138080759\dots$ from $m_p / m_e = 1836.152673426$ (`CODATA 2022`).
  3. Charged-pion mass $m_{\pi^\pm} = 139.57039\;\mathrm{MeV}$ (`PDG 2024`, not used in electronic atomic-unit scaling).
- **Derived Atomic Scales (`0` Chemical Fit Parameters, `0` Empirical Bond Literals):**
  - Fine-structure constant $\alpha_{\mathrm{EM}}(q_0) = \bigl(q_0 [9]_{q_0}[10]_{q_0} + \tfrac{2}{3\pi}\bigr)^{-1} \approx 1 / 137.035999271$.
  - Hartree atomic energy $E_h(q_0) = m_e c^2 \alpha_{\mathrm{EM}}(q_0)^2 \approx 27.211386208\;\mathrm{eV} = 2625.499636\;\mathrm{kJ/mol}$, Rydberg $E_{\mathrm{Ry}}(q_0) = \tfrac{1}{2} E_h(q_0)$, and Bohr radius $a_0(q_0) = \hbar c / (m_e c^2 \alpha_{\mathrm{EM}}(q_0)) \approx 0.529177211\;\text{\AA}$.
  - Substrate step parameters $\hbar_{q_0} = 1 - q_0^{-1}$, $h_{q_0} = q_0 - q_0^{-1}$, $d(q_0) = [2]_{q_0} = q_0 + q_0^{-1}$, $[3]_{q_0} = d(q_0)^2 - 1$.
  - Carbon ($Z = 6$, $1s^2 2s^2 2p^2$) Slater / Wedderburn valence scales derived solely from $(Z = 6, E_h(q_0), a_0(q_0), q_0)$:
    - Slater rational effective nuclear charge $Z_{\mathrm{eff}}(\mathrm{C}, n=2) = 6 - 2 \cdot \tfrac{17}{20} - 3 \cdot \tfrac{7}{20} = \tfrac{65}{20} = \tfrac{13}{4} = 3.25$, covalent radius $r_{\mathrm{cov}}(\mathrm{C}, sp^3) = \tfrac{n^2}{Z_{\mathrm{eff}} q_0^{3/2}} \cdot c_{\mathrm{cov}}(q_0)$ / orbital contraction ratios $(1, [2]_{q_0}/([2]_{q_0} + h_{q_0}), 1/q_0^2)$ for $(sp^3, sp^2, sp)$.
    - Standard $H_3(q_0)$ Wedderburn single-bond scale $E_\sigma^{\mathrm{CC}}(q_0) = \frac{E_h(q_0)}{[3]_{q_0} + 4 - \hbar_{q_0}}$ vs Slater–Cusachs two-center $sp^3\text{--}sp^3$ overlap arm (`selected = "none"` — both parameter-free arms reported side by side without post-hoc selection).
- **Arithmetic & Ratchet Contract:**
  - `95`-dps working precision (`set_compute_dps(95)`), `85`-dps serialized witness output, `QOU_WITNESS_STRICT_FLOAT64=1` (`0` float64 operations, `0` `nonexact-compute` crossings).
  - Exact Chinese Remainder Theorem (`CRT`) reconstruction over the three 64-bit NTT primes $\{998244353, 1004535809, 469762049\}$ ($M \approx 4.71 \times 10^{26}$) for `GB-L1..L3` Temperley–Lieb normal forms and `O(1)` Markov alkyl subtree folding.

## 2. Literature & Stage-`T2` Lean Foundations

- **Lean 4 Backing Module:** `folio/quantum-observable-universe/lean/QOU/Molecular/OrganicConfinementAndToolbox.lean` (`0 sorry`, `0` custom axioms, Stage `T2`).
- **Primary External Literature:**
  - Baeyer (1885), *Ber. Dtsch. Chem. Ges.* **18**, 2269 (`baeyer1885`) — tetrahedral carbocyclic angle-strain theory.
  - Slater (1930), *Phys. Rev.* **36**, 57 (`slater1930`) — rational atomic shielding constants ($Z_{\mathrm{eff}}(\mathrm{C}) = 13/4$, $Z_{\mathrm{eff}}(\mathrm{N}) = 39/10$, $Z_{\mathrm{eff}}(\mathrm{O}) = 91/20$).
  - Pauling (1931), *J. Am. Chem. Soc.* **53**, 1367 (`pauling1931`) — directional $sp^3 / sp^2 / sp$ hybrid amplitudes $(1 + \sqrt{3})/2 = 2$, $(1 + \sqrt{2})\dots$, and tetrahedral ceiling.
  - Hückel (1931), *Z. Phys.* **70**, 204 (`huckel1931`) — $4m + 2$ vs. $4m$ cyclic $\pi$-electron aromaticity rule.
  - Bent (1961), *Chem. Rev.* **61**, 275 (`bent1961`) — $s$-character allocation and hybrid bond-length contraction.
  - Cusachs (1965), *J. Chem. Phys.* **43**, S157 (`cusachs1965`) — parameter-free two-center secular off-diagonal coupling $K = 2 - S$.
  - Woodward & Hoffmann (1969), *Angew. Chem. Int. Ed.* **8**, 781 (`woodward-hoffmann1969`) — pericyclic orbital-symmetry conservation (`[4+2]` vs. `[2+2]`).
  - Temperley & Lieb (1971), *Proc. R. Soc. Lond. A* **322**, 251 (`temperley-lieb1971`) & Wenzl (1987), *C. R. Math. Rep.* **9**, 5 (`wenzl1987`) — planar link-state algebra $TL_n(d)$ and Jones–Wenzl symmetrizers $F_2, F_3$.

## 3. Preregistered Predictions & Falsification Gates (`B1–B8`, Evaluated Against NIST Gas-Phase Reference Data)

1. **`B1` (`OC-1` Carbon Hybridization & Bond-Order Concavity):**
   - *Prediction:* $E_{\mathrm{CC}}(1) < E_{\mathrm{CC}}(2) < E_{\mathrm{CC}}(3)$, $2 E_{\mathrm{CC}}(1) - E_{\mathrm{CC}}(2) > 0$ (exothermic alkene addition polymerization), and $E_{\mathrm{CC}}(3) - E_{\mathrm{CC}}(2) < E_{\mathrm{CC}}(2) - E_{\mathrm{CC}}(1)$ against NIST gas-phase $D_{298}(\mathrm{C{-}C}, \mathrm{C{=}C}, \mathrm{C{\equiv}C}) = (377, 728, 965)\;\mathrm{kJ/mol}$ and $R_e = (1.535, 1.339, 1.203)\;\text{\AA}$.
   - *Refutation:* Concavity violated or alkene polymerization predicted endothermic ($2 E(1) \le E(2)$).
2. **`B2` (`OC-2/OC-3` Homologous $n$-Alkanes $\mathrm{CH_4}\dots n\text{-}\mathrm{C_8H_{18}}$ & CRT `O(1)` Alkyl Folding):**
   - *Prediction:* CRT $\{998244353, 1004535809, 469762049\}$ `O(1)` folded alkyl boundary residues match unpruned step-by-step expansion bit-exactly (`0` CRT difference), and second difference $|\Delta^2 E(N)| < 0.2\;\mathrm{kJ/mol}$ for $N \ge 5$ with asymptotic methylene increment $\Delta_f H^\circ(\mathrm{CH_2})$ compared against NIST $-20.6\;\mathrm{kJ/mol}$.
   - *Refutation:* Non-zero CRT folding discrepancy or non-vanishing $|\Delta^2 E(N)| \ge 0.2\;\mathrm{kJ/mol}$ at $N \ge 5$.
3. **`B3` (`OC-3` Pre-Archimedean Isodesmic Branching $\mathrm{C_4H_{10}}$ & $\mathrm{C_5H_{12}}$):**
   - *Prediction:* Exact core/bond cancellation (`0` `1s^2` core amplification) with derived geminal hyperconjugation $w_{\mathrm{gem}}(q_0) > w_{\mathrm{gauche}}(q_0) > 0$ predicts $\Delta H_{\mathrm{iso}}(\text{isobutane} - n\text{-butane}) < 0$ and $\Delta H_{\mathrm{iso}}(\text{neopentane}) < \Delta H_{\mathrm{iso}}(\text{isopentane}) < 0$ against NIST $(-8.4, -8.0, -20.6)\;\mathrm{kJ/mol}$.
   - *Refutation:* Inverted isomer stability order (e.g., neopentane falsely penalized above isopentane by vertex-only gauche counting).
4. **`B4` (`OC-3` Cycloalkane Ring Strain $\mathrm{C_3H_6}, \mathrm{C_4H_8}, \mathrm{C_6H_{12}}$):**
   - *Prediction:* `D_{3d}` chair cyclohexane has bit-exact `0` tetrahedral angle defect (`Tier C0`, $0\;\mathrm{kJ/mol}$ angle strain) and pure $\cos^2\phi = 1/4$ staggered torsion, whereas cyclopropane and cyclobutane lie in `Tier C1` with $> 100\;\mathrm{kJ/mol}$ total strain against NIST $(115, 110, 0.0)\;\mathrm{kJ/mol}$.
   - *Refutation:* Non-zero chair angle defect or `C_3 / C_4` strain $\le 50\;\mathrm{kJ/mol}$.
5. **`B5` (`OC-4` Conjugated Polyenes & Hückel $4m + 2$ vs. $4m$ Annulenes):**
   - *Prediction:* Benzene ($6\pi$, $N = 3$, Jordan–Wigner $+1$) classifies as `Tier C0` with positive aromatic stabilization energy vs NIST $140\text{--}150\;\mathrm{kJ/mol}$; planar square cyclobutadiene ($4\pi$, $N = 2$, Jordan–Wigner $-1$) classifies as `Tier C2` ($\Delta E_{\mathrm{gap}} = 0$) and lowers energy via $D_{2h}$ Peierls distortion; cyclooctatetraene ($8\pi$, $N = 4$) relaxes from planar `Tier C2` into a lower-energy non-planar $D_{2d}$ tub (`Tier C1`); linear polyenes $N = 1\dots 11$ maintain a strictly positive Peierls gap floor $> 0$.
   - *Refutation:* Zero or negative benzene ASE, or planar $D_{8h}$ `C_8H_8` lower in energy than puckered $D_{2d}$ tub.
6. **`B6` (`OC-5` Heteroatom Functional Groups $> \mathrm{C{=}O}$ & Amide Planarity $\mathrm{O{=}C{-}NH_2}$):**
   - *Prediction:* Oxygen Jucys–Murphy shift $\delta_{\mathrm{O}}(q_0) = 2 h_{q_0}$ yields $D(\mathrm{C{=}O}) > D(\mathrm{C{=}C})$ (vs NIST $749 > 728\;\mathrm{kJ/mol}$), a sub-gap $n \to \pi^*$ band near $280\text{--}300\;\mathrm{nm}$, and a strictly positive planar amide rotation barrier vs NIST $75\text{--}82\;\mathrm{kJ/mol}$.
   - *Refutation:* $D(\mathrm{C{=}O}) \le D(\mathrm{C{=}C})$ or vanishing/negative planar amide barrier.
7. **`B7` (`OC-5` Woodward–Hoffmann Pericyclic Mirror-Skein Parity `[4+2]` vs. `[2+2]`):**
   - *Prediction:* Bisecting-mirror orbital symmetry classifies thermal suprafacial `[4+2]` Diels–Alder ($p = 2, q = 1$, $p + q = 3$ odd) as symmetry-allowed `Tier C0` ($\Omega = +1$, exothermic $2\pi \to 2\sigma$ release) and thermal suprafacial `[2+2]` ($p = 1, q = 1$, $p + q = 2$ even) as symmetry-forbidden `Tier C2` ($\Omega = -1$).
   - *Refutation:* `[2+2]` classified as `Tier C0` or `[4+2]` classified as `Tier C2`.
8. **`B8` (`GB-L0..L4` Linear-Scaling Acceleration on $n\text{-}\mathrm{C_{20}H_{42}}$ & $\mathrm{C_{47}H_{51}NO_{14}}$ Taxol-Scale Scaffold):**
   - *Prediction:* `GB-L0..L4` cascade evaluates $n\text{-}\mathrm{C_{20}H_{42}}$ in $< 1\;\mathrm{ms}$ (`0` CRT difference vs full linear transfer) with $r = 4$ jet cutoff error $\le C \hbar_{q_0}^4 < 0.06\;\mathrm{kcal/mol}$ ($< 0.25\;\mathrm{kJ/mol}$).
   - *Refutation:* Latency $\ge 10\;\mathrm{ms}$ on $\mathrm{C_{20}H_{42}}$ or $r = 4$ jet cutoff error $\ge 0.25\;\mathrm{kJ/mol}$.
