# M_tower F16u: R-TL injectivity for all n, proved in Lean on F18's `TLDiagram`

2026-12-01. Lead: *"wire step (C) onto TLDiagram from #10718 and F20's ρ … Goal: all-n injectivity
as a Lean theorem."* Owner front: *"prove R-TL as a theorem"*. Pre-registered in
`computations/probes/mtower/f16u_tl_alln_glue_preregistration.md`, committed before the Lean.
Probe only; no paper content changed.

## Result

Library module `folio/quantum-observable-universe/lean/HeckeTemperleyLieb/RTL/Injective.lean`
(imports F20's `RTL.Rho` and `RTL.Triangular`), theorems **`RTL.rho_linearIndependent`** (functions of (x, y), F20’s requested form) and **`RTL.Inj.rho_linearIndependent`** (matrices):

> `∀ q ≠ 0, ∀ n, LinearIndependent 𝕜 (fun d : TLDiagram n n => RTL.rho q d)`.
> For every n and every q ≠ 0 in any field 𝕜, F20's matrices ρ(d), over all TL_n diagrams d
> (F18's planar matchings), are linearly independent.

Built with `lean -o` into `.lake/build/lib/lean/HeckeTemperleyLieb/RTL/`, as F20 specified. A standalone probe version (`F16uTL.TL_injective`, with its own
copy of ρ) was used first; it is superseded and removed.

- lean-direct: no errors.
- `#print axioms` gives `propext`, `Classical.choice`, `Quot.sound` for `TL_injective` and its
  main lemmas.
- No sorry and no `axiom`.

## Scope and what it rests on

- **No genericity.** Injectivity holds at roots of unity too. Genericity is needed only for F20's
  surjectivity onto the commutant.
- **No citation.**
  - TL_n is taken as the diagram algebra, F18's `TLDiagram`, so the diagrams are a basis by
    definition.
  - The "Jones normal form spans, dim = Catalan" input is not needed for injectivity. It is only
    needed to identify the diagram algebra with the generators-and-relations presentation.
- **ρ is F20's** (`RTL.rho`, `Fin 2` labels via `wordAt`). The theorem is stated directly on
  those matrices, so no bridge lemma is needed.

## Proof outline

1. **Stack matching (`pairsGo`), for all words.**
   - every pair (a, b) has a < b, a true bit at a and a false bit at b;
   - first ends are pairwise distinct, and so are second ends;
   - for a balanced word, every true position is a first end and every false position a second
     end.
2. **Recovery.** The word, and so the diagram, is determined by topZ (first ends of cups = top
   true bits) and botZ (second ends of caps = bottom false bits).
3. **Pick.** x_d = 0 at cup right ends, y_d = 0 at cap right ends.
   - The diagonal factors are X[1,0] = 1, E[1,0] = −q⁻¹ and 1 on through lines, so the diagonal
     is ≠ 0.
4. **Triangularity.** If ρ(d′) ≠ 0 at d's pick, each cup and cap of d′ holds exactly one zero.
   - B1: #cups(d′) ≤ #cups(d) and #caps(d′) ≤ #caps(d).
   - If the counts are equal, B2 gives Σ cup first ends(d′) ≤ Σ cup first ends(d) and
     Σ cap second ends(d′) ≥ Σ cap second ends(d), with equality only if topZ and botZ agree.
     Then d′ = d by recovery.
   - So the key (#cups + #caps)·K + Σ cup first ends − Σ cap second ends strictly decreases off
     the diagonal.
5. **Conclusion.** Triangular with a nonzero diagonal implies linearly independent.

Exact cross-check (F16t, `f16t_tl_triangular_probe.py`): no violations for n ≤ 7.
