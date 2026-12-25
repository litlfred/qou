# SM row 36 read as the Hecke kernel (2026-12-14)

Thread "Settle SM row 36" (option S-C of the attack-options doc). Owner card 2026-12-14: *"Restate row, Lean n ≤ 3 (math PR)"*.
Bean `qou-a43z`. Lean: [`QOU/StandardModel/BalancedWritheNeutralState.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/BalancedWritheNeutralState.lean)
(lean-direct exit 0, no warnings, no `sorry`; `#print axioms` of the package: `propext`, `Classical.choice`, `Quot.sound`).
Block: `prop:balanced-writhe-neutral-state-low-strands`. No measured value, no `q0`, no fitting.

## Literature first

- Burau representation faithful on `B_3`: Magnus–Peluso 1969 (`magnus-peluso1969`).
- Burau not faithful for `n ≥ 5`: Bigelow 1999 (`bigelow1999`; earlier Moody 1991 for `n ≥ 9`, Long–Paton 1993 for `n ≥ 6`).
- Burau faithful for `n = 4`: claimed in Bharathram–Birman–Brendle, arXiv:2607.05283v2 (2026-09-14; preprint, abstract read only), `bharathram-birman-brendle2026`. Not relied on.
- Hecke algebra representations and the HOMFLY trace: Jones 1987 (`jones1987`). Burau matrices: Birman 1974, ch. 3.
- Milnor `μ̄(123)` for the non-split Borromean class: Milnor 1954.

## Results

| Prediction | Result |
|---|---|
| P1: no witness on 2 strands | **Held.** Pure non-split means sigma^(2j), j != 0, writhe 2j. Eight G_SM-singlet label pairs exist, but none sits on a writhe-0 class. |
| P2: R-Hecke implies pure and writhe 0; none on 3 strands | **Held.** sigma -> q (trivial rep) forces writhe 0; q = 1 forces purity. V^3 and V^6 are not 1 in H_3(q): V^3 - 1 vanishes only at q = +-1, V^6 - 1 only at q = +-1 and q^4 = -1. In general B_3 -> H_3(q) is injective because the reduced Burau representation, a summand, is faithful on B_3 (Magnus–Peluso 1969). |
| P2: no verdict for n >= 4 | **Held.** ker(B_4 -> H_4(q)) lies inside the kernel of reduced Burau, whose faithfulness on B_4 is open. For n >= 5 Burau is not faithful (Bigelow 1999), but H_n(q) has more summands and faithfulness of B_n -> H_n(q) is not known to us to be settled. A witness would be a non-split n-component link whose HOMFLY polynomial is that of the n-component unlink. |
| P3: R-label witnesses on 3 strands | **Held.** V^3 = (s0 s1^-1)^3 is pure, writhe 0, non-split (mu(123) = 1). 26 label multisets are G_SM singlets, including (nu^c, nu^c, nu^c) and (u^c, d^c, d^c). |
| P4: R-label count infinite without a cut | **Held** (argument): V^(3k), k != 0, are pure, writhe 0, non-split (mu(123) = k) and pairwise non-conjugate, so N_ker is not a natural number until a selection is chosen. |
| P5: R-label witnesses are composites | **Held** (argument): every label is a Standard Model Weyl field, so each witness is a bound state of O_SM^(27) fields, not an elementary field the 27-term model omits. |

## Verdict

- **R-Hecke (recommended, matches the corpus's own wording):** no balanced-writhe neutral state on
  n <= 3 strands. This is a theorem (n = 2 elementary, n = 3 from Burau faithfulness on B_3). For n >= 4
  row 36 is exactly the open faithfulness question for B_n -> H_n(q) (for n = 4, implied by Burau
  faithfulness on B_4). So the row is not settled but sharpened: "Open" becomes "Branch I on n <= 3;
  n >= 4 equivalent to a named open problem".
- **R-label:** Branch II is witnessed trivially (V^3 with singlet labels), but by composites of SM fields,
  infinitely many, so it does not show an operator outside O_SM^(27). This reading makes row 36 ill-posed.
- Either way, Branch I also needs N_centre = 0, which this analysis does not touch.

## Added after the preregistered run

- The reduced Burau matrices, rescaled by `q` with `t = q⁻²`, satisfy the Hecke relation, and the bottom-right entry of `(s₀s₁⁻¹)³ − 1` is `−(t − 1)² t⁻³`. This is the Lean proof that `V³` is not in the Hecke kernel over any domain with `q² ≠ 1`.
- Literature found during the write-up: the 2026 preprint above claims Burau faithful on `B₄`, which would extend "no state" to four strands. It is cited as a claim only.

## Preregistration

Written before the run and kept unchanged in the project files (`sm-row36-2026-12-14/PREREG.md`); copied here:

> # SM row 36: balanced-writhe neutral state — preregistration (2026-12-14, before any run)
> 
> Main at 8e94c409b. Analysis only; no measured value, no q0, no fitting.
> 
> ## Statement to settle
> 
> A *balanced-writhe neutral state* on n >= 2 strands is a labelled N26 class (C, l):
> C a conjugacy class of B_n contained in the pure braid group P_n, l a label per closure component,
> such that (i) the closure of C is non-split, (ii) the exponent sum (writhe) of C is 0,
> (iii) C has trivial image under rho_G_SM.
> 
> Condition (iii) is not defined in the corpus (the Lean carries only a natural-number parameter
> kerGsmNeutralKnotCount). Two exact readings are tested, fixed now:
> 
> - R-Hecke: the image of C in H_n(q) over Z[q, q^-1] is the identity (braid kernel of the Hecke
>   representation, equivalently of B_n on V^{(x)n} with dim V = 5 >= n by Schur–Weyl).
> - R-label: G_SM = SU(3) x SU(2) x U(1)_Y acts on the strand labels; (iii) means the tensor product
>   of the component labels contains a G_SM-invariant vector. Labels: the 16 Weyl components of
>   Lambda^even 5 (Q, u^c, d^c, L, e^c, nu^c; Y_Q = 1/3, Q = T3 + Y/2) and their conjugates.
> 
> ## Predictions (written before running)
> 
> P1. n = 2, either reading: no witness. Pure non-split classes are sigma^(2k), k != 0, writhe 2k != 0.
> P2. R-Hecke: (ii) and purity are implied by (iii) (one-dimensional rep sigma -> q; specialise q = 1).
>     For n = 3 no witness: B_3 -> H_3(q) is injective (reduced Burau faithful on B_3, Magnus–Peluso).
>     Check exactly: V^3 = (s0 s1^-1)^3 and V^6 are not the identity in H_3(q).
>     For n >= 4 no verdict expected: this is the faithfulness of B_n -> H_n(q), open (Burau on B_4 open).
> P3. R-label, n = 3: witnesses exist. V^3 is pure, writhe 0, non-split (mu(123) = 1, Lean
>     ThreeStrandPureBraidMilnor). Expected G_SM-singlet label triples include (nu^c, nu^c, nu^c) and
>     (u^c, d^c, d^c). The enumeration lists all singlet triples.
> P4. R-label: the count is infinite without a cut, since V^(3k) (k != 0) are pairwise distinct
>     pure, writhe-0, non-split classes. N_ker in N is well defined only after a selection
>     (e.g. N26's least-length rule), which is a choice.
> P5. R-label: every witness is a bound state of constituents carrying Standard Model labels, so it is
>     a composite of O_SM^(27) fields, not an elementary field the 27-term model omits.
> 
> A prediction that fails is reported as failed. Branch I would need N_centre = 0 as well; that is
> out of scope here and is reported, not assumed.
