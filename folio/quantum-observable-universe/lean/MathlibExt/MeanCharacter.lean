import Mathlib.LinearAlgebra.Trace
import Mathlib.RepresentationTheory.Invariants
import Mathlib.LinearAlgebra.FreeModule.PID

/-!
# The mean of a character

Let `K` be a commutative ring, `G` a group and `π` a representation of `G` on a free module `W` of finite rank. Let `m` be a linear
functional on a module `S` of functions `G → K` that contains `1` and the matrix coefficients `g ↦ φ (π g w)`, with `m 1 = 1` and
`m` invariant under left translation of the coefficients.

* `mean_character`: averaging `π` gives a projection `P` of `W` onto the invariant vectors, with `φ (P w) = m (g ↦ φ (π g w))`, and
  the mean of the character is the trace of `P`. If `K` is a principal ideal domain, it is the rank of the invariants.
* `trace_pi`: the character of a direct sum is the sum of the characters.

*Proof.* In a basis `b`, put `P w = ∑ m (g ↦ b_i* (π g w)) b_i`. By linearity `φ (P w) = m (g ↦ φ (π g w))`. The invariance of `m`
gives `π h (P w) = P w`, and `m 1 = 1` gives `P w = w` for an invariant `w`. The trace of `P` is `∑ m (g ↦ b_i* (π g b_i))`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.MeanCharacter

variable {K G W : Type*} [CommRing K] [Group G] [AddCommGroup W] [Module K W]

/-- The matrix coefficient `g ↦ φ (π g w)`. -/
def coef (π : Representation K G W) (φ : Module.Dual K W) (w : W) : G → K := fun g => φ (π g w)

/-- The character of `π`. -/
noncomputable def char (π : Representation K G W) : G → K := fun g => LinearMap.trace K W (π g)

theorem char_eq_sum {ι : Type*} [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K W) (π : Representation K G W) :
    char π = ∑ i, coef π (b.coord i) (b i) := by
  funext g
  rw [char, LinearMap.trace_eq_matrix_trace K b, Finset.sum_apply]
  exact Finset.sum_congr rfl fun i _ => LinearMap.toMatrix_apply ..

/-- **The mean of a character** is the trace of a projection onto the invariants. -/
theorem mean_character [Module.Free K W] [Module.Finite K W] (π : Representation K G W) (S : Submodule K (G → K)) (m : S →ₗ[K] K)
    (one : (1 : G → K) ∈ S) (m_one : m ⟨1, one⟩ = 1) (hS : ∀ φ w, coef π φ w ∈ S)
    (inv : ∀ h φ w (H : (fun g => coef π φ w (h * g)) ∈ S), m ⟨_, H⟩ = m ⟨_, hS φ w⟩) :
    ∃ (P : W →ₗ[K] W) (hc : char π ∈ S), LinearMap.IsProj π.invariants P ∧ (∀ φ w, φ (P w) = m ⟨_, hS φ w⟩) ∧
      m ⟨_, hc⟩ = LinearMap.trace K W P ∧
      (IsDomain K → IsPrincipalIdealRing K → m ⟨_, hc⟩ = Module.finrank K π.invariants) := by
  have b := Module.Free.chooseBasis K W
  let c (φ : Module.Dual K W) (w : W) : S := ⟨_, hS φ w⟩
  let P : W →ₗ[K] W :=
    { toFun := fun w => ∑ i, m (c (b.coord i) w) • b i
      map_add' := fun x y => by
        have : ∀ i, c (b.coord i) (x + y) = c (b.coord i) x + c (b.coord i) y := fun i =>
          Subtype.ext (funext fun g => by simp [c, coef])
        simp only [this, map_add, add_smul, Finset.sum_add_distrib]
      map_smul' := fun r x => by
        have : ∀ i, c (b.coord i) (r • x) = r • c (b.coord i) x := fun i => Subtype.ext (funext fun g => by simp [c, coef])
        simp only [this, map_smul, smul_eq_mul, mul_smul, Finset.smul_sum, RingHom.id_apply] }
  have hP : ∀ φ w, φ (P w) = m (c φ w) := fun φ w => by
    have : c φ w = ∑ i, φ (b i) • c (b.coord i) w := Subtype.ext (funext fun g => by
      have := congrArg φ (b.sum_repr (π g w))
      rw [map_sum] at this
      simp only [c, coef, Submodule.coe_sum, Finset.sum_apply, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul, Module.Basis.coord_apply]
      rw [← this]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm])
    rw [this, map_sum]
    change φ (∑ i, m (c (b.coord i) w) • b i) = _
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
  have proj : LinearMap.IsProj π.invariants P := by
    refine ⟨fun w h => b.ext_elem fun i => ?_, fun w hw => b.ext_elem fun i => ?_⟩
    · have H : (fun g => coef π (b.coord i) w (h * g)) = coef π (b.coord i ∘ₗ π h) w := by
        funext g; simp [coef, map_mul]
      have h2 := inv h (b.coord i) w (H ▸ hS _ _)
      calc b.repr (π h (P w)) i = (b.coord i ∘ₗ π h) (P w) := rfl
        _ = m (c (b.coord i ∘ₗ π h) w) := hP _ _
        _ = m (c (b.coord i) w) := by rw [← h2]; exact congrArg m (Subtype.ext H.symm)
        _ = _ := (hP _ _).symm
    · have : c (b.coord i) w = b.coord i w • ⟨1, one⟩ := Subtype.ext (funext fun g => by
        simp [c, coef, hw g])
      calc b.repr (P w) i = b.coord i (P w) := rfl
        _ = _ := by rw [hP, this, map_smul, m_one, smul_eq_mul, mul_one]; rfl
  have hc : char π ∈ S := by
    rw [char_eq_sum b]; exact S.sum_mem fun i _ => hS _ _
  have tr : m ⟨_, hc⟩ = LinearMap.trace K W P := by
    rw [LinearMap.trace_eq_matrix_trace K b]
    have : (⟨_, hc⟩ : S) = ∑ i, c (b.coord i) (b i) := Subtype.ext (by
      rw [Submodule.coe_sum]; exact char_eq_sum b π)
    rw [this, map_sum]
    exact Finset.sum_congr rfl fun i _ => (hP _ _).symm.trans (LinearMap.toMatrix_apply ..).symm
  refine ⟨P, hc, proj, hP, tr, fun _ _ => ?_⟩
  rw [tr, proj.trace]

/-- The trace of a diagonal family of endomorphisms is the sum of the traces. -/
theorem trace_pi {ι : Type*} [Fintype ι] [DecidableEq ι] {M : ι → Type*} [∀ k, AddCommGroup (M k)] [∀ k, Module K (M k)]
    [∀ k, Module.Free K (M k)] [∀ k, Module.Finite K (M k)] (f : ∀ k, M k →ₗ[K] M k) :
    LinearMap.trace K (∀ k, M k) (LinearMap.pi fun k => f k ∘ₗ LinearMap.proj k) = ∑ k, LinearMap.trace K (M k) (f k) := by
  let b := fun k => Module.Free.chooseBasis K (M k)
  rw [LinearMap.trace_eq_matrix_trace K (Pi.basis b)]
  refine (Fintype.sum_sigma _).trans (Finset.sum_congr rfl fun k _ => ?_)
  rw [LinearMap.trace_eq_matrix_trace K (b k)]
  refine Finset.sum_congr rfl fun i _ => ?_
  refine (LinearMap.toMatrix_apply ..).trans (Eq.trans ?_ (LinearMap.toMatrix_apply ..).symm)
  simp [Pi.basis_apply, Pi.basis_repr]

/-- A representation in which only the zero subspace and the whole space are stable, and which is not trivial, has no invariants. -/
theorem invariants_eq_bot (π : Representation K G W)
    (h : ∀ p : Submodule K W, (∀ g, ∀ v ∈ p, π g v ∈ p) → p = ⊥ ∨ p = ⊤)
    (hne : ∃ g w, π g w ≠ w) : π.invariants = ⊥ := by
  refine (h _ fun g v hv => by rw [hv g]; exact hv).resolve_right fun ht => ?_
  obtain ⟨g, w, hw⟩ := hne
  exact hw ((ht ▸ Submodule.mem_top : w ∈ π.invariants) g)

end MathlibExt.MeanCharacter
