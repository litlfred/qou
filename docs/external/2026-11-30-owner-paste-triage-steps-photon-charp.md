# Owner paste, 2026-11-30 evening: claim register

The owner pasted a long external-assistant transcript. It covers:
- step conventions Δ±, Δ₂, h; E₀ and CAL-2;
- the ambient aether and Alexandrov topology;
- splay after a spectral transform;
- divided-power cos/sin/arctan; the triple product;
- the photon Cartan split in End(V_[2,1]);
- characteristic-p reduction; unital Gröbner bases;
- hydrogen visualisation; the braid-closure curves and the dartboard; Seifert surfaces and the sub-Planck tower.

The paste is DATA. The owner's own instructions in it are recorded in `docs/coordination/owner-rulings.md` (2026-11-30 rows, ~19:10Z). Statuses below:
- **verified-here** = checked by the lead;
- **assigned** = given to a sibling;
- **bean** = recorded for later;
- **refuted / corrected** = the paste is wrong.

| # | Paste claim | Status | Note |
|---|---|---|---|
| P1 | F11/F8 tables "used E₀ = 0.78233 MeV, the measured Q_β, instead of E₀ = 4.2275 MeV"; the MeV bindings are ×5.4 too small | **corrected** | The binding multiplier IS Q_β(n), the documented CAL-2 proxy (`computations/binding_canonical.py` l.240–262: "B = Q_β(n)·Δtr … NOT the canonical energy scale E₀ = m_e/(q₀(q₀−1)) ≈ 4.186 MeV … earlier revisions misnamed this parameter E₀"). So the MeV numbers follow the corpus convention and are not ×5.4 wrong. Only the LABEL "E₀" in today's F11/F10h briefs and audits is wrong: it should read Q_β(n). Fix the labels (F9). |
| P2 | E₀,bare = m_e/(q₀(q₀−1)) = m_e·Δ₋/Δ₊² (ℏ_q·c_q²), not bar-invariant (bar ↦ −q³·) | **verified-here** (algebra) | Δ₋/Δ₊² = ((q−1)/q)/(q−1)² = 1/(q(q−1)). It matches the corpus E₀ formula (binding_canonical docstring). The bar-variance is a true algebraic fact. Whether it matters physically is an open question; there is no evidence yet that it explains any dashboard gap. |
| P3 | Δ₊ − Δ₋ = Δ₊Δ₋ over any commutative ring (so 1/Δ₋ − 1/Δ₊ = 1, t_P − c_q = 1) | **verified-here** | (q−1) − (1−q⁻¹) = q + q⁻¹ − 2 = (q−1)(1−q⁻¹). Trivial identity; candidate for QStep (U1). |
| P4 | 1/(1 − ℏ_q²) (the ruled tower factor, #10309) is not an element of QouUniversalInput R | **verified-here** | 1 − ℏ_q² = (2q−1)/q². At (ℤ/7, q = 4): q, q−1 = 3 and q²+1 = 3 are units, but 2q−1 ≡ 0. So the factor needs (2q−1)⁻¹, outside the base ring. It is a fact about the ring layer, not a refutation of the factor at real q. Bean. |
| P5 | 1/[k+1] normalisations are not in QouUniversalInput R; τ(P_k) = [k+1]/[2]^k is | **verified-here** | At (ℤ/13, q = 4), [3]_q ≡ 0 while q, q−1, q²+1 are units. [2] = q⁻¹(q²+1) is a unit. This bears directly on F11b's J̃_k = J_k/[k+1] and F10e/h's Markov state J_k/[k+1]ⁿ (both divide by [k+1]) and supports τ(P_k) for the colour measure (Q6). Relayed to F10. |
| P6 | Photon γ = 1 + φ₀σ₁ + φ₁σ₂ + φ₀₁σ₁σ₂⁻¹ splits over 𝔨 ⊕ 𝔭 in End(V_[2,1]); c₊(V)c₋(V) = −[3]/[2]² = −τ_D(P₊) = κ₄ | **assigned (F9)**, with caveats | (i) Off-diagonal entries are basis-dependent; only conjugation-invariant combinations are physical. (ii) The 𝔨/𝔭 split depends on the chosen involution (the GT flag). (iii) Check the identification with κ₄ = −τ(P₊) against the corpus convention. (iv) "a big dent in the eightfold way" is the owner's aim; the paper states only what Lean proves. |
| P7 | Weight-3 Jackson step h·Li₂,q(±q⁻¹) vs α_EM Form C's ∫_{q⁻²}^1 Li₂(t)dt/t | **paste's own check: not equal** (O(h²), ~1.8%) | The paste itself concludes that Form C is the continuum integral, not one Jackson step. No action. Bean note only. |
| P8 | Jacobi triple product "still a named hypothesis"; provable from F13's finite Rothe | **bean** | F10f T1 checked it numerically (1e-66). Find the Lean status before assigning. |
| P9 | Unital Gröbner (math/0409565 + HeckeGS.lean) gives general-n E_k / Markov trace (bean qou-iri6) without representation theory | **bean** (comment on qou-iri6) | Plausible route. Not checked. |
| P10 | Characteristic-p arithmetic gate ("mod-p reduction") as a zero-cost filter for denominators | **bean** | P4/P5 are instances. A small decide-based Lean module of countermodels is cheap. |
| P11 | Δ-step variance (retarded Δ₋, advanced Δ₊, wave Δ₂, spatial h); categorical Legendre; Alexandrov topology / AmbientAether | **bean** (U1–U3 thread) | Large architectural claims. Not checked here. The Lean snippets in the paste are untested. |
| P12 | Splay after spectral transform (formal-group splay u = E⁻¹(J̃_k); Zelevinsky character splay [2,1]⋆[2,1] → [4,2] ⊕ [3,3]) | **bean** | Testable probes, no fitting. Defer. |
| P13 | Hydrogen visualisation paradigms (Podleś shells, A₃ network, braid ribbons, log-Jackson radial, phase portrait) | **bean** (owner: "Bean up … for simulators later, do not do") | Bean only. |
| P14 | Braid-closure curves R_c(t): solid-torus rotor formula, cycle decomposition of π_W, period lcm; dartboard requirements R1–R4; Seifert surfaces Σ_W(t, ξ) | **assigned (F7)** | Owner: "I do want you to work on a simulation for this one for any given braid word … formalize it and put it into the paper" and "Critically review … make sure all the results are lean proved". |
| P15 | χ(Σ_W) = n − L, genus 4 for 11-crossing nucleons "matching Bring's genus 4" | **flag** | For Seifert's algorithm on a closed n-braid, χ = n − L. For C components, g = (L − n − C + 2)/2: L = 11, n = 3, C = 2 gives g = 4. But "matching Bring" is numerology until derived. F7 checks it. |

## Addendum (~21:58Z): sub-Planck tunnel, LQG and gravity paste

This was a second paste with no instruction of the owner's own, so it is register only, plus one bean.

| # | Paste claim | Status | Note |
|---|---|---|---|
| P16 | Bilateral tower 𝓗_ℤ(q) = ⟨σ_k, k ∈ ℤ⟩; deep sub-Planck generators (m ≤ −2) commute with every σ_k, k ≥ 1 | **verified-here** (trivially) | Far commutation: |m − k| ≥ 3 ≥ 2. The "2-strand portal (σ₋₁, σ₀)" is the usual locality of a TL/Hecke chain, not a new result. |
| P17 | Doob h-transform splitting weights p_up(j→j+½) = [2j+2]/([2][2j+1]), p_down = [2j]/([2][2j+1]); they sum to 1 (Chebyshev); at j = ½ they are τ(P₊), τ(P₋) | **verified-here** | Numerically at q₀: (0.7527, 0.2473) at n = 1. This is the standard q-Plancherel / TL-Bratteli walk. A Lean lemma ([2][n+1] = [n+2] + [n]) is trivial and probably already in the corpus (grep qInt). |
| P18 | Borel–Cantelli: "a typical sub-Planck path makes only finitely many down steps", so the Martin boundary is discrete Podleś shells ζ_k = q₀^{−2k} with weights (1 − q₀⁻²)q₀^{−2k} | **refuted-(a)** | The paste confuses the ratio p_down/p_up → q₀⁻² with summability. In fact p_down → 1/(1+q₀²) ≈ 0.448, a constant (checked: 0.4467 at n = 20, 0.44802 at n = 100). So down steps occur infinitely often a.s. and K_d ~ d/(1+q₀²) grows linearly. The drift is positive (transient walk to large j), but K_∞ does not stabilise. The Podleś-shell identification of the Martin boundary therefore does not follow from this argument. Any boundary theorem must be cited from the source (Biane 1992 / Gorin) with its exact statement before use. |
| P19 | Schwinger–Keldysh paired paths carry the off-diagonal (E_off) braiding; the cobar / "cosplay" refinement unfolds σ_i into finer histories | **bean** (folded into qou-splp) | Conceptual. Nothing to check yet. |
| P20 | LQG: the Immirzi parameter is fixed by the Jones index [2]²; area law from the horizon portal; Jacobson ⇒ Einstein equations; local volume μ₄(x) ∝ 1/h(x)⁴ | **bean** (qou-sbpl) | Heuristic. The area-law argument assumes factorisation across piercings, which is not proved. |
| P21 | Hierarchy: the dual nome e^{−π²/ln q₀} = 8.318e-42 "sits between" α_G,e = 1.75e-45 and α_G,pe = 3.2e-42; ratio 1.33–1.77 | **numerology flag** | The number is right (it is F10f's dual nome, checked 8.318016e-42). The paste's own comparison misses by a factor of ~1.3–1.8, and there is no derived map from the dual nome to G_N. Under the no-fitting rule this is an observation only. No assignment, no paper text. |
| P22 | Nordström trap: a scalar q(x) with conformally flat cones gives no light bending; spin-2 needs anisotropic shear of the A₃ conductances | **note** | A standard and valid physics caution for any future gravity block. Recorded in qou-sbpl. |

## Addendum (~22:15Z): "no fundamental graviton" paste (owner: "Do a critical review")

Numbers checked here (CODATA 2018 constants; q₀ = 1.10997858281):
- p̃ = e^{−π²/ln q₀} = 8.318e-42;
- α_G(e,e) = 1.7518e-45 = 2.106e-4·p̃;
- α_G(p,e) = 0.3867·p̃;
- α_G(p,p) = 710.0·p̃;
- 4α_EM²·p̃ / α_G(e,e) = 1.0113 (a 1.1% miss).

| # | Paste claim | Verdict | Reason |
|---|---|---|---|
| G1 | TL₃(q) has no spin 2; spin 2 first appears at n = 4 ([4], [5]_q) | **correct** | 3 × ½ gives at most 3/2. Standard. |
| G2 | Weinberg–Witten makes the graviton composite / emergent | **misstated** | Weinberg–Witten forbids massless spin-2 particles, composite ones included, in any theory with a Lorentz-covariant conserved stress tensor. Emergent gravitons evade it only where the underlying theory lacks such a tensor (e.g. holographic or extra-dimensional). The paste reads it backwards. If QOU's ambient network is not Poincaré covariant at the substrate level, the theorem does not apply. That has to be argued, not cited. |
| G3 | The sub-Planck tunnel sees only the trace / energy of W, so the equivalence principle is derived | **refuted-(b), internal contradiction** | The portal generator σ₀ does NOT commute with σ₁. Per the paste's own photon Cartan split (P6), σ₁ is exactly the charge/isospin flag readout. So whatever couples through σ₀ sees σ₁-structure. "Blind to charge and isospin" holds only for m ≤ −2 vs k ≥ 1 (far commutation), which is the opposite of a coupling. No conditional-expectation computation was shown. |
| G4 | Gravity = refractive q(x) plus a traceless A₃ shear (spin 2) | **unsupported** | A scalar q(x) alone is Nordström (P22, the paste's own earlier caution). The shear mode is asserted, not derived from any QOU dynamics. |
| G5 | α_G ≈ 4α_EM²·e^{−π²/ln q₀} (1.1%), "predicting M_Pl to 0.57%" | **numerology, rejected under the no-fitting rule** | (i) The mass in α_G was chosen: e,e / p,e / p,p span 2e-4 to 710 × p̃. (ii) The prefactor was found by scanning candidates (Δ₂², h⁴, α²·4), a textbook look-elsewhere search. (iii) 1.1% is far outside any precision goal. (iv) There is no derivation of α_G from the modular double. Record the number; make no claim. |
| G6 | "If the sub-Planck dual tower did not exist, G would vanish" | **non sequitur** | p̃ is a correction term in the q-series / modular transform at real q. It is present whenever Θ is. No link to G is derived. |
| G7 | [q₀⁻², 1] in α_EM Form C = the gap between 0 and 1 sub-Planck reversals | **refuted-(a)** | It rests on P18 (finite reversal count), refuted earlier: p_down → 1/(1+q₀²) ≈ 0.448, so reversals recur. The paste's own P7 check also found that Form C is the continuum integral, not a Jackson step. |
| G8 | Inertia = driving-point impedance of the infinite sub-Planck Cauer ladder | **refuted-(b) as stated** | F3c's ladder is RC (positive-real Z = Σ w_j/(1 + sλ_j), Lean rc_sum_re_pos). An RC impedance has no inductive (∝ s) term. It is dissipative, so it gives drag, not inertia. Inertia needs an L (or LC) ladder. No such ladder is derived. |
| G9 | Tsirelson 2√2 proves the 2-copy (bra/ket) sub-Planck path space | **non-specific** | Any non-commutative (quantum) model reaches Tsirelson. Bra/ket doubling is the density-matrix formalism, not evidence for the sub-Planck tunnel. It does not discriminate QOU from standard QM. |
| G10 | No fundamental graviton word in H₃ should be postulated | **reasonable as a design stance** | Consistent with gravity as ambient geometry. It is a modelling choice (owner call), not a theorem. |
