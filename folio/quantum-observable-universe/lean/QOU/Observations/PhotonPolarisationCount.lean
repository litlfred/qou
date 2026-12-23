import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.LinearAlgebra.Isomorphisms
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.Finiteness.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Observations.PhotonPolarisationCount — two polarisations from masslessness and gauge invariance

Let `B` be a symmetric bilinear form on a module `M` over a commutative ring, `k` an isotropic vector
(`B k k = 0`: a massless momentum) and `n` any vector with `B k n = 1`.

* A polarisation is a vector orthogonal to `k` (the Lorenz condition), up to multiples of `k` (gauge).
* `physEquiv`: the polarisations `k^⊥ / ⟨k⟩` are the transverse space `{k, n}^⊥`, and `phys_isometry`:
  the form descends to it (`gauge_invariant`) and agrees with the form there.
* `splitEquiv`: `M ≃ (R × R) × {k, n}^⊥`. So if `M` is free of rank `D` and the transverse space is free
  of rank `d`, then `d + 2 = D` (`transverse_rank`). In `3 + 1` dimensions `d = 2`.
* `conserved_sum`: for currents with `k·J = 0`, the exchange `−J₀J₀′ + Σ J_i J_i′` is the transverse sum
  `Σ_{ij} J_i (δ_ij − k_i k_j) J_j′` (`k₀ = 1`): the projector in the Bethe sum is forced.
* `average_projector`: an average that does not distinguish the `d` axes gives
  `d · ⟨J (1 − k_i²)⟩ = (d − 1) ⟨J⟩`, the factor `2/3` at `d = 3`.

No division, no `2` inverted. What is assumed, not proved: that the photon is described by a vector
potential on a `(3 + 1)`-dimensional space, massless, with this gauge invariance. No measured value.
-/

set_option autoImplicit false

namespace QOU.Observations.PhotonPolarisationCount

open Finset

section Module

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
variable (B : M →ₗ[R] M →ₗ[R] R) (k n : M)

/-- The Lorenz condition `B k e = 0`. -/
def lorenz : Submodule R M := LinearMap.ker (B k)

/-- The transverse space `{k, n}^⊥`. -/
def transverse : Submodule R M := LinearMap.ker (B k) ⊓ LinearMap.ker (B n)

variable {B k n}

theorem mem_lorenz {x : M} : x ∈ lorenz B k ↔ B k x = 0 := LinearMap.mem_ker

theorem mem_transverse {x : M} : x ∈ transverse B k n ↔ B k x = 0 ∧ B n x = 0 := by
  simp [transverse, LinearMap.mem_ker]

/-- Gauge invariance: the form on `k^⊥` does not see multiples of `k`. -/
theorem gauge_invariant (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) {x y : M}
    (hx : x ∈ lorenz B k) (hy : y ∈ lorenz B k) (a c : R) :
    B (x + a • k) (y + c • k) = B x y := by
  rw [mem_lorenz] at hx hy
  simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hk, hy,
    hB x k, hx]
  ring

/-- The projection of `k^⊥` onto the transverse space, `x ↦ x − B(n, x) k`. -/
def toTransverse (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    lorenz B k →ₗ[R] transverse B k n where
  toFun x := ⟨x.1 - B n x.1 • k, by
    have hx := mem_lorenz.1 x.2
    rw [mem_transverse]
    constructor
    · simp [hx, hk]
    · simp [hB n k, hn]⟩
  map_add' x y := by
    apply Subtype.ext
    simp only [Submodule.coe_add, map_add, add_smul]
    abel
  map_smul' a x := by
    apply Subtype.ext
    simp only [Submodule.coe_smul, map_smul, smul_eq_mul, mul_smul, RingHom.id_apply, smul_sub]

theorem toTransverse_surjective (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    Function.Surjective (toTransverse hB hk hn) := by
  intro z
  have hz := mem_transverse.1 z.2
  refine ⟨⟨z.1, mem_lorenz.2 hz.1⟩, ?_⟩
  apply Subtype.ext
  simp [toTransverse, hz.2]

/-- The gauge directions inside `k^⊥`. -/
def gauge (B : M →ₗ[R] M →ₗ[R] R) (k : M) : Submodule R (lorenz B k) :=
  (Submodule.span R {k}).comap (lorenz B k).subtype

theorem ker_toTransverse (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    LinearMap.ker (toTransverse hB hk hn) = gauge B k := by
  ext x
  rw [LinearMap.mem_ker, gauge, Submodule.mem_comap, Submodule.mem_span_singleton]
  constructor
  · intro h
    have h' := congrArg Subtype.val h
    exact ⟨B n x.1, (sub_eq_zero.1 h').symm⟩
  · rintro ⟨a, ha⟩
    have ha' : x.1 = a • k := ha.symm
    apply Subtype.ext
    show x.1 - B n x.1 • k = 0
    rw [ha', map_smul, hB n k, hn, smul_eq_mul, mul_one, sub_self]

/-- **Polarisations are transverse vectors**: `k^⊥ / ⟨k⟩ ≃ {k, n}^⊥`. -/
noncomputable def physEquiv (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    (lorenz B k ⧸ gauge B k) ≃ₗ[R] transverse B k n :=
  (Submodule.quotEquivOfEq _ _ (ker_toTransverse hB hk hn).symm).trans
    ((toTransverse hB hk hn).quotKerEquivOfSurjective (toTransverse_surjective hB hk hn))

/-- The equivalence preserves the form. -/
theorem phys_isometry (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1)
    (x y : lorenz B k) :
    B (physEquiv hB hk hn (Submodule.Quotient.mk x)).1
      (physEquiv hB hk hn (Submodule.Quotient.mk y)).1 = B x.1 y.1 := by
  have h := gauge_invariant hB hk x.2 y.2 (-(B n x.1)) (-(B n y.1))
  rw [neg_smul, neg_smul, ← sub_eq_add_neg, ← sub_eq_add_neg] at h
  exact h

/-- `M` splits as the plane of `k` and `n` plus the transverse space. The Gram matrix of `(k, n)` has
determinant `−1`, so nothing is divided. -/
def splitEquiv (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    M ≃ₗ[R] (R × R) × transverse B k n where
  toFun x := ((B k x, B n x), ⟨x - (B n x - B n n * B k x) • k - B k x • n, by
    rw [mem_transverse]
    constructor
    · simp only [map_sub, map_smul, smul_eq_mul, hk, hn]; ring
    · simp only [map_sub, map_smul, smul_eq_mul, hB n k, hn]; ring⟩)
  invFun z := (z.1.2 - B n n * z.1.1) • k + z.1.1 • n + z.2.1
  map_add' x y := by
    refine Prod.ext (by simp) (Subtype.ext ?_)
    simp only [map_add, Prod.snd_add, Submodule.coe_add]
    module
  map_smul' a x := by
    refine Prod.ext (by simp) (Subtype.ext ?_)
    simp only [map_smul, smul_eq_mul, RingHom.id_apply, Prod.smul_snd, Submodule.coe_smul]
    module
  left_inv x := by
    simp only; module
  right_inv z := by
    obtain ⟨⟨a, c⟩, w, hw⟩ := z
    have h := mem_transverse.1 hw
    have h1 : B k ((c - B n n * a) • k + a • n + w) = a := by
      simp only [map_add, map_smul, smul_eq_mul, hk, hn, h.1]; ring
    have h2 : B n ((c - B n n * a) • k + a • n + w) = c := by
      simp only [map_add, map_smul, smul_eq_mul, hB n k, hn, h.2]; ring
    refine Prod.ext (Prod.ext h1 h2) (Subtype.ext ?_)
    simp only [h1, h2]
    module

/-- **The count.** Two dimensions are lost: one to the Lorenz condition, one to gauge. -/
theorem transverse_rank [StrongRankCondition R] [Module.Free R (transverse B k n)]
    [Module.Finite R (transverse B k n)]
    (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1) :
    Module.finrank R (transverse B k n) + 2 = Module.finrank R M := by
  rw [(splitEquiv hB hk hn).finrank_eq, Module.finrank_prod, Module.finrank_prod,
    Module.finrank_self]
  ring

/-- In `3 + 1` dimensions there are two polarisations. -/
theorem two_polarisations [StrongRankCondition R] [Module.Free R (transverse B k n)]
    [Module.Finite R (transverse B k n)]
    (hB : ∀ x y, B x y = B y x) (hk : B k k = 0) (hn : B k n = 1)
    (hM : Module.finrank R M = 4) :
    Module.finrank R (transverse B k n) = 2 := by
  have := transverse_rank hB hk hn; omega

end Module

section Coordinates

variable {R : Type*} [CommRing R] {d : ℕ}

/-- **Current conservation gives the transverse projector.** With `k = (1, κ)` and `J₀ = Σ κ_i J_i`,
`−J₀J₀′ + Σ J_i J_i′ = Σ_{ij} J_i (δ_ij − κ_i κ_j) J_j′`. -/
theorem conserved_sum (κ J J' : Fin d → R) (J₀ J₀' : R)
    (h : J₀ = ∑ i, κ i * J i) (h' : J₀' = ∑ i, κ i * J' i) :
    -(J₀ * J₀') + ∑ i, J i * J' i
      = ∑ i, ∑ j, J i * ((if i = j then 1 else 0) - κ i * κ j) * J' j := by
  have e : ∀ i j, J i * ((if i = j then 1 else 0) - κ i * κ j) * J' j
      = (if i = j then J i * J' j else 0) - (κ i * J i) * (κ j * J' j) := by
    intro i j; split_ifs <;> ring
  simp only [e, sum_sub_distrib, sum_ite_eq, mem_univ, if_true, ← mul_sum, ← sum_mul]
  rw [h, h']; ring

/-- **The angular factor.** An additive average blind to the axes gives `(d − 1)/d`, cleared. -/
theorem average_projector {S : Type*} (avg : (S → R) →+ R) (w : S → R) (κ : Fin d → S → R)
    (hκ : ∀ s, ∑ i, κ i s ^ 2 = 1)
    (hsym : ∀ i j, avg (fun s => w s * (1 - κ i s ^ 2)) = avg (fun s => w s * (1 - κ j s ^ 2)))
    (i : Fin d) :
    (d : R) * avg (fun s => w s * (1 - κ i s ^ 2)) = (d : R) * avg w - avg w := by
  have h1 : ∑ j, avg (fun s => w s * (1 - κ j s ^ 2))
      = (d : R) * avg (fun s => w s * (1 - κ i s ^ 2)) := by
    rw [sum_congr rfl fun j _ => hsym j i, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  have h2 : ∑ j, (fun s => w s * (1 - κ j s ^ 2)) = d • w - w := by
    funext s
    rw [Pi.sub_apply, Pi.smul_apply]
    simp only [Finset.sum_apply, ← mul_sum, sum_sub_distrib, hκ, sum_const, card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    ring
  rw [← h1, ← map_sum, h2, map_sub, map_nsmul, nsmul_eq_mul]

end Coordinates

end QOU.Observations.PhotonPolarisationCount
