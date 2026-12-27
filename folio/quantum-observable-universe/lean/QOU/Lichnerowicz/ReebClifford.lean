/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.DiracWeitzenbock
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.Derivation.Lie
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# The Reeb term of the categorical Dirac operator and the Lichnerowicz identity

The categorical Dirac operator is `𝔇 = p N + h P`, with `p = q⁻¹`, `h = 1 - q⁻¹`, `N` a
representative of the connection and `P` the Reeb term. The categorical Lichnerowicz identity asks
for `𝔇² = Δ + (order zero)`, with a Laplacian `Δ` whose symbol is a function.

* `reeb_obstruction`: let `[N, f] = u`, `[N, k] = v` anticommute and `[P, f] = x` commute with both,
  the case of the Reeb term `P = ∇_ξ`, which acts on spinors without a Clifford factor. Then the
  identity forces `8 p h x u v = 0`.
* `FlatPlane.no_weitzenbock`: on flat two-dimensional spinors over any commutative ring the
  identity therefore forces `8 (1 - q⁻¹) = 0`; so over a ring in which `8` is not a zero divisor it
  holds only at `q = 1`, whatever the Laplacian and the term of order zero are.
* `cliffordReeb_eq`: with the Reeb term `P = c(θ) ∇_ξ` the operator is `Σ c a (w a N a)`, with
  weight `1` in the Reeb direction and `q⁻¹` in the others. These are the weights of
  `d_q = q⁻¹ π_H d + π_V d`.
* `cliffordReeb_weitzenbock`: so `𝔇² = Δ_q + c(R_q)`, with `Δ_q` and `R_q` the connection
  Laplacian and the curvature of the weighted derivatives.
* `cliffordReeb_scalar`: if the curvature is that of a spinor connection, `4 c(R_q)` is the scalar
  curvature.
* `FlatPlane.clifford_sq`: on the same flat spinors `𝔇² = ∂_ξ² + q⁻² ∂₁²` for every `q`.

## References

- [lichnerowicz1963] Lichnerowicz, *Spineurs harmoniques*
- [mesland-rennie2024] Mesland–Rennie, arXiv 2406.18483
-/

set_option autoImplicit false

namespace QOU.Lichnerowicz.ReebClifford

open Finset Weitzenbock

section Obstruction

variable {E : Type*} [Ring E]

/-- **A Reeb term without a Clifford factor contradicts the Weitzenböck formula.** -/
theorem reeb_obstruction {N P Δ C f u v x p h : E} (hp : ∀ y ∈ [f, u, v, x, h], p * y = y * p)
    (hh : ∀ y ∈ [f, u, v, x], h * y = y * h) (hu : N * f - f * N = u) (hx : P * f - f * P = x)
    (huf : u * f = f * u) (hxf : x * f = f * x) (huv : u * v = -(v * u)) (hxu : x * u = u * x)
    (hxv : x * v = v * x) (hC : C * f = f * C)
    (hW : (p * N + h * P) * (p * N + h * P) = Δ + C)
    (hΔ : ((Δ * f - f * Δ) * f - f * (Δ * f - f * Δ)) * v =
      v * ((Δ * f - f * Δ) * f - f * (Δ * f - f * Δ))) :
    8 * (p * h * (x * u * v)) = 0 := by
  simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true] at hp hh
  obtain ⟨pf, pu, pv, px, ph⟩ := hp
  obtain ⟨hf, hu', hv, hx'⟩ := hh
  have hD : (p * N + h * P) * f - f * (p * N + h * P) = p * u + h * x := by
    rw [← hu, ← hx, mul_add, ← mul_assoc f, ← mul_assoc f, ← pf, ← hf]; noncomm_ring
  have h1 : (p * u + h * x) * f = f * (p * u + h * x) := by
    rw [mul_add, ← mul_assoc f, ← mul_assoc f, ← pf, ← hf, mul_assoc p f, mul_assoc h f,
      ← huf, ← hxf]
    noncomm_ring
  have key := symbol_eq (g := f) (hD ▸ h1) hC hW
  rw [hD] at key
  rw [key] at hΔ
  have sq : (p * u + h * x) * (p * u + h * x) = p * p * (u * u) + 2 * (p * h * (x * u))
      + h * h * (x * x) := by
    calc _ = p * (u * p) * u + p * (u * h) * x + h * (x * p) * u + h * (x * h) * x := by
          noncomm_ring
      _ = p * p * (u * u) + p * h * (u * x) + h * p * (x * u) + h * h * (x * x) := by
          rw [← pu, ← hu', ← px, ← hx']; noncomm_ring
      _ = _ := by rw [← hxu, ← ph]; noncomm_ring
  have cuu : u * u * v = v * (u * u) := by
    rw [mul_assoc, huv, mul_neg, ← mul_assoc, huv]; noncomm_ring
  have cxx : x * x * v = v * (x * x) := by rw [mul_assoc, hxv, ← mul_assoc, hxv, mul_assoc]
  have cxu : x * u * v = -(v * (x * u)) := by
    rw [mul_assoc, huv, mul_neg, ← mul_assoc, hxv, mul_assoc]
  have pull : ∀ a b y : E, a * v = v * a → b * v = v * b →
      v * (a * b * y) = a * b * (v * y) := fun a b y ha hb => by
    rw [← mul_assoc, ← mul_assoc, ← ha, mul_assoc a v b, ← hb]; noncomm_ring
  have L : (p * u + h * x) * (p * u + h * x) * v = p * p * (v * (u * u))
      - 2 * (p * h * (v * (x * u))) + h * h * (v * (x * x)) := by
    rw [sq, add_mul, add_mul, mul_assoc _ (u * u), cuu, mul_assoc _ (x * x), cxx,
      mul_assoc 2, mul_assoc (p * h), cxu]
    noncomm_ring
  have M : v * ((p * u + h * x) * (p * u + h * x)) = p * p * (v * (u * u))
      + 2 * (p * h * (v * (x * u))) + h * h * (v * (x * x)) := by
    rw [sq, mul_add, mul_add, pull p p _ pv pv, pull h h _ hv hv, two_mul, mul_add,
      pull p h _ pv hv, ← two_mul]
  rw [add_mul (_ * _) (_ * _) v, mul_add v (_ * _) (_ * _), L, M] at hΔ
  rw [cxu, mul_neg]
  generalize p * h * (v * (x * u)) = Z at hΔ ⊢
  generalize p * p * (v * (u * u)) = A at hΔ
  generalize h * h * (v * (x * x)) = B at hΔ
  rw [← sub_eq_zero] at hΔ
  rw [← hΔ]; noncomm_ring

end Obstruction

section CliffordReeb

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E] {ι : Type*} [Fintype ι]
  [LinearOrder ι]

/-- The derivatives along the frame, with weight `1` along the Reeb field `ξ` and `qinv` along the
other directions. -/
def weighted (qinv : R) (ξ : ι) (N : ι → E) (a : ι) : E := if a = ξ then N a else qinv • N a

/-- **The Clifford Reeb term rescales the frame.** `q⁻¹ Σ c a N a + (1 - q⁻¹) c(θ) ∇_ξ` is the Dirac
operator of the weighted derivatives. -/
theorem cliffordReeb_eq (qinv : R) (ξ : ι) (c N : ι → E) :
    qinv • dirac c N + (1 - qinv) • (c ξ * N ξ) = dirac c (weighted qinv ξ N) := by
  have h : ∀ a, c a * weighted qinv ξ N a =
      qinv • (c a * N a) + if a = ξ then (1 - qinv) • (c a * N a) else 0 := by
    intro a
    unfold weighted
    split_ifs
    · rw [← add_smul]; simp
    · simp
  simp only [dirac, h, sum_add_distrib, smul_sum, sum_ite_eq', mem_univ, if_true]

/-- **The Lichnerowicz identity with the Clifford Reeb term.** `G` are the Christoffel symbols of
the weighted frame and `s` its structure functions; there is no torsion. The Laplacian and the
curvature are defined from the connection alone. -/
theorem cliffordReeb_weitzenbock (qinv : R) (ξ : ι) {c N : ι → E} {G s : ι → ι → ι → E}
    (hc : ∀ a b, a ≠ b → c a * c b = -(c b * c a))
    (hN : ∀ a b, weighted qinv ξ N a * c b = c b * weighted qinv ξ N a + ∑ d, G a b d * c d)
    (hG : ∀ a b d, G a b d = -G a d b) (hGc : ∀ a b d i, G a b d * c i = c i * G a b d)
    (hs : ∀ a b d, s a b d = G a b d - G b a d) :
    (qinv • dirac c N + (1 - qinv) • (c ξ * N ξ)) * (qinv • dirac c N + (1 - qinv) • (c ξ * N ξ)) =
      ∑ a, c a * c a * hess G (weighted qinv ξ N) a a + cliff c (curv s (weighted qinv ξ N)) := by
  rw [cliffordReeb_eq]
  exact weitzenbock hc hN hG hGc hs

/-- **A quarter of the scalar curvature.** If the curvature of the weighted derivatives is that of a
spinor connection with Riemann tensor `Riem`, plus the curvature `F` of a twist, then four times the
curvature term is the scalar curvature plus four times the Clifford image of `F`. -/
theorem cliffordReeb_scalar (qinv : R) (ξ : ι) {c η N : ι → E} {s : ι → ι → ι → E}
    {Riem : ι → ι → ι → ι → E} {F : ι → ι → E} (hc : IsClifford c η) (hR : IsRiemann c Riem)
    (hF : ∀ a b, 4 * (curv s (weighted qinv ξ N) a b - F a b) =
      ∑ i, ∑ j, Riem a b i j * (c i * c j))
    (h12 : ∀ x : E, 12 * x = 0 → x = 0) :
    4 * cliff c (curv s (weighted qinv ξ N)) =
      ∑ a, ∑ b, Riem a b b a * (η b * η a) + 4 * cliff c F := by
  rw [← cliff_riemann hc hR hF h12, ← mul_add]
  congr 1
  simp only [cliff, ← sum_add_distrib, ← mul_add, sub_add_cancel]

end CliffordReeb

/-! ### Flat spinors in dimension two -/

namespace FlatPlane

open MvPolynomial

variable (R : Type*) [CommRing R]

/-- Pairs of polynomials in two variables: spinors on the flat plane. -/
abbrev Spin := MvPolynomial (Fin 2) R × MvPolynomial (Fin 2) R

variable {R}

/-- An additive map acting on both components. -/
noncomputable def both (φ : MvPolynomial (Fin 2) R →+ MvPolynomial (Fin 2) R) :
    AddMonoid.End (Spin R) :=
  φ.prodMap φ

/-- Multiplication by a polynomial. -/
noncomputable def mulBy (f : MvPolynomial (Fin 2) R) : AddMonoid.End (Spin R) :=
  both (AddMonoidHom.mulLeft f)

/-- The partial derivatives. The Reeb direction is `0`. -/
noncomputable def der (a : Fin 2) : AddMonoid.End (Spin R) :=
  both ((pderiv a : Derivation R _ _) : MvPolynomial (Fin 2) R →+ MvPolynomial (Fin 2) R)

/-- The Clifford element of the Reeb direction. -/
noncomputable def g0 : AddMonoid.End (Spin R) := (AddMonoidHom.snd _ _).prod (AddMonoidHom.fst _ _)

/-- The Clifford element of the other direction. -/
noncomputable def g1 : AddMonoid.End (Spin R) := (AddMonoidHom.fst _ _).prod (-AddMonoidHom.snd _ _)

@[simp] theorem mulBy_apply (f : MvPolynomial (Fin 2) R) (s : Spin R) :
    mulBy f s = (f * s.1, f * s.2) := rfl
@[simp] theorem der_apply (a : Fin 2) (s : Spin R) : der a s = (pderiv a s.1, pderiv a s.2) := rfl
@[simp] theorem g0_apply (s : Spin R) : g0 s = (s.2, s.1) := rfl
@[simp] theorem g1_apply (s : Spin R) : g1 s = (s.1, -s.2) := rfl

theorem ops (φ ψ : AddMonoid.End (Spin R)) (s : Spin R) :
    (φ * ψ) s = φ (ψ s) ∧ (φ + ψ) s = φ s + ψ s ∧ (φ - ψ) s = φ s - ψ s ∧ (-φ) s = -φ s ∧
      (1 : AddMonoid.End (Spin R)) s = s := ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem end_ext {φ ψ : AddMonoid.End (Spin R)} (h : ∀ x y, φ (x, y) = ψ (x, y)) : φ = ψ :=
  AddMonoidHom.ext fun s => h s.1 s.2

/-- **Flat spinors exclude the Reeb term without a Clifford factor.** Let
`𝔇 = q⁻¹ (γ₀ ∂₀ + γ₁ ∂₁) + (1 - q⁻¹) ∂₀`. If `𝔇² = Δ + Z`, where `Z` commutes with the coordinate
`x₀` and the symbol `[[Δ, x₀], x₀]` commutes with `γ₁`, then `8 (1 - q⁻¹) = 0`. -/
theorem no_weitzenbock (q : Rˣ) {Δ Z : AddMonoid.End (Spin R)}
    (hZ : Z * mulBy (X 0) = mulBy (X 0) * Z)
    (hΔ : ((Δ * mulBy (X 0) - mulBy (X 0) * Δ) * mulBy (X 0)
        - mulBy (X 0) * (Δ * mulBy (X 0) - mulBy (X 0) * Δ)) * g1 =
      g1 * ((Δ * mulBy (X 0) - mulBy (X 0) * Δ) * mulBy (X 0)
        - mulBy (X 0) * (Δ * mulBy (X 0) - mulBy (X 0) * Δ)))
    (hW : (mulBy (C ((q⁻¹ : Rˣ) : R)) * (g0 * der 0 + g1 * der 1)
          + mulBy (C (1 - ((q⁻¹ : Rˣ) : R))) * der 0)
        * (mulBy (C ((q⁻¹ : Rˣ) : R)) * (g0 * der 0 + g1 * der 1)
          + mulBy (C (1 - ((q⁻¹ : Rˣ) : R))) * der 0) = Δ + Z) :
    8 * (1 - ((q⁻¹ : Rˣ) : R)) = 0 := by
  have px : pderiv (R := R) (1 : Fin 2) (X 0) = 0 := pderiv_X_of_ne (by decide)
  have key := reeb_obstruction (u := g0) (v := g1) (x := 1) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ hZ hW hΔ
  · have key' : (8 : ℕ) • (mulBy (C ((q⁻¹ : Rˣ) : R)) * mulBy (C (1 - ((q⁻¹ : Rˣ) : R)))
        * (1 * g0 * g1)) = 0 := by
      rw [nsmul_eq_mul]; exact key
    have e := congrArg (fun φ : AddMonoid.End (Spin R) => constantCoeff (φ (0, 1)).1) key'
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    have e' : -(8 * (((q⁻¹ : Rˣ) : R) * (1 - ((q⁻¹ : Rˣ) : R)))) = 0 := by
      have h8 : constantCoeff (8 : MvPolynomial (Fin 2) R) = 8 := map_ofNat constantCoeff 8
      simp [ops, h8] at e
      linear_combination e
    linear_combination (-(q : R)) * e' - 8 * (1 - ((q⁻¹ : Rˣ) : R)) * hq
  all_goals
    try simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
  all_goals try refine ⟨?_, ?_, ?_, ?_, ?_⟩
  all_goals try refine ⟨?_, ?_, ?_, ?_⟩
  all_goals
    refine end_ext fun x y => Prod.ext ?_ ?_ <;>
      simp only [ops, mulBy_apply, der_apply, g0_apply, g1_apply, Prod.fst_add, Prod.snd_add,
        Prod.fst_sub, Prod.snd_sub, Derivation.leibniz, pderiv_X_self, px, smul_eq_mul] <;>
      first
      | rfl
      | ring1
      | (change _ = x; ring1)
      | (change _ = y; ring1)
      | (change _ = - -x; ring1)

theorem der_comm (x : MvPolynomial (Fin 2) R) :
    pderiv 1 (pderiv 0 x) = pderiv 0 (pderiv 1 x) := by
  have h : ⁅pderiv (R := R) (1 : Fin 2), pderiv (R := R) (0 : Fin 2)⁆ = 0 := by
    refine derivation_ext fun i => ?_
    fin_cases i <;>
      simp [Derivation.commutator_apply, pderiv_X, Pi.single_apply]
  have := congrArg (fun D : Derivation R _ _ => D x) h
  simpa [Derivation.commutator_apply, sub_eq_zero] using this

/-- **With the Clifford factor the identity holds on flat spinors for every `q`.** -/
theorem clifford_sq (q : Rˣ) :
    (mulBy (C ((q⁻¹ : Rˣ) : R)) * (g0 * der 0 + g1 * der 1)
          + mulBy (C (1 - ((q⁻¹ : Rˣ) : R))) * (g0 * der 0))
        * (mulBy (C ((q⁻¹ : Rˣ) : R)) * (g0 * der 0 + g1 * der 1)
          + mulBy (C (1 - ((q⁻¹ : Rˣ) : R))) * (g0 * der 0)) =
      der 0 * der 0 + mulBy (C (((q⁻¹ : Rˣ) : R) ^ 2)) * (der 1 * der 1) := by
  refine end_ext fun x y => Prod.ext ?_ ?_ <;>
    simp only [ops, mulBy_apply, der_apply, g0_apply, g1_apply, Prod.fst_add, Prod.snd_add,
      Derivation.leibniz, map_neg, map_add, map_sub, map_one, map_pow, pderiv_C, smul_eq_mul,
      Derivation.map_one_eq_zero]  <;>
    rw [der_comm] <;> ring

end FlatPlane

end QOU.Lichnerowicz.ReebClifford
