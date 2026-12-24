# Muon Conditional: conj:muon-lepton-relation (m_μ row), Carl's six-step brief (2026-12-18)

Thread "Derive the muon mass ratio". Owner brief 2026-12-18 14:08Z (msgs cmsg_01CLiYvjTLE97k3bqmy2GDQMSrHCwNGpUQGvneji1Z4T3J, ...Sz4AtWLdn51j9xxSWbx3ug).
Rules: no measured value in any proof; no fitting; preregister probes before running; never choose by the miss; no new math PR without Carl's own tap.

## 1. The problem in physics terms

The muon is a heavier copy of the electron with the same charge and spin. Its mass is 206.7682827(46) electron masses (CODATA 2022). QOU predicts it from one number, the deformation parameter q₀, through the muon relation m_μ/m_e = Vol(4₁)/ħ_q², ħ_q = 1 − q⁻¹. The same q₀ also fixes the proton through m_p/m_e = 2(m_μ/m_e·F_Bor − 6). The two identities ask for values of q₀ that differ by 11.6 ppb. Pinned on the proton, the muon comes out 211 ppb (9.5σ) heavy. The relation is labelled the derived leading term (#14351) and stays Conditional: no derivation says why the mass ratio is a hyperbolic volume over ħ_q², nor what the next term is.

## 2. The problem in math terms (four ways)

**(a) Braids and mapping classes.** e = σ₀σ₁σ₀ (Hopf), μ = σ₀⁴σ₁⁻¹ (T(2,4)). The connector g = μe⁻¹ is conjugate in B₃ to V = σ₀σ₁⁻¹ (`ConnectorVol41Chain.g_conj_V`). V maps to the cat map RL ∈ SL₂(ℤ), whose punctured-torus bundle is the 4₁ complement. Problem: find a functional on B₃ (or on its Hecke quotient) whose value on (μ, e) is the ratio and whose leading behaviour as q → 1 is Vol(T_{ρ(g)})/ħ_q², with the next term derived.

**(b) Bloch group / algebraic K-theory (before the archimedean step).** #14627: ħ_q²·μ = m_e·ι(2[ζ₆]) in a commutative K-algebra, with 2[ζ₆] the Bloch class of 4₁. The cone-sum mass μ_cone = C·m_e·ι(2[ζ]), C = Σ_{γ∈ℕ²} p^{|γ|} = 1/(1−p)², p = q⁻¹ (#14384, double Jackson telescope). Problem: the regulator readout reg: B(ℚ(ζ₆)) → ℝ must be replaced by a q-dependent readout R_q with R_q(2[ζ]) = Vol + (derived correction), and the correction must be −2.11e-7 relative at q₀ if the gap is to close.

**(c) Lattice cone / ILP / Ehrhart.** C is the generating function of lattice points of the connector's invariant cone ℕ² (the positive quadrant of the cat map's Markov partition). Its coefficient n + 1 counts points on a level line. Problem: which weighted cone sum (Jackson weights, q-Ehrhart, the cat-map-invariant cone rather than ℕ²) is the honest mass functional, and does its next term match?

**(d) Dynamical systems.** RL is Anosov with entropy 2 log φ. The 4₁ complement is its suspension. Vol(4₁) enters through the hyperbolic structure. Twisted Reidemeister/Ray–Singer torsion of Sym^N of the holonomy grows as −log|T_N| ~ (N²/4π)·Vol (Müller 2012; Menal-Ferrer–Porti 2014), with **exponentially small** corrections. Problem: is m_μ/m_e a torsion-growth functional with N ↔ 1/ħ_q, so that the correction is exp-small instead of a power of ħ?

**(e) Hecke/Gröbner–Shirshov (GS) basis.** Masses are Markov traces on H₃ in the deg-lex GS basis. tr on V² recovers 4₁'s Jones data, but ring masses of μ and e are both [4]/q³ (`MassReadingForced`). Problem: a trace-level reason for a volume. This is the closed route (#9879); keep it only as a check.

## 3. Catalogue of attempts (all on main unless noted)

| # | Attack | Verdict | Where |
|---|---|---|---|
| 1 | Finite-spin Markov/RT traces on μ, e | can't give Vol (rational in q) | 2026-11-28 ladder audit |
| 2 | Level-n Laplacian on ring masses | level 1 bounded by 77.7 | MuonLevelRatio.lean |
| 3 | Kashaev ħ-readout loop terms | +7.3 %, wrong size and sign | 2026-12-06 scope-a negative |
| 4 | Jackson / Faddeev pair (route 1) | wrong sign, 600–6000× | 2026-11-29 |
| 5 | Partition function with a₁ = Vol/12 (route 2), GZ descendants | fail; conditional on Vol transcendental | 2026-11-29, 2026-12-05 |
| 6 | q-lifts of the 6 / 12 (route 3): Schur, E_Z, positive dressings | wrong way (Lean no-go) | 2026-12-05 |
| 7 | Wick-paired signed lifts of 6 | right sign (Lean), sizes 0.18×–3.2× | PR 13446 (open) |
| 8 | 12 as subgroup order / Gibbs average / RGB / decay folds / tower | null | Dec 6–7 audits |
| 9 | Type-B pole counterterm | introduced after target; 13/432 readings in 1σ | #14323 |
| 10 | Readout chart search, Schwarzian | hits only at S = 0 (log q chart, −9.8 %) | #14375 |
| 11 | Bloch class + cone sum restatement | restated, no number moves | #14627, #14384, #14717 |
| 12 | Tower rest mass | relation is not a tower rest mass (R_μ = 9.37) | 2026-12-07 ProtonTowerBound |

## 4. Open attack options (ranked before the literature search)

A. **Torsion growth (dynamical, (d)).** Compute exactly the twisted Reidemeister torsion of 4₁ for Sym^N holonomy (closed forms exist for 4₁), identify N ↔ ħ_q, and test whether the subleading terms are exp-small. Algebraic, Lean-friendly. Tractable.
B. **Real-q readout of 2[ζ] ((b), K4a).** A derived q-dependent regulator: Faddeev quantum dilogarithm / state integral at real b with the ħ_q chart. Tractable as an exact expansion.
C. **Cone choice ((c)).** Replace ℕ² by the cat-map invariant cone with its own lattice and Jackson weights; derive the next term. Tractable.
D. **Wick pairing ((a)/(b)).** A corpus reason for which object gets paired (PR 13446 open lead).
E. **Proton side.** Derive the 12 (two-pin elimination #14717 shows only the combination matters).
F. **Literature.** Anything in math or physics giving a hyperbolic volume as a mass or energy ratio over ħ², or exp-small corrections to such a ratio.

## 5. Prior art to add (seed; the literature agent extends it)

- Müller, *The asymptotics of the Ray–Singer analytic torsion of hyperbolic 3-manifolds* (2012).
- Menal-Ferrer, Porti, *Higher-dimensional Reidemeister torsion invariants for cusped hyperbolic 3-manifolds* (J. Topology 2014).
- Garoufalidis–Zagier 2111.06645 (held). Kashaev 1997; Murakami–Murakami 2001 (held).
- Neumann, *Extended Bloch group and the Cheeger–Chern–Simons class* (Geom. Topol. 2004).
- Thurston/Jørgensen cat-map suspension; Otal (fibred hyperbolic structures).
