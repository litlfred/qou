/-!
# Compatibility of two commuting functional equations (cocycle condition)

If `f (σ x) = A x * f x` and `f (τ x) = B x * f x` with `σ τ = τ σ` and a
commutative value monoid with right cancellation, then
`A (τ x) * B x = B (σ x) * A x` : the ℤ²-cocycle condition. Necessary condition only;
sufficiency on a free ℤ²-orbit is not proved here.
-/
namespace QOU.ShiftCocycle

variable {R G : Type _} [Mul G]

theorem cocycle_of_solution
    (hassoc : ∀ a b c : G, a * b * c = a * (b * c))
    (hcancel : ∀ a b c : G, a * c = b * c → a = b)
    (σ τ : R → R) (hστ : ∀ x, σ (τ x) = τ (σ x))
    (A B : R → G) (f : R → G)
    (hA : ∀ x, f (σ x) = A x * f x) (hB : ∀ x, f (τ x) = B x * f x)
    (x : R) : A (τ x) * B x = B (σ x) * A x := by
  have h1 : f (σ (τ x)) = (A (τ x) * B x) * f x := by
    rw [hA, hB, hassoc]
  have h2 : f (τ (σ x)) = (B (σ x) * A x) * f x := by
    rw [hB, hA, hassoc]
  have h3 : (A (τ x) * B x) * f x = (B (σ x) * A x) * f x := by
    rw [← h1, ← h2, hστ]
  exact hcancel _ _ _ h3

/-- If the second equation is pure periodicity (`B = 1`-type: `f (τ x) = f x`),
the multiplier of the first must itself be `τ`-periodic. -/
theorem multiplier_periodic_of_periodic_solution
    (one : G) (hone : ∀ a : G, one * a = a)
    (hassoc : ∀ a b c : G, a * b * c = a * (b * c))
    (hcomm : ∀ a b : G, a * b = b * a)
    (hcancel : ∀ a b c : G, a * c = b * c → a = b)
    (σ τ : R → R) (hστ : ∀ x, σ (τ x) = τ (σ x))
    (A : R → G) (f : R → G)
    (hA : ∀ x, f (σ x) = A x * f x) (hB : ∀ x, f (τ x) = f x)
    (x : R) (hone' : ∀ a : G, a * one = a) : A (τ x) = A x := by
  have hB' : ∀ y, f (τ y) = one * f y := fun y => by rw [hone, hB]
  have := cocycle_of_solution hassoc hcancel σ τ hστ A (fun _ => one) f hA hB' x
  rw [hone'] at this
  rw [hcomm one, hone'] at this
  exact this

end QOU.ShiftCocycle
