import QOU.Transcendental.SpecialFunctions.QBorelLaplace.LaplaceBorel

/-!
# Morita, Theorem 1

The `q`-Borel–Laplace sum of the divergent bilateral series `₁ψ₀(a; -; q, x)` along the spiral `λ q^ℤ`,
over every commutative Banach ring.

Archimedean step: T3 morita_theorem_1

-- Ref: [morita2012b] https://arxiv.org/abs/1205.1453 (Theorem 1)
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QBorelLaplace

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe MathlibExt.QEulerSeries

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- **[morita2012b] Theorem 1.** Let `‖q‖ < 1`. The `q`-Borel transform of the divergent series
`₁ψ₀(a; -; q, x)` converges for `‖ξ‖ < 1` to `borelSum q a ξ`, and the `q`-Laplace transform of that
function along `λ q^ℤ` is

  `(q; q)_∞ θ(aqλ) θ(ax/λ) / ((q/a; q)_∞ θ(qλ) θ(x/λ) (1/(ax); q)_∞)`  for `1 < |ax|`.

The paper takes the field `ℂ`. There the hypotheses say that `a ≠ q^{j+1}`, that `λ` is not in the spiral
`-q^ℤ` and that `x` is not in the spiral `-λ q^ℤ`; the first two are implicit in the paper, whose
formula divides by `(q/a; q)_∞ θ(qλ)`. Here `A` is any commutative Banach ring, and "nonzero" becomes
"unit".

Cited result: arxiv-1205.1453v2#theorem:1 -/
theorem morita_theorem_1 {q : Aˣ} (hq : ‖(q : A)‖ < 1) (a l x : Aˣ)
    (ha : ∀ j : ℕ, IsUnit (1 - ((q ^ (j + 1) * a⁻¹ : Aˣ) : A)))
    (hl : ∀ k : ℤ, IsUnit (1 + ((l * q ^ k : Aˣ) : A)))
    (hx : ∀ k : ℤ, IsUnit (1 + ((x * l⁻¹ * q ^ k : Aˣ) : A)))
    (hax : ‖(((a * x)⁻¹ : Aˣ) : A)‖ < 1) :
    (∀ ξ : Aˣ, ‖(ξ : A)‖ < 1 →
      HasSum (fun n : ℤ => psiCoeff q a n * ((q ^ triZ n * ξ ^ n : Aˣ) : A)) (borelSum q a ξ)) ∧
    HasSum (laplaceTerm q l (borelSum q a) x)
      (pochInf (q : A) q * theta q (a * q * l) * theta q (a * x * l⁻¹) *
        Ring.inverse (pochInf (q : A) ((q * a⁻¹ : Aˣ) : A) * theta q (q * l) * theta q (x * l⁻¹) *
          pochInf (q : A) (((a * x)⁻¹ : Aˣ) : A))) :=
  ⟨fun _ hξ => hasSum_borel hq a ha hξ, hasSum_laplaceTerm_borelSum hq a l x ha hl hx hax⟩

end QOU.SpecialFunctions.QBorelLaplace
