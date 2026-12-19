# A doubler-free Weyl kinetic operator (SM-36 rows 5-10)

Date 2026-12-19. Follows PR 14091 (16-fold doubling of the naive lattice Weyl symbol,
`QOU/Units/NaiveLatticeContinuum.lean`) and the ledger refresh on PR 15714, whose rows 5-10 gap
reads "no Weyl kinetic operator: the plain lattice fermion doubles 16-fold". Preregistration:
[`computations/probes/doubler_free_weyl/PREREGISTRATION.md`](../../computations/probes/doubler_free_weyl/PREREGISTRATION.md),
committed alone before any Lean or probe was written.

## Result

A doubler-free Weyl kinetic operator now exists in the corpus as a **Derived statement under one
named premise**: the overlap (Ginsparg-Wilson) premise. All six preregistered Lean tests and the
exact probe pass; no prediction failed.

| Test | Statement | Where | Status |
|---|---|---|---|
| W1 | Wilson term `r Σ(2 - z - z⁻¹)` vanishes at exactly one of the `2^d` corners (char 0, `r ≠ 0`) | `wilson_corner_zero_card` | Derived, `[CommRing]` |
| W2 | `(Σ s_μ γ_μ)^2 = (Σ s_μ^2)·1`; the hopping part is zero iff every `s_μ = 0` | `hop_sq`, `hop_eq_zero_iff` | Derived, ordered field |
| W3 | `D = 1 + γ5 ε` with `γ5² = ε² = 1` satisfies `γ5 D + D γ5 = D γ5 D` | `ginsparg_wilson` | Derived, any `[Ring]` |
| W4 | `γ̂5 = γ5(1 - D)`: `γ̂5² = 1`, `γ5 D = -D γ̂5`, `(1 + γ5) D = D (1 - γ̂5)` | `g5hat_sq`, `g5_overlap_eq`, `chiral_projection` | Derived, any `[Ring]` |
| W5 | an overlap zero forces the hopping part to vanish (2-torsion free) | `overlap_zero_forces_hop` | Derived, any `[Ring]` |
| W6 | for `0 < m < 2r`: exactly one corner zero in every `d`; the other `2^d - 1` corners sit at `D = 2` | `overlap_corner_zero_card`, `cornerOverlap_doubler` | Derived, ordered field |
| P1 | d = 4, explicit Euclidean gammas, 2401 rational momenta: H² scalar everywhere, GW exact, one zero for m ∈ {1/2, 1, 3/2}; control m = 3 gives 5 zeros as predicted | `overlap_probe.py` | 10/10, exact (sympy) |

Lean: [`QOU/Units/OverlapWeylKinetic.lean`](../../folio/quantum-observable-universe/lean/QOU/Units/OverlapWeylKinetic.lean),
lean-direct `-DautoImplicit=false -s 65536` exit 0, no `sorry`, axioms `propext`,
`Classical.choice`, `Quot.sound` only (the four ring-only theorems use `propext` alone).

Reading. W2 + W5 say any zero of the overlap lies on a Brillouin corner; W6 says only the origin
is one. So the overlap carries one Dirac species, and W4 projects it to one Weyl species: the Weyl
action is `ψ̄ P₊ D P̂₋ ψ`. This is the textbook escape from the Nielsen-Ninomiya no-go, now stated
ring-first next to the corpus's own counting half of the no-go.

## What it costs (the premise)

The overlap is **not derived from the Hecke/Bring algebra**. It is a named choice that replaces
`{D, γ5} = 0` by the Ginsparg-Wilson relation. Two parameters enter, the Wilson weight `r` and the
overlap mass `m`; W6 holds on the whole open window `0 < m < 2r`, so **no value is selected
against any data**. The corpus offers no algebra-derived `r` (the 2026-12-06 Dirac binding test saw
the doublers and did not lift them). The Wilson mass symbol `2 - z - z⁻¹` is the corpus's own
`laplacianSymbol` (PR 14091), which at `z = q` is minus the bulk quantum pressure of row 34; that is
a shared symbol, not a derivation of `r`.

Proposed N-table entry (not edited here; needs the owner): *N-GW. Lattice chirality premise: the
fermion kinetic operator obeys the Ginsparg-Wilson relation (overlap realisation, any `0 < m < 2r`).*

## Literature first

Read this session: Verbaarschot and Wettig, `library/arxiv-hep-ph-0003017v2`, sec. 5.2.1,
pp. 32-33, eq. (99): Nielsen-Ninomiya no-go, the GW relation as its escape "without violating the
Nielsen-Ninomiya theorem", overlap / domain wall / perfect-action solutions. arXiv metadata
confirmed today (export.arxiv.org is now reachable): Neuberger hep-lat/9707022 (overlap), Kaplan
hep-lat/9206013 (domain wall). Named from memory, not re-read: Nielsen-Ninomiya 1981;
Ginsparg-Wilson 1982; Luscher 1998 (projectors, `γ̂5`); Hernandez-Jansen-Luscher 1999 (overlap
locality); Luscher 1999-2000 (abelian lattice chiral gauge theories). None of these has a
`folio/references/` entry yet; adding them is a follow-up.

Domain wall (Kaplan) was not built: it reaches the same GW operator as its infinite-fifth-dimension
limit, so it adds no new kinetic operator at the symbol level.

## Open, stated before running and still open

1. **Locality.** The overlap is exponentially local (not ultralocal) for `0 < m < 2r` on smooth gauge
   fields. Cited, not proved here.
2. **Gauge field.** Only the free symbol is built. A lattice chiral gauge theory for the SM needs a
   gauge-invariant fermion measure; the abelian case is constructed (Luscher), the non-abelian case
   is open in the literature. Rows 5-10 therefore move from "no Weyl kinetic operator" to "free Weyl
   kinetic operator under N-GW; gauged measure open".
3. **Origin of the premise.** Whether the Hecke/Bring algebra forces a GW-type relation (for
   example, whether the corpus's `ε` candidates square to 1 and commute with a natural `H`) is not
   tested. W3-W5 hold in any ring, so a corpus element with `ε² = 1` would plug in directly.
4. **No continuum limit.** Per PR 14091 the model is a long-wavelength effective action at a finite
   cutoff; this operator is its kinetic term at that cutoff.

## Ledger effect (proposed for the SM-36 ledger, PR 15714 owns the file)

Rows 5-10, "What blocks it": *no Weyl kinetic operator* → *free doubler-free Weyl operator Derived
under premise N-GW (`OverlapWeylKinetic.lean`); gauge-invariant measure open.*
