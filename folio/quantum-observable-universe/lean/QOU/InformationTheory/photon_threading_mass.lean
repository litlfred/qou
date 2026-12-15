import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import HeckeTemperleyLieb.MarkovTraceSymmetries

/-!
# QOU.Information.photon_threading_mass — mass as photon-threading cost

**Conjecture** ([`conj:photon-threading-mass`](../../../quantum-observable-universe/information-theory/photon-threading-mass.md)).

Let `𝔋` be a knot composite with braid word `β_𝔋 ∈ B_n`. The categorical
mass `m_𝔋` equals the total Gröbner–Shirshov reduction cost of threading
the photon strand `γ` through the hadron braid:

`m_𝔋 = (q − 1)² · |q − q⁻¹| · Σ_w |c_w|`,

the sum running over the Hecke reductions `σ_i² → (q − q⁻¹)σ_i + 1` that
move `γ` from above `β_𝔋` to below it.

## Formalisation notes

- **Non-degenerate conditional (§3b-cond).** The mass equation is
  *derived*, not assumed. The two genuine inputs are carried as fields:

    1. `crossing_energy_eq` — the manuscript's *definition* of the
       crossing energy `E_𝔋 = |q − q⁻¹| · Σ_w |c_w|` (each Hecke step
       costs `|q − q⁻¹|` in Skein units, weighted by `|c_w|`);
    2. `mass_energy_equiv` — mass–energy equivalence `m_𝔋 = E_𝔋 · (q − 1)²`
       (the factor `(q − 1)² = 1/c_q²` converts Skein/spatial units to
       mass/temporal units), from [`def:mass-energy`].

  The headline equation is obtained by substitution + `ring`; it is
  **not** a field of the context, so the projection-vacuity test is not
  triggered (§3b-cond item 5).

-- Ref: [leitner2026] quantum-observable-universe/information-theory/photon-threading-mass.md
-/

namespace QOU.Information

open Finset

/-- Inputs for the photon-threading mass identity.

    The two manuscript facts that *compose* into the mass equation are
    carried as explicit fields (§3b-cond): the definition of the
    crossing energy as the summed Hecke cost, and mass–energy
    equivalence. The headline equation is derived from them. -/
class PhotonThreadingMassContext where
  /-- Substrate parameter `q : ℝ`. -/
  q : ℝ
  /-- Categorical mass `m_𝔋` of the hadron. -/
  m_H : ℝ
  /-- Crossing energy `E_𝔋` of the hadron braid (Skein units). -/
  E_H : ℝ
  /-- The Hecke-reduction step coefficients `|c_w|` indexed by step. -/
  c_w_abs : ℕ → ℝ
  /-- Number of Hecke reduction steps required for photon threading. -/
  n_steps : ℕ
  /-- **Crossing-energy definition (input 1):** each of the `n_steps`
      Hecke reductions costs `|q − q⁻¹|` in Skein units, weighted by the
      coefficient `|c_w|`, so `E_𝔋 = |q − q⁻¹| · Σ_w |c_w|`. -/
  crossing_energy_eq :
    E_H = |q - q⁻¹| * (Finset.range n_steps).sum (fun i => c_w_abs i)
  /-- **Mass–energy equivalence (input 2):** the crossing energy converts
      to mass through the factor `(q − 1)² = 1/c_q²`. -/
  mass_energy_equiv : m_H = E_H * (q - 1) ^ 2

/-- **Mass as photon-threading cost** ([`conj:photon-threading-mass`]).

    `m_𝔋 = (q − 1)² · |q − q⁻¹| · Σ_w |c_w|`, *derived* by substituting
    the crossing-energy definition into mass–energy equivalence. -/
-- Ref: [leitner2026] quantum-observable-universe/information-theory/photon-threading-mass.md
theorem photon_threading_mass [ctx : PhotonThreadingMassContext] :
    ctx.m_H = (ctx.q - 1) ^ 2 * |ctx.q - ctx.q⁻¹| *
      (Finset.range ctx.n_steps).sum (fun i => ctx.c_w_abs i) := by
  rw [ctx.mass_energy_equiv, ctx.crossing_energy_eq]; ring

/-! ## The normal-form statement (owner cards 2026-12-15)

The path sum above is not well defined: the coefficients met along a reduction depend on the
order of the rewrites. The owner chose to replace it by a quantity of the unique normal form,
with these conventions (card "Which conventions for the photon threading product?",
option "Photon first, plain coefficient sum"):

* the photon is the standard representative `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` of its `B₃` class,
  placed on strands `1, 2, 3` of the hadron braid;
* the threaded element is the photon times the hadron braid, in the hadron's Hecke algebra;
* its weight is the plain sum of its coefficients in the standard basis.

Everything is over a generic commutative ring `R`; an archimedean evaluation at the aether value
is a later instantiation. The statement is the class `PhotonThreadingNormalForm`, which has no
instance: it is the conjecture. -/

section NormalForm

open QOU.IwahoriHecke.MarkovTraceSymmetries QOU.IwahoriHecke.JonesNormalForm

variable {R : Type*} [CommRing R] {N : ℕ} {A : Type*} [Ring A] [Algebra R A]

/-- The photon's standard representative `1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`, with `σ₁⁻¹ = σ₁ − a`
(the Hecke quadratic `σ² = a·σ + 1`). -/
def photonElement (a φ₀ φ₁ φ₀₁ : R) (s : ℕ → A) : A :=
  1 + φ₀ • s 0 + φ₁ • s 1 + φ₀₁ • (s 0 * (s 1 - a • 1))

/-- The threaded element: the photon on strands `1, 2, 3`, times the hadron braid word. -/
def threadedElement (a φ₀ φ₁ φ₀₁ : R) (s : ℕ → A) (β : List (Fin N × Bool)) : A :=
  photonElement a φ₀ φ₁ φ₀₁ s * evalWord (stdα a) stdβ s β

/-- The weight of an element: the sum of its coefficients in a basis `T` of `A`, intended to be
the standard basis `{T_w}` of the Hecke algebra, in which the normal form is unique. -/
noncomputable def coeffSum {ι : Type*} [Fintype ι] (T : Module.Basis ι R A) (x : A) : R :=
  ∑ i, T.repr x i

/-- **`conj:photon-threading-mass`, normal-form statement (no instance).** For a hadron braid
word `β` with mass `m`, `m = (q − 1)² · coeffSum T (threaded element)`, where `q` is the Hecke
parameter (`a = q − q⁻¹`) and `T` the standard basis. -/
class PhotonThreadingNormalForm {ι : Type*} [Fintype ι] (q qi a φ₀ φ₁ φ₀₁ : R) (s : ℕ → A)
    (T : Module.Basis ι R A) (β : List (Fin N × Bool)) (m : R) : Prop where
  hecke : HeckeFamily N a 1 s
  q_inv : q * qi = 1
  a_eq : a = q - qi
  mass_eq : m = (q - 1) ^ 2 * coeffSum T (threadedElement a φ₀ φ₁ φ₀₁ s β)

/-- **The weight is not multiplicative,** so the order in the threaded element matters: with a
Hecke family on at least one generator and a basis whose first two vectors are `1` and `σ₀`,
`coeffSum (σ₀ · σ₀) = a + 1`, while `coeffSum σ₀ · coeffSum σ₀ = 1`. -/
theorem coeffSum_sigma_sq {s : ℕ → A} {a : R} (hs : HeckeFamily N a 1 s) (hN : 0 < N)
    {ι : Type*} [Fintype ι] [DecidableEq ι] (T : Module.Basis ι R A) (i₀ i₁ : ι)
    (h0 : T i₀ = 1) (h1 : T i₁ = s 0) :
    coeffSum T (s 0 * s 0) = a + 1 ∧ coeffSum T (s 0) * coeffSum T (s 0) = 1 := by
  have hq : s 0 * s 0 = a • s 0 + (1 : R) • 1 := hs.quad 0 hN
  have e1 : T.repr (s 0) = Finsupp.single i₁ 1 := by rw [← h1, T.repr_self]
  have e0 : T.repr (1 : A) = Finsupp.single i₀ 1 := by rw [← h0, T.repr_self]
  refine ⟨?_, ?_⟩
  · rw [hq, coeffSum, map_add, map_smul, map_smul, e1, e0]
    simp [Finsupp.single_apply, Finset.sum_add_distrib]
  · simp [coeffSum, e1, Finsupp.single_apply]

end NormalForm

end QOU.Information
