# Does z_N = twist/dimension change any compute row? (2026-12-12, scope (a))

Preregistration: `computations/probes/zn_twist_compute_rows/PREREGISTRATION.md` (committed before the run). Source identity: PR 13922 (`kink_identity`, `opposite_kink`).

**Literature.** Quantum partial trace and twist for U_q(sl_N) (Reshetikhin–Turaev; Turaev); Jones' Markov trace on the Hecke algebra. Not re-derived.

## Result (negative for compute: no row moves)
- z_N at N=2 equals the production z_D = q³/(q²+1) to 1e-41 (0.612688037146465251595829863946 at the proton pin).
- Opposite-kink identity z_N − h = q^(−N)/[N] holds at N = 2..5, residual below 6e-42.
- Candidate rows counted up front: scored Q_β, m_n, Δ_pn (one chain, all at N=2). All unchanged; m_e, m_μ, α_em⁻¹, m_K/m_π do not read z. Selection hazard: 3 rows, none chosen by outcome.
- Production has no row at N≠2, so nothing can improve.

## What changes
Only the status of z_D: given the rank N=2 and V⊗V = Sym² ⊕ Alt² (hypotheses), z_D is derived as twist ÷ dimension, not a free Reading. Rank 2 and the decomposition remain inputs. Conditional comparison only; no row wired as Derived; the register edit (N34/N46) waits for the owner.

Output: `computations/probes/zn_twist_compute_rows/zn_twist_compute_rows.out.txt`.
