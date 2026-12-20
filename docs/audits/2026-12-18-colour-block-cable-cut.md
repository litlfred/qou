# Cable cut for any shape on five or more strands (2026-12-18)

Thread: "Close colour k≥2 in the mass tower". Lean:
`folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/CableBlockCut.lean`.

## Statement

Let `T` be a Markov trace on a braided Hecke tower over a commutative ring `R`
with `q · q⁻¹ = 1`. For a window of `p+1` strands starting at strand `n`, the
Hecke universal property gives an algebra map `shiftHom : H_{p+1}(q) → A`
sending `σ_i ↦ g_{n+i}`; its range is the window subalgebra.

Take any family of matrix units `u_{ik}` (i, k < d) in `H_{p+1}(q)`:
`u_{ik} u_{lm} = δ_{kl} u_{im}`, `u_{00} h = Σ_k u_{00} h u_{kk}`, and
`u_{00} h u_{00} ∈ R · u_{00}` (a minimal idempotent). Then for `a` left of
the window and `b` right of it,

    tr(a · u₀₀ · b) · tr(u₀₀) = Σ_k tr(a · u₀ₖ) · tr(uₖ₀ · b).

So the trace cuts through a cable of any shape λ ⊢ p+1, not only the
two-, three- and four-strand shapes closed earlier (#13580, #13607, #13642,
#15455). The proof is `CableOctetCut.quasi_transfer_cut` with scalar 1.

## Strangler status

Ring-first, no `Matrix`, no `→ₗ[`, no `classical`, no `[Field]`.
Pre-transcription stage 2. Axioms: propext, Classical.choice, Quot.sound.

## What is not done

The units are a hypothesis. Main's ring Wedderburn isomorphism
`heckeWedderburnOf` (BraidKnotOctonion/HeckeWedderburnGeneral.lean) supplies
them for every λ under generic-unit and content-separation hypotheses, but
writing them down uses `Matrix.single`, which crosses the matrix-use and
pre-transcription ratchets. That thin instantiation waits on the owner.

## Literature

- V. F. R. Jones, Hecke algebra representations of braid groups and link
  polynomials, Ann. of Math. 126 (1987) 335–388 (Ocneanu trace, Markov
  property).
- M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
  equation, Lett. Math. Phys. 11 (1986) 247–252.
- A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric
  group, AMS University Lecture Series 15 (1999) (seminormal matrix units).
- J. J. Graham, G. I. Lehrer, Cellular algebras, Invent. Math. 123 (1996)
  1–34.
