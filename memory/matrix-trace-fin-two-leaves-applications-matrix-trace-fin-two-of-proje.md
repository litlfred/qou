---
$schema: folio-memory/v1
id: matrix-trace-fin-two-leaves-applications-matrix-trace-fin-two-of-proje
label: trap
summary: "`Matrix.trace_fin_two` leaves APPLICATIONS; `Matrix.trace_fin_two_of` projects"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Measured 2026-09-04 on `chi_v21_matrix_trace_identity` (bean `qou-18b6`), an
11-fold product of 2×2 matrices over `q`, `q⁻¹` and a square root.

The two names give no hint of the difference and it is the whole proof:

- `Matrix.trace_fin_two` rewrites `trace M` to **`M 0 0 + M 1 1`** — index
  *applications*, which every later tactic then has to see through.
- `Matrix.trace_fin_two_of` rewrites `trace !![a,b;c,d]` to **`a + d`**.

With the first, after `Matrix.mul_fin_two` folds the eleven factors into one
`!![_,_;_,_]`, `field_simp` runs on the un-projected expression and
**exhausts 2 000 000 heartbeats**. With the second the same proof closes.

**Two consequences worth internalising.**

*The off-diagonal entries are where the mess is.* Only EVEN powers of the
off-diagonal parameter `b` reach the trace — each symmetric factor moves you
between diagonal slots, and a path back to the same slot takes an even number
of steps. Odd powers do exist (`b^3` appeared 20 times in the normalised
matrix) but only in the entries the trace discards. So projecting first is not
merely tidier: it is what makes a plain `rw [hb4, hb2]` substitution
sufficient and removes the need for any `linear_combination` certificate.

*Substitute the higher power first.* `rw [hb2]` where `hb2 : b^2 = c` does NOT
touch `b^4` — it is not a syntactic subterm. Use `rw [hb4, hb2]`, deriving
`hb4` by `rw [show (4:ℕ) = 2*2 from rfl, pow_mul, hb2]`.

Also: `reduceIte` does **not** fire on `if (1 : Fin 2) = 0`. A local
`have hif : ∀ A B, (if (1 : Fin 2) = 0 then A else B) = B := by intro A B; norm_num`
does. `if_true` handles only the index-0 side.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/authoring-traps-v4-24-0.md` (owner card "Traps and stable facts only")._
