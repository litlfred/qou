# A cube root of `q` from the volume form of colour

Date: 2026-12-29. Lean: `MathlibExt/StrandRootOfQ.lean` (no `sorry`, standard axioms). Page: `thm:volume-form-root-of-q`. No axiom or named choice is changed.

## 1. The root

Let `R` be a commutative ring, `q, r` units, `τ` a strong monoidal functor to `R`-modules, and `W` a strand of degree three whose image is free on `e_0, e_1, e_2` with crossing `r c_q`:
`c_q(e_i e_i) = q e_i e_i`, `c_q(e_i e_j) = e_j e_i` for `i < j`, `c_q(e_j e_i) = e_i e_j + (q - q⁻¹) e_j e_i` for `i < j`.

**Theorem.** If the transcribed volume form takes a unit value on `e_0 e_1 e_2`, then `r³ q = 1`. So `w = r⁻¹` satisfies `w³ = q`.

*Proof.* Slide a strand with letter `e_2` past the word `e_0 e_1 e_2`. It crosses `e_2` with the factor `r q`, then `e_1` and `e_0` with the factor `r` each, and no correction term appears. The volume form ends on the empty strand, which crosses everything trivially. So `r³ q a = a`, where `a` is the unit value. ∎

The same proof gives `r^k q = 1` in every degree `k ≥ 2` (Lean `pow_mul_eq_one`; `cube_root` is `k = 3`). `V` is the case `k = 2`, with `u = r⁻¹ = r q`.

Hypotheses used: the form `r c_q` of the crossing, naturality of the braiding, and the unit value. The unit value need not be assumed for `W` when `q² - 1` is not a zero divisor (by hand; the coefficient equations were checked by exact computer algebra, not in Lean). Sliding on both sides kills every coefficient of the coform with a repeated letter and gives `(r³ q - 1) a_I = 0` for the other six. If those six lay in a maximal ideal `m`, the colour vacuum ring modulo `m` would be the free algebra on three letters, which is not Noetherian, against N0. So they generate `R` and `r³ q = 1`. Both sides are needed: with one side only, `q = ω`, `r = 1`, form `x_2³` is a solution.

**Comparison with W2.** The crossing has the value `c = -r q⁻¹ = -w⁻⁴` on the volume form, and `(-c)² s = 1` then gives one turn `s = w⁸`. For `V`, `c = -u⁻³` and `s = u³`. W2 fixes `s` once `r` is known. It does not relate `r` to `q`, so it does not give the root. The relation `(c² s)³ = 1` from balancing contains another cube root of 1, and W2 sets that one to 1. The cube root of 1 in the choice of `w` is not touched by W2.

**Condition on the loop value.** `K[x]/(x² - d x + 1)` contains a cube root of `x` exactly when `d = t³ - 3 ε t` with `ε³ = 1` and `t² - ε` a unit (Lean `cubeRoot_iff`). This is the analogue of `d = t² - 2 ε` for the square root. So the root is a condition on the ring and need not exist.

**The form `r c_q` is a hypothesis.** The weight-graded model of the flavoured universe has a diagonal crossing, which is not of this form. The Lean theorem needs less: with `p` for the parameter of that model, equal letters cross with `p²` and different ones with `p⁻¹`, so its conditions hold with `r = p⁻¹` and `q = p³`, and the root is `w = p`.

## 2. What the choice means

The cube roots of `q` differ by `μ_3(R)`, the elements with `ζ³ = 1`. If `R` has only the trivial one, there is one root and no choice.

- **Triality.** Replacing `w` by `ζ w` multiplies the crossing of `W^{⊗i}` with `W^{⊗i'}` by `ζ^{-i i'}`. It depends on the strand counts mod 3 only.
- **Dual.** `W*` crosses itself with the same `r` and the same `q`, so it has the same root `w`. What the dual inverts is the count `i ↦ -i`, so the character `ζ^i` and the crossing of `W` with `W*`. The dual does not send `w` to `w⁻¹`, and it does not change which root is used.
- **Mirror image.** The inverse crossing is `r⁻¹ c_q⁻¹`, and `c_q⁻¹` is `c_{q⁻¹}` with the letters in reverse order. So `q, u, w` all go to their inverses.
- **Not a chirality.** The mirror image has order two and moves `q` when `q² ≠ 1`. The choice of `w` is made with `q` fixed.

## 3. Is it the same `q`?

- Nothing in N0, W2, W3 or the independence of `V` and `W` relates the two parameters. Each condition reads one strand. Model for these conditions: `Rep SL_{q_1}(2) ⊠ Rep SL_{q_2}(3)` with trivial crossing between the factors, `q_1` and `q_2` independent. N1, W0 and W1 were not checked for the product.
- If they are equal, `t = u / w` satisfies `t⁶ = q`, `t³ = u`, `t² = w`, and it is the only element that does the last two (Lean `sixth_root`).
- Equal `q` does not mean one crossing for both: `r² q = 1` and `r³ q = 1` with the same `r` force `r = q = 1` (Lean `eq_one_of_common_scalar`). So `V` and `W` cannot both be cut out of one crossing `r c_q` on `W ⊕ V` with both volume forms kept.

## 4. Hypercharge and the sixth root

Let `n = 6Y = 3j - 2i`. Then `n = j` mod 2 and `n = i` mod 3, so `n` mod 6 is the pair of strand counts, `Z/6 = Z/2 × Z/3`. The choices of the pair `(u, w)` form `μ_2(R) × μ_3(R) = μ_6(R)`, which is `Hom(Z/6, R^×)`. The two groups are dual to each other. They are not the same group: over a domain without a primitive cube root of 1, `μ_6(R)` has at most two elements, while the counts are still `Z/6`.

**Lemma** (Lean `crossing_factor`, `central_factor`). Let `ζ⁶ = 1`.
1. Replacing `(u, w)` by `(ζ³ u, ζ² w)` multiplies the crossing of matter with charges `n, n'` by `ζ^{n n'}`.
2. `ζ³` on `V`, `ζ²` on `W` and `ζ^n` on the charge line act trivially on matter.

By 1 the change can be undone in the crossing of the charge line, if that crossing has the form `λ^{n n'}`: replace `λ` by `ζ⁻¹ λ`. So matter crossings do not show which root was chosen. Item 2 is the known `Z/6` of the Standard Model gauge group. Neither item needs `V` and `W` to have the same `q`.

## 5. N44

N44 stays open. In its notation `s = u`, `r = t` and `r² = w`.

| Premise | After this result |
|---|---|
| A sixth root `r` of `q` exists | Supplied, if both crossings have the form `r c_q` and `V`, `W` have the same `q` |
| Each cell factor is a natural-number power of `r` | Not supplied |
| Each factor carries the `Z/3` grading | Partly. The automorphism `r ↦ ω r` of the closure is the change of the colour root. A crossing with a colour-neutral body (`i = 0` mod 3) does not change under it. That a single cell factor is such a crossing is still assumed |

Two further points on the former closure.
- The splits `(0, 6)` and `(6, 0)`, with factors `1` and `q⁻¹`, are also invariant under the colour change. What excludes them is the condition that each cell strictly lowers the share, not the colour argument.
- The chosen factor `u⁻¹` changes sign under `u ↦ -u`. So invariance can be asked for the colour root only, not for both roots.
