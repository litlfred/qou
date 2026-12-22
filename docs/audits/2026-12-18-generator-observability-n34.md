# Generator observability: N34 keeps only the volume form (2026-12-18)

Owner 20:29Z, "all" (msg cmsg_01CLiYvjTLE97k3bqmy2GDQMPnfDWtLRhZr9nCJZuhVyE8).

## Change
- Clause 3 of def:flavoured-quantum-observable-universe was the datum `Hom(1, W⊗W) = 0`. It is now generator observability: for every non-degenerate coform η_W of W, R⟨τW⟩/(τη_W) is Noetherian (condition 3(b) read on W).
- Non-self-duality is derived: rank W = 3 (clause 4) and a non-degenerate coform would give a cup algebra on three generators, which is not Noetherian over any non-zero commutative ring (PR 15586). Spin-one Sym²V meets clauses 1, 2, 4 and is self-dual (colour thread, branch claude/colour-hecke-gl3), so clause 3 is needed.
- N34 keeps the volume form Λ³W ≅ 𝟙 and the gl₃ braiding datum; non-self-duality leaves the choice. Count unchanged (14).
- N32 gains an equivalent vacuum-algebra reading: Vac(V)^op at q ≅ Vac(V) at q⁻¹. Still a choice.

## Why only non-degenerate coforms
The zero morphism 1 → W⊗W always exists, and T(W)/(0) is the free algebra, which is never Noetherian on ≥ 2 generators. Quantifying over all morphisms would make clause 3 inconsistent; quantifying over non-degenerate ones makes it vacuous exactly when W is not self-dual. On V it is condition 3(b).

## Not "every self-dual object"
The adjoint (gluon) object is simple, self-dual, of rank 8; its cup algebra is not Noetherian. So the clause is for the fundamental generators V and W only.

## Lean
- `CupAlgebra.not_isNoetherianRing_of_three_le`, `..._op_of_three_le` (MathlibExt/CupAlgebraNotNoetherianAll.lean, merged PR 15586): every nontrivial commutative ring, every n ≥ 3, every E.
- `MathlibExt/QuantumPlaneOpposite.lean`: `opEquiv : QP q⁻¹ ≃ₐ (QP q)ᵐᵒᵖ`, axioms propext, Quot.sound.

## Not done
- The Lean structure `QOU.FlavouredQuantumObservableUniverse` still has the field `flavour_not_selfDual`; replacing it by an observability field needs the transcribed coform of W (follow-up).

## Literature
Zhang (1998) for the n ≥ 3 non-Noetherian cup algebras.
