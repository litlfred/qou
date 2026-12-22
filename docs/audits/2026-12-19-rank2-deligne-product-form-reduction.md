# Rank-2 colour as a Deligne factor: product form follows from the commutant input (2026-12-19)

Bean `qou-ijqk` (stays open). Carrier: `RankTwoColourIsDeligneFactor.product_form`,
`QOU/StandardModel/RankTwoColourJunction/DeligneFactor.lean`, on PR 15575 (not on main).
Probe: `computations/probes/rank2_deligne_product_form/` (preregistration committed first;
output in `probe.out.txt`).

## Literature

Searched the library index (`library/INDEX.md`: no Yang–Baxter or Hietarinta entry) and the web
for classifications of Yang–Baxter solutions commuting with `U_q(gl_m) ⊗ U_p(gl_n)` on
`C^m ⊗ C^n`. Nothing found that states this result. The closest held material is Kuperberg's
spiders (cited by the carrier) for the colour factor alone, and the standard semisimple
quantum Schur–Weyl duality, which is the input assumed below. This is a negative search, not
evidence that the statement is new.

## Statement

Let `g` be the flavour crossing on `V ⊗ V`, `V = R²`, with `(g − q)(g + q⁻¹) = 0`, and `h` the
colour crossing on `W ⊗ W`, `W = R³`, with `(h − p)(h + p⁻¹) = 0`. Assume (input) that the
gauge commutant on `U ⊗ U`, `U = V ⊗ W`, is `span{1, g} ⊗ span{1, h}`, so a gauge-commuting
crossing is `S = a + b g + c h + d g h`.

**Result.** If `S` is invertible and satisfies the braid relation on `U^{⊗3}`, and
`p q (q² − 1)(q² + 1)(p² + 1)(p⁴ + p² + 1) ≠ 0`, then `a d = b c`, that is
`S = λ (X ⊗ Y)` with `X ∈ span{1, g}` and `Y ∈ span{1, h}`.

## Proof outline

1. Eigen-coordinates `s_{αβ} = a + bα + cβ + dαβ`, `α ∈ {q, −q⁻¹}`, `β ∈ {p, −p⁻¹}`. The change
   of coordinates is a tensor product of two Vandermonde matrices, invertible when
   `q + q⁻¹ ≠ 0` and `p + p⁻¹ ≠ 0`, so `a d − b c = 0` iff `s₊₊ s₋₋ = s₊₋ s₋₊`.
2. The braid relation on `U^{⊗3}` splits over the `H₃ ⊗ H₃` blocks of `V^{⊗3} ⊗ W^{⊗3}`
   (`(3), (2,1)` on the flavour side; `(3), (2,1), (1³)` on the colour side). On a block that is
   one-dimensional on one side, `S` acts as `x + y·t` with `t` the other side's 2-dim generator,
   and the braid relation there is `x y (t x + (t² − 1) y) = 0`: so `S` is proportional to `1`,
   `t` or `t⁻¹`. With `S` invertible this fixes each ratio `s_{−β}/s_{+β}` in
   `{1, −q⁻², −q²}` and `s_{+,−p⁻¹}/s_{+,p}` in `{1, −p⁻², −p²}`.
3. Product form is the two flavour ratios being equal. The 18 patterns where they differ are
   each excluded by the `(2,1) ⊗ (2,1)` block: the ideal of its 16 braid-relation entries,
   saturated by the factor above, is the unit ideal in every case (probe, step S4: 18/18).

## Where it fails

The gcds of the 16 entries (probe output) contain only `q² − 1`, `p² ± p + 1` and powers of
`p, q`. So non-product braided crossings can exist only at `q = ±1` or `[3]_p = 0`
(`p²` a primitive cube root of unity). In particular `p = q` is not exceptional; a first look
that read one matrix entry suggested it was, and the full ideal shows it is not.

## What this does and does not settle

- It reduces `product_form` to two inputs: the commutant identification
  `End_gauge(U ⊗ U) = span{1, g} ⊗ span{1, h}` (quantum Schur–Weyl for `gl₂` and `gl₃` on two
  tensor factors) and semisimplicity of `H₃` at the given `q, p`.
- It does not prove the class: those inputs are not formalised, and the class quantifies over
  arbitrary gauge families `Gf, Gc`, where only the intended `U_q(gl₂)`, `U_p(gl₃)` families give
  that commutant. Bean `qou-ijqk` stays open.
- The block-level argument is in Lean, see the next section.

## Lean

`QOU/StandardModel/RankTwoProductForm.lean`, ring-first over a commutative ring, with no basis,
no matrices and no division (owner, 2026-12-19: restate the explicit-kernel files basis-free).

Setting (`TwoHecke`): an `R`-algebra `C` with flavour crossings `g, h` (Hecke parameter `q`,
braid relation, and the Temperley–Lieb relation `ghg = q(gh + hg) − q²(g + h) + q³`, which holds
because `V` has rank two) and colour crossings `g', h'` (parameter `p`, braid relation). Every
flavour crossing commutes with every colour crossing. The crossing is
`S = a + b g + c g' + d g g'` and its translate is `T = a + b h + c h' + d h h'`.

- `braid_defect`: `S T S − T S T = Σ cf(i, j) · wA(i) wB(j)` over the thirty words
  `{1, g, h, gh, hg} × {1, g', h', g'h', h'g', g'h'g'}`. Proved by rewriting with the relations
  (`simp` to a normal form, then `module`). The coefficients are produced by
  `computations/probes/rank2_deligne_product_form/braid_defect_coefficients.py` (exact sympy)
  and checked by Lean.
- `product_form`: if the thirty words are linearly independent over `R` (faithfulness of
  `TL₃ ⊗ H₃` on `U^{⊗3}`, stated as a hypothesis), `R` is a domain, `q q⁻¹ = 1`,
  `q − q⁻¹ ≠ 0` and `p − p⁻¹ ≠ 0`, then `S T S = T S T` forces `a d = b c`. Six of the thirty
  coefficients suffice: the case split is on `b = 0`, then on `c = 0` or `c + d(q − q⁻¹) = 0`.

This replaces the earlier eigenbasis proof (18 case lemmas on the `(2,1) ⊗ (2,1)` block); its
certificate generators are in the Recycle Bin (`fsh-guts/deprecated/probes`). The new statement
needs fewer genericity conditions (`[3]_q`, `q² + 1`, `p² + 1`, `[3]_p` no longer appear) and no
block decomposition: faithfulness replaces it. Compiled with `lean -j 1` in about 30 seconds.
