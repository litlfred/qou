import Mathlib.Algebra.Polynomial.Laurent
import QOU.MassTheory.EmSpectralCompleteness
import BraidKnotOctonion.ForceCarrierBringUniqueness


/-!
# QOU.Archimedean.gram_determinant_plancherel_ratio

The Chern-Simons Gram-determinant ratio `κ` appearing in the EM
coupling correction has a closed-form Plancherel-weighted character
expression — no 2-jet hand calculation needed.

  κ = ∏_λ [(dim V_λ / dim_q V_λ) · ([n]_q! / n!)]^{c_λ^(s)·c_λ^(w)}

where `c_λ^(•) = χ_λ(β_•)` are the central-idempotent character
coefficients of the genus-4 torus knots `T_{2,9}` (strong) and
`T_{3,5}` (weak).

LaTeX label: `conj:gram-determinant-plancherel-ratio`

## References

- [leitner2026] §5/gram-determinant-plancherel-ratio
- [jones1987] https://doi.org/10.2307/1971403 — Jones polynomial of torus knots
-/

namespace QOU.Archimedean

/-- A formal placeholder for the central-idempotent character
    coefficients of a braid `β` in `H_n(q)`. -/
structure CharacterDecomposition (n : ℕ) where
  partitions : Finset (List ℕ)         -- partitions of n
  chi : List ℕ → ℝ                     -- χ_λ(β) for each λ ⊢ n
  dim_classical : List ℕ → ℕ           -- dim V_λ
  dim_quantum : List ℕ → ℝ             -- dim_q V_λ at q = q_0

/-- The Plancherel-weighted character product. -/
noncomputable def gramKappa (n : ℕ)
    (q_factorial : ℝ) (n_factorial : ℝ)
    (cs : CharacterDecomposition n)
    (cw : CharacterDecomposition n) : ℝ :=
  cs.partitions.prod fun lam =>
    let dim_cl := (cs.dim_classical lam : ℝ)
    let dim_q := cs.dim_quantum lam
    let exponent := cs.chi lam * cw.chi lam
    ((dim_cl / dim_q) * (q_factorial / n_factorial)) ^ exponent

/-- **Conjecture (closed-form κ via Plancherel weights), stated, not proved.**

    The conjecture says that the Chern–Simons Gram-determinant ratio
    (`def:cs-gram-determinant-ratio`) EQUALS the Plancherel-weighted character
    product `gramKappa`. This file has no term for that ratio, so it is taken as
    the parameter `κ_CS`, and the conjecture is the proposition
    `κ_CS = gramKappa …`. It is a statement, not a theorem: nothing here proves
    it, no instance or projection supplies it, and the block is an open
    conjecture (owner, 2026-11-15). As the block's status note says, the product
    is not yet well defined for the torus-knot data (2 vs 3 strands, non-integer
    exponents), so a caller must first supply well-typed character data. Bean
    `qou-wkgp`.

    Restated 2026-12-15 (owner card "Fix all 30 in batches now"). The former
    `theorem gram_determinant_plancherel_ratio : ∃ κ, κ = gramKappa … :=
    ⟨_, rfl⟩` was true of any right-hand side and said nothing; it is kept in
    fsh-guts (bean `qou-ekga`). -/
-- Ref: [leitner2026] §5/gram-determinant-plancherel-ratio
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
def GramPlancherelRatioConjecture
    (n : ℕ) (q_factorial n_factorial : ℝ)
    (cs cw : CharacterDecomposition n) (κ_CS : ℝ) : Prop :=
  κ_CS = gramKappa n q_factorial n_factorial cs cw

-- The docstring that stood here belonged to the removed axiom. It is dropped rather than
-- left dangling, because a doc comment attached to nothing followed by another doc comment
-- is a parse error — the SAME failure this very docstring recorded having survived once
-- before ("two docstrings cannot both attach to one declaration, so the file did not
-- parse"). Removing the axiom without it reproduced that error exactly; caught by
-- lean-direct, not by inspection.
--
-- Its one piece of unique content — that the value is `κ ≈ 1.722` at `q₀ ≈ 1.1097` for the
-- genus-4 torus pair `(T_{2,9}, T_{3,5})` — is carried in the replacement theorem's
-- docstring below, which is now the only place it is stated. Its self-description as an
-- "external axiom (§3b-cond pattern)" was inaccurate: §3b-cond axiomatises a conjecture's
-- HYPOTHESES as a class taken by an explicit `[Instance]` binder, whereas this was a bare
-- `axiom` asserting a provable existential with no binder and no class.
-- REMOVED 2026-09-05: `axiom gram_kappa_numerical_value_axiom : ∃ (κ : ℝ), |κ - 1.722| < 0.001`
--
-- It was an `axiom`, and it was PROVABLE — `⟨1.722, by norm_num⟩` closes it, verified
-- lean-direct exit 0. Take κ = 1.722 and |κ − 1.722| = 0 < 0.001. So it assumed something
-- that needs no assuming.
--
-- Worse than redundant, it was VACUOUS AS A PHYSICAL CLAIM. The docstring said "at the
-- substrate value q₀ ≈ 1.1097 for the genus-4 torus pair (T_{2,9}, T_{3,5}), κ ≈ 1.722",
-- but the statement bound `κ` by an existential unconnected to `gramKappa` — no `q`, no
-- `n`, no torus pair, no character data. It asserted only that SOME real lies within
-- 0.001 of 1.722, which 1.722 does. AGENTS.md: "Never launder empirical fits through
-- Lean axioms."
--
-- Restated below as the claim the docstring actually makes: `gramKappa` at the torus-pair
-- data is within 0.001 of 1.722. That statement is FALSIFIABLE — it constrains the
-- product — and it is not proved here, so it carries `sorry` per §1a disposition 2
-- ("state the REAL proposition with `sorry` + a `-- Ref:` citation").
--
-- 2026-11-20: that restatement was itself FALSE (its predicate is a universally
-- quantified parameter, so `fun _ _ => True` is a legal instance). It is replaced by
-- `gram_kappa_numerical_value_refuted` below, which proves the negation.

/-- **The proposition formerly queued here behind `sorry` is FALSE (2026-11-20).**

    Until 2026-11-20 this file carried

    ```
    theorem gram_kappa_numerical_value
        (n : ℕ) (q_factorial n_factorial : ℝ)
        (cs cw : CharacterDecomposition n)
        (IsTorusPairAtQ0 : CharacterDecomposition n → CharacterDecomposition n → Prop)
        (h_torus_pair : IsTorusPairAtQ0 cs cw)
        : |gramKappa n q_factorial n_factorial cs cw - 1.722| < 0.001
    ```

    with its proof left as a placeholder.

    Its docstring rejected an earlier draft because a `(h : True)` hypothesis makes
    the statement universally quantified over the character data, hence false. The
    abstract-predicate version has the same defect one level up: the predicate is
    itself a universally quantified PARAMETER, so a caller may pass
    `fun _ _ => True`, and the statement is again the universal closure. This
    theorem proves its negation: empty character data give `gramKappa = 1`
    (empty product), and `|1 − 1.722| = 0.722`. So the `sorry` could never be
    discharged. It is removed and this refutation stands in its place.

    **Where 1.722 actually comes from.** It is the CS Gram-determinant ratio
    `det G_cl / det G_q` (`def:cs-gram-determinant-ratio`), evaluated at the
    proton pin by `meson_em_sinh_closed_form._alpha_em_inv_derived`:
    `κ_gram(q₀) = 1.7216142017088`
    (`computations/probes/alpha_em_two_term_q0_pull_probe.py`, 70 dps). That number
    does not use `gramKappa` at all. The conjectured identification of the two
    objects is not well-typed as written (the torus knots live in `H₂` and `H₃`,
    the exponents are not integers, `T_{3,5}` is not central — see
    `docs/audits/2026-11-15-sidecar-review-mass-theory/route-other.md` row 16),
    so no `sorry` is queued for it: a well-typed statement has to be designed
    first. Bean `qou-wkgp`. -/
theorem gram_kappa_numerical_value_refuted :
    ¬ (∀ (n : ℕ) (q_factorial n_factorial : ℝ) (cs cw : CharacterDecomposition n)
        (IsTorusPairAtQ0 : CharacterDecomposition n → CharacterDecomposition n → Prop),
        IsTorusPairAtQ0 cs cw →
        |gramKappa n q_factorial n_factorial cs cw - 1.722| < 0.001) := by
  intro h
  have h1 := h 0 1 1 ⟨∅, fun _ => 0, fun _ => 0, fun _ => 0⟩
    ⟨∅, fun _ => 0, fun _ => 0, fun _ => 0⟩ (fun _ _ => True) trivial
  have h2 : gramKappa 0 1 1 ⟨∅, fun _ => 0, fun _ => 0, fun _ => 0⟩
      ⟨∅, fun _ => 0, fun _ => 0, fun _ => 0⟩ = 1 := by
    simp [gramKappa]
  rw [h2, abs_lt] at h1
  norm_num at h1

end QOU.Archimedean
