# Degree-6 pentagon from the Lie (Lyndon) form (bean qou-rat8)

Scratch harness, not part of the QOU library build. It proves the same theorem as
`../pentagon6_q6` (`Q6.pentagon_seven`) by a cheaper route that checks Lie brackets node by node
and uses the degree grading, instead of multiplying whole word polynomials.

**Result (Dec 18 2026):** `L6.pentagon_seven_lie :
Pentagon (1 + phiDeg2 + phiDeg4 + phiDeg6) (t 7 0) (t 7 1) (t 7 3) (t 7 4) (t 7 5)` compiles;
`#print axioms` gives `propext, Classical.choice, Quot.sound` only (no `sorry`, no `native_decide`).
Kernel work: 431 small `decide +kernel` checks, about 43 min in total (most take 2 to 18 s), peak
10.9 GB on one check. The word-form harness needed 172 checks, about 2.5 h, peak 13.5 GB.

**Dec 18, later: the full associator in `U4 7`.** `L6.assocU4_seven :
AssocU4 7 (expHalfTrunc 7) (1 + phiDeg2 + phiDeg4 + phiDeg6)` (constant term, inversion (5.12),
hexagon, pentagon) compiles, with the same three axioms. It is unconditional: it does not use the library's
Furusho route (`assocU4_of_pentagon'`), which needs the `GroupLikeKAssociatorTower` hypothesis.
- Hexagon (`HGlue.hexagon_seven`): a three-strand computation (only `t₁₂, t₁₃, t₂₃`, so no `A`
  letters and cheap products). `gen3.lean` writes 242 checks (2 to 3 s each, about 10 min) and
  `HAssemble.hex_ev`: `5806080³·46080 · e(t₁₃+t₂₃) = (KΦ)(46080e)(KΦ)(46080e)(KΦ)`, exactly in
  the normal form.
- Inversion (`Inv.inv_mem_FF`): `Φ(X,Y)Φ(Y,X) − 1 ∈ FF 7` in `ℚ⟨X,Y⟩`, by one word-level kernel
  check of the part below length 7. This gives `Inv512 (Fil 7 1) Φ` through `eval_mem_Fil`.

## The mathematics

- `Φ = exp ψ`, with `ψ` written in the Lyndon basis (standard bracketing). Integer Lie polynomials
  `B₂ = 24ψ₂`, `B₄ = 5760ψ₄`, `B₆ = 5806080ψ₆` (`B2T`, `B4T`, `B6T` in `Defs.lean`; `B₆` has 9 brackets).
- Word identities in `ℚ⟨X, Y⟩` (`WLie.lean`, kernel 5 s): `24Φ₂ = B₂`, `5760Φ₄ = B₄ + 5B₂²`,
  `5806080Φ₆ = B₆ + 21(B₂B₄ + B₄B₂) + 70B₂³`.
- In `U4 7` a product whose filtration degrees sum to at least 7 vanishes. So, writing `Eᵢ` for the
  part of `Φ` of positive degree at substitution `i`, the pentagon reduces to the graded identity
  `E₀ + E₁ + (E₀E₁)≤6 = E₂ + E₃ + E₄ + (pairs)≤6 + (E₂E₃E₄)≤6` (`GlueA.graded_pent`).
- Each `Bₖ` at each of the five substitutions is computed node by node: every bracket `[u, v]` is a
  checked normal-form product (rows split by a budget) and one checked difference
  (`Assemble.pieces`, 360 checks). The graded identity is then 71 more checks (`EDefect.defect_ev`).

## Files

- `src/L6/Defs.lean`, `Asm.lean`, `Grade.lean`: Lie words `BT`, `B2T/B4T/B6T`, substitutions, `decN`
  packing (a whole polynomial in one natural number), splitting lemmas, `evBT`, `evL`.
- `src/L6/Words.lean`, `WChk.lean`, `WLie.lean`: the word identities `phiDeg2_lie`, `phiDeg4_lie`,
  `phiDeg6_lie` (word expansions compared with the library's `normS`).
- `gen.lean`: writes `src/L6/Lits.lean`, 360 check modules `src/L6/C*.lean`, `checks.txt`, and
  `src/L6/Assemble.lean` (`pieces`).
- `gen2.lean`: writes `src/L6/ELits.lean`, 71 checks `src/L6/E*.lean`, `echecks.txt`, and
  `src/L6/EDefect.lean` (`defect_ev`).
- `src/L6/GlueA.lean` (filtration and evaluation lemmas, `graded_pent`), `GlueAlg.lean` (`alg`, the
  graded algebra as an abstract lemma), `GlueB.lean` (`pentagon_seven_lie`).

## Reproduce (from this directory)

```
source <repo>/scripts/lean-direct-env.sh; export LEAN_PATH=$LEAN_PATH:$PWD/out; ulimit -s unlimited
for m in Defs Asm Grade Words WChk WLie; do lean -s 1000000 --root=src src/L6/$m.lean -o out/L6/$m.olean -i out/L6/$m.ilean; done
lean -s 1000000 --run gen.lean            # 25 s
python3 run.py Lits checks.txt            # 360 checks, sequential
lean -s 1000000 --root=src src/L6/Assemble.lean -o out/L6/Assemble.olean -i out/L6/Assemble.ilean
lean -s 1000000 --run gen2.lean           # 17 s
python3 run.py ELits echecks.txt          # 71 checks
for m in EDefect GlueA GlueAlg GlueB HDefs Inv; do lean -s 1000000 --root=src src/L6/$m.lean -o out/L6/$m.olean -i out/L6/$m.ilean; done
lean -s 1000000 --run gen3.lean           # hexagon, 4 s
python3 run.py HLits hchecks.txt          # 242 checks
for m in HAssemble HGlue; do lean -s 1000000 --root=src src/L6/$m.lean -o out/L6/$m.olean -i out/L6/$m.ilean; done
```

## Lessons

- One `decide +kernel` on the whole graded defect ran out of memory (13.5 GB), even though each
  product in it is small: unsplit products whose `T` letters must move past `A` letters blow up.
  Moving the identity to the ring level, with row-split products, fixed it.
- Elaboration trap: `mul_mem_Fil h h : x * x ∈ Fil 7 (2 + 2)` checked against `Fil 7 4` makes Lean
  unfold `Fil` (a span) instead of evaluating `2 + 2`, and it times out. Use `mulF (a := 2) (b := 2) rfl`.
- `NoZeroSMulDivisors ℚ (U4 7)` instance search times out; cancel the scalar by hand (`eq_zero_of_K`).
- Generalising the 15 Lie pieces with `generalize` inside the big goal stalled (over 17 min).
  Stating the algebra as an abstract lemma `alg` and applying it takes seconds.
