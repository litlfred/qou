import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.PeriodicBOfContinuous

/-
  The ratio of two Faddeev solutions is doubly periodic — the algebraic core of
  `hper`, and a reduction of `hibinv` to `hratio`.

  WHERE THIS SITS. `DoublyPeriodicLiouville` reduces
  `PentagonRigidity.uniqueUpToScalar` to two open inputs and proves the
  Liouville-elliptic step:

      ratio_const_of_entire_ratio
        (hr   : Differentiable ℂ (fun z => Ψ z / Φ z))          -- `hratio`, bean qou-cons
        (hper : ∀ i z, Ψ (z + b i) / Φ (z + b i) = Ψ z / Φ z)   -- `hibinv`, bean qou-rp5f
        : ∃ c, ∀ z, Ψ z / Φ z = c

  Both beans are title-only stubs, so this file first pins down what `hper`
  actually is.

  WHAT IS PROVED HERE.

  1. `hper` IS ALGEBRA, off the prefactor zeros. If `Φ` and `Ψ` both satisfy
     `FaddeevPhi b`, both shift equations have the SAME prefactor, and the
     prefactor cancels out of the ratio. No analysis, no growth, no
     factorization — one `mul_div_mul_left`. That gives `ib`- and
     `i/b`-periodicity of the ratio at every `z` where the corresponding
     prefactor is nonzero.

  2. THE PREFACTOR ZERO SETS ARE NOWHERE DENSE. `1 + exp(2πbz)` is entire and
     equals `2` at `z = 0`, so by the identity theorem its zero set has empty
     interior, hence dense complement.

  3. THEREFORE `hibinv` IS NOT INDEPENDENT OF `hratio`. Given that the ratio is
     entire — hence continuous — periodicity on a dense set extends to
     periodicity everywhere. `periodic_b_of_continuous` and
     `periodic_binv_of_continuous` do exactly that.

  CONSEQUENCE FOR THE WORK PLAN. `uniqueUpToScalar` was carried as TWO open
  inputs. It is one: discharge `hratio` (bean qou-cons — the two solutions share
  their divisor) and `hibinv` follows, by the lemmas here, with no further
  analytic input. Bean qou-rp5f's own title names the intended mechanism
  ("identity theorem off dual pole lattice"); this supplies it.

  WHAT IS STILL OPEN: `hratio` itself. That two `FaddeevPhi` solutions share
  their divisor is a genuine fact about `Φ_b`, not algebra, and nothing here
  touches it.

  -- Ref: [faddeev1995] Faddeev, Lett. Math. Phys. 34 (1995) 249.

The earlier steps of this file are a chain of modules under `FaddeevRatioPeriodic/`, one
archimedean step each (issue #12834).

Archimedean step: T1 periodic_binv_of_continuous
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- The modular-dual half, same argument. -/
theorem periodic_binv_of_continuous (hΦ : FaddeevPhi b Φ) (hΨ : FaddeevPhi b Ψ)
    (hcont : Continuous (fun z => Ψ z / Φ z)) (w : ℂ) :
    Ψ (w - I / b) / Φ (w - I / b) = Ψ w / Φ w := by
  have hdense : Dense {x : ℂ |
      1 + Complex.exp (2 * (Real.pi : ℂ) * (x - I / (2 * b)) / b) = 0}ᶜ := by
    refine dense_compl_zeros
      (g := fun x => 1 + Complex.exp (2 * (Real.pi : ℂ) * (x - I / (2 * b)) / b))
      ((differentiable_const 1).add (Complex.differentiable_exp.comp (by fun_prop)))
      (z₀ := I / (2 * b)) ?_
    simp
  have hshift : Continuous (fun z => Ψ (z - I / b) / Φ (z - I / b)) :=
    hcont.comp (by fun_prop)
  have heq : Set.EqOn (fun z => Ψ (z - I / b) / Φ (z - I / b)) (fun z => Ψ z / Φ z)
      {x : ℂ | 1 + Complex.exp (2 * (Real.pi : ℂ) * (x - I / (2 * b)) / b) = 0}ᶜ :=
    fun x hx => ratio_periodic_binv hΦ hΨ x hx
  exact congrFun (Continuous.ext_on hdense hshift hcont heq) w

end QOU.Mathlib.FaddeevRatioPeriodic
