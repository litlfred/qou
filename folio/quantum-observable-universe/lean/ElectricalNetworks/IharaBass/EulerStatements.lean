import ElectricalNetworks.IharaBass.ExpForm

/-!
# The Euler product of the Ihara zeta function, in one statement

`euler_product` states every item of the page `ihara-euler-product`, over an arbitrary commutative
ring.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace IharaBass

open PeriodicOrbits

/-- **The determinant as a product over primitive closed walks.** A primitive closed walk up to rotation
is an orbit of the shift on periodic sequences; its length is the least period. There are finitely many
of each length. (1) `det(1 - uK)` is the product of `1 - w(P) u^{ℓ(P)}`, coefficient by coefficient.
(2) For the Hashimoto operator of a graph only the walks without backtracking and without a tail count,
with weight one. (3) If the ring contains `ℚ`, both determinants are exponentials of the sums over all
closed walks. -/
theorem euler_product {ι : Type*} [Fintype ι] [DecidableEq ι] {V : Type*} [Fintype V] [DecidableEq V]
    {R : Type*} [CommRing R] (b : ι → ι → R) (G : Graph V ι) :
    (∀ N : ℕ, {c : Cycle (ℕ → ι) | c ∈ orbits shift ∧ c.length ≤ N}.Finite) ∧
    (∀ (N : ℕ) (S : Finset (Cycle (ℕ → ι))), (∀ c ∈ S, c ∈ orbits shift) →
      (∀ c ∈ orbits shift, c.length ≤ N → c ∈ S) → ∀ m ≤ N,
        (LinearMap.det (1 - (Polynomial.X : Polynomial R) • kerEnd fun i j => Polynomial.C (b i j))).coeff m =
          (∏ c ∈ S, (1 - Polynomial.C (orbitWt (step b) c) * Polynomial.X ^ c.length : Polynomial R)).coeff m) ∧
    (∀ (N : ℕ) (S : Finset (Cycle (ℕ → ι))),
      (∀ c ∈ S, c ∈ orbits shift ∧ ∀ x ∈ c, G.Follows (x 0) (x 1)) →
      (∀ c ∈ orbits shift, (∀ x ∈ c, G.Follows (x 0) (x 1)) → c.length ≤ N → c ∈ S) → ∀ m ≤ N,
        (LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R))).coeff m =
          (∏ c ∈ S, (1 - Polynomial.X ^ c.length : Polynomial R)).coeff m) ∧
    ∀ [Algebra ℚ R],
      ((LinearMap.det (1 - (Polynomial.X : Polynomial R) • kerEnd fun i j => Polynomial.C (b i j)) :
          Polynomial R) : PowerSeries R) =
        (PowerSeries.exp R).subst (-logSeries fun k => LinearMap.trace R (ι → R) (kerEnd b ^ k)) ∧
      ((LinearMap.det (1 - (Polynomial.X : Polynomial R) • G.hashimoto (Polynomial R)) : Polynomial R) :
          PowerSeries R) = (PowerSeries.exp R).subst (-logSeries fun k => (G.walkCount k : R)) :=
  ⟨finite_orbits, fun _ _ hS hN _ hm => det_kernel_eq_prod b hS hN hm,
    fun _ _ hS hN _ hm => G.ihara_euler_product hS (fun c hc => hN c hc.1 hc.2) hm,
    ⟨detPoly_eq_exp b, G.ihara_exp⟩⟩

end IharaBass
