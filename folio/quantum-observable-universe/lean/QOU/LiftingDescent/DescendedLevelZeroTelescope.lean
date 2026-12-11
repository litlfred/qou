import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.LinearAlgebra.Trace

/-!
# `conj:descended-level-zero` (bean `qou-3d49`): the counted-once reading is a theorem

Setting (`def:descent-involution`, `lem:descent`): at each jet level `n` an algebra `E n`
(`End_C(A_n)`), ascent `L n : E n → E (n+1)`, descent `D n : E (n+1) → E n` with `D ∘ L = id`,
a trace `tr n` compatible with ascent, and a tower of integrands `α n` that descend:
`D n (α (n+1)) = α n` (`lem:descent`, step 2, connection restriction). The descent projection
is `τ̂_n = L n ∘ D n`.

* `descended_trace`: the descended component at level `n + 1` is the level-`n` trace,
  `tr (τ̂_n α_{n+1}) = tr α_n`.
* `trace_telescope`: `tr α_N = tr α_0 + Σ_{n<N} tr((1 − τ̂_n) α_{n+1})`. The descended part
  enters once, at level 0; every higher level adds only its transient part. This is the
  counted-once statement of the block, proved.
* `literal_iff_transients_traceless`: the block's displayed identity, "the descended component
  equals the base trace at **every** level", holds iff every transient part is traceless. So the
  literal display is not implied by the setting; it is an extra condition.
* `vacuum_transient_trace`: for the identity integrand the transient trace is
  `rank N − rank M`, so the literal display fails at the vacuum whenever the jet complement has
  nonzero rank in `R`.
* `trace_ascent_end`: trace compatibility for `E n = End(M)`, `L(Y) = ℓ ∘ Y ∘ r`, `r ∘ ℓ = id`
  (cyclicity of the trace): `tr(ℓ Y r) = tr Y`, for free finite modules.

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.Descent.Telescope

open Finset

variable {R : Type*} [CommRing R] {E : ℕ → Type*} [∀ n, AddCommGroup (E n)] [∀ n, Module R (E n)]

/-- Descent data on a jet tower. -/
structure Tower (R : Type*) [CommRing R] (E : ℕ → Type*) [∀ n, AddCommGroup (E n)]
    [∀ n, Module R (E n)] where
  L : ∀ n, E n →ₗ[R] E (n + 1)
  D : ∀ n, E (n + 1) →ₗ[R] E n
  tr : ∀ n, E n →ₗ[R] R
  DL : ∀ n x, D n (L n x) = x
  trL : ∀ n x, tr (n + 1) (L n x) = tr n x

variable (T : Tower R E) (α : ∀ n, E n)

/-- The transient (non-descended) part of the integrand at level `n + 1`. -/
def transient (n : ℕ) : R := T.tr (n + 1) (α (n + 1) - T.L n (T.D n (α (n + 1))))

theorem descended_trace (hα : ∀ n, T.D n (α (n + 1)) = α n) (n : ℕ) :
    T.tr (n + 1) (T.L n (T.D n (α (n + 1)))) = T.tr n (α n) := by
  rw [T.trL, hα]

theorem transient_eq (hα : ∀ n, T.D n (α (n + 1)) = α n) (n : ℕ) :
    transient T α n = T.tr (n + 1) (α (n + 1)) - T.tr n (α n) := by
  unfold transient
  rw [map_sub, descended_trace T α hα]

theorem trace_telescope (hα : ∀ n, T.D n (α (n + 1)) = α n) (N : ℕ) :
    T.tr N (α N) = T.tr 0 (α 0) + ∑ n ∈ range N, transient T α n := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, transient_eq T α hα, ← add_assoc, ← ih]; ring

theorem literal_iff_transients_traceless (hα : ∀ n, T.D n (α (n + 1)) = α n) :
    (∀ n, T.tr (n + 1) (T.L n (T.D n (α (n + 1)))) = T.tr 0 (α 0)) ↔
      ∀ n, transient T α n = 0 := by
  simp_rw [descended_trace T α hα]
  constructor
  · intro h n
    rw [transient_eq T α hα]
    have h1 := h (n + 1)
    rw [h n, h1, sub_self]
  · intro h n
    rw [trace_telescope T α hα n, sum_eq_zero (fun m _ => h m), add_zero]

/-- Trace compatibility of ascent on endomorphism algebras: `tr(ℓ ∘ Y ∘ r) = tr Y` when
`r ∘ ℓ = id` (cyclicity of the trace). -/
theorem trace_ascent_end {M N : Type*} [AddCommGroup M] [Module R M] [Module.Free R M]
    [Module.Finite R M] [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N]
    (ℓ : M →ₗ[R] N) (r : N →ₗ[R] M) (hrl : r ∘ₗ ℓ = LinearMap.id) (Y : M →ₗ[R] M) :
    LinearMap.trace R N (ℓ ∘ₗ Y ∘ₗ r) = LinearMap.trace R M Y := by
  rw [LinearMap.trace_comp_comm', LinearMap.comp_assoc, hrl, LinearMap.comp_id]


/-- The vacuum integrand (the identity) on a split level `M → N → M`: its transient trace is
`rank N − rank M`, the rank of the jet complement. So the literal display of
`conj:descended-level-zero` fails at the vacuum on any finite free model whose complement
`ker r` has rank not zero in `R`. -/
theorem vacuum_transient_trace {M N : Type*} [AddCommGroup M] [Module R M] [Module.Free R M]
    [Module.Finite R M] [AddCommGroup N] [Module R N] [Module.Free R N] [Module.Finite R N]
    (ℓ : M →ₗ[R] N) (r : N →ₗ[R] M) (hrl : r ∘ₗ ℓ = LinearMap.id) :
    LinearMap.trace R N (LinearMap.id - ℓ ∘ₗ LinearMap.id ∘ₗ r) =
      (Module.finrank R N : R) - (Module.finrank R M : R) := by
  rw [map_sub, trace_ascent_end ℓ r hrl, LinearMap.trace_id, LinearMap.trace_id]

end QOU.Descent.Telescope
