# The 12 in the proton law: where it came from, what it is now, and two volume readings (2026-12-18)

Thread "Derive the 12 in the proton mass formula" (owner request 2026-12-18 14:20Z: state what the 12 is now,
look at reformulations, try an iterative proof on the filtration or via volumes of limit knots, and dig out
the PR where the 12 first appeared). Bean qou-694w. Research only: nothing is wired, no number moves, no Lean
is added. q₀ is solved from this law, so any change to the law needs the owner's own tap.

## Literature and corpus first

Corpus read, not redone: `2026-05-25-proton-mass-identity-12-me-ocneanu`, `2026-11-21-proton-minus-twelve-origin`,
`2026-11-21-proton-two-twelve-count-survey`, `2026-12-06-proton-twelve-term-derivation-search`,
`2026-12-06-tetrahedron-twelve-reading`, `2026-12-06-decay-tetrahedron-fold-twelve`,
`2026-12-07-proton-identity-second-functional`, `2026-12-15-proton-law-plan-of-attack`,
`2026-12-15-proton-twelve-one-loop`, `2026-12-15-proton-normaliser-colour-singlet`;
Lean `ProtonTwelveOrigin`, `ProtonBlochRelation`, `MappingTorusLetterVolume`.
Outside: Riley, *A quadratic parabolic group*, Math. Proc. Camb. Phil. Soc. 77 (1975) (the figure-eight knot group
is a subgroup of finite index in PSL(2, ℤ[ω])); Humbert's volume formula
Vol(H³/PSL(2, O_d)) = |D|^{3/2} ζ_K(2) / (4π²) (Maclachlan–Reid, *The Arithmetic of Hyperbolic 3-Manifolds*, §11.1);
Neumann–Zagier 1985 (Bloch classes); Thurston's notes (volume is multiplicative under finite covers).

## 1. What the 12 is now

m_p/m_e = 2·Vol(4₁)/ħ_q² · F_Bor(q) − 12, F_Bor = |tr_M(β_Bor)|·[3]_q!/q³, β_Bor = V³, V = σ₁σ₂⁻¹.

- Status: **fitted input** (owner card 2026-12-04, PR #11576), bean qou-694w. Ring-level restatement
  `ProtonBlochRelation` (2026-12-15): ħ_q²·π = m_e·(F_Bor·ι(4[ζ₆]) − 12ħ_q²). After that restatement the 12 is the
  only weight-0 posit; the 2 and Vol(4₁) are the Bloch class 4[ζ₆] of the letter's mapping torus M_V = m203.
- Readings on record, none derived: 2F_Bor(1) = 4F_e(1) = 2|S₃| = 2·dim V₍₂,₁₎·… (`twelve_readings`); 12 = −k²·3
  with Reeb weight k = 2; 12 regular tetrahedra in M_{β_Bor} (front H, Dec 4, rejected as post hoc).
- Negatives on record: seven counts K1–K7; subgroup/average; vacua V_E, V_J, V_K; any ℚ-linear normalisation of the
  pole term (gives r·Vol(4₁)); 1-loop invariants (3/4, 3, 64); tetrahedron pieces (0/25); decay folds.
- At the muon pin the constant that would close m_p exactly is 11.99955 (scoring only, never a proof input).

## 2. Where the 12 came from (git history)

All in PR [#1272](https://github.com/litlfred/qou/pull/1272) (branch `claude/brave-mendel-FPxFl`, opened
2026-05-25 18:13Z, merged 2026-05-26 00:41Z). The PR was a γγ̄ residual probe; the identity was a by-product.

| commit | time (UTC) | what happened |
|---|---|---|
| `ab6e47320` | 05-25 23:38 | Near-match found: m_p ≈ 2·m_μ·F_Bor(q₀), 0.65 % high. The 2 is "suggestive of bar-pair structure". |
| `871b2da75` | 05-25 23:47 | The 0.65 % residual (6.132 MeV) divided by m_e is ≈ 12.0, so "−12·m_e" is added (0.24 ppm). The 12 is justified as the reciprocal of a leading pole coefficient −1/12. |
| `272b6b977` | 05-25 23:50 | Audit doc: "12 = Ocneanu reciprocal", "zero free parameters". |
| `801b69dbe` | 05-26 00:27 | Correction, user-driven: the −1/12 pole belongs to a different braid (production T_w_proton, pole order 10, from the numerical 2026-05-04 Ocneanu audit). β_Bor has pole order 4 with coefficient −1. "The 12 is an empirical integer near-match." |
| `4a1d1da7b` | 05-26 00:32 | Neutron analogue gives N_n = 9.469, not an integer; N_p − N_n = Δm_np/m_e. |

Then PR [#1293](https://github.com/litlfred/qou/pull/1293) (05-26) relabelled 12 = dim V₍₂,₁₎·3! = 2·6 and declared
"no empirical integers remain"; later audits (Nov 18 owner ruling, Nov 21) withdrew that to "a reading".

**Insights from the history.**
1. The 12 was never derived. It is the residual of a 0.65 % near-match, divided by m_e and rounded. Both the 2 and
   the 12 were chosen after seeing the target. Every later reading is a reading of a number found by matching.
2. The only structural argument ever given (Ocneanu −1/12) was about another braid and was numerical; it is dead.
3. The integer test was one-sided: 12 was compared to 11 and 13, never preregistered against a family of
   non-integer constants. So the claim "the constant is an integer" is itself post hoc (0.24 ppm of m_p is
   4.5·10⁻⁴ m_e, i.e. 12 is 3.7·10⁻⁵ away from the fitted constant, so integrality is well supported numerically, but
   which integer-valued structure it is was never tested).

## 3. Reformulations

R0 (on main). The ring-level `ProtonBlochRelation`; the 12 is a weight-0 rational next to a weight-2 regulator.

R1 (new here). **Arithmetic index.** The figure-eight complement covers the Bianchi orbifold O₃ = H³/PSL(2, ℤ[ω])
with degree 12 (Riley 1975). Exact check of Humbert's formula: Vol(O₃) = 3^{3/2}ζ_{ℚ(√−3)}(2)/(4π²) =
√3·L(2, χ₋₃)/8, and since v₃ = (3√3/4)·L(2, χ₋₃), Vol(4₁)/Vol(O₃) = 12, v₃/Vol(O₃) = 6, Vol(M_V)/Vol(O₃) = 24,
Vol(M_{V³})/Vol(O₃) = 72. With u = Vol(O₃) the law and the muon relation read

  m_μ/m_e = 12·u/ħ_q²,  m_p/m_e = 12·(2F_Bor·u/ħ_q² − 1),

so the 12 in the proton law equals the degree of the cover that already sits inside Vol(4₁), and the proton law
becomes "per sheet of the 12-sheeted cover: 2F_Bor·u/ħ_q² minus one electron". This is a weight-0 rational coming
from the same Bloch class as the law's volume factor (B(ℚ(√−3))⊗ℚ has rank 1, so any two volumes of these
manifolds have a rational ratio), so it passes the plan's weight filter by construction.
**Status: a reading found after knowing the target.** It is not evidence. It is a different statement from R2 and
from 2F_Bor(1): it predicts c depends only on the knot in the volume factor, not on the hadron's word.

R2 (front H, Dec 4, recorded). **Tetrahedron count of the proton's own mapping torus.** Vol(M_{Vⁿ}) = n·Vol(M_V) =
4n·v₃ (cyclic covers, exact), so the Bloch class of M_{β_Bor} is 12[ζ₆] and c = Vol(M_{β_Bor})/v₃. Word-dependent:
predicts c_w = Vol(M_w)/v₃ = 2Vol(T_{φ(w)})/v₃, generally not even rational.

R3 (recorded). 12 = 2F_Bor(1), the q → 1 value of the muon multiplier: m_p = 2(F_Bor(q)m_μ − F_Bor(1)m_e).
Word-dependent: c_w = 2F_w(1).

R1, R2 and R3 all give 12 on β_Bor = V³, and the neutron shares V³, so no corpus law tells them apart.

## 4. Can it be proved iteratively on the filtration, or by volumes of limit knots?

- **The numbers themselves, yes, and without the volume conjecture.** R2 is an induction on the letter filtration
  n ↦ Vⁿ: the n-fold cyclic cover of M_V is M_{Vⁿ}, it is triangulated by n copies of the 4 regular tetrahedra, every
  edge equation is the one of M_V, so its pre-Bloch class is n·4[ζ₆] over any commutative ring with ζ² − ζ + 1 = 0.
  That is an extension of `MappingTorusLetterVolume` (gluing already proved there) and is pure algebra. R1 is a
  finite-index statement (Riley) plus Humbert; in Bloch-group form, β(4₁) = 2[ζ₆] = 12·β(O₃).
- **With limits.** The 4₁ volume conjecture is proved on main (`tendsto_log_kashaev_vol`), so
  12 = lim_N (2π/N)·log J_N(4₁) / Vol(O₃) holds unconditionally; R2 as a Kashaev limit for M_{V³} needs the volume
  conjecture for the 4-component link closure(V³) ∪ axis, which would be assumed.
- **What no filtration argument gives.** Proving that the integer is 12 does not prove that the law's constant is
  that integer. That step (the constant equals the index / the tetrahedron count / 2F(1)) is a modelling choice.
  It needs the owner's tap, and it can only become evidence through a test fixed in advance.

## 5. A preregistrable discriminating test (proposed, not run)

R1, R2 and R3 differ off β_Bor = V³. Fix, before any evaluation: a second corpus hadron law of the same shape
m/m_e = a·Vol(4₁)·F_w/ħ_q² − c_w on a word w ≠ V³ (candidates to check in the corpus first: the m_K/m_π channel,
`2026-11-27-mk-mpi-twelve-dim-channels`; any Δ or hyperon word), the three predictions c_w = 12 (R1),
Vol(M_w)/v₃ (R2), 2F_w(1) (R3), and the hit rule. If the corpus has no such second law, the readings stay
indistinguishable and the 12 stays a fitted input.

## 6. Check script

`computations/probes/proton_twelve_arithmetic_index/check_humbert.py` recomputes Vol(O₃) by Humbert's formula and the
ratios above exactly (symbolic in L(2, χ₋₃), with ζ(2) = π²/6 and L(2, χ₋₃) = (2/√3)·Cl₂(2π/3)). It checks a classical identity; it does not test the mass law and uses no
measured value.

## 7. The three readings against def:mass-identity and qou-kpja (owner tap 14:43:51Z, "Compare all three readings first")

Inputs, not redone: `2026-12-07-proton-identity-second-functional` (pole orders; vacua V_E, V_J, V_K forced by each
double-pole mechanism, all refuted; Option B statement), `2026-12-07-proton-identity-vs-ruled-tower`, the Dec 11 pole-two
note (any ℚ-linear normalisation of the pole term gives r·Vol(4₁)). Lean now on PR #15470: the index is 12
(`relIndex_riley_bianchi`), M_{V³} has 12 regular tetrahedra (`gluing3_holds`). Analysis only; no probe, no number moves.

**A structural test with no measured value: the muon.** def:mass-identity gives the muon the same volume class with no
constant, m_μ/m_e = Vol(4₁)/ħ_q² (c_μ = 0). A mechanism that subtracts c·m_e from the proton must subtract nothing from the
muon. This tests each reading by the model's own definitions, not by data.

| reading | mechanism it needs | muon test | other notes |
|---|---|---|---|
| R1, cover sheets (12 = [PSL(2,ℤ[ω]) : Γ(4₁)]) | per-sheet vacuum: m_p = Σ over the 12 sheets of (2F_Bor·m_e·u/ħ² − m_e), u = Vol(O₃) | **fails**: the muon lives on the same 12-sheeted cover (m_μ = 12·m_e·u/ħ²), so a per-sheet vacuum would give it −12 m_e as well | the 12 is a property of 4₁, not of the proton word, so it cannot tell hadron from lepton |
| R2, tetrahedra of M_{β_Bor} = closure(V³) ∪ braid axis | per-tetrahedron vacuum on the word's mapping torus: m_p = Σ over the 12 tetrahedra of (E_tet − m_e), E_tet = v₃F_Bor·m_e/(3ħ²) | **passes**: the muon's object is the knot 4₁ (no braid axis, no mapping torus), so there is nothing to subtract | the only reading that separates hadron from lepton, through the braid axis. It is consistent with the a = 2 named reading (volume factor = Vol(M_V)), so the law becomes m_p = Σ_letters Σ_tet (v₃F_Bor/(3ħ²) − 1)·m_e. Open: a reason for a vacuum m_e per ideal tetrahedron |
| R3, 2F_Bor(1) | the V_E electron vacuum frozen at q = 1: m_p = 2F_Bor(q)·m_μ − 2F_Bor(1)·m_e | **unclear**: the muon has no Borromean factor (F = 1 would give it −2 m_e unless the muon is exempt as the CAL-2 pin) | equivalent to "the number of electrons subtracted is the classical (q → 1) number of muon units", since m_p/m_μ → 2F_Bor(1) = 12 for any c. Freezing at q = 1 is the step that is not supplied: V_E at q gives 8.94, refuted |

**Chern–Simons (the "Im part").** CS = 0 to 10⁻¹⁵ on 4₁, m203, M_{V²}, M_{V³} and the Borromean complement (SnapPy 3.3.2),
so the imaginary part of the complex volume carries nothing here.

**Verdict.** No reading is derived. R1 fails the muon test as a mechanism, although the index stays a true fact about Vol(4₁).
R2 is the only reading whose mechanism tells the proton from the muon. Its missing piece is a single rule: one electron
vacuum per ideal tetrahedron of a hadron's mapping torus. R3 needs a reason to evaluate the dressing classically.
qou-kpja's Option B (second functional, 12 Selected) stays the honest statement until one of these rules is adopted.
Adopting a rule is a model choice for the owner. A rule can become evidence only through a hadron word w ≠ V³, fixed in
advance, where R2 predicts c_w = Vol(M_w)/v₃.
