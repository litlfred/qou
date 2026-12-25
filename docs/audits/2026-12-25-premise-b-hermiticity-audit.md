# Audit: does PR #19208 turn Premise B into a theorem? (C\*-Hermiticity, N32, and the D3 leg-order computation)

Date: 2026-12-25. Auditor: Claude (subagent A2-premiseB, quark-mass-conditionals thread).
Scope: merged PR #19208 (`F11PremiseBBarEvenYukawaBridge`, 115-dps probe), and, where they bear on Premise B,
merged PRs #18910 (`YukawaGenerationSplittingBridge`), #18913 (its witness and the N/F-table text) and #19220
(`F11PremiseAYukawaAndElectronScaleBridge`). Base: `origin/main` d23d40c187; nothing relevant to this audit changed
after 671c63b760.

**This is a docs-only audit.** No folio, Lean, probe or witness file is changed. The relabels in §6 are proposals.

Named primes, following the thread's convention: p₁ = 2, p₂ = 3. No measured value is used in §§1–6. Measured
numbers appear only in §7, *Comparison*.

## Verdict (short)

- **Premise B is still a named hypothesis, not a theorem.** PR #19208 proves correct ring identities, but it does not
  derive B. Its "derivation" replaces B with a hypothesis that is equivalent to B by definition:
  `dirac_cstar_hermitian : chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC`. Since `chiralAdj` is defined
  as the entrywise bar-transpose, this field unfolds to exactly `gC = bar g`. That is the conclusion B is used for.
- **The "C\*" label is wrong for QOU's real q₀ > 1.** The bar-adjoint `(A†)_{αβ} = bar(A_{βα})` is not a positive
  involution on an ordered ring with q > 1. For example, for `M = diracYukawaOp (q - q⁻¹) 0`, the (R,R) entry of
  `M† M` is `bar(h)·h = -(q - q⁻¹)² < 0`. The positive, C\*-type adjoint at real q is complex conjugation, which fixes
  q. Under it the Hermitian-conjugate partner has coupling **g**, so the mass² ratio is g² = q⁸[3]_q². That is the
  arm B excludes. **D3 stands.** The genuine Hermitian conjugate is the rigid dual (5 ⊗ 10̄) and gives g, not ḡ.
  This audit re-derives that symbolically over ℚ(q) (§3).
- **N32 does not supply bar-evenness of mass².** N32 is a counted named choice: antiparticles are read at q⁻¹.
  Its own text says particle masses are *not* bar-invariant (the electron ratio is q⁶). "N32 bar-evenness of
  mass-squared" is Premise B's second field (`mass_sq_bar_even`) under a new name.
- **The probe uses measurement as a selector.** Its witness counts "both bar-broken arms excluded at >100σ vs PDG
  m_c" among its pass/fail assertions, and lists it under `unconditionally_proved`. The z-score is also circular:
  it sets the kept arm equal to the measured m_c by construction. Under the standing rules this must be moved to a
  comparison-only paragraph and cannot count as evidence for B.
- **The Lean does not derive the class fields of `BarEvenVertexConjugateMass`.** It does not even import or
  instantiate the class. Its one real contribution towards the class is that the nondegeneracy hypothesis `hreg`
  of `c10_eq_three_sq` holds over every ordered ring with 1 < q (`gj_bar_defect_strictly_positive`).

**Proposed label:** keep `conj:bar-even-vertex-conjugate-mass` as a **named hypothesis (Conjecture/Premise)**.
Restate #19208's capstone as "Premise B ⇔ bar-adjoint self-adjointness of M(g, g^C) (a reformulation)". Also
record a new negative: B is *incompatible* with reading "conjugate block" as the positive (C\*) Hermitian
conjugate at real q. See §6.

## 1. What #19208 proves, and from which hypotheses

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/F11PremiseBBarEvenYukawaBridge.lean` (850 lines,
11 public theorems). I read the code. I could not build it here because there is no `~/.elan`, so I did not
re-check the PR's "0 sorry" claim. Every proof I read closes by `ring`, `linear_combination`, `simp` or `linarith`
over `[CommRing R]` or an ordered commutative ring.

| theorem | content | hypotheses | assessment |
|---|---|---|---|
| `chiralOp_adjoint_involutive_and_antimul` | `(A†)† = A`, `(AB)† = B†A†` | any ring involution `bar` | true and generic: any involutive ring endomorphism of a commutative ring gives a transpose-type anti-involution of 2×2 matrices. Nothing about QOU. |
| `chiral_dirac_hermitian_iff_bar_adjoint` | `M(g,gC)† = M(g,gC) ↔ gC = bar g`; then `M†M = (g·bar g)I` | none beyond `bar` | **definitional**: the (2,1) entry of `M†` is `bar g`. |
| `chiral_framing_cancellation_general`, `gj_dirac_mass_sq_cancels_q4_framing` | `g·bar g = r²` for `g = ε qᵐ r`; for the GJ vertex, `g ḡ = [3]_q²`, `[3]_q = 3 + \|Q\|(\|Q\|+4)` | `q qi = 1`, `bar q = qi` | true; these are the identities `gj_norm` and `gj_sq_bar_defect` already in `BarEvenVertexConjugateMass`. |
| `georgi_jarlskog_reciprocity_and_charm_lepton_lock` | norm-form reciprocity and charm ⇔ lepton-square lock | P2, P3, P3′ in norm form **with c₁₀ already inserted** | true; it assumes c₁₀ = [3]_q² in its hypotheses `hP3`, `hP3'`. |
| `f11_f15_f16_cross_word_adjoint_lock` | `g² − ḡ² = [3][2]Y₈`, etc. | `q qi = 1` | true ring identities (also in #18910); coincidences of factorisation, not a mechanism. |
| `gj_bar_defect_strictly_positive` | `0 < (q⁸ − q⁻⁸)[3]_q²` | ordered ring, 1 < q | true. **Discharges `hreg`** of the B theorems on the physical side q > 1. |
| `premise_b_three_way_equivalence` | for `gC ∈ {bar g, g}`: bar-even `g·gC` ⇔ `M` bar-self-adjoint ⇔ `gC = bar g` ⇔ `g·gC = [3]²` | the D3 partner dichotomy as a hypothesis | true. The middle equivalence is definitional, and the others are `conj_coupling_eq_bar` restated. |
| `bar_broken_squares_strictly_separated_and_cpt_violating` | `0 < ḡ² < [3]² < g²`, `bar(g²) ≠ g²` | ordered ring, 1 < q | true. "CPT-violating" in the name is interpretation and is not proved. |
| `proton_pin_f11_c10_and_q8_bracket` | rational brackets at `110997 ≤ 10⁵ q ≤ 110998` | proton-pin interval | true; this is numerics only. |
| `f11_premise_b_conditional_capstone` | everything above | structure `F11PremiseBCStarAdjointReadingPremise` | see below. |

The capstone's hypothesis structure has these fields:

```lean
g_is_gj45 : g = gjVertex q qi
partner_dichotomy : gC = bar g ∨ gC = g          -- = BarEvenVertexConjugateMass.partner
dirac_cstar_hermitian : chiralAdj bar (diracYukawaOp g gC) = diracYukawaOp g gC   -- ≡ gC = bar g
boundary_P2 / boundary_P3 / boundary_P3'         -- norm forms, with g·gC
```

`dirac_cstar_hermitian` unfolds to `0 = 0 ∧ bar gC = g ∧ bar g = gC ∧ 0 = 0`, i.e. `gC = bar g`. Given that
field, `partner_dichotomy` is redundant. B's conclusion `N = g·gC = [3]_q²` then follows from `gj_norm` alone.
So **the capstone assumes the partner choice that B was introduced to make.** What it renames is the
conjugate-block choice D3 left open: "C\*-Hermitian". Calling that a derivation "from C\*-Hermiticity" is a
relabelling.

**Is "C\*-Hermiticity" a QOU-derived fact?** No. Nothing in QOU defines a C\*-structure on Yukawa operators. The
PR adds the bar-transpose as "the canonical C\*-Frobenius adjoint" in this file (`chiralAdj`), with no link to
any QOU definition. QOU has no conjugate-block mass operator `[[0, M], [M^C, 0]]` (R5-dirac; the folio text of
`conj:bar-even-vertex-conjugate-mass` says so too). And `PhotonBarClosure.vertex_not_bar_fixed` proves that a
chiral vertex is *not* bar-fixed. It is a **new assumption**. The PR's own probe labels the remaining input
"Physical Reading Identification", and its "stays conditional" list says the same. But the title ("derive
Premise B") and the witness status string `derived_from_cstar_hermiticity_and_n32_conditional_on_physical_reading`
overstate what was done.

**What is N32?** It is the counted named choice "antiparticles are read at q⁻¹" (`intro-named-choices.md`, row
N32), the single root bit of the register. Its row says the antiparticle's mass is read with q ↦ q⁻¹. It also
says that for the electron the particle/antiparticle trace ratio is q⁶, so masses read at one root are *not*
bar-invariant, and N32 is what restores CPT equality. N32 relates two readings. It does not state that a mass²
is bar-even, and its own example is a mass that is not bar-even. The N32 row also lists `c₁₀ = [3]_q²` among
the "bar-even observables", but that is true of the polynomial [3]_q² and is not a statement about which
polynomial the physical coupling is. **"N32 bar-evenness of mass²" is B's field `mass_sq_bar_even`, renamed.**

## 2. Does "Hermitian conjugate" in #19208 send g to ḡ or to g? (Contradiction with D3?)

In #19208, "†" is *defined* entrywise as `bar`, so it sends g to ḡ by fiat. D3 computed the actual coupling of
the conjugate block in the U_q(gl₅) module. That computation does not depend on any choice of adjoint. The
question is therefore which module-level operation the physical Hermitian conjugate is. The answer depends on
whether complex conjugation fixes q or inverts it:

- For **real q** (QOU: q₀ > 1, and #19208 itself works in an ordered ring with 1 < q), the compact Hopf
  \*-structure of U_q(gl₅) (E\* = FK, F\* = K⁻¹E, K\* = K) satisfies Δ∘\* = (\*⊗\*)∘Δ with no flip. I checked this
  on 10 ⊗ 5̄ in the script below. The conjugate representation is therefore built with x ↦ S(x)\*, which is
  anti-comultiplicative, so the conjugate of V ⊗ W is W̄ ⊗ V̄ ≅ W\* ⊗ V\*. That is the **rigid dual**, which reverses
  the legs and dualises the weights. An antilinear transport multiplies the basis-free double ratio by complex
  conjugation, and conj(g(q)) = g(q) because g has integer coefficients and q is real. So **the Hermitian-conjugate
  partner has coupling g**. This agrees with the direct computation in 5 ⊗ 10̄ (§3, case Cop), and the mass² ratio
  is g·conj(g) = g² = q⁸[3]_q².
- Only for **|q| = 1** does complex conjugation act as bar (q̄ = q⁻¹), so that g·conj(g) = g ḡ = [3]_q². R2 already
  noted this: "for |q| = 1 this is |g|²; for real q₀ it is a symmetrisation choice". QOU's q₀ is real and greater
  than 1.

The bar-adjoint is also not positive at real q > 1, so it is not a C\*-adjoint there. For
`M = [[0, h], [0, 0]]` with h = q − q⁻¹, the (R,R) entry of `M†M` is `bar(h)h = −h²`, which equals −441/12100 at
q = 11/10. A C\*-adjoint needs A\*A ≥ 0. Two more facts point the same way. Over ℝ the only ring endomorphism is
the identity, so `bar q = qi` with 1 < q has no model in ℝ. And bar does not preserve the order, since it sends
q > 1 to q⁻¹ < 1.

**Conclusion.** #19208 does not contradict D3's computation; it does not engage with it. It replaces "the
conjugate block's coupling" with a 2×2 matrix whose lower-left entry is *declared* to be bar g. Under the reading
for which the name "Hermitian/C\*" is earned at real q, the partner is g, and B's bar-evenness then *fails*
(`gj_sq_bar_defect`: g² − ḡ² = (q⁸ − q⁻⁸)[3]_q² > 0). So, read honestly, the PR's own equivalence theorem says:
**B ⇔ the conjugate block is the bar image ⇔ the "Hermitian conjugate" is taken with the |q| = 1 \*-structure.**
That reading conflicts with q₀ real.

## 3. Independent recomputation (sympy, exact over ℚ(q), q symbolic)

`A2-premiseB-check.py` is listed in the appendix and saved beside the thread report in the project folder. I wrote
it from scratch, without importing the D3 or R2 code. It uses minuscule Λ^k modules with the coefficient-1
basis, Δ(E) = E⊗K + 1⊗E, Δ(F) = F⊗1 + K⁻¹⊗F. Y₅ and Y₄₅ are the colour-invariant functionals that kill the 45-
and 5-submodules respectively. g is the basis-free double ratio, and the script checks that it is the same for
all three colours. Runtime is about 1 s. Output:

```
V  10(x)5bar   (Delta)         -q**2*(q**2 - q + 1)*(q**2 + q + 1)    -> g = -q^4[3]
Vop 5bar(x)10  (leg rev)       -(q**2 - q + 1)*(q**2 + q + 1)/q**6    -> gbar = -q^-4[3]
C  10bar(x)5   (dual wts)      -(q**2 - q + 1)*(q**2 + q + 1)/q**6    -> gbar = -q^-4[3]
Cop 5(x)10bar  (rigid dual)    -q**2*(q**2 - q + 1)*(q**2 + q + 1)    -> g = -q^4[3]
g*gbar - [3]^2 = 0
g^2 - gbar^2 - (q^8-q^-8)[3]^2 = 0
real-q compact *-structure: Delta(FK) == FK(x)K + 1(x)FK on 10(x)5bar (no flip): True
conj(g) at real q equals g (coefficients in Z): True
bar-adjoint: (M^dag M)_rr for M=[[0,h],[0,0]] = -(q - 1)**2*(q + 1)**2/q**2 ; at q=11/10: -441/12100 (<0: ...)
```

(Here −q²(q²−q+1)(q²+q+1) = −q²(q⁴+q²+1) = −q⁴[3]_q.)

This confirms D3's Klein-group law **symbolically in q**. D3 had it only at four rational values, and the folio
text of `conj:bar-even-vertex-conjugate-mass` notes that "the two readings ... are not derived for general q (they
come from an exact computation at four values of q)". The computation here closes that gap. It is a CAS
computation, not Lean. One consequence: the `partner` field of `BarEvenVertexConjugateMass` could become a
computed lemma once a U_q(gl₅) Λ-module layer exists in Lean.

## 4. Measured inputs, or a choice made by the miss, in the 115-dps probe

`computations/standard_model/f11_premise_b_bar_even_yukawa_probe.py` and its witness:

- **Inputs to the algebra:** only q₀, from the proton pin (the standard QOU calibration, `q0Anchor = "proton"`).
  Every algebraic assertion is exact or certified, and no fitted parameter enters the algebra.
- **Selection by the miss (rule violation):**
  - The assertion `bar_broken_arms_excluded_over_100sigma_vs_pdg2024_mc` is one of the 15 pass/fail checks of the
    witness. The `honest_scope_boundary.unconditionally_proved` list includes ">150 sigma exclusion of both
    bar-broken framing arms against PDG 2024 m_c(m_c)". The PR body reports the same as excluding the g² and ḡ²
    arms "at 360.9σ and 156.6σ".
  - That is measured data used to discriminate between the alternatives g ḡ, g² and ḡ², which the standing rules
    forbid. Labelling the block "comparison boundary" does not cure it while it is a pass condition and is listed
    as proved.
- **The z-score is circular and not meaningful:**
  - The code sets the kept arm's charm mass equal to the measured value (`mc_if_g2 = q0⁸ · m_c_exp`, compared
    against `m_c_exp`).
  - It then divides the factor (q₀⁸ − 1)·m_c by the experimental m_c error alone. This ignores the P1, P5 and P6
    inputs: the thresholds with k ∈ [6, 8] chosen by the miss, and RG running.
  - The R_GJ benchmark compares a unification-scale coefficient with a ratio of 2 GeV and pole masses.
  - The kept arm is not scored at all; see §7.
- **Proposed fix (not made here):**
  - Drop the assertion from the pass/fail set.
  - Move all PDG numbers into a separately headed comparison paragraph that scores all three arms by the same
    method, or scores none of them.
  - Change the status string to `reformulated_as_bar_adjoint_self_adjointness; premise_B_open`.

## 5. Does the Lean derive the class fields of `BarEvenVertexConjugateMass`, or assume them?

`BarEvenVertexConjugateMass` (PR 15476) has seven fields: `q_mul_qinv`, `bar_q`, `bar_qinv`, `bar_bar`, `partner`,
`mass_sq_eq`, `mass_sq_bar_even`. #19208:

- **does not import the module or mention the class in code.** It appears only in two docstrings. There is no
  instance, no constructor, and no theorem with the class in its type.
- **assumes** the bar data (`hbq`, `hbqi`, `hbar`, `hinv`) as hypotheses, and assumes `partner` verbatim as
  `partner_dichotomy`. It replaces `mass_sq_bar_even` by `dirac_cstar_hermitian`, which is equivalent to it given
  `partner` and `hreg` (`premise_b_three_way_equivalence`). `mass_sq_eq` is built into the shape of `boundary_P3`.
- **derives** none of the B fields from QOU objects. The one genuine gain is that `hreg`, a theorem hypothesis
  rather than a class field, is discharged for every ordered commutative ring with 1 < q.

Related PRs:

- **#18910:** ring identities only, all true: g ḡ = [3]², g² − ḡ² = [2][3]Y₈, and the Specht (2,1) sandwich. Its
  docstring's "strict bar-even norm selection under Premise B" just repeats B. It makes no claim that B is
  derived.
- **#18913:**
  - It edited the F11 row of `intro-named-choices.md`. The row now reads "Retired 2026-12-18 by premise B ... The
    open input is premise B itself". That is honest about the conditionality.
  - However, "Retired" plus "derived, not chosen" moves a counted F-choice into an uncounted named hypothesis.
    The ledger should count premise B wherever F11 was counted (see §6).
- **#19220:**
  - Its module docstring says #19208 is "closing `F11` Premise B". That is an overclaim and should be corrected.
  - Its "bar-odd parity" obstruction (Y_{2k} cannot be a bar-even Yukawa) uses bar-evenness of Yukawa norms as a
    constraint. That constraint is Premise B (or N32 read as in §1), so the obstruction is conditional on B too.
  - Separately, its 17-candidate y_e catalogue reports the "closest" candidates by distance to measured y_e and
    y_τ. That is fine only as comparison. It selects nothing for B.

## 6. Status of Premise B and proposed labels (proposals only — nothing changed)

1. **`conj:bar-even-vertex-conjugate-mass` (Premise B): keep as a named hypothesis.**
   - It is not a theorem. Its two content fields are logically equivalent to "the conjugate-block coupling is
     the bar image ḡ" (given the computed dichotomy), and no QOU object forces that.
   - Its present folio text ("The premise is not proved in the paper ... an added hypothesis") remains accurate
     and should stay.
   - Suggested added sentence: "PR #19208 reformulates B as self-adjointness of M(g, g^C) for the bar-transpose;
     this is equivalent to B, not a derivation. For real q > 1 the positive (C\*) adjoint fixes q, and the
     Hermitian-conjugate partner (the rigid dual) has coupling g, so B is incompatible with that reading."
2. **`F11PremiseBBarEvenYukawaBridge`:**
   - Rename the narrative from "derive Premise B from C\*-Hermiticity & N32" to "Premise B ⇔ bar-adjoint
     self-adjointness (reformulation) + identities".
   - Rename `F11PremiseBCStarAdjointReadingPremise.dirac_cstar_hermitian` to `dirac_bar_adjoint_self_adjoint`,
     or drop "C\*".
   - Note in the docstring that `chiralAdj` is not positive for 1 < q.
   - Rename "N32 bar-evenness" in `premise_b_three_way_equivalence` to "Premise B bar-evenness (`mass_sq_bar_even`)".
3. **Ledger:** F11 "Retired (derived from premise B)" is acceptable only if premise B appears as a counted or
   flagged named hypothesis in the same ledger. Otherwise relabel it "Restated as Premise B (named hypothesis)".
   The SM rows 25 and 26 stay **Conditional**, now on B plus the norm-form lock L.
4. **Witness and probe:** see §4. Remove the measurement-based assertion from the pass set, and change the status
   string.
5. **#19220 docstring:** change "closing F11 Premise B" to "reformulating F11 Premise B (still a named hypothesis)".
6. **New fact worth recording, from this audit and D3:** with the real-q compact \*-structure, the Hermitian
   conjugate of the GJ vertex is its rigid dual, with coupling g. So Premise B ⇔ "the mass partner is the
   Route-A C image at fixed leg order (or the |q| = 1 adjoint)". That is still the owner-ruling question D3
   raised, and it remains open.

**Next step.** One of two things would turn B into a theorem:

- (a) a QOU definition of the Dirac mass operator from which g^C = ḡ is computed, for example Route-A C at fixed
  leg order taken as the mass partner by definition, with an argument why the leg order is kept; or
- (b) an owner ruling that the relevant adjoint is the |q| = 1 (bar) \*-structure, stated as a named choice and
  counted.

Either way it is a choice until made, and should be labelled as one.

## 7. Comparison (measured numbers; used for nothing above)

The witness reports R_GJ,exp = m_μ m_d/(m_e m_s) = 10.394 ± 0.179 (at 2 GeV and pole masses). On the same,
methodologically inappropriate, scale the kept value c₁₀ = [3]_{q₀}² = 9.264 sits about 6.3σ away. The probe
reports z-scores only for the two rejected arms (61σ and 36σ). This asymmetry shows why such low-scale z-scores
cannot rank the arms. All three would need the same running and thresholds (P5/P6), and none should be used to
choose.

## Appendix: `A2-premiseB-check.py`

The script is also stored beside the thread report:
`/mnt/project-files/quark-mass-conditionals-2026-12-18/A2-premiseB-check.py`. Run it with
`python3 -I A2-premiseB-check.py` (sympy).

```python
#!/usr/bin/env python3
"""A2-premiseB: independent sympy re-computation (exact, over Q(q), q symbolic) of the
Georgi-Jarlskog double ratio g for the U_q(gl5) Yukawa vertex 10(x)5bar, its leg-order reverse,
its dual-weight image and its rigid dual; plus the positivity test of the 'C*-Frobenius'
bar-adjoint of PR #19208.  Written from scratch (does not import D3/R2 code).
Conventions: minuscule Lambda^k with coefficient-1 canonical basis e_S; E_i: (i+1 -> i), F_i: (i -> i+1),
K_i = q^{wt_i - wt_{i+1}}; coproduct Delta(E)=E(x)K+1(x)E, Delta(F)=F(x)1+K^-1(x)F.
Run: python3 -I A2-premiseB-check.py
"""
import itertools, sympy as sp
q = sp.symbols('q', positive=True)
N = 5
def wedge(k):
    B = [frozenset(c) for c in itertools.combinations(range(N), k)]
    return B
def wt(S): return tuple(1 if i in S else 0 for i in range(N))
def actE(i, S):
    if (i+1) in S and i not in S: return (S - {i+1}) | {i}
    return None
def actF(i, S):
    if i in S and (i+1) not in S: return (S - {i}) | {i+1}
    return None
def Kval(i, S): return q**(wt(S)[i] - wt(S)[i+1])

class Tens:
    def __init__(self, ks):
        self.ks = ks
        self.basis = list(itertools.product(wedge(ks[0]), wedge(ks[1])))
        self.idx = {b: n for n, b in enumerate(self.basis)}
    def weight(self, b): return tuple(x+y for x, y in zip(wt(b[0]), wt(b[1])))
    def E(self, i, vec):  # vec: dict basis->coeff
        out = {}
        for (S, T), c in vec.items():
            S2 = actE(i, S)
            if S2 is not None: out[(S2, T)] = out.get((S2, T), 0) + c*Kval(i, T)
            T2 = actE(i, T)
            if T2 is not None: out[(S, T2)] = out.get((S, T2), 0) + c
        return out
    def F(self, i, vec):
        out = {}
        for (S, T), c in vec.items():
            S2 = actF(i, S)
            if S2 is not None: out[(S2, T)] = out.get((S2, T), 0) + c
            T2 = actF(i, T)
            if T2 is not None: out[(S, T2)] = out.get((S, T2), 0) + c/Kval(i, S)
        return out
    def wspace(self, w): return [b for b in self.basis if self.weight(b) == w]

def vec_to_col(vec, basis):
    return sp.Matrix([sp.simplify(vec.get(b, 0)) for b in basis])

def hw_vectors(T, w):
    B = T.wspace(w)
    rows = []
    for i in range(N-1):
        imgs = [T.E(i, {b: 1}) for b in B]
        tgt = sorted({k for im in imgs for k in im}, key=str)
        if tgt:
            rows.append(sp.Matrix([[im.get(t, 0) for im in imgs] for t in tgt]))
    if not rows:
        return [{b: 1} for b in B]
    M = sp.Matrix.vstack(*rows)
    ns = M.nullspace(simplify=True)
    return [{b: c for b, c in zip(B, v) if c != 0} for v in ns]

def submodule_at(T, hwvec, hw, W):
    """span of F-words applied to hwvec landing in weight W"""
    def ok(w):
        d = [a-b for a, b in zip(w, W)]
        s = 0
        for x in d[:-1]:
            s += x
            if s < 0: return False
        return sum(d) == 0
    layer = {hw: [hwvec]}
    frontier = [hw]; seen = {hw}
    while frontier:
        nxt = []
        for w in frontier:
            for i in range(N-1):
                w2 = list(w); w2[i] -= 1; w2[i+1] += 1; w2 = tuple(w2)
                if not ok(w2): continue
                imgs = [T.F(i, v) for v in layer[w]]
                imgs = [v for v in imgs if any(sp.simplify(c) != 0 for c in v.values())]
                layer.setdefault(w2, []).extend(imgs)
                if w2 not in seen: seen.add(w2); nxt.append(w2)
        # reduce
        for w2 in nxt:
            B = T.wspace(w2)
            M = sp.Matrix.hstack(*[vec_to_col(v, B) for v in layer[w2]]) if layer[w2] else None
            if M is None: continue
            cols = M.columnspace(simplify=True)
            layer[w2] = [{b: c for b, c in zip(B, col)} for col in cols]
        frontier = nxt
    B = T.wspace(W)
    return [vec_to_col(v, B) for v in layer.get(W, [])]

def colour_invariant_functionals(T, W):
    B = T.wspace(W)
    eqs = []
    for i in (0, 1):
        for op, sh in (('E', -1), ('F', +1)):
            w0 = list(W)
            # source weight u with op(u) in W: E_i raises: u = W - alpha_i
            if op == 'E': w0[i] -= 1; w0[i+1] += 1
            else: w0[i] += 1; w0[i+1] -= 1
            src = T.wspace(tuple(w0))
            for s in src:
                im = T.E(i, {s: 1}) if op == 'E' else T.F(i, {s: 1})
                eqs.append([sp.simplify(im.get(b, 0)) for b in B])
    M = sp.Matrix(eqs) if eqs else sp.zeros(0, len(B))
    return B, M.nullspace(simplify=True)

def g_ratio(ks, slots, hw_small, hw_big):
    T = Tens(ks)
    W = T.weight(slots[0])
    assert all(T.weight(s) == W for s in slots)
    B, Ys = colour_invariant_functionals(T, W)
    assert len(Ys) == 2, len(Ys)
    Y = sp.Matrix.hstack(*Ys)  # columns = functionals (coeff vectors)
    hs = hw_vectors(T, hw_small); hb = hw_vectors(T, hw_big)
    assert len(hs) == 1 and len(hb) == 1
    vs = submodule_at(T, hs[0], hw_small, W); vb = submodule_at(T, hb[0], hw_big, W)
    def kill(vecs):
        A = sp.Matrix([[ (Y[:, j].T*v)[0] for j in range(2)] for v in vecs])
        ns = A.nullspace(simplify=True); assert len(ns) == 1
        return Y*ns[0]
    Y5 = kill(vb); Y45 = kill(vs)
    pos = [B.index(s) for s in slots]
    gs = [sp.factor(sp.simplify(Y45[pos[3]]*Y5[pos[a]]/(Y45[pos[a]]*Y5[pos[3]]))) for a in range(3)]
    assert all(sp.simplify(x - gs[0]) == 0 for x in gs)
    return gs[0]

full = frozenset(range(N))
q3 = q**2 + 1 + q**-2
cases = {}
# V: 10 (x) 5bar
cases['V  10(x)5bar   (Delta)']   = g_ratio((2, 4), [(frozenset({a, 4}), full - {a}) for a in range(4)], (2,1,1,1,1), (2,2,1,1,0))
cases['Vop 5bar(x)10  (leg rev)'] = g_ratio((4, 2), [(full - {a}, frozenset({a, 4})) for a in range(4)], (2,1,1,1,1), (2,2,1,1,0))
cases['C  10bar(x)5   (dual wts)']= g_ratio((3, 1), [(full - {a, 4}, frozenset({a})) for a in range(4)], (1,1,1,1,0), (2,1,1,0,0))
cases['Cop 5(x)10bar  (rigid dual)'] = g_ratio((1, 3), [(frozenset({a}), full - {a, 4}) for a in range(4)], (1,1,1,1,0), (2,1,1,0,0))
for k, v in cases.items():
    tag = 'g = -q^4[3]' if sp.simplify(v + q**4*q3) == 0 else ('gbar = -q^-4[3]' if sp.simplify(v + q**-4*q3) == 0 else '?')
    print(f'{k:30s} {v}    -> {tag}')
gV = cases['V  10(x)5bar   (Delta)']
print('g*gbar - [3]^2 =', sp.simplify(gV*gV.subs(q, 1/q) - q3**2))
print('g^2 - gbar^2 - (q^8-q^-8)[3]^2 =', sp.simplify(gV**2 - gV.subs(q, 1/q)**2 - (q**8 - q**-8)*q3**2))

# --- Hopf *-structure check for REAL q (compact form, E* = F K, F* = K^-1 E, K* = K):
# Delta is a *-homomorphism WITHOUT flip: (Delta E)^* = E^*(x)K^* + 1(x)E^* = FK(x)K + 1(x)FK = Delta(FK).
# Verify Delta(FK) = FK(x)K + 1(x)FK as operators on Lambda^2 (x) Lambda^4 for i = 0..3.
T = Tens((2, 4))
okstar = True
for i in range(N-1):
    for b in T.basis:
        # Delta(F K) b = Delta(F) Delta(K) b
        Kb = Kval(i, b[0])*Kval(i, b[1])
        lhs = {k: c*Kb for k, c in T.F(i, {b: 1}).items()}
        # (FK (x) K + 1 (x) FK) b
        rhs = {}
        S2 = actF(i, b[0])
        if S2 is not None: rhs[(S2, b[1])] = rhs.get((S2, b[1]), 0) + Kval(i, b[0])*Kval(i, b[1])
        T2 = actF(i, b[1])
        if T2 is not None: rhs[(b[0], T2)] = rhs.get((b[0], T2), 0) + Kval(i, b[1])
        keys = set(lhs) | set(rhs)
        if any(sp.simplify(lhs.get(k, 0) - rhs.get(k, 0)) != 0 for k in keys): okstar = False
print('real-q compact *-structure: Delta(FK) == FK(x)K + 1(x)FK on 10(x)5bar (no flip):', okstar)
# Under such a *, complex conjugation fixes q (q real), so an antilinear transport of the vertex
# couplings multiplies the double ratio by complex conjugation: conj(g(q)) = g(q), and lands in the
# reversed-order dual module (conjugate rep of V(x)W ~ W*(x)V* because x -> S(x)^* is anti-comultiplicative).
print('conj(g) at real q equals g (coefficients in Z):', sp.simplify(sp.conjugate(gV) - gV) == 0)

# --- Positivity test of the #19208 'C*-Frobenius' bar-adjoint (A^dag)_{ab} = bar(A_{ba}).
# Take M = diracYukawaOp(h, 0), h = q - q^-1 (bar h = -h). Then (M^dag M)_rr = bar(h) h = -h^2.
h = q - 1/q
barh = h.subs(q, 1/q)
val = sp.simplify(barh*h)
print('bar-adjoint: (M^dag M)_rr for M=[[0,h],[0,0]] =', sp.factor(val), '; at q=11/10:', val.subs(q, sp.Rational(11, 10)), '(<0: not a positive (C*) involution for real q>1)')
```
