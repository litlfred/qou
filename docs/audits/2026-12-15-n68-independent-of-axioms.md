# N68 is independent of the axioms; I1 does not follow from N26 (2026-12-15)

Thread "Rank tractable gaps in the N-table top hierarchy". Milestone `qou-nt00`. Follows [`2026-12-15-negative-kink-lemma-and-n68.md`](2026-12-15-negative-kink-lemma-and-n68.md) §3, which left axiom 4 unchecked.

Owner card tap 15:24Z, option "N68, then N18/N20 via I1". Read main at c5644d132. Scope (a). No measured value anywhere.

## 1. N68 (simple fundamental object): independent of all five axioms

Literature: Joyal–Street 1993 (braiding a category graded by an abelian group with a bicharacter); Wigner 1939 (elementary system = irreducible), as already cited in the N68 block.

The audit `docs/audits/2026-12-15-negative-kink-lemma-and-n68.md` left axiom 4 (measurability) unchecked on the existence witness (`CartanCat R u`, `Vf` at weights (±1,0), `Ad(A) = R_(2,2) ⊕ R_(-2,-2)`).

Axiom 4 says the categorical Chern classes of `Ad(A)` vanish. The corpus defines them only as `c_i(X) := c_i(τ(X))` (`qou-exists-axiom-3.md`), and the Lean structure `QuantumObservableUniverse` has no measurability field. Every reading available holds in the witness:

- fibre reading: `τ(Ad A)` is a finite free `R`-module, a trivial bundle, so its classes are zero;
- determinant-line reading of `c₁` (the lead in `VolumeFormDegree.lean`): the weights of `Ad(A)` sum to `(0,0)`, so its top exterior power is the unit;
- quadratic reading of `c₂` / ribbon level (the `Rep_k` remark of axiom 3): each weight is null, `B(±(2,2), ±(2,2)) = 0`, so the twist on `Ad(A)` is trivial.

So the witness satisfies axioms 1 to 5 and has `End(V) = R × R`. N68 cannot be derived from the axioms; it is a genuine extra axiom.

Lean: [`QOU/Core/FundamentalObjectNotSimpleWitness.lean`](../../folio/quantum-observable-universe/lean/QOU/Core/FundamentalObjectNotSimpleWitness.lean), lean-direct exit 0, no `sorry`, axioms `propext`, `Classical.choice`, `Quot.sound`.

- `wtProjHom`, `wtProjHom_idem`: a weight projector is an idempotent morphism of `CartanCat R u`.
- `wtProjVf_not_scalar`: the `(1,0)` projector of `Vf` is not `r • 𝟙` for any `r` (nontrivial `R`).
- `exists_qou_fundamental_not_simple`: under the hypotheses of `prop:quantum-observable-universe-exists`, some model of `QuantumObservableUniverse` has a fundamental object with a non-scalar idempotent endomorphism.
- `adWeights_sum_zero`, `adWeights_null`: the two weight-level readings of axiom 4.

Owner card (15:33:53Z), verbatim option *"Lean + audit PR, N68 stays counted"*: N68 stays a counted named choice; the register is unchanged.

## 2. I1 does not follow from N26

I1: slot levels are a weight basis of a matter strand's own space carrying the Jimbo `gl_n` braiding. `VermaJimboSlotAlignment.lean` (2026-12-13) already separates weights from braiding and shows exclusion follows once I1 holds.

N26 Part A (`PureBraidConjugacyClass`) says independent strand labels force a pure word. It takes labels as given and says nothing about slot levels, so it does not supply I1.

Narrower finding (argued, not in Lean). Under N46 one strand's space has rank two, so infinitely many levels cannot be the weight basis of one strand. The `L` levels with weights `q^{-(2m+1)}` are the weights of the `gl_L` fundamental restricted to the principal `sl_2`, which is `V_{L-1}` (weights `q^{L-1-2j}`) up to the overall factor `q^{-L}`, the one-row channel of the `(L-1)`-cable (N16). On that channel the braiding that N46 and N26 give is the `U_q(sl_2)` cable braiding, under which `v_m ⊗ v_m` is not an eigenvector for interior `m`: the same obstruction as the Verma reading (2026-12-05). So I1 amounts to choosing the `gl_L` Jimbo braiding on the cable's one-row channel instead of the cable braiding. That is a choice of braiding, not a consequence of N26 or N46. N20 stays counted; its fugacity half is a theorem given that choice.
