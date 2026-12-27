# Preregistration: the model's own n–p magnetic polarizability and the Cottingham subtraction (2026-12-27)

Bean `qou-bn8e`. Thread "Close the mass accuracy gap", owner card 2026-12-26 (backup option "Pion-cloud polarizability",
taken on the owner's 2026-12-27 ask to keep draining). Written before `probe.py` was run.

## Question

Pathway A1 (`docs/audits/2026-12-24-np-two-sector-pathway-a.md`) uses the Walker–Loud once-subtracted dispersive elastic
integral only. In Walker-Loud–Carlson–Miller (arXiv:1203.0254) the full electromagnetic shift is that integral plus a
subtraction term `S = S_el + S_inel(β) + OPE`, where `S_inel` is fixed by the isovector magnetic polarizability
`β_M^{n−p}`. What value of `β_M^{n−p}` does the model give by itself, and how far does the full `S` move A1?

## What is computed

1. Paramagnetic (Δ-pole) part in the SU(6) quark model: the N→Δ M1 matrix element is the same for p and n, so it drops
   out of `β^{n−p}`. Stated, checked by the quark charges.
2. Diamagnetic part, leading term `−(α/6) Σ_i e_i² ⟨r_i²⟩/m_q`, with the model's inputs: `m_q = m_p/3`, all three quarks at
   the same `⟨r²⟩ = r_p²`, and the Reeb dipole radius `r_p² = 12 q₀²/m_p²` already used by A1. Then
   `β_dia^{n−p} = α r_p² (Σe²_p − Σe²_n)/(6 m_q) = 2α q₀²/m_p³`. The centre-of-mass correction is not included.
3. `S_inel` scales linearly in `β`; it is read from `cottingham-type-b-np-split.witness.json` at both subtraction scales
   there (`Λ₀ = 2m_ρ`, `Λ₀ = m_Δ`). `S_el` for the SU(6) moments is taken as `GL − WL_disp` from the A1 witness.

## Hand estimate made before running

`β_dia^{n−p} ≈ 1.67 × 10⁻⁴ fm³` (HBχPT value in the corpus: 1.32). With it, `S_inel(2m_ρ) ≈ −0.72 MeV`, so
`S ≈ −0.11 MeV` and A1 moves from +35 eV to about −8 %.

## What counts as what

No outcome is a success criterion. Whatever `S` comes out, it is reported against CODATA as a comparison only. No value
is chosen because it lands closer. The measured `β` values (PDG) and the literature values are comparison only.
