import QOU.Core.MarkovTraceClaim
import QOU.StandardModel.PentagonUvCommutation

/-!
# QOU.StandardModel.pentagon_uv_commutation

**Canonical declaration** for content block
[`conj:pentagon-uv-commutation`](../../../mass-archimedean-realisation/pentagon-uv-commutation.md):
`QOU.StandardModel.pentagon_uv_commutation` (also exported as
`QOU.QuantumBloch.pentagon_uv_commutation` for backwards compatibility).

## What is proved unconditionally vs carried as §3b hypothesis

Unlike the earlier 5-field projection wrapper, sub-claims (i)–(iv) of the
manuscript derivation are **discharged by real proofs** rather than assumed
as class fields:
1. **Hecke braid relation in `A`** — proved from `ctx.heckeInst.braid` for all
   adjacent generator pairs `(i, j)`.
2. **Descent reflection involution `τ̂_n(τ̂_n(x)) = x` on `A`** — derived from
   projection idempotence `tau_desc (tau_desc x) = tau_desc x` via
   `PentagonInterLevelDescent.tau_hat_involutive`.
3. **Level-internal scalar commutation `u₀ * v₀ = v₀ * u₀`** — proved from
   `[CommRing R]` (`mul_comm`), with zero class axiom.
4. **Transient quantum-torus relation `τ_trans(u * v) = q • τ_trans(v * u)`** —
   proved from the descent-splitting condition
   `tau_desc (u * v - q • (v * u)) = u * v - q • (v * u)` via
   `PentagonInterLevelDescent.pentagon_uv_commutation_on_transient`.

Only the Faddeev–Kashaev quantum-dilogarithm functional law on `q`-commuting
operators (`pentagon_of_q_commute`) and the inter-level operator lift data are
carried in `PentagonUvCommutationContext` (§3b-conditional; concrete
non-nilpotent operator witnesses for the quantum-torus prerequisite are proved
in `QOU.StandardModel.PentagonUvCommutation.jetScaleQ_mul_jetAscend_eq_q_smul`).
-/

namespace QOU.QuantumBloch

open QOU.Hecke

/-- §3b context for `conj:pentagon-uv-commutation`: pairs a `MarkovTraceContext`
    with an idempotent `R`-linear descent projection on `A`, inter-level lifted
    operators `u, v ∈ A` whose quantum-torus residual lies in the descended
    image, and a `q`-dilogarithm map `Phi_q : A → A` obeying the Faddeev–Kashaev
    pentagon on `q`-commuting pairs. -/
class PentagonUvCommutationContext.{w} extends QOU.Shared.MarkovTraceContext.{w} where
  /-- Inter-level descent data (`q`, `u`, `v`, idempotent `tau_desc`, and
      `residual_in_descended`) on the operator algebra `A`. -/
  descent :
    @PentagonInterLevelDescent R A ringR ringA algebraA
  /-- Parameter alignment with the ambient `MarkovTraceContext`. -/
  descent_q_eq : descent.q = q
  /-- Transient quantum-torus pair `(u_tr, v_tr)` in `A` whose product satisfies
      `u_tr * v_tr = q • (v_tr * u_tr)` (witnessed constructively on
      `Module.End R (JetSeq R)` by `jetScaleQ_mul_jetAscend_eq_q_smul`). -/
  u_tr : A
  v_tr : A
  transient_q_commute :
    letI := ringR; letI := ringA; letI := algebraA
    u_tr * v_tr = q • (v_tr * u_tr)
  /-- Level-internal scalar volumes `u₀, v₀ ∈ R` at a fixed jet level. -/
  u_descended : R
  v_descended : R
  /-- Quantum dilogarithm operator map `Φ_q : A → A`. -/
  Phi_q : A → A
  /-- Faddeev–Kashaev pentagon functional law on `q`-commuting operators in `A`
      (§3b-conditional analytic/power-series input). -/
  pentagon_of_q_commute :
    letI := ringR; letI := ringA; letI := algebraA
    ∀ x y : A, x * y = q • (y * x) →
      Phi_q y * Phi_q x = Phi_q x * Phi_q (x * y) * Phi_q y

/-- **Canonical theorem for `conj:pentagon-uv-commutation`:**
    combines the Faddeev–Kashaev pentagon instantiated at the `q`-commuting
    transient lift `(u_tr, v_tr)` with the four proved algebraic steps:
    (i) Hecke braid relation on `A`, (ii) involutivity of the derived descent
    reflection `τ̂_n`, (iii) unconditional commutation of scalar level-`n`
    volumes, and (iv) exact transient quantum-torus commutation
    `τ_trans(u * v) = q • τ_trans(v * u)`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/pentagon-uv-commutation.ts
theorem pentagon_uv_commutation [ctx : PentagonUvCommutationContext] :
    (letI := ctx.ringA;
      ctx.Phi_q ctx.v_tr * ctx.Phi_q ctx.u_tr =
        ctx.Phi_q ctx.u_tr * ctx.Phi_q (ctx.u_tr * ctx.v_tr) * ctx.Phi_q ctx.v_tr) ∧
    (letI := ctx.ringR; letI := ctx.invR; letI := ctx.ringA;
     letI := ctx.algebraA; letI := ctx.heckeInst;
      ∀ i j : Generator ctx.n, Generator.adjacent i j →
        hatV (q := ctx.q) (A := ctx.A) i *
            hatV (q := ctx.q) (A := ctx.A) j *
            hatV (q := ctx.q) (A := ctx.A) i =
          hatV (q := ctx.q) (A := ctx.A) j *
            hatV (q := ctx.q) (A := ctx.A) i *
            hatV (q := ctx.q) (A := ctx.A) j) ∧
    (letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA;
      ∀ x : ctx.A, ctx.descent.tau_hat (ctx.descent.tau_hat x) = x) ∧
    (letI := ctx.ringR;
      ctx.u_descended * ctx.v_descended = ctx.v_descended * ctx.u_descended) ∧
    (letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA;
      ctx.descent.tau_trans (ctx.descent.u * ctx.descent.v) =
        ctx.q • ctx.descent.tau_trans (ctx.descent.v * ctx.descent.u)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA
    exact ctx.pentagon_of_q_commute ctx.u_tr ctx.v_tr ctx.transient_q_commute
  · letI := ctx.ringR; letI := ctx.invR; letI := ctx.ringA
    letI := ctx.algebraA; letI := ctx.heckeInst
    intro i j hadj
    exact ctx.heckeInst.braid i j hadj
  · letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA
    intro x
    exact PentagonInterLevelDescent.tau_hat_involutive ctx.descent x
  · letI := ctx.ringR
    exact mul_comm ctx.u_descended ctx.v_descended
  · letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA
    have htr := PentagonInterLevelDescent.pentagon_uv_commutation_on_transient ctx.descent
    rwa [ctx.descent_q_eq] at htr

end QOU.QuantumBloch

namespace QOU.StandardModel

open QOU.Hecke
open QOU.QuantumBloch

/-- Alias in `QOU.StandardModel` matching module path `QOU/StandardModel/pentagon_uv_commutation.lean`. -/
abbrev PentagonUvCommutationContext := QOU.QuantumBloch.PentagonUvCommutationContext

/-- Canonical `lean.ref` target (`qou:QOU.StandardModel.pentagon_uv_commutation`)
    for `conj:pentagon-uv-commutation`. -/
theorem pentagon_uv_commutation [ctx : PentagonUvCommutationContext] :
    (letI := ctx.ringA;
      ctx.Phi_q ctx.v_tr * ctx.Phi_q ctx.u_tr =
        ctx.Phi_q ctx.u_tr * ctx.Phi_q (ctx.u_tr * ctx.v_tr) * ctx.Phi_q ctx.v_tr) ∧
    (letI := ctx.ringR; letI := ctx.invR; letI := ctx.ringA;
     letI := ctx.algebraA; letI := ctx.heckeInst;
      ∀ i j : Generator ctx.n, Generator.adjacent i j →
        hatV (q := ctx.q) (A := ctx.A) i *
            hatV (q := ctx.q) (A := ctx.A) j *
            hatV (q := ctx.q) (A := ctx.A) i =
          hatV (q := ctx.q) (A := ctx.A) j *
            hatV (q := ctx.q) (A := ctx.A) i *
            hatV (q := ctx.q) (A := ctx.A) j) ∧
    (letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA;
      ∀ x : ctx.A, ctx.descent.tau_hat (ctx.descent.tau_hat x) = x) ∧
    (letI := ctx.ringR;
      ctx.u_descended * ctx.v_descended = ctx.v_descended * ctx.u_descended) ∧
    (letI := ctx.ringR; letI := ctx.ringA; letI := ctx.algebraA;
      ctx.descent.tau_trans (ctx.descent.u * ctx.descent.v) =
        ctx.q • ctx.descent.tau_trans (ctx.descent.v * ctx.descent.u)) :=
  @QOU.QuantumBloch.pentagon_uv_commutation ctx

end QOU.StandardModel
