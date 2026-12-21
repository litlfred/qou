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
