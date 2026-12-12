# Twist = exponential of the Casimir, and "Cartan subalgebra" in braided terms

Scope (a). No empirical input. Lean files are lean-direct clean, no `sorry`, axioms only
`propext`, `Classical.choice`, `Quot.sound` (checked with `#print axioms`). Not wired anywhere.
Ordered by the owner's request (thread "Prove twist-Casimir and Cartan in braided terms").

## 0. Literature first

Held in `folio/references/`: `kassel1995`, `egno2015` and the EGNO tensor-categories entry,
`chari1994guide`, `drinfeld1990`, `reshetikhin-turaev1990`, `turaev1994`, `bakalovkirillov2001`,
`kirillov-ostrik2002`, `muger2003`. In `library/` (ingested text): `drinfeld1991-quasitriangular`,
`reshetikhin-turaev`, `turaev1988`, `turaev2010`, `ostrik2005-slq2-nonsemisimple`. No ingested
text of Kassel, Chari–Pressley, EGNO, Kirillov–Ostrik or Müger (bibliography entries only).
**Suggested uploads** (arxiv.org is blocked for this container): Kassel, *Quantum groups*
(Ch. VIII, XI, XIV); Chari–Pressley, *A guide to quantum groups* (Ch. 6, 10); EGNO, *Tensor
categories* (§8.10 twists, §8.18 modularity, §4.14 grading); Kirillov–Ostrik, math/0111139 (fusion
graphs are Dynkin type); Müger, math/0111204 and math/0111205; Jantzen, *Lectures on quantum
groups* (centre of `U_q`, Harish-Chandra).
Corpus already had: `MassTheory/InfinitesimalPureBraid` (`casimir_isFlat`: an invariant `Ω` gives a
flat log connection, any Lie algebra), `PreTranscription/T0FullTwist`, `T0TwistJetOrders`,
`T0CurlIsTwist`, `T2ColourTwistValue` (conditional class, `θ_W = t^8`), `StandardModel/ComponentFraming`
(a scalar twist cannot give a non-constant per-strand multiset). Grepped `Casimir` over the Lean
tree: no earlier proof that the `sl₂` Casimir is central, nor its value on a Verma module (that part is now in the bin, see §1).

## 1. The assertions, one by one

Conventions: `a = 2j`, `K = 2ef + 2fe + h²` is `2C`, `u² = q`, `θ_a = u^{a(a+2)} = q^{a(a+2)/2}`.
All Lean names are in `QOU.PreTranscription.*`.

| # | Assertion | Status | Lean |
|---|---|---|---|
| 1 | `C` is central | **proved** (any ring with the `sl₂` relations) | `T2Sl2Casimir.casimir_commutes_e/_f/_h` |
| 2 | `C` acts by `(λ, λ+2ρ)`; for `sl₂`, `a(a+2)/2 = 2j(j+1)` | **proved for natural `a`** by the Schur–Weyl content sum: the one-row diagram `(a)` has `2·Cas_su = a(a+2)`; two-row `(λ₁,λ₂)` gives `d(d+2)`, `d = λ₁−λ₂`. **Not proved for generic weights**: the Verma-module computation (`K = a(a+2)` on `ℕ → R`) was moved to the fsh-guts bin because a module is T3 | `T2SchurWeylK.suTwo_one_row`, `suTwo_two_rows`, `suTwo_content` |
| 3 | Cartan data enter only through the weight | **proved in the form**: the two-row Casimir depends on `d = λ₁ − λ₂` alone (`suTwo_two_rows`); the rank-`r` bilinear form version (`casimir_add_defect`) moved to the bin with the Verma file; the sl2 defect identity stays | `T2SchurWeylK.suTwo_two_rows`, `T3ThetaSeries.K_add` |
| 4 | General `g`: `C = Σ x_i x^i`, value `(λ,λ+2ρ)` on `V_λ` | **needs transcription (T3+)**: a root datum and PBW; only the rank-`r` quadratic bookkeeping is proved | `casimir_add_defect` |
| 5 | `θ` on a simple object is a scalar | **proved** (Schur, `End(V)=k` for simple `V`, `k` algebraically closed) | `T2TwistScalars.twist_scalar_of_scalarSimple` (Schur is the hypothesis `ScalarSimple`; Mathlib `endomorphism_simple_eq_smul_id` supplies it over an algebraically closed field) |
| 6 | `θ_{X⊗Y} = M_{X,Y} ∘ (θ_X ⊗ θ_Y)` | **proved** (ring-free) | `T0TwistJetOrders.balance_swap`, `mono_eq_defect` |
| 7 | On scalars: `θ_{X⊗Y} = (cd) · M`; on a summand `Z ⊂ X⊗Y` the monodromy is `θ_Z/(θ_Xθ_Y)` | **proved** | `T2TwistScalars.twist_tensor_scalar`, `mono_on_summand` |
| 8 | `θ` is the exponential of the Casimir: `θ_a = u^{a(a+2)}`, `θ_{a+b} = θ_aθ_b u^{2ab}`, `θ_{2j} = q^{2j(j+1)}` | **proved as exponent arithmetic** (`theta_add`, `theta_even`, `defect_is_q_pow`); that the ribbon twist of `U_q(sl₂)`-modules IS this scalar is **Conditional** (`Sl2CasimirTwist`, no instance) — it is a theorem of Drinfeld/Kassel about the explicit `R`-matrix and needs the algebra `U_q`, i.e. transcription | `T2Sl2Casimir.theta*`, `Sl2CasimirTwist` |
| 9 | Top summand: monodromy `= u^{2ab} = q^{ab}` | **proved, conditional on 8** | `top_monodromy` |
| 10 | `sl₂` order-1 jet: `Δ(C) = C⊗1 + 1⊗C + Ω`, `Ω = 2e⊗f + 2f⊗e + h⊗h = 4 J₁·J₂` | **proved** for commuting copies (`J_z = h/2`, `J_± = e, f`) | `casimir_diag` |
| 11 | `Ω` on highest-weight vectors is `ab` | the module form (`omega_highest` on `v ⊗ w`) moved to the bin (T3); the numerical content is `T3ThetaSeries.jet_one` (`K(a+b) = K a + K b + 2ab`) and `T0TwistJetOrders.sl2_defect_top` | `jet_one` |
| 12 | `Ω` gives a flat connection on `n` strands | **proved earlier**, any Lie algebra | `MassTheory.InfinitesimalPureBraid.casimir_isFlat` |
| 13 | "The strand's label is a Cartan-subalgebra weight" | restated, see §2; the identification with a Cartan weight is **open** (needs transcription) | `T2TwistScalars.IsWeight.*`, `exists_weight` |
| 14 | "θ = exp(ħ C)", jets of every order (division free) | **proved for `sl₂`** over any commutative ring: with `K(a) = a(a+2)`, `K(a+b) = K a + K b + 2ab` and `K(a+b)^n = Σ_k (2ab)^k (K a + K b)^{n-k} C(n,k)` for every `n`; orders 1, 2, 3 written out; general `g` open (needs transcription) | `T3ThetaSeries.K_add`, `jet_add`, `jet_one/two/three` |

Scope notes. Row 8's sign and normalisation conventions (`q = e^ħ`, `(α,α) = 2`, `K = q^h`) are fixed by
the formula `θ_j = q^{2j(j+1)}`; with another convention the exponent is rescaled. The Verma
module is not the finite-dimensional `V_a`; its Casimir scalar is the same, which is all that is
used. Nothing here fixes a physical value of `q`.

Retired to fsh-guts (`retired-lean/twist-casimir`, byte-identical, recoverable): the former `T3Sl2Casimir` Verma, rank-`r` and tensor sections (`verma_casimir`, `casimir_add_defect`, `omega_highest`).

## 2. "Cartan subalgebra" in braided monoidal terms

What can and cannot be said before choosing a basis, over `End(𝟙)` only:

1. **The categorical centre** `Z(C) = End(𝟭_C)` (natural endomorphisms of the identity). It is
   commutative for any category (`T0CentreWeights.centre_comm`, naturality alone). The quadratic
   Casimir and the twist `θ` are elements of it; post-transcription `Z(Rep U_q) = Z(U_q)` (completed).
   `End(𝟙)` acts on every object (`scalarAct`, natural and multiplicative) and the evaluation
   `Z(C) → End(𝟙)` has the scalar action as a section (`evalUnit_scalarCentre`); `End(𝟙)` is
   commutative (`endUnit_comm`, Eckmann–Hilton).
2. **A weight is a ring character of the centre**: for simple `X`, `a ∈ Z(C)` acts by a unique
   scalar `c` (`IsWeight a X c`, `exists_weight`), and `a ↦ c` preserves `1`, `+`, `∘`
   (`isWeight_id`, `IsWeight.add`, `.comp`, `.unique`). This is the pre-transcription form of "the
   strand's label": a character of `Z(C)`, with `θ` and the Casimir evaluated on it.
   Post-transcription (Harish-Chandra) the characters of `Z(U_q(g))` are the **`W`-orbits** of
   weights, so the categorical version sees the weight only **up to the Weyl group**.
3. **Gradings** (the torus part that *is* categorical): `Grading C` = natural automorphism `g` of the
   identity with `g_{X⊗Y} = g_X ⊗ g_Y` (`T0CentreWeights.Grading`). Proved: `g_𝟙 = 𝟙`, closed
   under composition, commutes with braiding and monodromy. **Twists form a torsor under
   gradings** (`Twist.mulGrading`, `Twist.ratio`): any two twists differ by a grading, so the choice of `θ`
   is exactly a choice in `Aut^⊗(𝟭)`; post-transcription this is the characters of the
   universal grading group, i.e. the *centre-type* part of the torus.
4. **Not recoverable without a fibre functor**: the full torus `T ⊂ Aut^⊗(ω)` and a Cartan
   subalgebra acting on a vector space. In `Rep G`, `Aut^⊗(𝟭)` only sees `Z(G)`, not `T`. Naming `T` needs
   `ω` (a forgetful functor to vector spaces) — that is the transcription step, and it is where
   "chosen basis" enters. So the honest restatement is: **Cartan data are visible in a braided
   category as characters of `End(𝟭)` (Weyl orbits of weights) and as `Aut^⊗(𝟭)` (the grading
   torus); the Cartan subalgebra itself is not.**
5. **Root-lattice data from the fusion ring** (not formalised): for `X` a generating simple object
   the fusion graph of `X ⊗ −` is of Dynkin type for `sl₂` at level `k` (`A_{k+1}`; Kirillov–Ostrik 2002,
   McKay correspondence) and `2 − adjacency` is the Cartan matrix. The group of invertible objects and the
   Müger centre give the grading torus and the transparent part (Müger 2003). Proof in Lean
   would need the fusion ring of a semisimple category: out of reach now.

## 3. What this does and does not give the paper

It gives the claim "θ is an exponential of a Casimir, whose first-order defect is a spin–spin
coupling `Ω = 4 J₁·J₂` with top-component value `ab = 4 j₁ j₂`" with exact Lean names, and
separates the unconditional part (ring identities, centrality, Schur, multiplicativity, `Ω`) from
the one Conditional input (that the ribbon twist of `U_q`-modules is `u^{a(a+2)}`).
It does not derive the twist from the braiding alone: a twist is *extra data* on a braided
category, a torsor under gradings (§2.3), and nothing in the braiding picks the point.

## 4. Open

- Row 8 as a theorem (needs `U_q(sl₂)`, its `R`-matrix; transcription T3+).
- Row 4 (general `g`: root datum and PBW); row 14 for general `g`.
- Fusion-graph = Cartan matrix (§2.5).
