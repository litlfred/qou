# The Dirac operator on the sphere with a line of charge N, and the levels q[n][n+1]

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It follows `2027-01-02-the-loop-as-spectral-operator.md` (PR #22828), where L = X_+X_- on the quantum
sphere has levels q[n][n+1].

Reading under test, from the swarm manager: on the round sphere, the Dirac operator twisted by a line of
charge N has D_N² = m² − (N/2)², with m = j + 1/2. So D_N² = (m − N/2)(m + N/2), and unit charge gives
l(l+1). On the quantum sphere, [n][n+1] would then be D_1², and 1/α the level 9 of it.

## 1. Rules, fixed before any check

- **R1, classical.** At q = 1, state the spectrum of D_N² on S² with its multiplicities and zero modes.
  Give the source read, or the derivation.
- **R2, quantum.** On the quantum sphere, find a twisted Dirac operator D_N in the book. If the book has
  none, use one from literature that I have actually read, and cite it. State whether
  D_N² = [m − N/2][m + N/2] up to a power of q, and whether L = D_1² holds *with* the factor q and the
  order X_+X_-. If the book has no D_N and the library holds no source, say so. Then the quantum part is
  *not established*, whatever holds at q = 1.
- **R3, the electron.** Name the page that puts the electron on the sphere P(V) with a charge. If no page
  does, say so.
- **R4, charge Q.** Write down D_Q² at level k for charge Q *before* comparing. Then compare with the
  rule that a coupling goes as Q². If the two disagree, say so plainly.
- **R5, the level.** A level is *derived* only if something in the axioms or the action picks it without
  a number chosen by hand. For the D²/D⁴ action: the two free numbers must not be set to reach 9. If the
  minimum of the action needs a cut-off function or a chosen number, the level is *selected*.
- **R6, zero modes.** State the index and the zero modes for charge N, and say whether they play any
  part in 1/α.

Known before this commit: the formula D_N² = m² − N²/4 (classical, from memory: Wu–Yang monopole
harmonics) and its product form, and the note in PR #22828.

## 2. What the library and the book hold

- **The library holds none of the quantum sources.** Dąbrowski–Sitarz (the Dirac operator on the
  Podleś sphere), Landi–Zampini (the calculi and gauged Laplacians on the quantum Hopf fibration) and
  Hajac–Majid (the q-monopole) are all in `folio/references/`. None is ingested in `library/`
  (checked: `INDEX.md` and the directory names). I have read none of them, so I cite none of them for
  a spectrum.
- **The book has the charge-1 line, but no twisted Dirac operator with a spectrum.**
  `OqSU2HaarYukawaAndPodlesHiggs.lean`, §2, defines the charge +1 spinor column (α, γ) and the
  Hajac–Majid projector on the Podleś sphere, with no spectrum. The first-order operator of
  `thm:woronowicz-3d-kostant-quillen-bismut-spinor`, item 2, has the chiral shape
  P D_+ = D_+ = D_+ Q and Q D_- = D_- = D_- P. It is stated on SU_q(2) and is not twisted by a charge.
- **The book has the q-Casimir of U_q(su(2)).** `prop:q-casimir-exists` (Lean `qCasimir_mem_center`)
  gives C_q = FE + (qK + q⁻¹K⁻¹ − [2])/(q − q⁻¹)². `rem:q-casimir-eigenvalue` says it acts on V_j as
  [j][j+1].

## 3. R1 and R2: the levels on a weight sector

On a vector of weight μ in V_j (K = q^(2μ)), the K-part of C_q is [μ][μ+1]. So

> F E = [j][j+1] − [μ][μ+1] = [j − μ][j + μ + 1].

The second equality is a Laurent identity. **Lean** `ChargedSphereLevels.level_difference` and
`cleared_product`, over every commutative ring, no `sorry`.

Write k = j − μ = 0, 1, 2, … and N = 2μ + 1. Then

> **level k = [k][k + N]**, equal to (m − N/2)(m + N/2) at q = 1, with m = j + 1/2.

- At q = 1 this is the classical formula of the reading: D_N² = m² − N²/4 on S² for the monopole of
  charge N. R1 is met by this derivation, not by a source read.
- For N = 1 (μ = 0, the functions on the sphere) the level is [k][k+1].
- **The identification is not in the book.** Reading FE on the weight-μ sector as one chiral block
  of the square of the twisted Dirac D_N = [[0, E], [F, 0]] (weights μ + 1 and μ) is the standard
  picture. I have it from memory and from the chiral shape above, not from a page or a read source. So
  the quantum statement "D_N² = [m − N/2][m + N/2]" is *derived for FE on a weight sector*, and
  *not established* as a statement about the book's Dirac operator.

**The factor q and the order.** In this symmetric normalisation, EF and FE agree on the weight-0
sector: both give [j][j+1], and there is **no factor q**. The factor q in L = X_+X_- (PR #22828)
comes from the normalisation of the left-invariant fields X_±: on the sphere,
X_-X_+ = q⁻²X_+X_-. It does not come from squaring a Dirac operator. So **L = D_1² does not hold
with the factor q**. L is q times the unit-charge block, and the q is a choice of scale in X_±.

## 4. R3: the electron on P(V)

No page puts the electron on a sphere P(V) with a charge. Searched: "P(V)" with "electron" or
"charge" in every `.md` under `folio/`, no hit. The electron of the book is σ₀σ₁σ₀ ∈ B₃ with Hopf-link
closure, a braid, not a section over a sphere.

## 5. R4: charge Q, against the rule that a coupling goes as Q²

Written before comparing: for charge Q, level k is [k][k + Q], k = 0, 1, 2, …

- The reading 1/α = level 9 of unit charge then gives, for charge Q, 1/α_Q = [9][9 + Q] if the level
  stays at 9, or [k][k + Q] at some other k.
- A coupling that goes as Q² needs 1/α_Q = [9][10]/Q². Already at Q = 2 this fails: [9][11] is larger
  than [9][10], while [9][10]/4 is smaller. No integer k gives [k][k+2] = [9][10]/4 at q = 1
  (k(k+2) = 22.5 has no integer solution).
- **Plainly: the charge-Q levels contradict coupling ∝ Q².** In this operator the charge enters the
  spectrum as a shift, not as a factor. The coupling of the book's photon enters D through the
  connection, as in §§7 and 18. It is not an eigenvalue.
- A second point, not needed for the verdict: the charge of a line on the sphere is an integer N (in
  units where the electron is 1). Fractional charges 1/3 and 2/3 have no line bundle on S². So quarks
  cannot enter this picture as lines.

## 6. R5: does D²/D⁴ pick the level?

- The canonical action of the book has no D⁴ term (Option 2, PR #22791, merged).
- The spectral action Tr f(D²/Λ²) sums over all levels. It picks no level unless the cut-off Λ and the
  function f are chosen.
- A quartic a·tr D⁴ − b·tr D² has, per level x, its minimum at x = b/(2a). The ratio b/a decides
  which level is nearest, and nothing in the book fixes it. Setting it to reach level 9 is the tuning the
  rule forbids.
- **Verdict: selected.** No level is picked without a chosen number.

## 7. R6: zero modes and the index

Level k = 0 is the kernel. Its multiplicity is 2j + 1 = 2μ + 1 = N, the index of D_N, the degree of
the line. For unit charge there is one zero mode, the constant function. The zero modes carry the
charge as a count. **They play no part in 1/α:** level 9 is the tenth level, far from the kernel, and
I found nothing in the book that ties the two together.

## 8. Summary

| Question | Answer |
|---|---|
| D_N² = [m − N/2][m + N/2]? | Derived for FE on a weight sector, from the book's q-Casimir (Lean). Its reading as the square of a twisted Dirac operator is standard but not on a page, and the quantum sources are not in the library. |
| L = D_1² with q and the order X_+X_-? | No. The symmetric square has no q. The q of L comes from the scale of X_±. |
| Electron on P(V) with a charge? | No page. |
| Charge Q | Level [k][k + Q]. It contradicts coupling ∝ Q². |
| Level 9 from D²/D⁴ | Selected: it needs a chosen ratio or cut-off. |
| Zero modes | Index N; no role in 1/α. |

Lean: `QOU/BraidsAndKnots/ChargedSphereLevels.lean`, lean-direct, `-DautoImplicit=false`, exit 0.

## 9. Addendum: correction from the checker, and the factor a self-adjoint D would fix

- **Compare with the Casimir, not with L.** The distinguished Casimir `prop:q-casimir-unique`
  (normalised by the value 0 on V₀) has levels [n][n+1] with no factor q. §3 already compares against
  it: FE on weight 0 equals C_q there. L = X_+X_- is q·C_q only through the scale and order of X_±.
- **Self-adjointness fixes no factor here, because the book gives no ∗-structure on U_q(su(2)) on
  these pages** (searched: q-casimir pages, `uq-sl2-bialgebra`). Without one, "self-adjoint D" has no
  meaning in the book. From memory and not from a page: under the compact ∗-structure E∗ = F, a
  self-adjoint D = [[0, E], [E∗, 0]] squares to FE and EF, with no q. Under twisted conventions such as
  E∗ = FK, powers q^(±(2μ+1)) appear in the levels. So the factor is fixed by the choice of
  ∗-structure, not by D. The book has made no such choice. **Verdict: no reason for the factor q comes
  from a self-adjoint D of the book.**
- **The charge N.** The height-only algebra of L does not cover the charged case; that needs
  sections of the line over the whole sphere, as the corrector says. The degree N of the line is the
  U(1) charge of the Hopf fibration. I have not found a page that says whether the book reads it as
  hypercharge or as electric charge, so I do not name it. §5 holds either way: it is about a charge
  entering as a shift.

## 10. Rules for re-checking §9 (the checker's finding, 2027-01-02), fixed before the check

The checker reports that the book's star on O_q(SU(2)) (`prop:oq-su2-star-bialgebra`), read on U_q through
the strand V, gives E* = q⁻¹FK, and that a self-adjoint D built from E then has levels q[k][k+1].

- **S1.** Derive from the book's coproduct (`prop:uq-sl2-bialgebra`: ΔE = E⊗K + 1⊗E, ΔF = F⊗1 + K⁻¹⊗F)
  and its relations which forms x ↦ x* with K* = K are compatible: Δ(x*) = (*⊗*)Δ(x), anti-multiplicative,
  involutive. Say which constants remain free.
- **S2.** Fix the remaining constant on the strand V with an orthonormal standard basis, and say
  which convention does the fixing.
- **S3.** Check the result exactly on V^⊗2 and V^⊗3 at q = 3/2, with the orthonormal product basis: the
  adjoint, taken as the transpose, must equal the formula.
- **S4.** Give the levels of E*E and F*F on weight 0 and on weight μ, and say which factor of q appears.
  Give the same for the other coproducts (E⊗1 + K⊗E, and E⊗K⁻¹ + 1⊗E).
- **S5.** Level 9 and the charge-Q result of §5 are not re-decided here.

## 11. Result of the re-check: §9's verdict was wrong, and the checker is right with one refinement

**Correction of §9.** §9 said "the book has made no such choice" of ∗-structure. That is wrong:
`prop:oq-su2-star-bialgebra` gives the star on the dual side, O_q(SU(2)). §9 also gave "E* = FK" for a
twisted convention. That misses the factor q⁻¹. The verdict "no reason for the factor q comes from a
self-adjoint D of the book" is withdrawn. Replacement below.

- **S1 (derived by hand, checked in S3).** Write E* = aFK^s with K* = K. Compatibility with the book's
  coproduct needs (Δ E)* = E*⊗K + 1⊗E* = Δ(aFK^s) = a(FK^s⊗K^s + K^(s−1)⊗FK^s), so s = 1. Then
  F* = a⁻¹K⁻¹E. The relation EF − FE = c(K − K⁻¹) is respected for every a. **The coproduct fixes the
  power of K but not the scale a.**
- **S2.** On the strand V with orthonormal basis v± (the book's star makes the matrix of V unitary),
  write E v₋ = x v₊ and F v₊ = y v₋. The relation gives xy = 1, and E* = aFK on V gives a = x²/q. So
  E* = (x²/q) FK. The scale x is a genuine freedom: E ↦ λE, F ↦ F/λ is an automorphism of U_q that keeps
  the relations *and* the coproduct, so nothing in U_q fixes λ. The determinant does not fix it
  either: det K = 1 on V for every x.
  - The book's matrix M in `prop:uq-sl2-bialgebra`, item 2, has E and F as entries with coefficient 1.
    That suggests x = 1. But the pairing of M with the matrix of O_q is not on a page I have read. So
    x = 1 is a convention, well motivated but not derived.
- **S3, exact at q = 3/2** (`scripts/star_factor_q_check.py`): on V^⊗2, V^⊗3 and V^⊗4 with the book's
  coproduct, the transpose of E equals (x²/q)FK, for x = 1 and x = 2.
- **S4, levels.**
  - E*E = (x²/q)FKE = x² q^(2μ+1) FE on weight μ (**Lean** `ChargedSphereLevels.star_level`: q⁻¹FKE = qFEK
    from KE = q²EK).
  - So with x = 1, unit charge (μ = 0) gives **q[k][k+1]**: computed 13/4 = q[1][2] and
    1729/144 = q[2][3] on V^⊗4 at q = 3/2. With x = 2 the levels are 4 times these. Charge N gives the
    factor x² q^N.
  - F*F = (q/x²)K⁻¹EF gives q[k][k+1] on weight 0 as well, for x = 1.
  - So charge +1 and charge −1 give the **same** factor q, not q and 1/q.
  - The coproduct E⊗1 + K⊗E gives the same as the book's (E* = (x²/q)FK again; checked). Only the
    coproduct E⊗K⁻¹ + 1⊗E, which has K⁻¹, gives E* = qx²FK⁻¹ and the levels q⁻¹[k][k+1] (13/9 computed).
    The factor q or 1/q follows whether the coproduct of E carries K or K⁻¹, which is the exchange
    q ↔ q⁻¹.
  - I found no page that ties this choice to q > 1 being the physical value. The formula holds for any
    q; at q < 1 it gives a factor below 1.
- **S5.** Level 9 is not selected by any of this. The charge-Q result of §5 is unchanged: the levels
  are [k][k+Q], up to the factor x² q^Q.

**Verdict.** With the book's star (dual side), the book's coproduct, and E with coefficient 1 on one
strand, the self-adjoint operator built from E has, for unit charge, exactly the levels q[k][k+1],
including the factor q of L. What remains a choice is the scale of E (x = 1), which no structure on
U_q fixes, and the pairing of U_q with O_q, which is done by hand here. The self-adjoint D itself is
still not on a page.

## 12. Addendum (checker, 2027-01-02): a symmetry condition in place of the convention x = 1

On weight 0 the factors are x²q for E*E and q/x² for F*F, and their product is q² for every x. Asking
that charge +1 and charge −1 have the same levels gives x⁴ = 1. For real x this means x² = 1, and then
exactly the factor q. Checked by hand from §11. This replaces the convention x = 1 by a symmetry
condition between the two charges. It is still a condition someone must state. The choice of K against
K⁻¹ in the coproduct stays a choice. Wording fix: the values 13/4, 1729/144 and 13/9 are computed, not
measured.
