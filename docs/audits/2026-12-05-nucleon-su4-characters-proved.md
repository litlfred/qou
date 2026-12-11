# Nucleon characters proved in Lean, and what they do and do not give the binding compute (2026-12-05)

Lean: [`QOU/Nuclear/NucleonSU4Characters.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NucleonSU4Characters.lean)
(core Lean, no Mathlib, no `sorry`; `lean -DautoImplicit=false -s 65536` exit 0, 25 s; `#print axioms`: the finite
`decide +kernel` results use no axiom, the polynomial identities use `propext, Classical.choice, Quot.sound`).
Independent cross-check: `computations/probes/nucleon_su4_p_shell/` (Python, exact integers, different method: semistandard
tableaux and hook-content dimensions; asserts agree with the Lean statements; table in `out.txt`, data in `result.json`).
No measured value enters any statement. AME2020 is not read. **Nothing is wired; no scored number moves.**
Builds on PR 12051 (table `2026-12-05-nucleon-su4-character-table.md`), PR 12064 (class
`SU4ExtensionOfIsospinEdgeClasses`, no instance), PR 12066 (Dirac/Kostant s-shell, open), and the corpus files
`2026-12-04-wigner-spatial-symmetry-ordering.md`, `SU4CasimirIsAffineInPairCount.lean`,
`2026-12-05-isospin-bond-classes.md`, `2026-12-03-strand-level-audit.md`.

## Literature (read first)

Wigner, Phys. Rev. 51 (1937) 106 (supermultiplet; spatially symmetric diagrams lie lowest when the exchange force is attractive);
Racah 1943 (Casimir operators); Elliott, Proc. R. Soc. A 245 (1958) 128 (SU(3) of the oscillator shells); Franzini and Radicati,
Phys. Lett. 6 (1963) 322 (SU(4) breaking by spin-orbit in heavy nuclei); Hecht and Pang, Nucl. Phys. A 137 (1969) (supermultiplet
mass formula, Wigner energy); Talmi, *Simple Models of Complex Nuclei* (1993); Frobenius, Jucys 1974, Murphy 1981 (the class sum of
transpositions acts on the Specht block by the content sum). The corpus already carries the Hecke form of the last one (library
`arxiv-2507.19896v1`, quoted in the Wigner-ordering audit). I read these by their statements as recorded in the corpus audits and
in my own knowledge of them; I did not re-read the original papers this session, so treat the citations as pointers.

## Proved (all in the one Lean file)

| Statement | Lean name | What it says |
|---|---|---|
| Casimir is twice the pair-exchange content | `casimir4x_eq_content` | for **every** shape with ≤ 4 rows, `4 C₂ = 8·content + 16 n − n²` |
| Most symmetric shape | `casimir4x_symmetric_shape` | rows `(a+u, a+v, a−v, a−u)`: `4 C₂ = 4(S² + T² + 2S + 4T)` (the closed form of PR 12051, now proved for all `a, u, v`) |
| s-shell | `sShell_dims`, `sShell_casimir`, `sShell_branching(_dim)` | `[1^k]`: dim `1,4,6,4,1`; `4 C₂ = 0,15,20,15,0`; branching to `SU(2)_S×SU(2)_T` is the Wigner table, equal to the Kostant–Dirac list of PR 12066 |
| s-shell Casimir is affine in the pair count | `sShell_casimir_affine`, `sShell_content` | re-derives the corpus lemma, and shows content `= −(pair count)` |
| p-shell shapes | `box_count`, `box_by_size` | exactly **35** Pauli-allowed orbital shapes (the `3 × 4` box), by size `1,1,2,3,4,4,5,4,4,3,2,1,1` |
| p-shell is complete | `pShell_howe`, `pShell_total` | `Σ dim SU(3)(α) · dim SU(4)(α′) = C(12, m)` for every `m = 0..12`, total `4096`: the 35 pairs are the whole Pauli-allowed Fock space, nothing missing, nothing extra |
| Branching of all 35 | `branching_dim_sum` | `SU(4) ↓ SU(2)_S×SU(2)_T`, computed from Gelfand–Tsetlin patterns, has positive multiplicities and reproduces each dimension |
| Exchange signs | `pShell_content_opposite`, `pShell_casimir_content` | content of the orbital shape is minus that of its conjugate on all 35, so `P^σP^τ = −P^r`, and the Casimir identity holds on all 35 |
| **Negative** | `pairClass_even_in_t`, `pairClass_not_su4_even/odd` | a sum over like/unlike pair **classes** depends on `t = N − Z` only through `t²`; it equals `κ(t² + 8t)` for all even (or all odd) `t` only if `κ = 0` |

Not proved in Lean: that the transposition class sum acts by the content sum (cited above), and that any nuclide's ground state
lies in a given shape (dynamics). The Hecke (`q ≠ 1`) version of the Casimir–content link is not formalised here; the
corpus has the multiplicative Jucys–Murphy statement and `WignerContentOrdering` proves the ordering for `q > 1`.

## Link to the Hecke and braid representations

The nucleon-level group is `S_A` acting on spin-isospin; its irreps are the `≤ 4`-row shapes above. The strand-level Hecke
algebra `H_{3A}(q)` is a different object (production keeps only the ≤ 2-row blocks of `S_{3A}`, per the dropped-shape audit).
The two meet at one place: the pair-exchange class. `casimir4x_eq_content` says the SU(4) Casimir *is* that class sum
(twice its eigenvalue, plus a term in `n` alone). The corpus's Wigner-ordering result writes the contact pair force as
`S_ij = α + β P^r_ij + γ l_i·l_j` and gets the spatial energy `−wβ Σ_{b∈f} c(b)` on the orbital diagram `f`. Combined with
`pShell_content_opposite`, that is `+wβ · content(f′)` on the spin-isospin diagram `f′`, i.e.

`E_exch = (wβ/2) · C₂(f′) + (affine in n)`, equivalently `κ = wβ/8` against the doubled-unit `casimir4` of PR 12064.

So the answer to "does the asymmetry term follow the SU(4) Casimir" is **yes in the exchange sector** (derived inside the 0p
contact reading, in the SU(4) limit `w₁₀ = w₀₁`), and **no in the pair-class sector** (proved). The two are different operators.

## Derivation: what is and is not fixed

1. **Shape: derived.** The linear term. A pair-class (like/unlike, charge-diagonal) energy has no term linear in `|N − Z|`
   (`pairClass_even_in_t`); an isospin-invariant two-body force gives `T(T+1)` (linear coefficient `2κ` in doubled units);
   the SU(4) exchange gives `T(T+4)` (`8κ`). The extra `6κ t = 12κ T` is exactly the Wigner `|N − Z|` term. This is the
   "pairing- or cusp-shaped object" PR 12051 flagged, now with its operator named: the spin-isospin exchange `P^σP^τ`.
2. **The production edge classes cannot carry it.** The production like/unlike weights are charge-diagonal pair classes, so by
   the Lean theorem no choice of their weights realises the class of PR 12064 except `κ = 0`. The strand-level audit adds that the
   0.788 like/pn ratio is a weight-arm artefact and the bond itself is charge independent (1.152 with the zero point removed),
   which is the SU(4)-symmetric pair, again with no exchange content. The linear term has to come from a **new operator**, not
   from re-weighting the existing edge classes.
3. **Scale: not derived.** The coupling `κ = wβ/8` uses the channel weights of the V(2)³ contact reading, `w₁₀ = 0.0079585`,
   `w₀₁ = 0.0034676`, `β = 2/5`. Those are the weights that leave the `T = 1` splitting 122× short (`2026-12-04-wigner-spatial-symmetry-ordering.md` §4). So the
   derivable coupling is the bare `h³` scale, not the physical one; raising it to the needed size is the energy-unit problem
   (bean `qou-frso`, `qou-mbfv`, "U-1" in the project notes) that is still open. Choosing `κ` to match AME2020 would be a fit
   and is not done.
4. **One coupling is already contradicted inside the corpus.** The class has one `κ`. The corpus weights have
   `w₁₀ / w₀₁ = 2.30`: SU(4) is broken by about 40 % in the model's own pair channels. A single-`κ` instance is therefore
   false for the corpus as it stands. The natural repair is two couplings, `E = κ C + λ T(T+1)`; then the `s = 0` restriction is
   `(κ+λ) t² + (8κ + 2λ) t`, the quadratic coefficient can be matched to the existing asymmetry thread, and the linear
   coefficient `8κ + 2λ` is the new content. Pair classes are the single point `λ = −4κ` (where `s = 0` collapses to `−3κ t²`).

## What would have to be true to update the compute

| Needed | Status |
|---|---|
| A compiled class stating the right hypothesis | PR 12064's class is compiled but its restriction field is unsatisfiable by the production edge classes (proved). A two-coupling class is needed; it can be written as a class only, no instance |
| An operator for the exchange term in the binding assembly | not in production (`eval_word_m1` keeps ≤ 2-row `S_{3A}` shapes; the lattice assembly sums edge classes) |
| A derived `κ` (or `κ`, `λ`) | shape yes, scale no (122× short); two couplings unequal |
| No double counting with the Pauli ladder (kinetic `T²`) and with the bond classes | not checked, and cannot be before the operator exists |

## Decision on the compute

**Not updated, and I am saying why rather than wiring a number.** The derivation closes in shape and fails in scale, and the
class the project compiled cannot be instantiated by the production edge classes. A Conditional row now would be either the
bare `h³`-scale term (about 1/122 of the needed size, so it changes nothing visible) or a matched coefficient (a fit).
What I did update is the exact character data the compute needs: `result.json` holds the 35-shape table (dimensions, Casimir,
content, branching) for the lattice assembly to read when the operator exists. No Rust change: no Rust consumer reads these
characters, and adding one before the operator is specified would be dead code.

## Options (for the owner; none taken)

| # | Option | Costs | Risks | Commits to |
|---|---|---|---|---|
| 1 | **Do nothing more** | zero | the Wigner term stays unmodelled; light-band and drip-line asymmetry gap stays | nothing |
| 2 | **Two-coupling Lean class** `SU4CasimirPlusIsospin` (class only, no instance), plus a probe that evaluates `ΔE = (8κ+2λ−2(κ+λ)) t` only as a *shape* on the p-shell sectors (A = 5..16) | one Lean file, one probe, about a day | none to scored numbers; shape only | the Conditional-row route stays open for whoever derives `κ` |
| 3 | **Derive `κ`** from the strand-level pair exchange (a `P^σP^τ` word between two 3-strand nucleon blocks) | research; may be negative | likely lands on the same U-1 energy unit | it joins qou-frso/mbfv |

My recommendation (judgement, not a finding): 2 now, 3 as its own thread. With no answer nothing changes.

## Labels

Derived: everything in the Lean table; the Casimir–content link; the pair-class no-go; the Wigner term's shape.
Reading (unchanged): the 0p contact force and the V(2)³ weights. Not derived: `κ` (scale), the two-coupling split, any nuclide's
supermultiplet beyond the p-shell textbook assignment already in the Wigner-ordering audit.
