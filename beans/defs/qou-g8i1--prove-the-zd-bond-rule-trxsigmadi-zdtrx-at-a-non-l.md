---
# qou-g8i1
$schema: bean/1.0.0
title: 'Prove the (z+d) bond rule: tr(x*(sigma+d*I)) = (z+d)*tr(x) at a non-last-strand generator'
status: completed
type: task
priority: normal
created_at: 2026-08-23T13:42:04Z
updated_at: 2026-12-27T18:05:00Z
---

The one thing left from qou-kgsx, and much smaller than what that bean started with.

MEASURED RULE (16 nuclei numerically A=2..10 to 4.45e-31; 6 nuclei symbolically at n=6,9,12):

    tr(x * (sigma_g + d*I)) = (z + d) * tr(x),    z = q^3/(q^2+1)

verified for d = 0 (p-p bond), d = -h (n-n bond, giving exactly zbar), and d = d_iface (the p-n interface).

WHY IT IS NOT ALREADY A THEOREM: Markov theorem gives tr(x*sigma_n) = z*tr(x) for the LAST-STRAND generator, with x in H_n and sigma_n the new generator. The bond generators here are interior (gen 3k+2 for nucleon k, with strands above them), so the rule has the FORM of the Markov property without being an instance of it. Either it follows from the monotone structure of the atom word (each generator used once, never revisited -- the KEY FACT in chi_monotone_transfer docstring), or it is a genuinely wider multiplicativity.

WHY IT MATTERS: it is the sole remaining input to the whole delta result --
    tr_M^free/tr_M^atom = PROD 1/(z + d_b)
    P = 12 q^5 (q^2+1)(z + d_iface)
    exp(delta) = (zbar + dbar)/(z + d)
all follow from it in one line each, including nucleus-independence.

ROUTE TO TRY FIRST: the monotone/fine-Bratteli argument. Because each generator appears in one contiguous block and is never revisited, the transfer factorises per generator, and the added letter changes only that generator alpha,beta pair. The claim should reduce to a statement about a single fine-Bratteli level. If that works it is Lean-able (formalize-first) and closes the chain.

Audit: docs/audits/2026-08-19-bar-involution-is-isospin-conjugation.md section 4f.

MECHANISM FOUND 2026-08-19 -- the rule is the Markov property applied at a GAP, not at the last strand.

1. THE RULE IS NOT ABOUT JUNCTIONS, IT IS ABOUT UNUSED GENERATORS. Inserting (sigma_g + d*I) into the FREE deuteron word at each generator in turn, tr_M scales by (z+d) at g=2 AND NOWHERE ELSE (at g=0,1,3,4 the ratio is unrelated). g=2 is exactly the generator the free word does not use. Larger A confirms it as an EXACT SET MATCH: hits = {2,5} for (1,2), {2,5,8} for (2,2), equal to the unused set in both cases. So:

    W monotone and not using generator g  =>  tr_M(W*(sigma_g + d*I)) = (z+d)*tr_M(W)

2. d ENTERS TRIVIALLY. Inserting d*I changes nothing, so the d term reproduces tr_M(W) and the whole (z+d) family reduces to its d=0 case, tr_M(W*sigma_g) = z*tr_M(W). Only the sigma_g case needs proving.

3. THE MECHANISM IS MULTIPLICATIVITY ACROSS THE GAP. Measured: split any monotone word at any UNUSED generator g, W_< on gens <g and W_> on gens >g:

    tr_M(W) = tr_M(W_<) * tr_M(W_>)

ratio 1.0 at every unused generator of (1,2), (2,2), (2,3); worst |ratio-1| = 1.1e-30. In particular THE FREE TRACE FACTORISES EXACTLY OVER NUCLEONS, tr_free = PROD_k tr_M(nucleon_k), since the junctions ARE the free word unused generators.

WHY: because g is unused, W_< lies in <sigma_0..sigma_{g-1}> and W_> in <sigma_{g+1}..>, TWO SUBALGEBRAS THAT COMMUTE (|i-j|>=2). The gap makes them independent towers and inserting sigma_g is exactly the Markov step joining them. The rule IS the Markov property; the gap is what licenses it at an interior generator.

STATUS: mechanism, NOT a Lean proof. This reduces the bean from "why does an unexplained multiplicativity hold" to a named standard fact -- gap-multiplicativity of the Markov/Ocneanu trace plus the Markov property -- with the gap condition identified as the licensing hypothesis. Formalising is now bounded, and only the sigma_g case is needed.

LIT, narrowly: worth ONE look at whether Orellana / Geck-Lambropoulou / Birman / Webster-Williamson state the factorisation across an unused generator in this form, before deriving from scratch.

Audit section 4g.

BLOCKER FOR THE LEAN ROUTE (found 2026-08-19): QOU/Braiding/HnMarkovTrace.lean MarkovTraceTower carries z := 1/(Real.sqrt q + 1/Real.sqrt q) -- CONVENTION C, in a docstring calling it "the canonical Wenzl Markov parameter". My (z+d) bond rule is CONVENTION D (z = q^3/(q^2+1), matched to 4.45e-31 over 16 nuclei). Formalising the rule on top of MarkovTraceTower would silently make it a C-frame statement about a D-frame result.

Use QOU/MathlibExt/MarkovNormalisation.lean instead -- it carries D and argues D is DERIVED (Wenzl r=2), not chosen -- or state z abstractly and instantiate. Lean C-surface measurement tracked as qou-um5h.

LEAN LANDED 2026-08-19: content/quantum-observable-universe/lean/QOU/MathlibExt/MarkovBondRule.lean -- lean-direct EXIT 0, no errors, no warnings, SORRY-FREE (all six declarations depend only on propext / Classical.choice / Quot.sound; no sorryAx). Built on MathlibExt/MarkovNormalisation (convention D), NOT on the C-frame MarkovTraceTower.

PROVED UNCONDITIONALLY, generic [Field R], no R anywhere:
 * markovZ_inv       z(1/q) = 1/(q(q^2+1))
 * markovZ_sub_h     z - h = z(1/q)  -- THE NON-OBVIOUS ONE. The n-n bond letter lands EXACTLY on the bar image of the Markov parameter; this is what makes q -> 1/q act as p<->n conjugation on the bond letters, and it is special to convention D.
 * mirrorP_eq        P = 12 q^5 (q^2+1)(z + dIface)  [needs CharZero, carried on that theorem alone -- it clears 2,3,4,12]
 * mirrorP_bar_sub   q^12 P(1/q) - P(q) = (q-1)^5 (q+1)^3 (q^2+1)^2  -- the order-5 vanishing, DERIVED
 * bondFactor_mirror_cancel   for ANY exponents a b : N, the bond factors cancel out of the mirror-crossed ratio leaving (zbar+dbar)/(z+d). Stated about arbitrary ring elements, so it is independent of every other definition in the file. THIS IS THE NUCLEUS-INDEPENDENCE.

CARRIED AS A HYPOTHESIS, NEVER DISCHARGED: class BondRule with the single field tr_mul_sigmaPlus : tr(x * (sigma_g + d I)) = (z+d) tr x for g unused by x. Content-bearing per 3b-cond (a parameter-quantified equation in the shape of the claim, not a marker), NO instance provided -- the honest representation of an open primary. bond_pp_nn derives the p-p and n-n bond values from it CONDITIONALLY.

INDEPENDENT CONFIRMATION AS A SIDE EFFECT: mirrorP_eq being machine-proved means Lean and sympy independently agree that P is the interface Markov weight. That was a single-engine result until now.

STILL OPEN, unchanged: the trace-level rule itself. Mechanism known (gap-multiplicativity + the last-strand Markov property, section 4g), formalising it needs a Markov trace on H_n as a Lean object.

HALF THE HYPOTHESIS DISCHARGED 2026-08-19: QOU/MathlibExt/MarkovBondLinear.lean, lean-direct EXIT 0, sorry-free, axioms [propext, Quot.sound] only (not even Classical.choice).

    tr_mul_add_smul_one       tr(x*(s + d.1)) = tr(x*s) + d*tr(x)   for ANY linear tr on ANY R-algebra
    bondRule_iff_sigma_case   (forall d, tr(x*(s + d.1)) = (z+d)*tr x)  <->  tr(x*s) = z*tr x
    tr_bond_of_sigma_case     the forward direction, the one that will be used

So the (z+d) SHAPE IS PURE LINEARITY -- no Hecke machinery, no unused-generator hypothesis, no Markov property. The d-family collapses to ONE equation and the entire mathematical content of BondRule now sits in

    tr(x * sigma_g) = z * tr x    for g unused by x

which is what remains open. Combined with markovZ_sub_h from MarkovBondRule, the p-p bond (d=0 -> z) and n-n bond (d=-h -> z-h = zbar) both follow from that single equation.

SCOPE HONESTY: this is NOT the H_n Markov trace object. Building H_n(q) as a Lean algebra with its Wedderburn decomposition, the y_lambda weights, gap-multiplicativity and the Markov property is a multi-session build. What landed is the piece that is fully provable with a trace, an algebra and linearity -- and it removes a parameter from the open hypothesis rather than restating it.

MarkovLinear is shown inhabited (zero functional) so the abstraction is demonstrably not empty; that witness is labelled in-file as evidence about well-formedness and nothing else -- the zero functional satisfies the rule trivially for every z.


CLOSED 2026-08-23 -- THE RULE IS DERIVED, NOT ASSUMED.

content/quantum-observable-universe/lean/QOU/MathlibExt/MarkovUnusedGenerator.lean
lean-direct EXIT 0, no errors, no warnings, SORRY-FREE (0 occurrences of the
token; #print axioms on all four principal declarations reports
[propext, Classical.choice, Quot.sound] -- no sorryAx).

WHAT IT PROVES

    tr (wordProd l * sigma_g) = z * tr (wordProd l)

for any strictly-increasing (monotone) word l with g not in l -- the single
equation MarkovBondLinear left open. Derived from a new structure MarkovTower,
which axiomatises ONLY the standard Jones/Ocneanu data:

    H : Nat -> Subalgebra, monotone
    sigma n in H (n+1)
    far_comm : i+2 <= j -> sigma i * sigma j = sigma j * sigma i
    tr linear, tr (a*b) = tr (b*a)
    markov : a in H n -> tr (a * sigma n) = z * tr a     [LAST strand only]

No field encodes the conclusion; the interior-generator rule is what gets
derived. z is an abstract ring element, so the file is CONVENTION-NEUTRAL --
neither C nor D -- and instantiating z := q^3/(q^2+1) specialises it without
reproving anything. That dissolves the convention blocker recorded above: it
was never necessary to pick a frame to state this.

THE PROOF (the mechanism from section 4g, now an actual argument)

Induction peeling the TOP letter sigma_m, available because the word is
monotone. Three cases:

 * m < g          every letter is below g, the word lies in H_g, Markov applies
                  directly. NO INDUCTION NEEDED -- I had expected this to be
                  the hard case and it is the free one.
 * g + 2 <= m     sigma_m and sigma_g commute, so sigma_g slides down past the
                  top letter; Markov at m peels sigma_m; IH finishes.
 * m = g + 1      the only case where neither move exists. Cyclicity rotates
                  sigma_g to the front, sigma_g * W lands in H_(g+1), Markov at
                  g+1 peels sigma_(g+1), cyclicity rotates back, Markov at g
                  finishes.

The m = g+1 case is why the trace property is needed and linearity alone is not.

GAP-MULTIPLICATIVITY IS NOT USED. My section-4g mechanism note said the rule
follows from "gap-multiplicativity plus the Markov property". The proof does
not need the multiplicativity statement at all -- monotonicity plus far-
commutation is enough. The measured factorisation tr(W) = tr(W_<)*tr(W_>) is
still true and still explains WHY the free trace factorises over nucleons, but
it is a separate corollary, not a lemma of this theorem. Correcting my own
framing.

BondRule IS NOW DISCHARGED. bondRuleOfTower constructs a
MarkovBondRule.BondRule R A q from any MarkovTower whose parameter is
markovZ q, reading Unused g x as "x is a monotone word omitting g" -- the
condition the numerics were measured under. So MarkovBondRule.bond_pp_nn,
stated there conditionally, holds outright for any such tower. What is still
assumed is only that the HECKE tower carries a Markov trace, which is the
cited standard result (Jones 1987, Wenzl 1988) rather than anything specific
to this framework.

MarkovTower is shown inhabited by a NON-DEGENERATE model (A = R, tr = id,
z = 1): unlike a zero-functional witness this one is faithful, so the axioms
do not force tr = 0. It is a witness of well-formedness and nothing else --
it is commutative and says nothing about the Hecke tower.

SCOPE, HONESTLY: this is still not a construction of H_n(q) with its
Wedderburn decomposition. It is the trace-level layer, which is all the bond
product ever needed. The remaining open thing in the chain is one citation,
not one derivation.


--------
**2026-09-12: this may already be DONE — check before working it.**

QOU/SchurWeyl/MarkovTraceInstance.lean (CODE-sorry 0) proves wtrace_markov:
the Markov stabilisation tr_{n+1}(incl x * sigma_last) = z * tr_n x, at
CONVENTION D z = q^3/(q^2+1), for general n, under genericity (q != 0,
q^2 != 1, q^2+1 != 0, q^2 not a root of unity). ocneanuMarkovTrace bundles it
with T1/T2 and tr_incl into HeckeCoset.MarkovTraceFamily, and
MarkovTraceUnique.markovTrace_unique (CODE-sorry 0) proves any two such traces
agree -- so eq_wtrace_of_markov identifies EVERY convention-D Markov trace with
the Ocneanu-weighted seminormal one.

If this bean's z_d bond rule IS that statement, it is proved and the bean is
mechanical bookkeeping. If it is a DIFFERENT statement (a different channel, a
non-generic q, a root of unity, or the rule at the level of the single-algebra
OcneanuTrace.MarkovTrace rather than the level-indexed MarkovTraceFamily), say
which -- the difference is the whole content.

NOT closed here: per rule 13a I am not completing a bean I did not verify line
by line, and the two abstractions are genuinely different objects (see qou-0fmb).
Whoever picks this up should first read MarkovTraceInstance.lean and decide
whether this bean's subject is that theorem or its bridge.


## 2026-09-13 — the general-`A` shape this bean is cited for now exists (status unchanged: still `completed`)

Recording an artifact, not reopening. `MarkovBondFactor`'s header cites `qou-g8i1`
for the general-`A` gap, and the route-C plan
(`docs/audits/2026-09-07-route-c-step3-and-kz-level-plans.md` §A step 4) costs
closing it at **4–8 h, high risk**. It is closed, and not by new mathematics:
`interiorMarkov_of_braided` (#7265) discharges `InteriorMarkov` on every
`BraidedTower`, and `QOU/Hecke/PureBondChainProduct.tr_pureBondChain_of_braided`
(PR #7337) states the resulting product in this bean's own shape —
`tr ((σ_{g₀}+d₀)·⋯) = ∏_k (z + d_k)`, strictly increasing bonds, sorry-free.

The closing paragraph above asks whoever picks this up to *"decide whether this
bean's subject is that theorem or its bridge"*. The answer is now sharper: the
**theorem** is done in the tower vocabulary; the **bridge** is two distinct
bridges, and neither is this bean's.

1. `MarkovBondFactor`'s `QOU.Hecke.MarkovTrace n q A` is fixed-level,
   single-algebra, **no filtration**, so it cannot state "`a` below the bond,
   `b` above it". "The class does not yet carry it" stays true of that class.
2. The production Ocneanu trace is a `HeckeCoset.MarkovTraceFamily`, not an
   `OcneanuTrace.MarkovTrace` with a `BraidedTower` instance — `qou-gr3t`'s
   remaining item, `qou-0fmb`.

Caveat on quoting: the proved shape is `∏_k (z + d_k)`, coefficient `1`, not
`∏_k (c_k·z + d_k)`. All three production bond types carry `c = 1`, so this does
not bind the corpus.

## 2026-12-27 — 13a sweep (qou-7sin)

Stays completed: theorem done in tower vocabulary (2026-09-13); the bridges belong to other beans. Ledger: docs/audits/2026-12-27-13a-completed-bean-sweep.md.
