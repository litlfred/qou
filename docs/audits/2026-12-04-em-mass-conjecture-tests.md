# EM and mass conjecture tests (2026-12-04)

Thread "Test the EM and mass conjectures". Carl, 2026-12-04: "send siblings to work conjectures. they may be wrong/need restatment".
Scope: `conj:em-coupling-form-b-additive`, `conj:alpha-em-two-loop-bloch-schwinger`, the unstated Seifert Gram-Jacobian hypothesis (`NOT_YET["alpha_seifert"]`), `conj:proton-borromean-assembly`, `conj:baryon-number-superselection`.

Carl's taps, 2026-12-04 11:53 AM ET: all four restatements applied as recommended (Form C kept, Form B its truncation; muon row → lepton relation, proton assembly = q₀ calibration; Seifert and Witten arms retired to backups; baryon number mod 3). A fifth card asks whether Form B leaves the paper altogether.

Rules followed: no empirical value in any Lean statement or proof; experimental comparisons below are comparisons only; no alternative is preferred because of its miss. Restatements are proposals until Carl taps.

Scripts: [`alpha_forms_at_pin.py`](em-mass-conjecture-tests-2026-12-04/alpha_forms_at_pin.py) (`python3 alpha_forms_at_pin.py <q>`), [`borromean_mirror_check.py`](em-mass-conjecture-tests-2026-12-04/borromean_mirror_check.py) (H_3 Ocneanu trace, sympy).
Lean: `QOU/Transcendental/StandardModel/AlphaEmFormBFormCExclusive.lean`, additions to `QOU/StandardModel/BaryonNumberSuperselection.lean`.

## Summary

| Conjecture | Verdict | Proposal (all applied on Carl's tap) |
|---|---|---|
| Form B additive α | Not refuted (−0.365 ppb, −2.38σ). **Proved mutually exclusive with Form C** (`formB_formC_exclusive`). | Restate Form B as the one-loop truncation of Form C, not a separate conjecture (card). |
| Form C two-loop Bloch | Not refuted (−0.024 ppb, −0.16σ). The linked Lean carrier leaves the defect δ free (≥ 0), already noted in `AlphaEmFormCConditionalContent`; Form B is its δ = 0 case (`formC_class_zero_of_formB`). | lean.ref re-pointed to the pinned `FormCPinned` (δ = ζ(3) − Li₃(q⁻²)). The hit fixes c₂ only to ±42 %. |
| Seifert Gram Jacobian | As an exact α formula, refuted at −24.5 ppb (−160σ) at the proton pin and +55 ppb at the lepton pin. Its mathematical content is a standard object: 1/Δ_K(q) is the Melvin–Morton–Rozansky / Reidemeister-torsion one-loop term. | Retire the Seifert and legacy Witten arms to labelled backups, not Conditional rows (card). |
| Proton Borromean assembly | Untestable by m_p: it is the q₀ pin itself (Carl, Nov 28). Linking the m_μ row to it hides the hypothesis that row actually tests, the lepton relation m_μ/m_e = Vol(4₁)/ħ_q². | Relabel the assembly as the q₀ calibration; link the m_μ row to the lepton relation (card). |
| Baryon-number superselection | Exact B conservation is false in the Standard Model (electroweak anomaly, ΔB = ΔL = N_g). Γ_p = 0 survives with B mod 3. | Restate as B mod N_g = 3 superselection (`BaryonNumberModSuperselection`, weaker, still gives Γ_p = 0) (card). |

## 1. Form B (`conj:em-coupling-form-b-additive`)

Statement: 1/α = q[9]_q[10]_q + 2/(3π) + αH(1 − h²α), H = [2]_q/(8π), h = q − q⁻¹, "nothing else" (Δ₂ = 0).

At the proton pin q₀ = 1.10997858275138… (re-derived here from m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12): 1/α = 137.035999127, −0.365 ppb, −2.38σ vs CODATA 2022. At the lepton pin 1.10997859564… it is +79.0 ppb (+515σ). The α rows are very sensitive to the pin (d ln(1/α)/d ln q ≈ 6.8), so they are in effect an independent check of the proton pin against the lepton pin, and they side with the proton pin.

**Theorem (`formB_formC_exclusive`).** No (q, α) satisfies both Form B and the paper's Form C. Proof: both are fixed points with the same tree, zero mode and loop factor; subtracting leaves c₂α² = 0, while c₂ = H·Δ_{B₃}/(8π) > 0 because Δ_{B₃}(q) > 0 for q > 1 (`deltaB3_pos`).

So the corpus currently holds two rival conjectures about one number. Carl's rule (Nov 27) is one formulation, alternatives as backups. Structural reason to keep Form C, not by miss: the corpus's own loop expansion has a two-loop term and proves the candidate coefficient is non-zero, so "Δ₂ = 0 exactly" is the stronger and less natural claim. Form B then becomes the one-loop truncation of Form C, scored as such.

Literature: no derivation of α of this shape exists in QED, where α is an input. Closed forms for α have a long record of sub-ppm coincidences (Eddington; Wyler 1969, 0.6 ppm, later abandoned), so the selection count matters: the choices of tree [9][10], the zero mode and H were made with the target in view (ACCURACY §3.3 lists them as conditional pieces). That is not a refutation; it is why the row is Conditional.

## 2. Form C (`conj:alpha-em-two-loop-bloch-schwinger`)

Statement: Form B plus c₂α², c₂ = (q + q⁻¹)Δ_{B₃}(q)/(64π²), Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²).

At q₀: Δ_{B₃} = 0.27574, c₂ = 8.778·10⁻⁴; 1/α = 137.035999174, −0.024 ppb, −0.16σ. Not refuted.

**Carrier (re-pointed).** The scorecard linked `AlphaEmTwoLoopBlochSchwingerClass q δ α`, in which δ is free with only 0 ≤ δ, so any α above the Form-B value is reachable by choosing δ; `AlphaEmFormCConditionalContent` (Nov 2026) already proved this (`class_iff`) and defined the pinned `FormCPinned q α` with `deltaB3 q = ∑_{n≥1}(1 − q^{−2n})/n³ = ζ(3) − Li₃(q⁻²)`. New here: δ = 0 is exactly Form B (`formC_class_zero_of_formB`), `deltaB3_pos`, and the conjecture's lean.ref now names `FormCPinned`. The paper text is unchanged.

**How much the hit says.** The c₂ that would hit CODATA exactly is 9.40·10⁻⁴; the ±1σ window is [5.46, 13.34]·10⁻⁴, 84 % of its centre. So the −0.16σ agreement fixes the two-loop coefficient to about ±42 %, about one bit. Any order-one-normalised constant of the right size passes. The row should say that next to "within 1σ".

Literature: ζ(3) does appear at two loops in QED (Petermann 1957, Sommerfield 1957, electron g − 2), so a weight-three period at two loops is natural; Li₃ and the Bloch group B₃ follow Zagier and Goncharov. Nothing in that literature fixes this particular coefficient.

## 3. Seifert Gram Jacobian (`alpha_seifert`, no paper conjecture yet)

κ_Seifert(q) = q⁸/(Δ_{T(2,9)}(q) Δ_{T(3,5)}(q)) with symmetrised Alexander polynomials, equivalently 1/(det(V₂,₉ − q⁻¹V₂,₉ᵀ)·det(V₃,₅ − q⁻¹V₃,₅ᵀ)); both torus knots have genus 4 like the Bring surface. The witness checks the matrix and closed forms agree symbolically.

Literature: 1/Δ_K(e^ħ) is the leading term of the coloured Jones polynomial in the large-colour limit (Melvin–Morton–Rozansky, proved by Bar-Natan–Garoufalidis 1996), and Δ_K(t)/(t − 1) is the Reidemeister torsion of the knot complement (Milnor 1962, Turaev), which is the one-loop Chern–Simons term of the abelian flat connection (Witten 1989, Freed–Gompf, Jeffrey, Rozansky). So "Seifert determinant ratio as the CS Gram Jacobian" has a precise standard reading: a product of MMR / torsion terms. The q⁸ prefactor and the choice of orientation (the opposite orientation gives 0.359 instead of 1.905) are not fixed by that literature.

As an exact formula for α it is refuted: −24.5 ppb = −160σ at the proton pin, +55 ppb = +360σ at the lepton pin. The legacy Witten 2×2 arm misses by −468 ppb. Proposal: keep both as labelled backups (the torsion identity stays as mathematics), not as Conditional scored rows. This is falsification of a parameter-free claim, not a choice among alternatives by their miss.

## 4. Proton Borromean assembly (`conj:proton-borromean-assembly`)

Statement: m_p = 2(m_μF_Bor − 6m_e), giving m_p/m_e = 2(Vol(4₁)/ħ_q²)F_Bor − 12 when m_μ/m_e = Vol(4₁)/ħ_q².

That equation is the q₀ pin (Carl, Nov 28; re-derived here: 1.109978582751380807591669…, matching production). With q free it has a solution for any m_p, so m_p cannot test it, and every row that uses q₀ depends on it as a calibration, not as a conjecture. The m_μ row tests something else: the lepton relation m_μ/m_e = Vol(4₁)/ħ_q² evaluated at the proton pin, which misses by +211 ppb (9.5σ, `mu-p-residual-two-readings`). That relation is the stale CAL-2 form (lepton words: μ = T(2,4) by Carl's tap; Vol(4₁) is the Higgs coupling knot).

Checked: F_Bor does not depend on the global crossing sign of the Borromean word. (σ₁σ₂⁻¹)³ and (σ₁⁻¹σ₂)³ are conjugate (half twist, then cyclic rotation) and give the same H₃ trace, −(q¹²−3q¹⁰+2q⁸−4q⁶+2q⁴−3q²+1)/(q⁴(q²+1)²); F_Bor = 6 − 9h + 19/2 h² − 57/8 h³ + …, as in the corpus. No positive braid closes to the Borromean rings (pairwise lk = 0 would force a split link). Sent to the N-table thread for its N9 tension.

Proposal: relabel the assembly as the q₀ calibration (scorecard row `m_p` already says "q0 pin; not scored"), and link the m_μ row to a conjecture for the lepton relation (applied: `conj:muon-lepton-relation`, Lean `QOU.MassTheory.MuonRelation.MuonLeptonRelation`). No value changes; q₀ is untouched.

## 5. Baryon-number superselection (`conj:baryon-number-superselection`)

Statement: every channel from the proton has B = 1, and the proton is the lowest B = 1 state; hence Γ_p = 0.

Literature: in the Standard Model B is an accidental symmetry and is anomalous: instanton / sphaleron transitions change B and L by N_g units each ('t Hooft 1976), so exact B superselection is false there, and B is not a superselection charge in the Doplicher–Haag–Roberts sense unless exact. B mod N_g is exact. Proton stability survives: the lightest states with B ≡ 1 (mod 3) other than the proton have B = −2 or 4 and weigh at least two nucleons. GUTs (for example SU(5), whose content 1 ⊕ 10 ⊕ 5̄ matches the corpus's even matter part) break B further; Super-Kamiokande bounds τ(p → e⁺π⁰) > 2.4·10³⁴ yr (arXiv:2010.16098). Γ_p = 0 is consistent with all data.

Proved in Lean: `BaryonNumberModSuperselection n` (B conserved mod n, proton lowest in its residue class) is implied by the exact class (`modSuperselection_of_exact`, given the residue-class ground state) and still gives Γ_p = 0 (`no_open_channel_mod`, `proton_width_zero_mod`). Proposal: restate with n = N_g = 3 (applied: the exact class is replaced by `BaryonNumberModSuperselection`; `modSuperselection_of_exact` records the exact case), which ties the conjecture to the generation count (a conditional theorem, Carl Dec 4) and makes it consistent with the anomaly.

## 6. Follow-up (2026-12-04, 6 PM ET): re-run against today's production, and a QED comparison

**Re-run.** After the centre projection E_Z (18:09Z), the divided-power slot (#11444) and U-1 = m_e/f went into production, all five results were re-checked on main (fc161cf16). Nothing moved. The proton pin is still q₀ = 1.10997858275138…, the α rows are still −0.365 ppb (Form B), −0.024 ppb (Form C), −24.5 ppb (Seifert backup) and −468 ppb (Witten backup), and the muon row is still +211 ppb. None of the three changes touches q₀, the α fixed point or the baryon sector.

**QED β-function comparison (literature first).** For one unit-charge Dirac fermion, QED gives μ d(1/α)/dμ = −2/(3π) − α/(2π²) + O(α²): the one-loop coefficient is 2/(3π) and the two-loop one is 1/(2π²) (Gell-Mann–Low 1954; Jost–Luttinger 1950 for the two-loop term).
- The Form B zero mode 2/(3π), derived in the corpus from b₁/Area of the Bring surface (8/(12π)), is exactly the QED one-loop coefficient. The corpus does not record this coincidence anywhere.
- The Form B one-loop factor H = (q + q⁻¹)/(8π) is not the QED two-loop coefficient: at q = 1 it is 1/(4π), and 1/(4π) ≠ 1/(2π²) (that would need π = 2). Proved: `habiroNorm_one`, `habiroNorm_one_ne_qed_two_loop`.
- So Form B is not "one e-fold of QED running" term by term. If that reading were intended, the q → 1 limit of the loop factor would have to be 1/(2π²), which is H(1) times 2/π. This is recorded only as a comparison. Nothing is changed and no coefficient is chosen.
