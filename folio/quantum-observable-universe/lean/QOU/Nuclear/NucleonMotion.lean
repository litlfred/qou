import Mathlib.LinearAlgebra.TensorProduct.Tower
import Mathlib.Algebra.Algebra.Pi
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Can the Dirac operator of the frame coaction move a nucleon between sites?

Ring-first: `R` is a commutative ring.

* **Sites as a separate label.** The operator on `A ⊗ X` built from the coaction of `X` commutes
  with every map of `X` that respects the coaction (`T_natural`). When `X = Y ⊗ (L → R)` and the
  coaction ignores the label `L`, every matrix on the label is such a map, so the operator is the
  same on every site and links no two (`T_no_hop`).
* **Sites as points of the aether.** A point is an algebra map from `O_q(SL₂)` to a commutative
  domain. It kills `b` and `c` (`points_on_torus`). An operator with `P 1 = 0` and
  `P (1 + k b c) = r (1 + k b c)`, `r ≠ 0`, induces no operator on the functions on any non-empty
  set of points (`no_descent`).
* **The added statement that gives the Laplacian.** An operator on functions on the sites that
  links only touching sites, with the same weight on each contact, and does not act on the constant
  wave, is `t` times the graph Laplacian (`eq_smul_laplacian`); every `t`, zero included, is allowed
  (`laplacian_links`, `laplacian_const`).
-/

set_option autoImplicit false

namespace QOU.Nuclear.NucleonMotion

open TensorProduct

section Label

variable {R A X Y : Type*} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup X] [Module R X]
  [AddCommGroup Y] [Module R Y]

/-- `a ⊗ b ⊗ x ↦ a u(b) ⊗ x`. -/
noncomputable def act (X : Type*) [AddCommGroup X] [Module R X] (u : A →ₗ[R] A) :
    A ⊗[R] (A ⊗[R] X) →ₗ[R] A ⊗[R] X :=
  (LinearMap.mul' R A ∘ₗ u.lTensor A).rTensor X ∘ₗ (TensorProduct.assoc R A A X).symm.toLinearMap

/-- `a ⊗ x ↦ a u(x₋₁) ⊗ x₀`: the operator on `A ⊗ X` built from the coaction `ρ` of `X` and a linear
map `u` of the aether. -/
noncomputable def T (ρ : X →ₗ[R] A ⊗[R] X) (u : A →ₗ[R] A) : A ⊗[R] X →ₗ[R] A ⊗[R] X :=
  act X u ∘ₗ ρ.lTensor A

theorem act_natural (u : A →ₗ[R] A) (f : X →ₗ[R] Y) :
    act Y u ∘ₗ (f.lTensor A).lTensor A = f.lTensor A ∘ₗ act X u := by
  apply TensorProduct.ext'
  intro a s
  refine TensorProduct.induction_on s (by simp) (fun b x => by simp [act]) (fun s t hs ht => by
    rw [tmul_add, map_add, map_add, hs, ht])

/-- **`T` commutes with every map that respects the coactions.** -/
theorem T_natural {ρ : X →ₗ[R] A ⊗[R] X} {ρ' : Y →ₗ[R] A ⊗[R] Y} (u : A →ₗ[R] A) (f : X →ₗ[R] Y)
    (hf : ρ' ∘ₗ f = f.lTensor A ∘ₗ ρ) : T ρ' u ∘ₗ f.lTensor A = f.lTensor A ∘ₗ T ρ u := by
  rw [T, T, LinearMap.comp_assoc, ← LinearMap.lTensor_comp, hf, LinearMap.lTensor_comp,
    ← LinearMap.comp_assoc, act_natural, LinearMap.comp_assoc]

/-- An operator `L ⊗ 1` on the aether factor also commutes with every map of `X`. -/
theorem rTensor_natural (L : A →ₗ[R] A) (f : X →ₗ[R] Y) :
    L.rTensor Y ∘ₗ f.lTensor A = f.lTensor A ∘ₗ L.rTensor X := by
  rw [LinearMap.rTensor_comp_lTensor, LinearMap.lTensor_comp_rTensor]

/-- **No hopping between labels, for the operator seen in the frame of the particle.** `D` is
`T S ∘ (L ⊗ 1) ∘ T 1`, with `S` any linear map of `A`; for the antipode and `L` a left translation it
is one entry of the Dirac matrix. If `p` and `p'` respect the coaction and `p' p = 0`, then `D` has no
matrix element from `p` to `p'`. -/
theorem T_no_hop (ρ : X →ₗ[R] A ⊗[R] X) (S L : A →ₗ[R] A) {p p' : X →ₗ[R] X}
    (hp : ρ ∘ₗ p = p.lTensor A ∘ₗ ρ) (h0 : p' ∘ₗ p = 0) :
    p'.lTensor A ∘ₗ (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A = 0 := by
  have h : (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A
      = p.lTensor A ∘ₗ (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) := by
    calc (T ρ S ∘ₗ L.rTensor X ∘ₗ T ρ .id) ∘ₗ p.lTensor A
        = T ρ S ∘ₗ L.rTensor X ∘ₗ (T ρ .id ∘ₗ p.lTensor A) := rfl
      _ = T ρ S ∘ₗ (L.rTensor X ∘ₗ p.lTensor A) ∘ₗ T ρ .id := by rw [T_natural _ p hp]; rfl
      _ = (T ρ S ∘ₗ p.lTensor A) ∘ₗ L.rTensor X ∘ₗ T ρ .id := by rw [rTensor_natural]; rfl
      _ = _ := by rw [T_natural _ p hp]; rfl
  rw [h, ← LinearMap.comp_assoc, ← LinearMap.lTensor_comp, h0, LinearMap.lTensor_zero,
    LinearMap.zero_comp]

/-- The coaction of `Y` on `Y ⊗ M`, ignoring the label space `M`. -/
noncomputable def labelled (M : Type*) [AddCommGroup M] [Module R M] (ρ : Y →ₗ[R] A ⊗[R] Y) :
    Y ⊗[R] M →ₗ[R] A ⊗[R] (Y ⊗[R] M) :=
  (TensorProduct.assoc R A Y M).toLinearMap ∘ₗ ρ.rTensor M

/-- **Every linear map of the label space respects the coaction**, the projections onto sites and
all hops included. With `T_natural` the operator commutes with all of them. -/
theorem labelled_natural {M : Type*} [AddCommGroup M] [Module R M] (ρ : Y →ₗ[R] A ⊗[R] Y)
    (g : M →ₗ[R] M) :
    labelled M ρ ∘ₗ g.lTensor Y = (g.lTensor Y).lTensor A ∘ₗ labelled M ρ := by
  apply TensorProduct.ext'
  intro y m
  simp only [labelled, LinearMap.comp_apply, LinearMap.lTensor_tmul, LinearMap.rTensor_tmul,
    LinearEquiv.coe_coe]
  refine TensorProduct.induction_on (ρ y) (by simp) (fun b x => by simp) (fun s t hs ht => by
    simp only [add_tmul, map_add, hs, ht])

end Label

section Points

/-- **The points of the aether lie on a torus of rank one.** In a commutative domain with
`q² ≠ 1`, the relations of `O_q(SL₂)` force `b = c = 0` and `a d = 1`. -/
theorem points_on_torus {K : Type*} [CommRing K] [IsDomain K] {q qi a b c d : K} (hq : q * qi = 1)
    (hq2 : q ^ 2 ≠ 1) (hab : a * b = q * (b * a)) (hac : a * c = q * (c * a))
    (hda : a * d - d * a = (q - qi) * (b * c)) (hdet : a * d - q * (b * c) = 1) :
    b = 0 ∧ c = 0 ∧ a * d = 1 := by
  have h1 : (q - qi) * (b * c) = 0 := by rw [← hda]; ring
  have h2 : q - qi ≠ 0 := fun h => hq2 (by linear_combination q * h + hq)
  have hbc : b * c = 0 := (mul_eq_zero.mp h1).resolve_left h2
  have had : a * d = 1 := by linear_combination hdet + q * hbc
  have ha : a ≠ 0 := by rintro rfl; simp at had
  have hq1 : q - 1 ≠ 0 := fun h => hq2 (by linear_combination (q + 1) * h)
  have hb : (q - 1) * (a * b) = 0 := by linear_combination -hab
  have hc : (q - 1) * (a * c) = 0 := by linear_combination -hac
  exact ⟨((mul_eq_zero.mp hb).resolve_left hq1 |> mul_eq_zero.mp).resolve_left ha,
    ((mul_eq_zero.mp hc).resolve_left hq1 |> mul_eq_zero.mp).resolve_left ha, had⟩

/-- **The main term does not act on any set of points.** `π` evaluates an element of the aether at the
points `L`. If `P 1 = 0`, `P y = r y`, `y` has the value `1` at every point, and `r ≠ 0`, no operator
`H` on the functions on a non-empty `L` satisfies `π (P a) = H (π a)`. -/
theorem no_descent {K A L : Type*} [CommRing K] [Ring A] [Algebra K A] [Nonempty L]
    (π : A →ₐ[K] (L → K)) (P : A →ₗ[K] A) {y : A} {r : K} (h1 : P 1 = 0) (hy : P y = r • y)
    (hπ : π y = 1) (hr : r ≠ 0) (H : (L → K) → (L → K)) : ¬ ∀ a, π (P a) = H (π a) := by
  intro h
  have e1 := h 1
  have e2 := h y
  rw [h1, map_zero, map_one] at e1
  rw [hy, map_smul, hπ, ← e1] at e2
  obtain ⟨x⟩ := ‹Nonempty L›
  exact hr (by simpa using congrFun e2 x)

/-- On the aether, `y = 1 + k b c` has the value `1` at every point. -/
theorem value_at_points {K A L : Type*} [CommRing K] [IsDomain K] [Ring A] [Algebra K A]
    (π : A →ₐ[K] (L → K)) {q qi k : K} {a b c d : A} (hq : q * qi = 1) (hq2 : q ^ 2 ≠ 1)
    (hab : a * b = q • (b * a)) (hac : a * c = q • (c * a))
    (hda : a * d - d * a = (q - qi) • (b * c)) (hdet : a * d - q • (b * c) = 1) :
    π (1 + k • (b * c)) = 1 := by
  funext x
  have e (s t : A) (h : s = t) : π s x = π t x := by rw [h]
  have := points_on_torus (a := π a x) (b := π b x) (c := π c x) (d := π d x) hq hq2
    (by simpa using e _ _ hab) (by simpa using e _ _ hac) (by simpa using e _ _ hda)
    (by simpa using e _ _ hdet)
  simp [this.1]

/-- The value of the main term on spin one, `q³ + q⁻³ - q - q⁻¹`, factors, so it is not zero when
`q⁴ ≠ 1`. -/
theorem spin_one_value {K : Type*} [CommRing K] {q qi : K} (hq : q * qi = 1) :
    q ^ 3 * (q ^ 3 + qi ^ 3 - q - qi) = (q ^ 4 - 1) * (q ^ 2 - 1) := by
  linear_combination ((q * qi) ^ 2 + q * qi + 1 - q ^ 2) * hq

end Points

section Laplacian

variable {R V : Type*} [CommRing R] [Fintype V] [DecidableEq V]

/-- The operator on functions with kernel `H`. -/
def apply (H : V → V → R) (ψ : V → R) (x : V) : R := ∑ y, H x y * ψ y

/-- `t` times the Laplacian of the contacts `E`: `t Σ_{y ~ x} (ψ x - ψ y)`. -/
def laplacian (E : V → V → Prop) [DecidableRel E] (t : R) (ψ : V → R) (x : V) : R :=
  t * ∑ y, if E x y then ψ x - ψ y else 0

/-- **The three added statements give the Laplacian**: only touching sites are linked, each contact
has the same weight `-t`, and the constant wave is not acted on. -/
theorem eq_smul_laplacian (E : V → V → Prop) [DecidableRel E] (H : V → V → R)
    (t : R) (h0 : ∀ x y, x ≠ y → ¬ E x y → H x y = 0) (h1 : ∀ x y, E x y → H x y = -t)
    (hc : apply H (fun _ => 1) = 0) (ψ : V → R) : apply H ψ = laplacian E t ψ := by
  funext x
  have hx : ∑ y, H x y = 0 := by simpa [apply] using congrFun hc x
  have key : ∑ y, H x y * ψ y = ∑ y, H x y * (ψ y - ψ x) := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hx, zero_mul, sub_zero]
  rw [apply, key, laplacian, Finset.mul_sum]
  refine Finset.sum_congr rfl fun y _ => ?_
  by_cases hxy : E x y
  · rw [if_pos hxy, h1 x y hxy]; ring
  · by_cases e : x = y
    · subst e; simp [hxy]
    · simp [hxy, h0 x y e hxy]

omit [DecidableEq V] in
/-- The Laplacian does not act on the constant wave, for every `t`. -/
theorem laplacian_const (E : V → V → Prop) [DecidableRel E] (t s : R) :
    laplacian E t (fun _ : V => s) = 0 := by
  funext x; simp [laplacian]

/-- `t` is free: on two touching sites different `t` give different operators, and `t = 0` is one of
them. -/
theorem laplacian_links (t t' : R)
    (h : laplacian (fun x y : Bool => x ≠ y) t = laplacian (fun x y : Bool => x ≠ y) t') : t = t' := by
  have := congrFun (congrFun h (fun b => if b then 1 else 0)) true
  simpa [laplacian] using this

end Laplacian

end QOU.Nuclear.NucleonMotion
