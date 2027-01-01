import CompactQuantumMetrics.OqSU2PeterWeylStar

/-!
# QOU.Core.ThermalReflectionPositivity: Osterwalder–Schrader positivity on the thermal circle

`conj:os-reflection-positivity-from-reeb` asks for positivity of `⟨θ(φ), φ⟩` on the half of the Reeb
thermal circle.  This file states it on the objects and decides it for `A = O_q(SU(2))` with the Haar
state `h`.  No fraction, no measured value: the scalars are an ordered commutative ring in which `q`
and every `q^n − 1`, `n > 0`, are units.

**The objects.**  An *insertion* is a pair `(u, a)`: the observable `a` at the point `u` of the Reeb
flow `φ`.  The correlation function of a word `(u₁, a₁) … (u_k, a_k)` is
`h(φ_{u₁}(a₁) ⋯ φ_{u_k}(a_k))`.  The reflection sends `(u, a)` to `(u⁻¹, a*)` and reverses the order of
the word.  *Reflection positivity* (`ReflectionPositive`) is the inequality
`∑ h(Θ(l) l') ≥ 0`, summed over `l, l'` in `F`, for every finite sum `F` of words in the half circle.

**Results.**

1. `reflectionPositive_iff`: for any algebra with a flow and an order-reversing reflection that
   inverts it, reflection positivity holds if and only if `h(x* x) ≥ 0` for every `x`.  The reason is
   that `Θ(F)` evaluates to the star of the value of `F`, and the word `(u, φ_{u⁻¹}(x))` has value `x`.
2. `reflectionPositive_haar`: it holds for `O_q(SU(2))`, and `reflectionForm_haar_eq_zero_iff` gives
   the equality case: the form vanishes exactly when `F` has value `0`.
3. `haar_two_point_nonneg`: `h(x* φ_{v²}(x)) ≥ 0`, so two-point functions at every square separation
   are nonnegative; `haar_two_point_thermal` is the full turn `σ_q = φ_{q⁻²}`.

**Why the reflection must reverse products.**  The conjecture takes `θ` to be the half turn
`Z ↦ −Z` of the Reeb circle.  That is a rotation, and with it the statement fails:

4. `haar_rotation_form_alpha`: `h(φ_v(α) α) = 0` for every `v`, although `α ≠ 0` has positive Reeb
   weight, so the claimed equality case is false for each rotation `θ = φ_v`.
5. `counit_rotation_form_alpha`: with the pairing `ε(a S(b))` and `θ = S ∘ φ_{−1}` of the sketched
   argument, the value at `φ = α` is `−1`.
-/

set_option autoImplicit false

namespace QOU.Core.ThermalReflectionPositivity

section General

variable {G A R : Type*} [CommGroup G] [Ring A]

/-- A flow of an algebra together with an additive reflection that reverses products and inverts the
flow. -/
structure ReflectedFlow (G A : Type*) [CommGroup G] [Ring A] where
  /-- the flow `φ_u` -/
  flow : G → A →+* A
  flow_one : ∀ a, flow 1 a = a
  flow_mul : ∀ u v a, flow (u * v) a = flow u (flow v a)
  /-- the reflection `a ↦ a*` of the observables -/
  refl : A →+ A
  refl_one : refl 1 = 1
  refl_mul : ∀ a b, refl (a * b) = refl b * refl a
  refl_flow : ∀ u a, refl (flow u a) = flow u⁻¹ (refl a)

namespace ReflectedFlow

variable (Φ : ReflectedFlow G A)

/-- The value `φ_{u₁}(a₁) ⋯ φ_{u_k}(a_k)` of a word of insertions. -/
def word (l : List (G × A)) : A := (l.map fun p => Φ.flow p.1 p.2).prod

/-- The reflection of a word: `(u, a) ↦ (u⁻¹, a*)`, in reverse order. -/
def theta (l : List (G × A)) : List (G × A) := (l.map fun p => (p.1⁻¹, Φ.refl p.2)).reverse

/-- The value of a finite sum of words. -/
def value (F : List (List (G × A))) : A := (F.map Φ.word).sum

theorem word_append (l l' : List (G × A)) : Φ.word (l ++ l') = Φ.word l * Φ.word l' := by
  simp [word]

/-- The reflected word evaluates to the star of the word. -/
theorem word_theta (l : List (G × A)) : Φ.word (Φ.theta l) = Φ.refl (Φ.word l) := by
  induction l with
  | nil => simp [theta, word, Φ.refl_one]
  | cons p l ih =>
    have h1 : Φ.theta (p :: l) = Φ.theta l ++ [(p.1⁻¹, Φ.refl p.2)] := by simp [theta]
    have h2 : Φ.word (p :: l) = Φ.flow p.1 p.2 * Φ.word l := by simp [word]
    rw [h1, word_append, ih, h2, Φ.refl_mul, Φ.refl_flow]
    simp [word]

/-- The reflection of words is an involution when `a ↦ a*` is. -/
theorem theta_theta (h2 : ∀ a, Φ.refl (Φ.refl a) = a) (l : List (G × A)) :
    Φ.theta (Φ.theta l) = l := by
  simp [theta, List.map_reverse, Function.comp_def, h2]

variable [CommRing R] (h : A →+ R)

/-- The Osterwalder–Schrader form `⟨Θ(F), F'⟩ = ∑ h(Θ(l) l')`, a sum of correlation functions. -/
def form (F F' : List (List (G × A))) : R :=
  (F.map fun l => (F'.map fun l' => h (Φ.word (Φ.theta l ++ l'))).sum).sum

theorem form_eq (F F' : List (List (G × A))) :
    Φ.form h F F' = h (Φ.refl (Φ.value F) * Φ.value F') := by
  have inner : ∀ l : List (G × A), (F'.map fun l' => h (Φ.word (Φ.theta l ++ l'))).sum =
      h (Φ.refl (Φ.word l) * Φ.value F') := by
    intro l
    induction F' with
    | nil => simp [value]
    | cons l' F' ih =>
      rw [List.map_cons, List.sum_cons, ih, word_append, word_theta, ← map_add, ← mul_add]
      simp [value]
  unfold form
  simp only [inner]
  induction F with
  | nil => simp [value]
  | cons l F ih =>
    rw [List.map_cons, List.sum_cons, ih, ← map_add, ← add_mul, ← map_add]
    simp [value]

/-- **Reflection positivity** of the functional `h` on the words allowed by `Half`. -/
def ReflectionPositive [LinearOrder R] (Half : List (G × A) → Prop) : Prop :=
  ∀ F : List (List (G × A)), (∀ l ∈ F, Half l) → 0 ≤ Φ.form h F F

/-- **Reflection positivity is positivity of `h` on squares.**  It is enough that the half circle has
one point `u` at which every observable may be inserted. -/
theorem reflectionPositive_iff [LinearOrder R] {Half : List (G × A) → Prop} (u : G)
    (hu : ∀ a, Half [(u, a)]) :
    Φ.ReflectionPositive h Half ↔ ∀ x, 0 ≤ h (Φ.refl x * x) := by
  constructor
  · intro H x
    have hx : Φ.value [[(u, Φ.flow u⁻¹ x)]] = x := by
      simp [value, word, ← Φ.flow_mul, Φ.flow_one]
    have h0 := H [[(u, Φ.flow u⁻¹ x)]] (by simpa using hu _)
    rwa [form_eq, hx] at h0
  · intro H F _
    rw [form_eq]
    exact H _

end ReflectedFlow

end General

section SU2

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The Reeb flow `φ_u : α ↦ uα, β ↦ β, γ ↦ γ, δ ↦ u⁻¹δ` of `O_q(SU(2))` with the star of
`SU_q(2)`. -/
noncomputable def reebFlow : ReflectedFlow Kˣ (OqSU2 K q) where
  flow u := (torusScaleAlgHom q u 1 : OqSU2 K q →ₐ[K] OqSU2 K q).toRingHom
  flow_one a := by
    have h : torusScaleAlgHom (R := K) q 1 1 = AlgHom.id K (OqSU2 K q) := by
      apply algHom_ext <;> simp [torusScaleAlgHom]
    exact congrArg (fun f : OqSU2 K q →ₐ[K] OqSU2 K q => f a) h
  flow_mul u v a := by
    have h := AlgHom.congr_fun (torusScaleAlgHom_comp (R := K) q u 1 v 1) a
    rw [mul_one, mul_comm v u] at h
    exact h.symm
  refl := (compactStar q).toAddMonoidHom
  refl_one := compactStar_one q
  refl_mul := compactStar_mul q
  refl_flow u a := by
    have h := compactStar_torusScale q u 1 a
    rw [inv_one] at h
    exact h

@[simp] theorem reebFlow_flow (u : Kˣ) (a : OqSU2 K q) :
    (reebFlow q).flow u a = torusScaleAlgHom q u 1 a := rfl

@[simp] theorem reebFlow_refl (a : OqSU2 K q) : (reebFlow q).refl a = compactStar q a := rfl

theorem reebFlow_theta_theta (l : List (Kˣ × OqSU2 K q)) :
    (reebFlow q).theta ((reebFlow q).theta l) = l :=
  (reebFlow q).theta_theta (compactStar_involutive q) l

/-- The Haar state as an additive map. -/
noncomputable def haarAdd : OqSU2 K q →+ K := (haarState q).toAddMonoidHom

@[simp] theorem haarAdd_apply (a : OqSU2 K q) : haarAdd q a = haarState q a := rfl

section Order

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- The words in the half circle, for `q > 1`: insertions at points `q⁻¹ ≤ u ≤ 1`, that is half of
the thermal period `q⁻² ≤ u ≤ 1`, in decreasing order of `u`. -/
def HalfCircle (l : List (Kˣ × OqSU2 K q)) : Prop :=
  (∀ p ∈ l, (0 : K) < p.1 ∧ 1 ≤ (q : K) * p.1 ∧ (p.1 : K) ≤ 1) ∧
    l.Pairwise fun p p' => (p'.1 : K) ≤ p.1

theorem halfCircle_one (hq1 : 1 < (q : K)) (a : OqSU2 K q) : HalfCircle q [(1, a)] := by
  refine ⟨fun p hp => ?_, List.pairwise_singleton _ _⟩
  rw [List.mem_singleton.1 hp]
  simp [hq1.le]

variable (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))

include hq

theorem haarState_star_mul_self_nonneg' (x : OqSU2 K q) :
    0 ≤ haarState q (compactStar q x * x) := by
  rcases eq_or_ne x 0 with rfl | hx
  · simp
  · exact (haarState_star_mul_self_pos q hq hx).le

/-- **Reflection positivity on the thermal circle** for `O_q(SU(2))` and its Haar state. -/
theorem reflectionPositive_haar :
    (reebFlow q).ReflectionPositive (haarAdd q) (HalfCircle q) := by
  intro F _
  rw [ReflectedFlow.form_eq]
  exact haarState_star_mul_self_nonneg' q hq _

/-- **The equality case**: the form vanishes exactly on the observables of value `0`. -/
theorem reflectionForm_haar_eq_zero_iff (F : List (List (Kˣ × OqSU2 K q))) :
    (reebFlow q).form (haarAdd q) F F = 0 ↔ (reebFlow q).value F = 0 := by
  rw [ReflectedFlow.form_eq]
  constructor
  · intro h
    by_contra hx
    exact (haarState_star_mul_self_pos q hq hx).ne' h
  · intro h
    rw [h, mul_zero, map_zero]

/-- **Two-point functions at a square separation are nonnegative**: `h(x* φ_{v²}(x)) ≥ 0`, because
`h` is invariant under the flow and each factor can be moved half way. -/
theorem haar_two_point_nonneg (v : Kˣ) (x : OqSU2 K q) :
    0 ≤ haarState q (compactStar q x * torusScaleAlgHom q (v ^ 2) 1 x) := by
  have h1 := haarState_star_mul_self_nonneg' q hq (torusScaleAlgHom q v 1 x)
  rw [← haarState_torus q v 1, map_mul, compactStar_torusScale] at h1
  have h2 := (reebFlow q).flow_mul v v⁻¹ (compactStar q x)
  have h3 := (reebFlow q).flow_mul v v x
  rw [mul_inv_cancel, (reebFlow q).flow_one] at h2
  simp only [reebFlow_flow] at h2 h3
  rw [inv_one, ← h2, ← h3, ← sq] at h1
  exact h1

/-- **The full turn**: `h(x* σ_q(x)) ≥ 0` for the thermal step `σ_q = φ_{q⁻²}`. -/
theorem haar_two_point_thermal (x : OqSU2 K q) :
    0 ≤ haarState q (compactStar q x * modularAut q x) :=
  haar_two_point_nonneg q hq q⁻¹ x

end Order

/-! ## The half turn `Z ↦ −Z` is not a reflection -/

/-- `α` is not zero. -/
theorem alpha_ne_zero [Nontrivial K] : α (R := K) q ≠ 0 := by
  intro h
  have h1 := congrArg (counit q) h
  simp at h1

/-- **For every rotation `θ = φ_v` the form `h(θ(φ) φ)` vanishes at `φ = α`**, an observable of Reeb
weight `1`. -/
theorem haar_rotation_form_alpha (hq4 : IsUnit ((q : K) ^ 2 - 1)) (v : Kˣ) :
    haarState q (torusScaleAlgHom q v 1 (α q) * α q) = 0 := by
  have ha : ∀ u : Kˣ, torusScaleAlgHom q u 1 (α (R := K) q) = (u : K) • α q := fun u => by
    simp [torusScaleAlgHom]
  have h1 := haarState_torus q q 1 (α (R := K) q * α q)
  rw [map_mul, ha, smul_mul_smul_comm, map_smul, smul_eq_mul] at h1
  have h2 : ((q : K) ^ 2 - 1) * haarState q (α (R := K) q * α q) = 0 := by
    linear_combination h1
  rw [ha, smul_mul_assoc, map_smul, (hq4.mul_right_eq_zero).1 h2, smul_zero]

/-- **The sketched argument of the conjecture has value `−1` at `φ = α`**: the pairing is
`ε(a S(b))` and `θ = S ∘ φ_{−1}`. -/
theorem counit_rotation_form_alpha :
    counit q (antipode q (torusScaleAlgHom q (-1) 1 (α (R := K) q)) * antipode q (α q)) = -1 := by
  have ha : torusScaleAlgHom q (-1) 1 (α (R := K) q) = (-1 : K) • α q := by
    simp [torusScaleAlgHom]
  rw [ha, map_smul, map_mul, map_smul]
  simp

section Statement

variable [LinearOrder K] [IsStrictOrderedRing K]

/-- **`prop:thermal-reflection-positivity-haar`.** The Haar state is reflection positive on the half circle, the form
vanishes exactly on the lists of value `0`, and no rotation can replace the reflection. -/
theorem reflection_positivity_haar (hq1 : 1 < (q : K)) (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) :
    (reebFlow q).ReflectionPositive (haarAdd q) (HalfCircle q) ∧
    (∀ F : List (List (Kˣ × OqSU2 K q)),
      (reebFlow q).form (haarAdd q) F F = 0 ↔ (reebFlow q).value F = 0) ∧
    (∀ a : OqSU2 K q, HalfCircle q [(1, a)]) ∧
    α (R := K) q ≠ 0 ∧ ∀ v : Kˣ, haarState q (torusScaleAlgHom q v 1 (α q) * α q) = 0 :=
  ⟨reflectionPositive_haar q hq, reflectionForm_haar_eq_zero_iff q hq, halfCircle_one q hq1,
    alpha_ne_zero q, haar_rotation_form_alpha q (hq 2 two_pos)⟩

end Statement

end SU2

end QOU.Core.ThermalReflectionPositivity
