# F16q pre-registration — Lean the finite core of P-dag

Written 2026-12-01, BEFORE any Lean or source reading for it. Owner, verbatim (relayed by the
lead and by F20): *"Three premises remain cited --> start lean proof"*, *"need lit?"*.
Coordinator: F20. Standing rule: *"formalize first.... only reduce fittings from here on out.. do
not add"*.

## Statement (from F20, P-dag)

In a unitary fibre functor F on Rep SU_q(2) (q > 0; a C*-tensor category; F a dagger functor into
Hilbert spaces), the image of the cap on the self-dual V₁ is a scalar multiple of the entrywise
conjugate of the image of the cup: E = λ·conj(X), with X = E⁻¹.

## Coordinates (fixed now; these are those of `F12nBDV`, #10681)

- V = ℂⁿ with its standard inner product, in an orthonormal basis.
- cup ↦ X ∈ V⊗V, with X_ab its coefficients. cap ↦ the bilinear form E, so cap(e_c ⊗ e_d) = E_cd.
- Zigzags: E·X = 1 and X·E = 1.
- Adjoint of the cup, as a functional on V⊗V: ⟨X, ·⟩, whose matrix is cbar X.

## Plan: what will be Lean-proved and what stays residual

- **L1 (finite core, to prove).** Let S be a subspace of n×n matrices with finrank S ≤ 1.
  - If E ∈ S, cbar X ∈ S and E·X = 1, then E = λ·cbar X for some λ ≠ 0.
  - Equivalently, by the existing `dagger_gives_conj_condition`, E·Ē = λ·1.
- **L2 (to prove).** Under E·X = 1, X·E = 1 and E = λ·cbar X, the scalar λ is real.
  - Consequence: E·Ē = λ·1 with λ ∈ ℝ, and the BDV sign of λ is the real/pseudoreal (±) type.
- **L3 (to prove).** Uniqueness up to scalar. If two solutions (E, X) and (E', X') have
  E' = μ·E inside a 1-dimensional S, then X' = μ⁻¹·X. This uses `F12nTL.cup_forced`.
- **Residuals (named, not proved).**
  - **R-dag.** F preserves the dagger on duality morphisms: F(cup†) = F(cup)†.
  - **R-schur.** dim Hom(V₁⊗V₁, 1) = 1 for the simple self-dual V₁ (Schur plus Frobenius
    reciprocity in a rigid C*-tensor category with simple unit), and F is linear and faithful on
    hom-spaces. So S := F(Hom(V₁⊗V₁, 1)) has finrank ≤ 1 and contains both E and cbar X.

## Decision rule

- P-dag is reduced to R-dag plus R-schur if L1–L3 compile sorry-free under lean-direct with
  standard axioms.
- Any statement that will not compile is reported as a gap, never weakened silently.

## Sources (to ingest before writing the Lean)

- Bichon–De Rijdt–Vaes, arXiv math/0502018, via export.arxiv.org.
- Neshveyev–Tuset, *Compact Quantum Groups and their Representation Categories*, Ch. 2. Check
  for an arXiv or open-access copy. If none, the lead is told it needs an owner PDF upload.
