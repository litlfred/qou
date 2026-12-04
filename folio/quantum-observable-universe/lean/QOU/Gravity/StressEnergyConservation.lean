import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic

/-!
# Conservation of the stress-energy endomorphism `T_q`, and the Bianchi route to the Einstein `−½`

Owner ruling 2026-12-01 (owner-rulings, "Derive the Einstein trace-reversal coefficient −½"), card answer
*"Bianchi route (Rec.),Keep N26 meanwhile (Rec.),Try Palatini = tr(q·R_∫)"*. Pre-registered in
`docs/audits/2026-12-01-tq-conservation.md` §0. No physics claim is adopted here: the three lemmas are
conditional, and each premise is a named hypothesis.

## Findings that need no Lean

The corpus does not define `T_q`. `prop:variational-equations` says it "collects the `∫_A`-dependence of the
gauge and matter terms"; the Lean stub `QOU.Core.VariationalEquationsContext.T_q` is an abstract field. No
parametrisation of `δ∫_A` and no pairing that turns `δS/δ∫_A` into an element of `End(A)` is fixed, the gauge
term uses `⋆_q` and `∧_q`, which are not defined, and no divergence on `End(A)` is defined. So "`∇·T_q = 0`"
cannot be stated in the corpus as it stands. Below it is stated in weak (Noether) form, with each missing
piece named as a hypothesis.

## What is proved (no `sorry`, no axiom)

* `noether_weak_conservation`: if the gauge+matter action is invariant under a symmetry algebra `𝔤`
  (premise), `T_q` is DEFINED as its `∫`-variation through a pairing (premise), and the gauge and transport
  equations hold (on shell: the `∇`- and `ψ`-variations vanish), then `⟨T_q, ρ_∫ ξ⟩ = 0` for every `ξ ∈ 𝔤`.
  This is the weak form of `∇·T_q = 0`.
* `trace_reversal_forced`, `trace_reversal_free_of_zero`: given `R − c·τ(R)·1 = T`, conservation of `T`, and a Bianchi-type identity
  `⟨R, X⟩ = ½ τ(R) ⟨1, X⟩` on the symmetry generators (premise; F14), `c = ½` holds if and only if some generator
  has `τ(R)·⟨1, X⟩ ≠ 0` (one direction each: forced if one does, every `c` consistent if none does).
* `commutator_pairs_trivially_with_one`: with the trace pairing on `End(A) = Mₙ(K)`, a commutator generator
  `X = YZ − ZY` has `⟨1, X⟩ = tr X = 0`. For such generators the Bianchi route forces nothing. Because
  `τ(R_∫)` is a scalar (a constant), this is the categorical form of the classical caveat "wherever `R` is not
  constant".
-/

set_option autoImplicit false

namespace QOU.Gravity.StressEnergyConservation

section Noether

variable {K : Type*} [CommRing K]
variable {𝔤 Mi Mc Mp : Type*} [AddCommGroup 𝔤] [Module K 𝔤]
  [AddCommGroup Mi] [Module K Mi] [AddCommGroup Mc] [Module K Mc] [AddCommGroup Mp] [Module K Mp]

/-- **Noether, weak form.** `dSi, dSc, dSp` are the partial variations of the gauge+matter action in the
directions of `∫_A`, `∇` and `ψ`. `ρi, ρc, ρp` are the infinitesimal action of the symmetry algebra `𝔤`.
Hypotheses:
* `hT` (definition of `T_q`, premise): `dSi X = pair T X`;
* `hinv` (invariance, premise): `dSi (ρi ξ) + dSc (ρc ξ) + dSp (ρp ξ) = 0`;
* `hgauge`, `htrans` (the gauge and transport equations, i.e. on shell): `dSc = 0`, `dSp = 0`.
Conclusion: `pair T (ρi ξ) = 0` for all `ξ`. -/
theorem noether_weak_conservation (pair : Mi → Mi → K) (T : Mi)
    (dSi : Mi →ₗ[K] K) (dSc : Mc →ₗ[K] K) (dSp : Mp →ₗ[K] K)
    (ρi : 𝔤 →ₗ[K] Mi) (ρc : 𝔤 →ₗ[K] Mc) (ρp : 𝔤 →ₗ[K] Mp)
    (hT : ∀ X, dSi X = pair T X)
    (hinv : ∀ ξ, dSi (ρi ξ) + dSc (ρc ξ) + dSp (ρp ξ) = 0)
    (hgauge : dSc = 0) (htrans : dSp = 0) :
    ∀ ξ, pair T (ρi ξ) = 0 := by
  intro ξ
  have h := hinv ξ
  rw [hgauge, htrans] at h
  simp only [LinearMap.zero_apply, add_zero] at h
  rw [← hT]; exact h

/-- Without the on-shell hypotheses the conclusion can fail: the gauge and transport equations are
needed. (Off shell, `pair T (ρi ξ) = −(dSc + dSp)(…)`.) -/
theorem noether_off_shell (pair : Mi → Mi → K) (T : Mi)
    (dSi : Mi →ₗ[K] K) (dSc : Mc →ₗ[K] K) (dSp : Mp →ₗ[K] K)
    (ρi : 𝔤 →ₗ[K] Mi) (ρc : 𝔤 →ₗ[K] Mc) (ρp : 𝔤 →ₗ[K] Mp)
    (hT : ∀ X, dSi X = pair T X)
    (hinv : ∀ ξ, dSi (ρi ξ) + dSc (ρc ξ) + dSp (ρp ξ) = 0) :
    ∀ ξ, pair T (ρi ξ) = -(dSc (ρc ξ) + dSp (ρp ξ)) := by
  intro ξ
  rw [← hT]
  linear_combination hinv ξ

end Noether

section Forcing

variable {K : Type*} [CommRing K] [Invertible (2 : K)]

/-- **Forcing lemma (Bianchi route).** On a set `G` of symmetry generators, with
* Einstein: `pair R X − c·τR·pair 1 X = pair T X` (the equation `R − c τ(R) 1 = T` paired with `X`),
* conservation: `pair T X = 0`,
* Bianchi-type identity (premise, F14): `pair R X = ½·τR·pair 1 X`,
we have `(½ − c)·τR·pair 1 X = 0` for every generator; hence `c = ½` iff some generator has
`τR · pair 1 X ≠ 0`. Over any commutative ring where `2` is invertible (`½ = ⅟2`); over a field
this is `2 ≠ 0`. -/
theorem trace_reversal_constraint (τR c pRX pTX p1X : K)
    (hE : pRX - c * τR * p1X = pTX) (hcons : pTX = 0) (hB : pRX = τR * p1X * ⅟2) :
    (⅟2 - c) * (τR * p1X) = 0 := by
  rw [hcons, hB] at hE
  linear_combination hE

theorem trace_reversal_forced {ι : Type*} [NoZeroDivisors K] (τR c : K) (pR pT p1 : ι → K)
    (hE : ∀ i, pR i - c * τR * p1 i = pT i) (hcons : ∀ i, pT i = 0)
    (hB : ∀ i, pR i = τR * p1 i * ⅟2) :
    (∃ i, τR * p1 i ≠ 0) → c = ⅟2 := by
  rintro ⟨i, hi⟩
  have h := trace_reversal_constraint τR c (pR i) (pT i) (p1 i) (hE i) (hcons i) (hB i)
  have := (mul_eq_zero.mp h).resolve_right hi
  linear_combination -this

/-- Conversely, if every generator has `τR · pair 1 X = 0`, every `c` is consistent: the hypotheses
hold for any `c` once `R` satisfies the Bianchi identity and `T := R − c τR 1`. -/
theorem trace_reversal_free_of_zero {ι : Type*} (τR c : K) (pR p1 : ι → K)
    (hB : ∀ i, pR i = τR * p1 i * ⅟2) (h0 : ∀ i, τR * p1 i = 0) :
    ∀ i, pR i - c * τR * p1 i = 0 := by
  intro i
  have e : c * τR * p1 i = c * (τR * p1 i) := by ring
  rw [hB i, e, h0 i]; ring

end Forcing

section Obstruction

variable {K : Type*} [CommRing K] {n : Type*} [Fintype n] [DecidableEq n]

/-- **Obstruction.** With the trace pairing `⟨S, X⟩ = tr(S X)` on `Mₙ(K)`, a commutator generator pairs
trivially with the identity: `⟨1, YZ − ZY⟩ = 0`. -/
theorem commutator_pairs_trivially_with_one (Y Z : Matrix n n K) :
    Matrix.trace (1 * (Y * Z - Z * Y)) = 0 := by
  rw [one_mul, Matrix.trace_sub, Matrix.trace_mul_comm, sub_self]

end Obstruction

end QOU.Gravity.StressEnergyConservation
