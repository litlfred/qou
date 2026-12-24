# q-Gamma recast in braids and relations (2026-12-05)

Owner idea (q-Gamma continuation thread): reflection suggests group law, formal group and braid structure; Γ counts the ways braids can be permuted; recast the proof stages into braids and relations. Companion to `2026-12-05-q-gamma-classical-continuation-translation.md`. Labels: **Derived** = in the corpus, Lean, no `sorry`; **Hand-checked** = algebra done here, numerically spot-checked at `q = 1/2`; **Cited**; **Speculation** = out of proofs and production rows. No empirical inputs.

## 1. Γ_q at integers counts permutations by braid length (Derived)

`Γ_q(n+1) = [n]_q! = Σ_{w∈S_n} q^{ℓ(w)}`, `ℓ` the Coxeter length (inversions, the word length in the generators `σ_i`). In Lean: `MathlibExt.SymmetricGroupPoincare.sum_pow_length` (every `n`, any commutative semiring) and, in PR #11938, `qPoch_eq`, `qGammaNat`. This is the sense in which Γ counts permutations: classical `n! = |S_n|` is the value at `q = 1`, and the q-weight records the braid length. The `H_n(q)` basis `T_w` has the same count (`HeckeTemperleyLieb.QIntegerFactorial`: `[n]_q!` is the Poincaré polynomial of `H_n(q)`).

## 2. The functional equation at integers is a coset factorisation (Derived)

`Γ_q(n+2) = [n+1]_q Γ_q(n+1)` is `S_{n+1} = (minimal coset representatives) × S_n` with lengths adding. The Lean proof `coxeterLength_ins` is exactly this: `ℓ(ins p τ) = p + ℓ(τ)` for the bijection `Fin (n+1) × S_n ≃ S_{n+1}`, and `[n+1] = Σ_{p≤n} q^p` is the generating function of the coset representatives. The q-binomial identity `[k+m choose k][k]![m]! = [k+m]!` (`qBinom_mul_fact`, PR #11938) is the same statement for the parabolic `S_k × S_m ⊂ S_{k+m}`: `[k+m choose k]` counts shuffles by length. So the proof style "braid" for the integer shadow is: Coxeter coset factorisation, already in Lean.

## 3. Residues are inverse Poincaré polynomials of S_k at q⁻¹ (Hand-checked)

With `Q = q^{−1}`, the principal part of `G_q` at the pole `a = q^{−k} = Q^k` is
`1 / ((1−Q)^k · Σ_{w∈S_k} Q^{ℓ(w)}) · 1/(1 − a q^k)`.
Derivation: `Π_{m=1}^k (1 − q^{−m}) = (Q;Q)_k = (1−Q)^k [k]_Q!`, and `[k]_Q! = Σ_w Q^{ℓ(w)}` by §1. This is the Schur element of the trivial (one-row) representation of `H_k(Q)`, which the corpus computes as the `q`-factorial (`SchurElementQFactorialProduct`: `schurLaurent Q (rowDiagram n) = qFactGeo Q n`), inverted. Numerical check at `q = 1/2`, `k = 0..3`, against the product formula: agree to 1e-8. Reading: continuing Γ_q to negative integers `−k` is passing to the bar-conjugate tower `Q = q⁻¹`, and the pole at `−k` has the weight of the trivial representation of `H_k(Q)` (canonical trace), not of a Markov weight `y_λ`; the corpus keeps these weight families distinct, so do not conflate them.

## 4. Formal group law: the q-Beta function is the structure constant of divided powers (Hand-checked, with Derived ingredients)

For braided variables `YX = qXY`, `(X+Y)^n = [n]_q! Σ_k X^{(k)} Y^{(n−k)}` (Lean: `q_divided_power_braided_binomial`, `MathlibExt.HasseSchmidtAndQDividedPowerRMatrix`), i.e. `e_q(X+Y) = e_q(X) e_q(Y)` for the q-exponential. The structure constants of `X^{(i)} X^{(j)} = [i+j choose i] X^{(i+j)}` are `B_q(i+1, j+1)^{−1}`-type ratios `Γ_q(i+j+1)/(Γ_q(i+1)Γ_q(j+1))`. Define `B_q(x,y) = Γ_q(x)Γ_q(y)/Γ_q(x+y)`. Then `B_q(x,y)·B_q(x+y,z) = B_q(y,z)·B_q(x,y+z)` identically, so `B_q` is a symmetric 2-cocycle which is the coboundary of `Γ_q`. In this reading `Γ_q` is a trivialisation of the divided-power product, and the index continuation `ℕ → ℂ` of the divided powers is a choice of trivialisation. Classical `Γ` is the `q → 1` case. This matches the cocycle language of `rh-cech-patching`. Not formalised.

## 5. Reflection and the hexagon

- **Classical, in the corpus (Derived plus Cited):** for a Drinfeld associator the 2-cycle and hexagon relations force `Γ_Φ(u)Γ_Φ(−u) = (μu/2)/sinh(μu/2)` (the formal reflection identity, proved equivalent in Lean), and level change gives Gauss multiplication (`rh-associator-gamma-relations`, `AssociatorGammaRelations`). So classically reflection is the hexagon relation and multiplication is level change. That already is "Γ relations from braid relations".
- **q-side (Hand-checked, then Speculation).** `θ(a;q) = (a;q)_∞(q/a;q)_∞(q;q)_∞` has two symmetries, `θ(q/a) = θ(a)` and `θ(qa) = −a^{−1}θ(a)`. In `x` (`a = q^x`) these are `x ↦ 1−x` and `x ↦ x+1`, which generate the infinite dihedral group `D_∞ = C_2 * C_2`, the affine Weyl group of type `Ã_1`. The functional equations of `Γ_q` are then a 1-cocycle for `D_∞` (shift: factor `1−a`; reflection: factor involving `θ`). Compare the corpus reading of `B_3 → PSL_2(ℤ) = C_2 * C_3` and period relations as cocycle conditions (`rh-braid-functional-equations`). **Speculation:** the q-reflection factor `θ` is a ribbon-twist-type element of an affine Hecke algebra for `Ã_1` at `q`, so the q-reflection plays the role of the hexagon; this is not checked, and no source is cited.

## 6. Recasting the proof stages

| Stage | Braid / relation form | Status |
|---|---|---|
| Integer values `[n]!` | Poincaré series of `S_n` by braid length | Derived |
| Functional equation at integers | coset factorisation `S_{n+1} ≅ Fin(n+1) × S_n`, lengths add | Derived |
| q-binomial | shuffles, parabolic `S_k × S_m` | Derived (identity); shuffle reading Cited |
| Principal parts | inverse trivial-rep Schur element of `H_k(q⁻¹)` | Hand-checked |
| Beta function and `e_q(X+Y)` | structure constants of braided divided powers, coboundary of `Γ_q` | Hand-checked ingredients |
| Reflection (classical) | hexagon of an associator | Derived equivalence; KZ instance Cited; the even values from the hexagon proved in Lean 2026-12-22 (`DepthOneHexagon`) |
| Reflection (q) | `θ` and the `D_∞` cocycle; affine Hecke reading | Hand-checked symmetries; reading is Speculation |
| Multiplication (classical) | level change of cyclotomic associators | Derived equivalence |
| Multiplication (q) | splitting `(a;q)_∞ = Π_{r<m}(a q^r;q^m)_∞`, `q ↦ q^m` | Hand-checked |
| Uniqueness (q-Wielandt) | q-periodic ratio, Liouville | Sketch only; analytic, not braid |

## 7. Next

Statements within reach in Lean, division-free: (i) the principal-part identity of §3 as `Π(1−Q^m) = (1−Q)^k Σ_w Q^{ℓ(w)}` composed from `qPoch_eq` and `sum_pow_length`; (ii) the cocycle identity for `B_q` at integer points (follows from `qBinom_mul_fact`); (iii) the two symmetries of `θ` over a ring of Laurent series. These belong to the q-Gamma Lean thread; I have not written them.
