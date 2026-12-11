# Mass tower and trace formula on the full adeles (2026-12-05)

**Type:** literature-first analysis note plus one small Lean file. No compute, no content blocks (so no KG node change), no number moves.
**Asked by:** ofri (project thread "Mass tower and trace formula on the full adeles"), from the generation-symmetry thread: "Do we have the mass tower / trace formula on the full adeles?"
**Tags:** `[classical]` published, cited. `[corpus]` already in this repo. `[derived]` my deduction from classical or corpus statements. `[conjectural]` open.
**Citation warning:** the classical statements in §3 are from memory. Keys present in `folio/references/`: `tate1967`, `connes1999-trace-formula`, `selberg1965`, `weil1952`, `bost-connes1995`, `connes-consani2020-weil-archimedean`. Only the last has full text in `library/`. Arthur, Jacquet–Langlands and Deninger are not in the bibliography at all. Page-level details are unchecked.

## 0. Short answer

**No.** The mass tower exists at exactly one place, the real place `q = q₀`, and no trace formula in the Selberg, Arthur or Connes sense exists anywhere in the corpus. What the corpus has is two different things that are both called "adelic" and neither is this one (§1). The natural adelic object attached to the mass tower is **not** the adeles of ℚ. It is the adele ring of the function field **ℚ(q)**, whose places include the cyclotomic places `Φ_m(q) = 0` where the Hecke algebra stops being semisimple and the Temperley–Lieb quotient lives (§2). The real value `|tr_M(β)(q₀)|` is then an evaluation, not a place, and it joins the global picture only if `q₀` is algebraic, which the corpus neither states nor excludes (§2.3). The smallest statement that can be written and checked is conditional on a global point and is in `QOU/Core/AdelicMassPlaces.lean` (§5).

## 1. Inventory

| Item | Where | What it is | Adelic? |
|---|---|---|---|
| Mass = `|tr_M(β)|` | `mass-theory/markov-trace-frobenius-selection.md`, `mass-endomorphism/categorical-mass-markov-comparison.md` | `tr_M = Σ_λ y_λ χ_λ` on `H_n(R,q)`, `z = q³/(q²+1)`, `y_(n−k,k) = [n−2k+1]_q/[2]_q^n`, `y_λ = 0` for `ℓ(λ) ≥ 3`; radical of the pairing is the TL ideal | values lie in `R = ℤ[q^±1][1/(q²+1)]`; evaluated at one real `q₀` |
| Mass tower, M1–M6, unknowns ledger | `docs/coordination/2026-12-05-mass-tower-milestone-inventory.md`, `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` | the open derivation gaps and their owners | none of them is a place-by-place statement |
| Step-8 convergence, E₀ tower sum | M4 owner thread; `1/(1−ħ²)` derived | a convergent series at the real place | real place only |
| Adelic Reeb restricted product | `stochastic-mechanics/adelic-reeb-restricted-product.{md,ts,lean}`, `adelic-tate-squeeze`, `adelic-tate-motivic-dual` | `ord_𝔸(f) = Σ_v ord_v(f_v)` over places of ℚ, in one abstract value group Γ | places of ℚ, but about ω-orders of the Reeb infinitesimal, over an abstract Γ, with no mass and no Hecke algebra |
| `ArchimedeanStep` / `SeminormedAdelicStep` | `QOU/Core/ArchimedeanStep.lean` (owner, 2026-12-04) | "finite places" = a tower of stages agreeing modulo decreasing ideals (`AdicCut`, e.g. `((q;q)_n)`); "real place" = one located cut with one tail bound | **q-adic, not p-adic.** The finite places there are the ideals of a tower in a ring `R`, not primes of ℚ |
| q-Gamma, Euler-product cut, one real-place statement | `docs/audits/2026-12-05-q-gamma-*.md` (esp. `one-statement-and-what-does-not-fold`), `Core/QGammaEulerTower.lean`, `Transcendental/Core/QGammaEulerProductRate.lean` | the realised Euler-product stages are a located cut | same split: algebraic tower plus one real tail |
| Tate curve, group-scheme view | `docs/audits/2026-12-05-group-scheme-view-of-continuation-and-associators.md` (PR 12072) | `Γ_q` equations as line-bundle data on `E_q = ℂ*/q^ℤ`; associators in the BCH group | classical Tate curve; no mass |
| Rational associator denominators | `docs/audits/2026-12-05-rational-associator-natural-denominators.md` | cites the adelic split of `ArchimedeanStep` for natural denominators | denominators only |
| 2-adic degeneration of Bring | `docs/audits/2026-12-04-bring-2adic-degeneration.md` | Néron model, Tate curve at 2 for the Bring curve | a genuine finite place, for the curve, not for the mass |
| Spectral trace formula | `quantum-observable-universes/algebraic-substrate-intro.md`, `speculative-open-problems/q-geometric-langlands/spectral-trace-intro.ts` | "relates the q-zeta function of A to the Chebyshev function of the Reeb flow" | stated in a speculative chapter, no proof, no mass |
| Classical Riemann zeta, Bring zeta | `stochastic-mechanics/classical-riemann-zeta.*` | Euler product, `ζ(s)ζ(s−1)/L(E,s)⁴` for 50a1 | Hasse–Weil only |

Searches (fixed strings over `folio/`, `docs/`, `library/INDEX.md`): `Selberg` 35 files, `trace formula` 70, `explicit formula` 61, `Lefschetz` 165, `Gutzwiller` 0, `Deninger` 0, `Jacquet` 0, `adele class` 1. Hits for the first three are dominated by finite-group character theory (Frobenius, `S_5` harmonic types), Weil bounds, and Connes distance blocks. I did not open all 35 `Selberg` files; the ones I read (`markov-trace-frobenius-selection`, `algebraic-substrate-intro`, `feynman-classical-limit-interpretation`) are not the Selberg trace formula. This is a **measured absence on the surfaces named**, not proof that no file mentions it. What separates the two readings: an agent opening the remaining `Selberg` hits.

**Finite trace formula that does exist `[corpus]`.** `tr_M = Σ_λ y_λ χ_λ` is a spectral expansion over Wedderburn blocks. The geometric side is the Ocneanu expansion of `tr(T_w)` in `z` and `h = q − q⁻¹`. Both sides are finite sums over a semisimple algebra. It is a trace formula only in the finite-group sense (the Frobenius character formula), with no continuous spectrum, no orbital integrals, and no group.

## 2. What "on the full adeles" could mean

### 2.1 Reading A: the adeles of ℚ

Places `v ∈ {∞} ∪ {p}`. The mass tower would be adelic if each `v` carried a ring map `ev_v : R → K_v` (`K_∞ = ℝ`, `K_p = ℚ_p`), a local mass `|ev_v(tr_M(β))|_v`, and the local data were tied by one global object. **Corpus status:** only `ev_∞` exists, with `q ↦ q₀`. A p-adic place needs a choice `q_p ∈ ℚ_p` (or a finite extension) with `q_p² + 1 ≠ 0`. **Correction (2026-12-05, after the first merge):** the corpus does contain one p-adic choice, and the first version of this note missed it. `folio/quantum-observable-universe/models-of-qous/p-adic-realisation.md` (`ex:p-adic-realisation`, an *example*, not a theorem) realises the archimedean tuple over `ℚ_p` with `C` = F-isocrystals and the aether parameter specialised to `q = p^{-v_p(det φ)}`, a *prime-power* `q`, as opposed to the real pin; `braids-and-knots/braid-base-field.md` states that the same braiding exists on `Rep(SU_{q(p)}(2))` over `ℚ_p`. So a per-place `q_p` is already written down, and it is a prime-power value tied to the place, not a global point. Two consequences, both `[derived]`: (i) the family `{q₀ at ∞, p^{-v_p(det φ)} at p}` has no common global point, since `q₀` is not a power of `p` for any `p`, so `product_formula_of_global_point` does not apply to it and the mass tower there is a *family of independent local realisations*; (ii) at `q = p` the Hecke algebra is `End_{GL_n(𝔽_p)}(Ind_B 1)` (Reading D), which is the natural bridge. I did not check whether the example's `Rep(SU_q(2))` carries the Markov trace at `z = q³/(q²+1)` with these `q`; that is the first thing to verify. Otherwise: `q₀` is pinned by the proton or muon ratio, which is real data at the real place.

### 2.2 Reading B: the q-adic "finite places" of `ArchimedeanStep`

This is what the repo's own adelic shape means: ideals `((q;q)_n)` in a ring. It is an adic filtration of `R`, not a place of ℚ. **Corpus status:** exists for the transcendental functions (q-Gamma, q-exp, polylog cuts). For the mass tower itself the analogue is the c_k / Habiro ladder, whose ownership and status are in the Q_β sections of `AGENTS.md`; I did not re-derive anything.

### 2.3 Reading C (new, `[derived]`): the adeles of the function field ℚ(q)

`tr_M(β)` is a rational function of `q` with denominators powers of `q²+1`, by Ocneanu with `z = q³/(q²+1)` (`[corpus]`). So the mass tower is a family of elements of the **global field ℚ(q)**, and its own adelic structure is that of ℚ(q):

* Places of ℚ(q) over the constant field ℚ: `q = ∞`, and one place per monic irreducible polynomial `π(q) ∈ ℚ[q]`, of degree `deg π`. These include `q = 0`, the cyclotomic places `Φ_m(q)`, and in particular `Φ_4 = q²+1`, the denominator of `z`.
* **Product formula `[classical]`:** for `f ∈ ℚ(q)^×`, `Σ_v ord_v(f)·deg v = 0` (a principal divisor has degree 0). Written multiplicatively with `|f|_v = c^{−ord_v(f)·deg v}` it is `∏_v |f|_v = 1`.
* The places that matter physically are the cyclotomic ones: `[k]_q = 0` at `q²ᵏ = 1`, `q²+1 = 0` is where `z` blows up, and these are where the Hecke algebra is not semisimple and the TL quotient or the Verlinde (root-of-unity) truncation takes over. The note `2026-11-30-mtower-open-questions.md` already records one instance: `([ℤ/13, q=4], [3]_q = 0)`.
* There is **no archimedean place** of ℚ(q) over constant field ℚ. The real evaluation `q ↦ q₀` is a field embedding `ℚ(q) ↪ ℝ` if `q₀` is transcendental (and then an injection, not a place of ℚ(q)). If `q₀` is algebraic it factors through the number field `ℚ(q₀)` and is one of its real places.

So: the mass at `q₀` is the archimedean absolute value of the image of a global-field element under one chosen embedding. The adelic statement is a statement about **heights**: the product over all places of ℚ(q₀) (when `q₀` is algebraic) of `|tr_M(β)(q₀)|_v`, taken with local degrees, is 1 for nonzero values. Whether `q₀` is algebraic is **not** stated in the corpus (`q₀` is the solution of `Vol(4₁)/ħ_q² = m_μ/m_e` with a transcendental-looking `Vol(4₁) = 2·Cl₂(π/3)`; I do not know a transcendence or algebraicity result for it and make no claim).

### 2.4 Reading D: a place-p picture from the Hecke algebra itself `[classical, from memory]`

For a prime power `q = p^k`, `H_n(q) = End_{GL_n(𝔽_q)}(Ind_B^{GL_n} 1)` (Iwahori, Curtis–Iwahori–Kilmoyer). The Iwahori–Hecke algebra of `GL_n(ℚ_p)` is the affine extension of this finite algebra with parameter `p`. So a mass-tower object at the place `p` would live on the **affine** Hecke algebra, not on `H_n`. The corpus holds affine-Hecke Plancherel sources (`arxiv-1110.6212v2`, per the library notes) and a Plancherel / Δ_λ arc, but I did not check whether any of it uses `q = p`.

## 3. Literature first

Statements below are `[classical]` and from memory unless a bib key is given.

* **Tate's thesis** (`tate1967`): the global zeta integral of a Hecke character is a restricted product of local zeta integrals, with local functional equations and a global one via Poisson summation on the adeles. This is the template for "mass as an Euler product over places". Classical content: a `GL₁` object. The corpus's `adelic-tate-squeeze` already uses it, for orders only.
* **Weil, explicit formula** (`weil1952`): relates a sum over zeros of an L-function to a sum over prime powers, with an archimedean term. A trace-formula-shaped identity for `GL₁`.
* **Selberg trace formula** (`selberg1965`) and its adelic generalisation by **Arthur**: spectral side (discrete plus continuous) equals geometric side (conjugacy classes, orbital integrals, plus unipotent and boundary terms) for `G(𝔸)` acting on `L²(G(ℚ)\G(𝔸))`. Classical content: needs a group, a discrete subgroup, a test function with local factors at every place.
* **Jacquet–Langlands**: transfer between `GL₂` and a quaternion algebra by comparing two trace formulas, using that each local Hecke algebra acts. It is the standard model of using a trace formula to relate objects at the place level.
* **Connes' trace formula** (`connes1999-trace-formula`, `bost-connes1995`): on the adele class space `𝔸/ℚ*`, a Lefschetz-type trace formula for the scaling action whose geometric side reproduces the Weil explicit formula (conditional to RH in one direction). The archimedean part is made explicit in `connes-consani2020-weil-archimedean` (in `library/`).
* **Deninger's programme:** a dynamical or cohomological reading of the explicit formula, with a conjectural foliated flow whose closed orbits are primes and a Lefschetz formula for its "Frobenius". Conjectural.
* **Finite-field analogue:** Grothendieck–Lefschetz: `Σ_i (−1)^i Tr(Frob | H^i_c) = #X(𝔽_q)`. This is the one trace formula that is a theorem and matches the shape of `tr_M = Σ_λ y_λ χ_λ` best. For `q = p^k`, a character of `H_n(q)` evaluated at `T_w` has a point-counting reading on the flag variety. I state this as a pointer, not as a claim about `y_λ`.

**What is classical and what is QOU-specific.** The product formula for ℚ(q), Tate's local-global factorisation, the explicit formula, and Grothendieck–Lefschetz are classical. What would be QOU-specific is a statement that `|tr_M(β)(q₀)|` (or `E₀`, `L_q`, the c_k ladder) is the real component of a global object, and a place-wise factorisation of the whole tower. None of the classical formulas needs the Markov trace.

## 4. What is missing

1. **A choice of global point.** Everything adelic about the tower waits on whether `q₀` is algebraic (then a number field, all embeddings, all finite places) or transcendental (then Reading C only, with no link between `q₀` and the places of ℚ(q)). This is a question about the CAL-2 pin and is an owner matter; I do not propose either answer. The CAL-1/2/3 discipline stays: no value of `q₀` is chosen here.
2. **A group.** An Arthur–Selberg formula needs `G(𝔸)` and a discrete `G(ℚ)`. The corpus has `S_n`, `B_n`, `GL_n(𝔽_q)` for a finite `q`, and the Bring surface, and no group over ℚ whose adelic quotient carries the mass tower. The Jacquet–Langlands analogy needs both sides to be given.
3. **A trace functional that is a character at every place.** The Markov trace is one functional on `H_n` at one parameter. A place-by-place trace needs a prescription for `z` at each place compatible with the global `z = q³/(q²+1)`. It is automatic in Reading C (the same rational function), and undefined in Reading A.
4. **Archimedean term.** In Connes' formalism the archimedean part is nontrivial (`connes-consani2020-weil-archimedean`). The corpus's real-place work (located cuts, q-Gamma Euler tower) is the right neighbourhood, but nothing connects a located cut at `q₀` to a distribution on the adele class space.
5. **Whether the tower is a Euler product at all.** The q-Gamma audit records that `|q| = 1` is a natural boundary for the Euler product (no-go, not an input). A mass-tower Euler product over the cyclotomic places would meet the same boundary at `|q| = 1`; `q₀ > 1` is outside it, which is the useful half.

## 5. The smallest conditional statement, and what is checked

`QOU/Core/AdelicMassPlaces.lean` (core only, no Mathlib). It contains no number from measurement.

* A structure `PlaceFamily` of: a type of places, a family of local fields given as types, local evaluations, and local absolute values into a multiplicative type.
* `LocalMass`: the mass at a place is the local absolute value of the local image of one trace value.
* **Theorem `product_formula_of_global_point`:** if the local evaluations all factor through one *global point* `g : R → F` (that is, `ev_v = ι_v ∘ g`) and `F` satisfies a product formula as a hypothesis (the classical statement for number fields or for ℚ(q)), then the masses of every trace value satisfy the product formula.
* **Theorem `no_global_point_no_claim`** is *not* stated, because a negative statement of that kind would be the over-narrow refutation the repository rules out. The note's §4 item 1 is the honest form: the formula is unavailable until a global point is chosen.

This is bookkeeping, not mathematics: the proof is function composition. Its value is to fix the **shape** of the claim so that the real content (a global point, and the classical product formula it feeds) is the only open input, named as a hypothesis, never as Derived. It does not use `q₀`, `tr_M` or any Hecke algebra. A Mathlib version stating the product formula for ℚ(q) (principal divisors have degree 0) is the natural next step and needs the olean cache.

**Verification run:** `lean -DautoImplicit=false -s 65536` on the file, exit 0, and `#print axioms` shows no `sorryAx` (command and output in the PR body).

## 6. Coordination

* **q-Gamma thread** (`cmsg_011bkBLBMGfXd4kzKFRJBWKuV1Gd5M8qRhFV86iJ54dbk3`): Reading B is its Euler-product cut. The `|q| = 1` no-go there is the same boundary as §4 item 5 here.
* **ln filtration thread** (`cmsg_011bkBLBMGfXd4kzKFRJBWKu9Axon8CamDTn6jpsSEgFJN`): a weight filtration on `R` by `ln` would be the filtration to compare with the order filtration at the cyclotomic places of §2.3.
* **Group-scheme note** (PR 12072): the Tate curve `E_q` is the base on which `Γ_q` becomes a bundle; Reading C is the arithmetic of the function field of the `q`-line under it.
* **Analytic strangler epic** (`cmsg_011bkBLBMGfXd4kzKFRJBWKuEXfjYUdNXoqD5Ph6NDWmNL`): this note adds no analytic statement; the one real-place tail bound stays where it is.

## 7. Decisions this note does not take

Whether `q₀` is to be treated as algebraic, and whether the mass tower should be extended to the affine Hecke algebra at a prime, are owner calls and change no number here. Default if nobody answers: nothing changes, and the corpus keeps the real place only.
