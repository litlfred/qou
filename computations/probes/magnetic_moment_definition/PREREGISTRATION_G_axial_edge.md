# Pre-registration G: can an edge change of the dictionary separate the g_A row?

Written 2026-12-03 before `axial_edge_probe.py` was written or run. Owner question: "How do we
resolve nucleon g_A row? … operator and graph edge-by-edge dictionary". Reading used (overrule
if wrong): use both the operator dictionary and the edge-change list C1–C7 of #10957 to find an
edge change that acts on the axial operator and not on the isovector magnetic one.

## Facts fixed before computing

- On three strands the axial operator A = Σσ_zτ_3 and the isovector magnetic operator M_V are
  the same matrix (test F). An edge change acts on the word, or on the state, never on the
  operator label. So **it changes ⟨A⟩ and ⟨M_V⟩ by the same amount**, and the ratio of the two
  G values stays 1. Prediction: no edge change separates the rows.
- Mirror grading (σ ↔ σ⁻¹, the parity of the knot diagram). On one factor, Hecke gives
  σ − σ⁻¹ = h·1, so the mirror-odd part of a single crossing is the scalar h/2 (C1 minus
  identity, the C2 half). On the joint spin⊗isospin crossing the odd part is
  `(h/2)(1 ⊗ Ř + Ř⁻¹ ⊗ 1)`, a genuine operator. Every mirror-odd piece carries an overall h, so it
  vanishes at q = 1, while the classical axial charge 5/3 does not. Prediction: mirror-odd ≠
  axial at leading order.

## Checks (exact, q^{1/2} = 21/20 and q = 1)

1. A == M_V as matrices.
2. For each edge change C1 (σ → σ⁻¹), C2 (σ → (σ+σ⁻¹)/2), C3 (σ → 1), C4 (σ → σ²),
   C5 (σ → q − σ) applied to the first crossing of the chiral and mirror nucleon actions,
   used as the dressing X·O·X⁻¹ (C3, C5 as the compression X O X where not invertible),
   Δ⟨A⟩ = Δ⟨M_V⟩ on p.
3. Odd parts: single factor = (h/2)·I; joint = (h/2)(1⊗Ř + Ř⁻¹⊗1).
4. ⟨p| joint odd part |p⟩, reported.

No measured value, no fit. A negative is recorded as such. Proposals that would separate the
rows (orbital/framing current in the magnetic operator only; a vector/axial split on strands)
are written up as proposals needing the author's consent, not computed into a row.
