# Colour triple from the twice-doubled aether (2026-12-20)

Owner card taps 2026-12-20: 17:52Z "Ground the octonion route"; 17:53Z message "See fuery.  Also do gerbe"; 21:05Z "Also add a remark to N34".

## What was already there
- `def:octonion-algebra` exists (eightfold-way/octonion-algebra.md); the routes epic qou-8p1x saying "no octonion definition" is stale.
- Lean `QOU/PreTranscription/T2FureyCayleyDicksonAether.lean` (Furey route) builds the octonions **from the aether**: k_q = K[x]/(x² − δx + 1) → CD2 (split form ≅ End(K²)) → CD3, alternative, composition norm. Its §4 reads Furey's ladder operators on Λ(K³) with the top state spanning Λ³W.

## New result (Lean `T2OctonionColourTriple.lean`, no sorry, axioms propext/Classical.choice/Quot.sound)
With δ = q + q⁻¹ (q·q⁻¹ = 1) and h = q − q⁻¹, left multiplication by ℓ = 2x − δ splits O = CD3 K δ γ γ':
- `ell_mul_w`, `ell_mul_w'`: two triples W = ⟨w₁,w₂,w₃⟩ (eigenvalue +h) and W' (eigenvalue −h) outside the aether; probe (sympy) confirms each eigenspace is the aether idempotent line plus the triple.
- `triples_isotropic`: the norm vanishes on each triple: no self-pairing.
- `polar_w_w'`: the norm pairs W with W' diagonally (−γh², −γ'h², −γγ'h²), so W' is the dual of W when γ, γ', h are units.
- `mul_w_w`: W·W ⊂ W' by a cross product (w₁w₂ = h w₃′, w₂w₃ = γ'h w₁′, w₃w₁ = γh w₂′, antisymmetric).
- `vol_w`: vol(u,v,w) = polar(uv, w) is alternating on W with vol(w₁,w₂,w₃) = −γγ'h³: a volume form Λ³W ≅ K when γγ'h is a unit.
- W' is W with q and q⁻¹ exchanged: the deck bit of N32 exchanges colour and anticolour.
- The split needs h a unit (q² ≠ 1), i.e. the chirality of condition 5.

This is the Zorn / Springer–Veldkamp decomposition O = K² ⊕ W ⊕ W*, here obtained from the aether's own root.

## What it does not give
- The gl₃-Hecke braiding on W (the triple carries the classical SL₃ = Stab(ℓ) ⊂ split G₂; not formalised).
- ~~The Cayley–Dickson parameters γ, γ'~~: not choices; see the follow-up below.
- That W is an object of the category D (it is a submodule of an algebra built from the aether).

## Gerbe (bean qou-y7vg), as an idea, not a proof
The fibre splitting above needs the root q, which lives in the aether k_q, a degree-2 extension of K = K[δ]
whose Galois involution is the deck map. Over K alone W and W' are not separately defined; only W ⊕ W' is.
Descending along k_q/K with the deck map (which swaps W and W') gives the outer form of SL₃ for that
quadratic extension: the unitary group SU(3, k_q/K) with the Hermitian form polar(u, deck v). So the corpus's
"non-neutral Tannakian" picture has a concrete candidate: neutral over k_q, a band twisted by Gal(k_q/K) = ℤ/2.
That gives the **unitary** structure of colour (why SU(3) and not SL(3)), not the rank 3, which comes from the
two doublings. The 2026-08 roast's objection (Out(SU(3)) = ℤ/2, so a degree-3 extension cannot work) does not
apply: the extension here has degree 2, matching Out(SL₃) = ℤ/2.

## Follow-up (owner 23:13Z "Continue trying to derive"): γ, γ′ are not choices; the braiding is

Lean `QOU/PreTranscription/T2OctonionDoublingRescale.lean` (no sorry; axioms propext, Quot.sound, Classical.choice only through `module`):
- `resc2_mul`, `resc2_conj`, `resc2_bijective`, `resc23_mul`, `resc23_bijective`: (a, b) ↦ (a, b z) is an isomorphism CD3 K δ (γ N(z)) γ′ ≅ CD3 K δ γ γ′ for invertible z in the aether.
- `resc3_mul`, `resc3_bijective`: (p, s) ↦ (p, y s) is an isomorphism CD3 K δ γ (γ′ N(y)) ≅ CD3 K δ γ γ′ for invertible y.
- `norm_surj`: with q q⁻¹ = 1 and h a unit, every u ∈ K is a norm, N(⟨1 − (u−1)h⁻¹q⁻¹, (u−1)h⁻¹⟩) = u; `norm_unit_invertible`.
- So every pair of unit parameters gives the same algebra, and the isomorphisms fix the aether (hence ℓ and the triple split).
- `classical_braid_defect`: for the classical split (flip τ), 2R = h + δτ has braid defect δh²(τ₁ − τ₂). The gl₃ Hecke braiding is therefore not in the classical triple; it needs a q-deformation of the 7 = 1 ⊕ 3 ⊕ 3̄ structure. Lead (not tried): Kuperberg's G₂ spider, whose 7-dimensional object restricts to the U_q(sl₃) triple with its Hecke braiding.

What remains of N34 after this: the gl₃ braiding on W (and that W is an object of D).

## Follow-up (owner card 2026-12-21 00:58Z "Try the G2 spider route"): negative at the level of quantum dimensions

Source: Kuperberg's spider survey (library `arxiv-q-alg-9712003v1`, page 15) gives the loop value of the
7-dimensional G₂ strand: d₇ = q⁵ + q⁴ + q + 1 + q⁻¹ + q⁻⁴ + q⁻⁵. A braided pivotal functor from a quantum sl₃
category that sends 1 ⊕ 3 ⊕ 3̄ to that strand keeps quantum dimensions, and 3 and 3̄ (dual objects) have equal
dimension d₃. So d₇ − 1 = 2 d₃. But d₇ − 1 = q⁵ + q⁴ + q + q⁻¹ + q⁻⁴ + q⁻⁵ has every coefficient odd (1),
while 2 d₃ has every coefficient even, in ℤ[q^{±1/k}] and in ℤ[ω][q^{±1/k}] alike (reduce mod 2). So at
generic q no such functor exists: the quantum G₂ 7 does not restrict to the Hecke-braided colour triple.
(At q = 1, 6 = 2·3 and the classical restriction G₂ ⊃ SL₃ is fine.)

So the q-deformed octonion structure does not supply W's gl₃ braiding either. N34's remaining datum, the gl₃
braiding on W, has no source in the aether, its doublings, or the quantum G₂ spider. Not formalised in Lean
(a parity check on a Laurent polynomial).

## Follow-up 2026-12-21: the Kazhdan–Wenzl route

Literature (read, not derived): Kazhdan–Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. 16 (1993) 111–136;
statement as quoted in Feng–Ming–Rowell, *Reconstructing braided subcategories of SU(N)_k*,
[arXiv:2202.00121](https://arxiv.org/abs/2202.00121), Thm 5.1, Prop 5.2, Thm 4.1.

- **KW (Thm 5.1 there).** A rigid monoidal semisimple ℂ-category whose fusion ring is that of SU(N)_k is monoidally
  equivalent to C(sl_N, k+N, q)^ω, with q a primitive root of unity of order 2(k+N), unique up to q ↦ q⁻¹, and
  ω ∈ H³(ℤ_N, U(1)) ≅ ℤ_N. (The 1993 paper also treats generic q with the Rep SL(N) fusion ring; not re-read here.)
- **Braided forces ω = 1 for N = 3 (Prop 5.2 there, after the Tuba–Wenzl erratum).** A twisted category admits a braiding
  only if η = ±1, and η = −1 only for N even. Colour strands braid, so for N = 3 the associator twist is trivial.
- **The braidings left (Thm 4.1 there, k ≥ 2).** Exactly 2N = 6 braidings on the fusion category: the standard one or
  its reverse, each twisted by a ℤ₃ character (s(X) = X⊗gⁱ ⊠ g⁻ⁱ). The reverse is the deck map q ↦ q⁻¹ (N32);
  the ℤ₃ factor is the same cube-root phase that ribbon-twist balancing (λ³q⁴ = −1) left free.

**What W's clauses already give.** Rigidity (condition 1); a non-self-dual generator (clause 3); Λ³W ≅ 1 (clause 2);
a Koszul AS-regular colour vacuum ring with Hilbert series 1/(1−t)³ and Koszul-dual dimensions 1, 3, 3, 1 (clause 4),
which are the dimensions of Symⁿ and Λᵏ of the SL(3) defining representation.

**What is still missing.** (i) Semisimplicity of the category W generates. (ii) The fusion rules themselves: W⊗W is a sum
of two non-isomorphic simples, one of them ≅ W* (the volume form gives the pairing), and the Symⁿ-type summands are simple
(Pieri). KW's proof uses exactly the first step: End(W⊗W) two-dimensional gives a Hecke-algebra action on W^{⊗n}.
(iii) The colour q: KW returns the q of the colour category, fixed by dim W = [3]_q up to q ↦ q⁻¹. Nothing in the clauses
ties it to the aether's q; that link is a further hypothesis or a further derivation.

**Net.** N34 narrows to one q-free combinatorial datum, "W generates a semisimple category with SL(3) fusion rules".
Given that datum, KW plus braidedness fixes W's category and braiding up to the colour q, orientation (q ↦ q⁻¹)
and the ℤ₃ phase. The datum itself is not derived. No measured value enters.
## Follow-up 2026-12-21: can the clauses give the SL(3) fusion rules? No.

**Derived piece.** The colour vacuum ring's relation space R = span{∂ᵢw} ⊂ W⊗W is the image of W* under contraction
with the volume form; its three relations are independent (Hilbert series 1/(1−t)³), so R ≅ W*. The W* summand of
W⊗W is forced; what is not forced is that the quotient (the S²W part) is simple, nor semisimplicity.

**No-go (model of every clause with the wrong fusion rules).** The group of order 21 generated by a = diag(ζ, ζ², ζ⁴)
and the cyclic shift b (ζ a primitive 7th root of unity) lies in SL(3). Its representation category is symmetric, so the
colour vacuum ring is the polynomial ring in three variables (Noetherian, Koszul); Λ³W ≅ 1; W is not self-dual
(tr a − tr a⁻¹ squares to −7); clause 3 is vacuous since Hom(1, W⊗W) = 0. But S²W is not simple: the squares
x₀², x₁², x₂² span a sub-representation (any monomial group does this). Its fusion ring is finite, not SL(3)'s.
Lean `QOU.PreTranscription.T2ColourFusionNoGo` (standard axioms, no Matrix); an exploratory sympy character check (not a repo probe) gives ⟨S²W,S²W⟩ = 2.

**Consequence.** SL(3) fusion rules need an extra hypothesis beyond clauses 1–4: for example that every Symⁿ W is
simple, or that End(W^{⊗n}) is the Hecke quotient (the Kazhdan–Wenzl input itself), or a link tying W's braiding to
the aether (the octonion model does not supply one: classical braid defect).
## Follow-up 2026-12-21: a clause that forces SL(3)-type fusion rules

Literature: Kerler, *On braided tensorcategories* (1993), [arXiv:hep-th/9402018](https://arxiv.org/abs/hep-th/9402018), §2
("Hecke type categories", Thm 2.3–2.5), building on Wenzl, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92 (1988)
and Goodman–Wenzl (Littlewood–Richardson coefficients for Hecke algebras at roots of unity).

Kerler's setting: a semisimple braided category generated by Π with End(Π⊗Π) two-dimensional, i.e. Π⊗Π ≅ A ⊕ B with A, B simple
and not isomorphic, and ε(Π,Π)² not a scalar. Then the braid group action on End(Π^{⊗n}) factors through the Hecke algebra
H_n(q), q = −γ_B/γ_A, the trace gives a Markov trace, and the image is the semisimple quotient labelled by diagrams with at most
k rows; the fusion ring receives a morphism from that of U_q(gl_k) (truncated at roots of unity). Theorem 2.3 there is stated
for C*-categories at roots of unity; the generic-q case is Wenzl's classification of Markov traces.

Candidate clause (5W, "colour two-strand chirality"), mirroring condition 5 for V:
  W ⊗ W is the direct sum of two non-isomorphic simple objects, and τ(β_{W,W})² is not a scalar.
With the derived W* ⊂ W⊗W this reads: the quotient (W⊗W)/W* is simple, not ≅ W*, and the braiding is chiral on W.
Then Λ³W ≅ 1 gives k = 3 with [1³] invertible, so the fusion rules are SL(3)'s; Kazhdan–Wenzl plus Feng–Rowell–Ming then give the
category and its braiding up to colour q, orientation and the ℤ/3 phase.

Why the chirality half is needed (corrected 2026-12-22): Klein's simple group PSL(2,7), of order 168, has a faithful
non-self-dual 3-dimensional W in SL(3) with W⊗W ≅ W* ⊕ S²W, both simple (GAP character check, exploratory, not a repo probe:
⟨S²W,S²W⟩ = 1, ⟨W⊗W,W⊗W⟩ = 2; the same holds for the Valentiner group 3.A6 of order 1080). Its category is symmetric, so every
clause holds and the two-summand half holds, but the fusion ring is finite. The earlier claim that W⊠L (L invertible, ℤ/3)
meets the chirality half was wrong: there β² is the scalar s², so it fails that half too. Still assumed: semisimplicity of the category W generates (Kerler and KW assume it). Not yet checked: whether the first half
alone suffices in the non-symmetric setting.
## Follow-up 2026-12-22: does anything tie the colour q to the aether q?

Literature: Müger, *On the structure of modular categories*, Proc. LMS 87 (2003): a modular subcategory D of a braided
fusion category C splits it, C ≃ D ⊠ C_C(D) (Müger centraliser). Witt-group work on sl₃ (arXiv:1608.03155) treats the
colour factors as independent Witt classes.

Reading: if a colour strand and a weak strand centralise each other (the double braiding of W past V is the identity), the
category they generate is a Deligne product of a colour factor and a weak factor (at roots of unity, when one factor is modular),
and each factor carries its own q. Nothing in clauses 1–4, colour chirality or condition 5 then links them. A link needs an
object that mixes the factors: a simple object whose tensor square is Hecke at one q and that contains both W and V (the
SU(5)-type reading of 5 = W ⊕ V would need 5 simple, but here 5 is a direct sum). The aether's Levi sum V ⊕ det⁻¹ carries A₂
webs at the aether's q, but the aether braiding is Hecke on it only at q² = 1 (N34 row), so it does not supply the link.
Net: under centralisation the colour q is a separate parameter; equality q_c = q would be an added hypothesis.
Not checked: whether QOU's colour and weak strands are required to centralise (the labelled-braid rules may say so).
## Follow-up 2026-12-22: does W exist?

**Not inside the aether's own category (the subcategory generated by V).** Lean `T2DualityFixesGenerated.duality_eq_id`:
a ring endomorphism (duality) of a commutative ring generated by fixed classes is the identity. The Grothendieck ring of the
category generated by V is generated by [V] (Chebyshev), and V is self-dual (Λ²V ≅ 1), so every class there is self-dual and,
with semisimplicity, every simple object is. So W, non-self-dual, is new structure, as the flavoured-universe block says.

**In a model: the colour data exist.** Lean `T2QuantumSl3ColourModel` (held; standard axioms; no Matrix): on W = R³ with
q·qi = 1 the Jimbo braiding is Hecke (`hecke`) and satisfies the braid relation on W⊗W⊗W (`braid`); Ř² has off-diagonal
coefficient q − qi (`chiral_coeff`), so it is chiral wherever h ≠ 0; its −qi-eigenvectors are the relations eⱼ⊗eᵢ − q eᵢ⊗eⱼ
(`br_rel`), and these are, up to units, the partial derivatives of the q-volume form (`partial_vol`), so the colour vacuum ring
is the quantum polynomial ring (Noetherian as an iterated Ore extension, Koszul, AS-regular of dimension 3: cited, not in Lean).
Cited, not in Lean: Λ_q³W ≅ 1 and W⊗W = two non-isomorphic simples for U_q(sl₃) (Jimbo 1986; Kassel ch. VIII).

**What is not shown.** That the Deligne product (aether category) ⊠ Rep_q(SL₃) still satisfies the QOU conditions on the
Hopf–Haar object A (non-degenerate Haar pairing, observability Hom(1, Ad A) = 0, vanishing Chern classes). Those conditions
are stated for the model's own A and would have to be rechecked for the product; that is the remaining gap for a full
consistency (existence) proof.
## Follow-up 2026-12-22: W and V from one universal strand (owner: "W arises natural with V ... using universality")

Literature: Brundan, *Representations of the oriented skein category* (2017), [arXiv:1712.08953](https://arxiv.org/abs/1712.08953),
Thm 1.3 (after Turaev): the oriented skein category OS(z, t), the universal ribbon category generated by one oriented strand ↑
whose crossing satisfies the HOMFLYPT relation X − X⁻¹ = z, with z = q − q⁻¹ and t = q^{±n}, has a full monoidal functor onto
Rep U_q(gl_n) sending ↑ to the natural module; modulo negligible morphisms it is an equivalence (q not a root of unity, char 0).
For generic t, OS(z, t) is the q-Deligne category Rep U_q(gl_δ), interpolating all n.

Reading: the aether fixes z = h = q − q⁻¹ (its Hecke relation σ = q − e). With that z the universal strand has one parameter
left, t. At n = 2 the quotient is the aether's V (Λ²V ≅ 1 is the sl₂ condition); at n = 3 it is W (Λ³W ≅ 1). So V and W are the
images of one universal oriented strand at two values of t, and the volume-form degree picks n. The product model
(aether) ⊠ Rep_q(sl₃) is then not ad hoc: both factors are the semisimple quotients of OS(h, ·) at t = q², q³, with the same q.
Lean `same_skein_same_q`: if W's crossing obeys the aether's skein relation (same z), its Hecke parameter is q or −q⁻¹.
This closes the colour-q gap under one hypothesis: every strand's crossing satisfies the same HOMFLYPT relation.
Still open: whether the QOU axioms force a strand with t = q³ to be present (existence inside a given model), and the
Haar/observability/Chern conditions for the product.

## Follow-up 2026-12-22: constructing W as V was constructed (owner: "Can we construct W as we did V?")

V's existence proof (`QuantumObservableUniverse.exists_instance` → `QOU.QFaithfulWitness`, `QOU/Core/QFaithfulObservableUniverseWitness.lean`)
builds a finite Cartan-torus ribbon category `CartanCat R u`: free modules graded by `Wt = ℤ × ℤ`, braided by `q^{B(a,b)}`
with the Lorentzian form B = a₁b₁ − a₂b₂, V on weights (±1, 0), A = End(U) ≅ M₂(R). The Lean `FlavouredQuantumObservableUniverse`
structure (`QOU/Core/FlavouredQuantumObservableUniverse.lean`) has no instance yet.

**No room in V's lattice.** Lean `T2ColourWeightsNotInLorentzPlane.no_colour_triple` (held): three weights in ℤ² with sum 0,
equal self-pairing s and B(w₁,w₂) = b force s = b = 0 (Gram determinant 3b² ≥ 0 against −(x₁y₂ − x₂y₁)² ≤ 0).

**Room after adding a colour plane.** Extend Wt to ℤ² ⊕ ℤ² with B ⊕ C, C the A₂ Cartan form [[2,−1],[−1,2]]. Put W on
w₁ = (0,0,1,0), w₂ = (0,0,0,1), w₃ = (0,0,−1,−1): C(wᵢ,wᵢ) = 2, C(wᵢ,wⱼ) = −1, sum 0, no wᵢ + wⱼ = 0 (so Hom(1, W⊗W) = 0),
twist θ_W = q², crossing scalar on Λ³W c = −q⁻¹ with c²θ = 1 (the balancing condition). V and A untouched (orthogonal planes).
This is the same toral construction as V's, one plane up; like V's model it does not carry the Hecke two-summand split.
Building it in Lean means generalising `CartanCat` from the fixed ℤ² Lorentzian lattice to a lattice with a form (a refactor of a
2,600-line file), then an instance of `FlavouredQuantumObservableUniverse`.
