import Mathlib.Order.Monotone.Basic

/-!
# Inverse systems of energies and the trace property of their limit

A *Dirichlet inverse system* is a sequence of level spaces `F n`, energies `E n : F n → K`
into a preorder, restrictions `res n : F (n+1) → F n` and lifts `lift n : F n → F (n+1)` with

* `res_le`: restriction never raises the energy, `E n (res ψ) ≤ E (n+1) ψ`;
* `res_lift`: the lift is a section of the restriction;
* `energy_lift`: the lift keeps the energy.

This is the shape of Kigami's compatible sequences of networks, where `res` is Kron reduction
and `lift` is harmonic extension (instantiated in `MathlibExt.Electrical.RefinementTower`,
`KronTower.Exact.toDirichlet`). A point of the inverse limit is a compatible sequence
(`Compatible`).

* `energy_mono`: along a compatible sequence the energies are nondecreasing.
* `trace_property`: for data `v` on level `m`, every compatible extension of `v` has energy at
  least `E m v` at every level above `m`, and the harmonic tower over `v` (`harmTower`) is a
  compatible extension that attains it at every level. So the limit energy, restricted to level
  `m` by minimising over extensions, is `E m`: the universal property of the limit.

Only a preorder on the values is used; no ring, field or analysis, no axiom.

## References

* J. Kigami, *Analysis on Fractals*, CUP 2001, Ch. 2.
-/

universe u v

namespace MathlibExt

/-- An inverse system of energies with energy-preserving sections. -/
structure DirichletInverseSystem (K : Type v) [Preorder K] where
  /-- The level spaces. -/
  F : ℕ → Type u
  /-- The energy at each level. -/
  E : ∀ n, F n → K
  /-- Restriction from level `n + 1` to level `n`. -/
  res : ∀ n, F (n + 1) → F n
  /-- Lift from level `n` to level `n + 1`. -/
  lift : ∀ n, F n → F (n + 1)
  res_le : ∀ n ψ, E n (res n ψ) ≤ E (n + 1) ψ
  res_lift : ∀ n w, res n (lift n w) = w
  energy_lift : ∀ n w, E (n + 1) (lift n w) = E n w

namespace DirichletInverseSystem

variable {K : Type v} [Preorder K] (D : DirichletInverseSystem.{u} K)

/-- A point of the inverse limit: each level is the restriction of the next. -/
def Compatible (x : ∀ n, D.F n) : Prop := ∀ n, D.res n (x (n + 1)) = x n

/-- **Monotone tower.** -/
theorem energy_mono {x : ∀ n, D.F n} (hx : D.Compatible x) :
    Monotone (fun n => D.E n (x n)) :=
  monotone_nat_of_le_succ fun n => by
    have := D.res_le n (x (n + 1))
    rwa [hx n] at this

/-- The harmonic tower over level-`m` data: lift one level at a time. -/
def harmTower (m : ℕ) (w : D.F m) : ∀ k, D.F (m + k)
  | 0 => w
  | k + 1 => D.lift (m + k) (harmTower m w k)

theorem harmTower_compat (m : ℕ) (w : D.F m) (k : ℕ) :
    D.res (m + k) (D.harmTower m w (k + 1)) = D.harmTower m w k :=
  D.res_lift _ _

theorem harmTower_energy (m : ℕ) (w : D.F m) :
    ∀ k, D.E (m + k) (D.harmTower m w k) = D.E m w
  | 0 => rfl
  | k + 1 => by
    show D.E (m + k + 1) (D.lift (m + k) (D.harmTower m w k)) = _
    rw [D.energy_lift, harmTower_energy m w k]

/-- **Trace property.** Every compatible extension of `w` above level `m` has energy at least
`E m w` at every level, and the harmonic tower over `w` is a compatible extension attaining it
at every level. -/
theorem trace_property (m : ℕ) (w : D.F m) :
    (∀ x : ∀ k, D.F (m + k), x 0 = w → (∀ k, D.res (m + k) (x (k + 1)) = x k) →
        ∀ k, D.E m w ≤ D.E (m + k) (x k)) ∧
      (∀ k, D.res (m + k) (D.harmTower m w (k + 1)) = D.harmTower m w k) ∧
      (∀ k, D.E (m + k) (D.harmTower m w k) = D.E m w) := by
  refine ⟨fun x hx0 hx k => ?_, D.harmTower_compat m w, D.harmTower_energy m w⟩
  induction k with
  | zero => rw [hx0]; exact le_rfl
  | succ k ih =>
    refine ih.trans ?_
    have := D.res_le (m + k) (x (k + 1))
    rwa [hx k] at this

end DirichletInverseSystem

end MathlibExt
