# Preregistration: is the q-Dirac curvature [c_λ]_q² the braiding twist defect on a block? (audit D4)

Written 2026-12-19, before `q_dirac_curvature_twist_defect_probe.py` was first run. Owner ruling
2026-12-19 ("All", read as D1–D4), audit `docs/audits/2026-12-19-dirac-operator-usage-audit.md`
§4.3 and §6 D4. Probe only; nothing is wired, and no compute row changes.

## Objects
- **Compute "q-Dirac curvature".** `computations/crystal_lattice_geometry.py::q_dirac_curvature`:
  `D_q²(λ) = [c_λ]_q²` with `c_λ = Σ_{(i,j)∈λ} (j − i)` (total content) and
  `[c]_q = (q^c − q^{−c})/(q − q^{−1})`.
- **Twist defect.** In a balanced braided category, the full twist `Δ² = (σ₁⋯σ_{n−1})^n` on
  `V^{⊗n}` is the twist defect `θ_V^{−⊗n} ≫ θ_{V^{⊗n}}`
  (`QOU.PreTranscription.T0FullTwist.full_twist_eq_twists` for n = 3; iterated balancing in
  general). It is a product of pair monodromies, which are the Laplacian blocks of the braiding
  Dirac operator (`T2OddDirac.braidDirac_sq_twist`).

## Literature first
The full twist is central in the Hecke algebra `H_n(q)` and acts on the irreducible `S^λ` by a
power of `q` set by the content: it is the product of the Jucys–Murphy elements
`L_k = σ_{k−1}⋯σ₁σ₁⋯σ_{k−1}`, which act on the Young basis by `q^{2·content}` (Dipper–James 1987;
Ram 1997, *Seminormal representations of Weyl groups and Iwahori–Hecke algebras*). The corpus
records the content exponent in `QOU/Probes/DopplerBranching.lean`. This probe does not claim it
as new. It checks the claim in the corpus's normalisation (`σ` has eigenvalues `q`, `−q^{−1}`), and
then states the relation to the compute scalar.

## Hypotheses and pass rules (exact arithmetic only: Fraction, sympy)
- **H1 (block scalar).** For n = 2, 3, 4, 5 and for q ∈ {2, 3/2} (generic rational values), the
  right-regular matrix of `Δ²` on `H_n(q)`, in the basis `T_w`, satisfies
  `∏_λ (Δ² − q^{2c_λ}) = 0`. The kernel of `Δ² − q^{2c_λ}` has dimension
  `Σ_{μ ⊢ n, c_μ = c_λ} (f^μ)²`. Pass only if this holds for every n and every q.
- **H2 (identity).** Symbolically in q: `(q − q^{−1})² [c]_q² = t + t^{−1} − 2` with `t = q^{2c}`,
  for all integers c with |c| ≤ 15.
- **H3 (kernel).** At the two test values of q, `t_λ = 1` iff `c_λ = 0`, and this holds for all
  λ ⊢ n ≤ 5.

## Conclusion rule
- If H1, H2 and H3 all pass, the answer to D4 is: **[c_λ]_q² is a function of the twist defect, not
  the twist defect itself.** It equals `(t_λ + t_λ^{−1} − 2)/(q − q^{−1})²`, where `t_λ` is the
  scalar by which the twist defect (full twist) acts on the λ block of `V^{⊗n}`. Its zero set is the
  set of blocks on which the twist defect is the identity (the transparent blocks, in the sense of
  `braidDirac_sq_eq_id_iff`).
- If H1 fails at any n or q, report the failing case. The block-scalar reading is then refuted for
  this normalisation.
- In either case, no production row and no content block changes. The audit doc records the result.
