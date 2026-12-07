# Freeze-out from the Müger centre: results (2026-12-07)

Issue #12647. Preregistration: [`2026-12-07-freeze-out-mueger-centre-preregistration.md`](2026-12-07-freeze-out-mueger-centre-preregistration.md) (committed first, 53e5f9b2b). Probe: [`scripts/mueger_centre_probe.py`](../../scripts/mueger_centre_probe.py), exact integer arithmetic. Lean: [`QOU/StandardModel/FreezeOutMuegerCentre.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/FreezeOutMuegerCentre.lean), compiled with `scripts/lean-direct-cone.sh -j 1`, `#print axioms` clean (propext, Quot.sound, Classical.choice only), no `sorry`, no instance of the conjecture class.

## Summary

The Müger-centre reading of freeze-out does **not** produce the Standard Model group on the part of the framework category that exists today. On C_V = ⟨V⟩:

| Regime | Müger centre Z₂(C_V) | Group read off (Müger / Deligne / Doplicher–Roberts) | Test |
|---|---|---|---|
| generic q | Vec (only V₀ is transparent) | trivial | M1 holds |
| q a root of unity, level k = 1..24 (semisimplified) | Vec at every k | at most ℤ/2, from the symmetric subcategory ⟨V₀, V_k⟩ (k even), Tannakian exactly when 4 ∣ k, super (sVec) when k ≡ 2 mod 4 | M2 holds |
| q → 1 | all of C_V | SL₂, compact form SU(2): Rep(SL₂) if the framing sign ε = +1, Rep(SL₂, −1) with half-integer spins odd if ε = −1 | M3 holds |

So the only positive-dimensional group this route gives is SU(2), the fibre group already in `thm:su2-emergence`. It reaches the q → 1 point by specialisation, not by de-equivariantisation at the framework's own q. The SU(3) and U(1) factors cannot come from C_V by this route: they need the colour object W (not constructed; brief 9) and the framing (writhe) grading.

## M1, generic q: proved for all j

In V_j ⊗ V₁ (j ≥ 1) the channels V_{j+1} and V_{j−1} have monodromies x^{a} and x^{b} with a − b = 4(j + 1) (Lean `monoExp_split`). If both were 1, then x^{4(j+1)} = 1, which fails when q is not a root of unity (Lean `not_both_trivial_of_generic`). So V_j is not transparent, and Z₂(C_V) = Vec. The probe also checks every pair j, k ≤ 12 directly. De-equivariantisation by Vec is the identity functor, so the Galois group of Müger's crossed product is trivial.

This is consistent with what the corpus already records in `thm:su2-emergence`: away from q² = 1 the group of points of Aut^⊗(τ) is the maximal torus, and the quantum gauge group is the coend O_q(SU(2)).

## M2, roots of unity: the T4 candidate gives a finite group

At level k (x = e^{2πi/(4(k+2))}) the semisimplified quotient has Z₂ = Vec at every k = 1..24 (the probe checks every channel of the truncated fusion rule; this is the modularity of the level-k category). The largest symmetric subcategory is pointed: ⟨V₀, V_k⟩ for even k. Its twist is x^{k(k+2)}, which is 1 exactly when 4 ∣ k (Lean `level_twist_one_iff`, for x of order 4(k + 2)). When 4 ∣ k, condensing this Rep(ℤ/2) is the D-series construction (DGNO 2010). So root-of-unity truncation, read through Müger theory, gives at most ℤ/2. It does not give a Lie group.

## M3, q → 1: the symmetric specialisation

At x = 1 every monodromy is 1, so C_V is symmetric and Z₂(C_V) = C_V. The twist is θ_j = ε^j. Deligne 2002 then gives C_V ≅ Rep(G, ε) with G = SL₂. If ε = −1, the fibre functor goes to sVec and not Vec: that is exactly the point where `deligne1990` (Vec fibre functor, needs non-negative integer dimensions) and `deligne2002` (sVec fibre functor, moderate growth) differ. The corpus loop value δ = −(q^{1/2} + q^{−1/2}) fixes δ = −2 at q = 1, but ε depends on the choice of fourth root x = q^{1/4}, which no block fixes. Either way the group is SL₂.

## What this changes, and what it does not

- **Truncation row (sm-open-problems, eightfold ledger) stays open.** Two readings are now excluded on C_V: de-equivariantisation by the Müger centre at generic q (trivial group), and root-of-unity truncation as a source of a positive-dimensional group (at most ℤ/2). One reading survives, the q → 1 specialisation, and it gives only SU(2).
- **The conjecture class is stated, with no instance.** `FreezeOutIsMuegerDeequivariantisation C G_obs R` says that the observable-scale group is the group that the Deligne / Doplicher–Roberts reconstruction `R` attaches to Z₂(C). By M1 it is false for C = C_V at generic q with G_obs = SU(3) × SU(2) × U(1). It stays open for a framework category that contains W.
- **Nothing is wired.** No content block is changed, no row is relabelled, no measured value is used. Changes to the two ledger rows and the citation fix below wait for the owner's card.

## Citation finding (audit row 2)

`quantum-universes/axiom-independence.md` line 3 credits `deligne1990` with *"every pre-Tannakian symmetric monoidal category of moderate growth admits a fibre functor"*. That theorem is Deligne 2002 (*Catégories tensorielles*, Moscow Math. J. 2:2, 227–248, DOI 10.17323/1609-4514-2002-2-2-227-248), and its fibre functor lands in sVec. `deligne2002` is **not** in `references.bib` today (the audit table said it was; a grep of `references.bib` at 53e5f9b2b finds no entry). The fix needs a new bib entry and the owner's card.

## Literature status

Confirmed by web lookup on 2026-12-07: Müger arXiv:math/9812040 (abstract: crossed product C ⋊ S, Galois group = Doplicher–Roberts group of S); Deligne 2002 (mathnet mmj54); DGNO arXiv:0906.0620 (Selecta Math. 16 (2010)); Etingof–Kannan arXiv:2103.04878. Held: `doplicher-roberts1989`, `mueger2001`, `muger2003`, `deligne1990`. Not yet ingested into `library/`: Müger 2000, Deligne 2002, DGNO 2010. Ingesting them is a follow-up and does not change any result above, since every result here is an exact computation with the cited theorems used only to name the group.

## Follow-ups

- W (brief 9, A₂ spider): once W exists, recompute Z₂ on ⟨V, W⟩. The probe generalises to any ribbon category with known twists and fusion rules.
- The framing sign ε (Vec versus sVec at q = 1) is not fixed by any block. It is a candidate named choice, to raise only if a later result depends on it.
