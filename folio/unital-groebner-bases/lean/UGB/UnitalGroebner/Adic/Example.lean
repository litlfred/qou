import UGB.UnitalGroebner.Adic.Buchberger
import Mathlib.NumberTheory.Padics.RingHoms

/-!
# The hypotheses of the `h`-adic theorem hold together

A witness that `HAdicData`, `IsAdicComplete`, the regularity of `h`, unitality, the Gröbner
property mod `h` and the `h`-adic Buchberger test are satisfiable at once, so the main theorem
`hAdicNormalEquiv` is not vacuous: `R = Â = ℤ_[p]`, `h = p`, `A₀ = ℤ/p` with the one-element
monomial basis `{1}`, and `π` the reduction map.
-/

namespace UGB.Adic.Example

open UGB.UnitalGroebner.Defs UGB.UnitalGroebner.NormalFormsRing PadicInt

variable (p : ℕ) [Fact p.Prime]

/-- The one-element monomial basis of `ℤ/p`. -/
noncomputable def b₀ : Module.Basis Unit (ZMod p) (ZMod p) := Module.Basis.singleton Unit (ZMod p)

theorem mem_ker_iff (r : ℤ_[p]) : toZMod r = 0 ↔ ∃ s : ℤ_[p], (p : ℤ_[p]) * s = r := by
  rw [← RingHom.mem_ker, ker_toZMod, maximalIdeal_eq_span_p, Ideal.mem_span_singleton']
  exact ⟨fun ⟨a, ha⟩ => ⟨a, by rw [mul_comm, ha]⟩, fun ⟨a, ha⟩ => ⟨a, by rw [mul_comm, ha]⟩⟩

/-- `ℤ_[p]` over `ℤ/p` is an `h`-adic lift, `h = p`. -/
theorem hAdicData :
    HAdicData (p : ℤ_[p]) toZMod toZMod (b₀ p) (fun _ => (1 : ℤ_[p])) where
  ρ_surj := ZMod.ringHom_surjective toZMod
  ker_ρ := mem_ker_iff p
  π_smul r a := by rw [smul_eq_mul, smul_eq_mul, map_mul]
  ker_π a := by simpa [smul_eq_mul] using mem_ker_iff p a
  lift _ := by simp [b₀]

instance : IsAdicComplete (Ideal.span {(p : ℤ_[p])}) ℤ_[p] :=
  maximalIdeal_eq_span_p (p := p) ▸ inferInstance

theorem p_regular (a : ℤ_[p]) (ha : (p : ℤ_[p]) • a = 0) : a = 0 := by
  rw [smul_eq_mul, mul_eq_zero] at ha
  exact ha.resolve_left (by exact_mod_cast (Fact.out : p.Prime).ne_zero)

theorem isUnital_empty : IsUnital (b₀ p) ((toZMod : ℤ_[p] →+* ZMod p) '' ∅) := by
  simp [UnitalGroebner.Defs.IsUnital]

theorem isGroebnerBasis_empty : IsGroebnerBasis (b₀ p) ((toZMod : ℤ_[p] →+* ZMod p) '' ∅) := by
  intro x hx
  have : x = 0 := by
    simpa [idealOf] using hx
  exact ⟨∅, 0, by simp, by simp [this], by simp⟩

theorem test_empty :
    HAdicSPolysReduce (p : ℤ_[p]) toZMod toZMod (b₀ p) (fun _ => (1 : ℤ_[p])) ∅ :=
  ⟨fun _ hx => absurd hx (Set.notMem_empty _), fun _ _ hx => absurd hx (Set.notMem_empty _)⟩

/-- All hypotheses of `hAdicNormalEquiv` at once: `ℤ_[p]` is the `p`-adic completion of the
free `ℤ_[p]`-module on its one normal word. -/
noncomputable example :
    AdicCompletion (Ideal.span {(p : ℤ_[p])})
        (normalIdx (b₀ p) ((toZMod : ℤ_[p] →+* ZMod p) '' ∅) →₀ ℤ_[p]) ≃ₗ[ℤ_[p]]
      ℤ_[p] ⧸ closedIdeal (p : ℤ_[p]) (fun _ : Unit => (1 : ℤ_[p])) ∅ :=
  hAdicNormalEquiv (hAdicData p) ∅ (p_regular p) (isUnital_empty p) (isGroebnerBasis_empty p)
    (test_empty p)

end UGB.Adic.Example
