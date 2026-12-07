# q-Gamma: where each form is defined, and the ideal structure behind it (2026-12-05)

Thread request (owner, q-Gamma thread, PR #11938): "the formalism for analytic continuation on the tower ... perhaps there's an ideal that's used to find the regions in which various forms of the function are defined ... I want a detailed view of that for qGamma."

Labels. **Derived** = proved in Lean in the corpus, no `sorry`. **Cited** = literature, not formalised. **Interpretation** = my reading, algebra checked by hand, not formalised. **Speculation** = labelled guess; not for production rows or proofs. No empirical inputs anywhere.

## 1. Where the discussion is in the corpus

No file contains a statement "continuation is governed by the ideal I". Searched: `folio/speculative-open-problems/`, `QOU/Core/*Atlas*`, `ArchimedeanStep`, `rh-*` blocks, `docs/audits`, `human-agent-discussions` (word search "ideal" near "continuation"). The closest passages:

| Where | What it says | Status |
|---|---|---|
| `riemann-hypothesis-framing/rh-cech-patching.md`, "Where it is defined" | For a decreasing chain of ideals (e.g. Habiro ideals `((q;q)_n)`), the levels at which a functional equation holds form an initial segment; the first failing level marks the boundary of the region where it is defined. | **Derived**: `MathlibExt.QuantumModularCech.definedLevels_downward` |
| `rh-quantum-modular-continuation.md` | A function is quantum modular *modulo* a subgroup `V` (real-analytic functions, or a tower ideal): the equation holds exactly modulo `V`; smaller `V` means it holds on a larger interior. Finite levels have no cohomology; the obstruction lives in `lim¹` over the tower. | **Derived** (`quantumModular_mono`, `isCoboundary_of_finite`, `isLimCoboundary_iff`) |
| `QOU/Core/CutAtlas.lean` | A function is patches with domains, overlaps up to a jump, excluded points with no accumulation. "Holomorphic" = no excluded points; "meromorphic" adds principal parts. | **Derived** (definitions plus `SingleValued`, `ExcludedDiscrete`) |
| `QOU/Core/QGammaAtlas.lean` | Sheets `j`, domain `a q^j ≤ q` and `c_j(a) ≠ 0`; poles `a = q^{-i}`. | **Derived** |
| `ArchimedeanStep.lean` | The only ideals are adic tower ideals (stages agree modulo decreasing ideals). | **Derived** |

So the remembered "ideal" is best matched by the **decreasing chain of ideals `V_n` in `definedLevels`** (Habiro-type), together with the **region structure of the atlas**. The corpus does not yet tie the two for q-Gamma. Section 4 proposes the tie and labels it.

## 2. The forms of Γ_q and where each is defined

Write `a = q^x`, `G_q(a) = Π_{k≥0}(1−q^{k+1})/(1−a q^k)`, `Γ_q(x) = G_q(a)(1−q)^{1−x}`.

| Form | Region | Status |
|---|---|---|
| Jackson / Euler product `(q;q)_∞/(q^x;q)_∞ · (1−q)^{1−x}` | `0<q<1`, all `x` with `q^x ≠ q^{-k}`; convergent product. On cuts, only on the patch `0 ≤ a ≤ q` (`x ≥ 1`), with tail rate `gRate`. | **Derived** on the patch (`qGammaStep`); formula **Cited** (Jackson 1905) |
| Backward functional equation `G_q(a) = G_q(qa)/(1−a)` | Sheet `j`: `a q^j ≤ q` and `c_j(a) = Π_{i<j}(1−a q^i) ≠ 0`. Overlaps agree. | **Derived** (`sheet_agree`, `qGammaAtlas`) |
| Poles | `a = q^{-i}`, i.e. `x = −i`, `i = 0,1,2,…`. One q-spiral, finite in every bounded region, accumulating only at `a = ∞`. So `Γ_q` is q-meromorphic, not holomorphic. | **Derived** (`qGammaAtlas_meromorphic`, `qGammaAtlas_not_holomorphic`) |
| Integer points | `Γ_q(n+1) = [n]_q!`, a polynomial in `q`, over any commutative ring. Defined at every `q`, including roots of unity. No continuation needed. | **Derived** (`qGammaNat`, `qPoch_eq` in PR #11938; `stage_at_q`) |
| Series: q-binomial theorem `Σ (a;q)_n/(q;q)_n zⁿ = (az;q)_∞/(z;q)_∞`, `|z|<1` | the product's expansion; defines the same function for `|z|<1`, analytic continuation in `z` beyond is via the product | **Cited** (Gasper–Rahman §1.3) |
| q-integral / q-beta | Askey's q-beta and q-gamma integrals on `(0, 1/(1−q))` for `Re x > 0` | **Cited** (Askey 1978; exact statement not re-read) |
| `q>1` form | Moak's `Γ_q` for `q>1` is built from the product in `q^{-1}` with a q-periodic correction; it is a *different function* agreeing on integers, not a continuation of the `q<1` one | **Cited** (Moak, *The q-gamma function for q>1*, Aequationes Math., 1980 per the special-functions index; volume and pages unverified; not re-read) |
| Roots of unity `q = ζ_N` | The Euler product is not defined (`(q;q)_n = 0` for `n ≥ N`). Only the integer-point polynomials `[n]!` survive, vanishing for `n ≥ N`. | Observation from `qPoch_eq`: `(q;q)_n = (1−q)ⁿ [n]!` is **Derived**; the root-of-unity reading is **Interpretation** |

Literature first: Jackson 1905; Askey, *The q-gamma and q-beta functions*, Applicable Anal. (1978; title, year and venue confirmed, volume 8 and pages unverified); Moak, *The q-gamma function for q>1*, Aequationes Math. (1980; volume and pages unverified), and Moak, *The q-analogue of Stirling's formula*, Rocky Mountain J. Math. 14(2) (1984) 403-413, DOI 10.1216/RMJ-1984-14-2-403 (verified; asymptotics for large |z|, uniform as q→1); Gasper–Rahman, *Basic Hypergeometric Series*, §1.3 and §1.10; Habiro, *Cyclotomic completions of polynomial rings*, Publ. RIMS 40 (2004); Zagier, *Quantum modular forms* (2010). Corrected 2026-12-05 after a web check: the Moak q>1 paper is 1980, not 1981, and the Stirling paper is a second Moak reference. Statements in all of these are still not re-read.

## 3. The ideal chain that the atlas already carries (Interpretation)

In `QGammaAtlas`, `c (j+1) a = c j a · (1 − a q^j)` (`prod_range_succ`, used in `sheet_agree_succ`). Over the polynomial ring `R[a]` (`R` any commutative ring containing `q`) this gives principal ideals

  `(c_0) = (1) ⊇ (c_1) = (1−a) ⊇ (c_2) = ((1−a)(1−aq)) ⊇ …`

a decreasing chain, like the Habiro chain `((q;q)_n)`. Three facts follow by inspection:

1. **The excluded locus of sheet `j` is `V(c_j)`**: `{a = q^{-i} : i < j}`. These loci increase with `j` and their union is the full pole set.
2. **Sheet `j` is defined over the localisation `R[a][1/c_j]`**, that is, on the principal open `D(c_j)`, together with the archimedean patch condition `a q^j ≤ q`.
3. **Two opposite monotonicities.** As `j` grows the patch `a q^j ≤ q` grows (covers more of `a ≥ 0`, `QGammaAtlas.covers`), while `D(c_j)` shrinks (more poles removed). The atlas needs both; the union over `j` of the sheet domains is `a ≥ 0` minus the poles.

Why this is a reading and not a theorem of the corpus: the chain inclusion and the locus statement are one-line algebra, but `QGammaAtlas` uses `c_j ≠ 0` at rational points and never states an ideal. Formalising 1 and 2 over a general commutative ring is a small task (PR #11938's thread owns Lean).

### How `definedLevels_downward` applies to q-Gamma (Interpretation, hand-checked; added after owner question)

`definedLevels S V f` asks at which levels `n` the defect `f - f|γ` lies in `V n`, for a decreasing chain `V`. Two cases:

1. **The limit function `G_q`.** The shift `a ↦ qa` gives the defect `G_q(a) - G_q(qa)/(1-a)`, which is zero where the equation is read (section 2). So the defect lies in every `V n` and `definedLevels` is all of ℕ. Applied to the limit, the theorem is trivially true and says nothing.
2. **The stages `P_n`.** From `P_n(qa)(1 - a q^n) = (1-a) P_n(a)` (Lean: `stage_fe`) the defect of stage `n` is
   `(1-a) P_n(a) - P_n(qa) = - a q^n P_n(qa)`.
   It lies in the `q`-adic ideal `(q^n)` and, treating `a` as an indeterminate, not in `(q^{n+1})`. So with the chain `V_m = (q^m)` the stage-`n` equation holds exactly on levels `m ≤ n`, and level `n+1` is the first failure. The "depth" of `P_n` is `n`, it grows with the tower, and the limit has infinite depth. This is the intended reading of "the region where it is defined" for the *tower* form, and it is the content of `stage_fe` seen through `definedLevels`.

Not stated or checked in Lean in this form, and the chain `(q^m)` is a choice: whether the Habiro chain `((q;q)_m)` gives the same depth is not checked. The ideals `(c_j)` of this section locate poles; they are not the `V_n` of `definedLevels`.

### How this meets `definedLevels` (Speculation, labelled)

`definedLevels_downward` is about a chain `V_n` of **subgroups of the function module** and the levels `n` where a functional equation holds modulo `V_n`. The `c_j` chain is a chain of ideals of the **coordinate ring**, whose zero loci cut the domain. They are different objects. A bridge would take the module `M` to be functions on `a`-space with `V_j` = those vanishing to the order forced by `c_j`, so "the equation `G(qa) = (1−a)G(a)` holds modulo `V_j`" would say the poles seen so far are accounted for. I have not found this stated anywhere, and I have not checked that it is true. Do not use it as a premise.

A second, sharper speculative link: `P_n(a) = (q;q)_n/(a;q)_n`, so the stage numerator is exactly the Habiro generator `(q;q)_n`, and the denominator `(a;q)_n` at `a = q^j` equals `(q;q)_{n+j−1}/(q;q)_{j−1}`. Hence `P_n(q^j) = (q;q)_n (q;q)_{j−1}/(q;q)_{n+j−1}`, a ratio of Habiro generators. That identity is hand-derived from the definitions and is **Interpretation**; whether the Habiro filtration controls the *convergence regions* of `P_n` is **Speculation**.

## 4. What is proved, cited, and not claimed

- **Derived**: patch, functional equation on cuts, sheets and overlaps, pole set and no accumulation, integer values `[n]!`, `(q;q)_n = (1−q)ⁿ[n]!`, `definedLevels_downward`, finite-level vanishing of `H¹`, the `lim¹` criterion.
- **Cited, not formalised**: Jackson's formula, Askey and Moak, Bohr–Mollerup-type uniqueness, multiplication formula, the q-reflection with a periodic theta factor.
- **Interpretation**: the ideal chain `(c_j)`, `V(c_j)`, localisation, the root-of-unity reading.
- **Speculation**: the bridge from `(c_j)` to the `V_n` of `definedLevels`; Habiro control of convergence of `P_n`.
- **Not claimed**: any link to the Bring surface or to physical values; the `q→1⁻` limit.

## 5. Next steps (for the q-Gamma Lean thread)

1. State `c_{j+1} = c_j (1−a q^j)` and `V(c_j)` as ideals over `R[a]`; prove the chain and that sheet `j` is defined exactly on `D(c_j)` intersected with the patch. Small, division-free.
2. Decide whether the module-level bridge in section 3 is worth stating; if so, state it as a `conjecture` carrier first.
3. Check Moak and Askey statements in the sources before the Cited rows are used anywhere.
