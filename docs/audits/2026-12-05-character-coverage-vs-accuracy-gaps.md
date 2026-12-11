# Do the representation characters explain the open accuracy errors? (2026-12-05)

Follows `2026-12-05-character-completeness-table.md` (the exhaustive table of Λ(V ⊕ W*)). Nothing here is wired,
no measured value enters a statement, and "accuracy" figures are quoted from the campaign audit
`2026-12-04-accuracy-gap-campaign.md` as the comparison boundary only. Literature first: Georgi–Glashow 1974
(SU(5) and the 16 = 1 + 5̄ + 10 split), Tong arXiv:1705.01853 (global form S(U(3)×U(2)), ℤ₆ quotient),
García-Etxebarria–Montero arXiv:1808.00009 (ν^c and the ℤ/16 count), Wigner 1937 (SU(4) supermultiplet) for the
nucleon-level characters.

## 1. Result in one paragraph

The Standard Model content that the table carries is complete and consistent: all 32 states land in SM multiplets
(even half is one left-handed generation, odd half its conjugate), and a new independent run
(`computations/audits/character_gauge_anomaly_sums.py`, exact `Fraction`) gives **zero** for every gauge and
gravitational anomaly sum over the 16 even states. **No missing multiplet and no wrong multiplicity was found in
that table.** The open accuracy errors are therefore not explained by a gap in it. The reason is scope, not
cancellation: none of the accuracy gaps is computed from the 16 states. They are computed from Hecke-algebra
characters of S_{3A}, isospin edge classes, an SU(6)-type ratio for g_A, and a flavour basis the table does not
contain. Those are the characters that have not been mapped, and they are listed in section 3.

## 2. Anomaly sums (new check, one generation = even half)

| Sum over the 16 left-handed Weyl states | Value |
|---|---|
| Σ Y (gravitational–U(1)) | 0 |
| Σ Y³ | 0 |
| SU(2)²–U(1): Σ I₂·dim₃·Y | 0 |
| SU(3)²–U(1): Σ I₃·dim₂·Y | 0 |
| SU(3)³ (3 minus 3̄, weighted by SU(2) dimension) | 0 |
| Witten SU(2): doublets counted with colour | 4 (even, so safe) |

Multiplets found: (1,1)₀, (1,3̄)₋₂⁄₃, (2,3)₊₁⁄₆, (2,1)₋₁⁄₂, (1,1)₊₁, (1,3̄)₊₁⁄₃, each once. The ν^c singlet is needed
for the ℤ/16 count (García-Etxebarria–Montero), as the earlier table already notes (A4).
Scope: this checks the character content only. It says nothing about whether the model's *dynamics* realises
chiral fermions; that is a separate claim (Class: Derived given N34–N37, per the status report).

## 3. Characters the accuracy gaps use, against the table

| Gap (campaign rank) | Characters actually used | In the 32-state table? | Could a table gap account for it? |
|---|---|---|---|
| 1 Strong deficit ×1.29, A > 16 | Markov-trace weights y_λ on shapes λ ⊢ 3A of the Hecke algebra, colour-singlet channel, FCC edge/face/tetrahedron classes | No | **Not testable from the table.** Related fact already in the corpus: under convention D, y_λ = 0 for every shape with three or more rows (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), while the colour singlet is Λ³W, a three-row channel (`ColourSingletSelectionRule`). Whether that mismatch carries the ×1.29 is unmeasured here. |
| 2 Asymmetry ≈ half, pairing | Nucleon-level spin-isospin characters (Wigner SU(4) supermultiplet: shapes of S_A with ≤ 4 rows) | No (quark level only) | No. A nucleon-level character table is a missing object, not a missing state of the quark table. |
| 3 Shell, spin–orbit | Orbital angular-momentum characters, SO(3) / spin-orbit | No | No. Rotation content is outside the table (Lorentz and spin are listed as uncovered). |
| 4 Free-neutron Q_β (×2.40) | y₃ Markov weight, scale E₀ | No | No. y₃ above y_D is excluded for every positive Markov trace (`QBetaChiralityMarkovGap`). |
| 5 g_A, V_us | SU(6) ratio 5/3 (spin-flavour), Cabibbo angle between two generations | Partly | **Partly.** V_us −9 % needs a second generation; the table has no generation label (A5). That is a missing multiplicity, not a missing irrep. |
| 6 m_μ +211 ppb | Vol(4₁)/ħ_q² at the proton pin | No | No. It is the μ–p identity residual. |
| Strange breaking m_s/m̂ | Flavour SU(3) spurion t_s − t | No | The flavour octet/decuplet is an acknowledged uncovered row set. Open (PR 11808). |

## 4. Anomalies that remain, ranked by relevance to accuracy

| # | Item | Relevance to an accuracy error | Status |
|---|---|---|---|
| R1 | Generation label absent from the table | Needed before any CKM, V_us or m_μ statement can be read off characters | Open (A5) |
| R2 | No nucleon-level (A-body) character table | Gaps 1–3 are statements about shapes of S_{3A} and S_A | Missing object; proposed below |
| R3 | Colour singlet is a 3-row channel but convention D weights 3-row shapes at zero | Direct tension in the strong-deficit sector | Known, not yet quantified against ×1.29 |
| R4 | Higgs doublet shares (2,1)₊₁⁄₂ with L̄ | None found | Open (A3) |
| R5 | Broken sl₅ roots (X, Y bosons) absent | None: baryon-number superselection | Reading |

## 5. What would change this verdict

A positive result needs a **nucleon-level** character table: the S_A (spin-isospin, ≤ 4 rows) and S_{3A}
(colour × spin × flavour) decompositions of the strand states actually fed to the binding code, compared with
the shapes the production trace keeps. If the production trace drops a shape that a colour-singlet,
Fermi-statistics state requires, that is a candidate carrier for gap 1, and it can be stated before looking at
any binding number (preregistration: report the dropped shapes and their classical Plancherel weight first).
That is a separate preregistered probe; this audit does not run it. Any wiring would be a Conditional row behind
a compiled Lean class, not a Derived row.

## 6. Verification

`python3 -I computations/audits/character_gauge_anomaly_sums.py` exits 0 and prints the table above.
Not run: Lean build (no Lean changed), `qa-sweep` (no content block changed), witness (no witness written).
