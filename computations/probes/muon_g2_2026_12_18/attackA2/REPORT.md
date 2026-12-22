# Attack A2: QED coefficients A₁–A₃ as level-2 periods (2026-12-18)

Files: `verify_periods.py` (mpmath, 60 digits), `verify_periods.out` (its output),
`QedPeriodLevelTwo.draft.lean` (ring-first Lean draft, not compiled).

## 1. Exact values (literature) and numerical check

Mass-independent coefficients of a_ℓ = Σ Aₙ (α/π)ⁿ:

- A₁ = 1/2 (Schwinger 1948).
- A₂ = 197/144 + π²/12 − (π²/2) ln 2 + (3/4) ζ(3) (Petermann 1957; Sommerfield 1957)
  = −0.328 478 965 579 193 784 582 …
- A₃ = 28259/5184 + 17101/810 π² − 298/9 π² ln 2 + 139/18 ζ(3)
  + 100/3 [Li₄(½) + ln⁴2/24 − π² ln²2/24] − 239/2160 π⁴ + 83/72 π² ζ(3) − 215/24 ζ(5)
  (Laporta–Remiddi, Phys. Lett. B379 (1996) 283) = 1.181 241 456 587 200 006 …

The closed forms agree with the quoted decimals to 21 digits (A₂) and 18 digits (A₃). Caveat: I typed
the reference decimals from memory and did not re-fetch them from the primary papers. The closed
forms are the source; check the decimals against WP20 (Aoyama et al., Phys. Rept. 887) before
they go into a doc.

## 2. Which constants are associator coefficients

| constant | level | in Φ_KZ (N = 1)? | source of it |
|---|---|---|---|
| ζ(2), ζ(4) (π², π⁴) | 1 | yes, depth 1 | Φ_KZ = 1 + ζ(2)[A,B] + … (Le–Murakami 1996) |
| ζ(3), ζ(5), ζ(2)ζ(3) | 1 | yes | weight 3 and 5 coefficients of Φ_KZ |
| ln 2 = −ζ(1̄) | 2 | **no** (conjecturally not an MZV) | cyclotomic KZ associator at N = 2 (Enriquez 2007), ∫₀¹ dt/(1+t) |
| ζ(3̄,1̄) = π⁴/180 + π²ln²2/12 − ln⁴2/12 − 2Li₄(½) | 2 | **no** | level-2 associator, depth 2 (PSLQ-confirmed here, 40 digits) |

In level-2 MZV symbols (ζ(1̄) = Σ(−1)ⁿ/n, ζ(3̄,1̄) = Σ_{m>n}(−1)^{m+n}/(m³n)); both rewrites
are checked to 40 digits in the script:

- **A₂ = 197/144 + ½ ζ(2) + 3 ζ(2) ζ(1̄) + ¾ ζ(3).**
- **A₃ = 28259/5184 + 17101/135 ζ(2) + 596/3 ζ(2)ζ(1̄) + 139/18 ζ(3) − 50/3 ζ(3̄,1̄) − 13/8 ζ(4)
  + 83/12 ζ(2)ζ(3) − 215/24 ζ(5).** (The Laporta–Remiddi bracket is exactly π⁴/360 − ½ζ(3̄,1̄).)

Basis used (products of Broadhurst's generators; the dimensions 1, 2, 3, 5, 8 are Fibonacci numbers.
Deligne 2010 proved them as upper bounds; that they are exact is conjectural):
w1 ln2; w2 π², ln²2; w3 ζ(3), π²ln2, ln³2; w4 π⁴, ζ(3)ln2, π²ln²2, ln⁴2, Li₄(½);
w5 ζ(5), π²ζ(3), π⁴ln2, ζ(3)ln²2, π²ln³2, ln⁵2, Li₄(½)ln2, Li₅(½).
A₂ uses only {1; π²; π²ln2, ζ(3)} and A₃ only {1; π²; π²ln2, ζ(3); π⁴, π²ln²2, ln⁴2, Li₄(½); ζ(5), π²ζ(3)}.
A₃'s weight-5 part is pure level 1. The level-2 constants ln 2 and ζ(3̄,1̄) enter A₂ and A₃ only at weights 3 and 4.

**Answers.** A₂ ∈ span_ℚ of level-2 MZVs of weight ≤ 3: yes, and A₂ is not of uniform weight
(it has pieces of weight 0, 2 and 3). A₃ ∈ span_ℚ of level-2 MZVs of weight ≤ 5: yes, with
pieces of weight 0, 2, 3, 4 and 5. Neither lies in the level-1 (Φ_KZ) algebra, because both
need ln 2, and A₃ also needs ζ(3̄,1̄). Strictly, "ln 2 is not an MZV" is itself conjectural.

**Habiro ring and Kashaev invariants: a negative result.** An element of the Habiro ring evaluates at a root
of unity to an element of ℤ[ζ_N], and its expansion at q = eʰ has coefficients in ℚ (Habiro). So Habiro
evaluations produce no ζ(3), no ln 2 and no π² ln 2. Kashaev invariants ⟨K⟩_N are
cyclotomic integers. Transcendental numbers enter only through N → ∞ asymptotics: for 4₁ the volume
2 Im Li₂(e^{iπ/3}) (level 6, weight 2, the imaginary/Bloch–Wigner part), times algebraic
series in 2πi/N (Zagier's quantum modularity). None of A₂'s constants has that shape.
More decisively, **Le–Murakami: the Kontsevich integral of a knot or link does not depend on the
associator and is rational**. The MZVs of Φ_KZ cancel in every closed braid
invariant. So no closure of a qou lepton word (electron σ₀σ₁σ₀, muon T(2,4)) can produce ζ(3) or
ln 2 through the Kontsevich/KZ route. Associator coefficients survive only in *open* evaluations
(parenthesised tangles, or the associator itself). The level-6 infrastructure (Li₂(ζ₆), Bloch–Wigner) does
contain level 2, since μ₂ ⊂ μ₆. That inclusion is a containment and explains nothing.

## 3. Strongest statement

**Theorem (citation; Schwinger, Petermann–Sommerfield, Laporta–Remiddi).** For n ≤ 3 the
mass-independent coefficient Aₙ lies in Fil_{2n−1} Z⁽²⁾, the ℚ-span of products of level-2 MZVs
(Euler sums) of total weight ≤ 2n−1. This is the ℚ-span of the coefficients of weight ≤ 2n−1 in
the level-2 cyclotomic associator. The explicit elements are given above.

**Not a conjecture at n = 4 (expected false).** Laporta (Phys. Lett. B772 (2017) 232)
expresses A₄ with harmonic polylogarithms at e^{iπ/3}, e^{2iπ/3} and e^{iπ/2} (levels 6 and 4,
per the abstract; whether the level-4 terms survive I did not check), with integrals of products
of elliptic integrals, and with six numerically evaluated master integrals.
A level-2 statement for n = 4 would contradict the Grothendieck period conjecture. The tenable
general statement is weak and standard: Aₙ is a period (Feynman parametric integrals with rational
data; Bogner–Weinzierl 2009). Lean draft: `A2sym`, `A3sym` ∈ `Fil 3`, `Fil 5` (ring-first,
finite); the realisation `eulerSumVal` is the one archimedean step. The QED equality is a
**citation interface** (`QEDLevelTwoCitation`), because qou has no definition of Aₙ (2026-12-03 probe).

## 4. Does this give qou anything?

**No, beyond a re-expression.** Nothing qou-native selects 197/144, 1/12, −1/2, 3/4:

- The rationals come from summing seven two-loop diagrams. For example, the same-mass vacuum-polarisation insertion alone
  gives 119/36 − π²/3. They are diagram bookkeeping, not associator data. The associator fixes
  which constants can appear, not their coefficients.
- Any qou route through closed braids (lepton traces) is associator-independent and rational
  (Le–Murakami). Such a route can reproduce A₁ = 1/2 (the A1 attack), but structurally it cannot reach ζ(3).
- The closest prior art, Broadhurst–Kreimer (torus knot (2,2k−3) ↔ ζ(2k−3) in counterterms), also gives
  the constant and not the coefficient. "Trefoil ↔ ζ(3) in A₂" would be numerology.

The one structural content: QED to three loops is unramified outside 2 (mixed Tate over ℤ[1/2]), and
this stops at four loops. For qou that means a level-2 period map would have to be an *open* (tangle or
associator) evaluation, never a trace. Recommendation: record A2 as a negative and do not open a
math PR. If the owner wants the draft in Lean, it is a citation block (Core layer plus one archimedean step).
