import MathlibExt.Sl2Modules
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# `Sym²(V₁) ≅ V₀ ⊕ V₂` for `sl₂`, over any commutative ring in which `6` is a unit

In spin labels, `V_j` is the module `V(2j)` of `MathlibExt.Sl2Modules`: `V₀ = V(0)`, the
adjoint `V₁ = V(2)` and `V₂ = V(4)`. This file decomposes `V(2) ⊗ V(2)` explicitly.

With `v_i` the basis of `V(2)` and `t_{ij} = v_i ⊗ v_j`, the map

    Φ : V(0) × V(2) × V(4) → V(2) ⊗ V(2)

sends the basis of `V(0)` to the invariant `c = 2 t₀₂ − t₁₁ + 2 t₂₀`, the basis of `V(2)` to
`b₀ = t₀₁ − t₁₀`, `b₁ = 2 t₀₂ − 2 t₂₀`, `b₂ = t₁₂ − t₂₁`, and the basis of `V(4)` to
`a_k = Σ_{i+j=k} t_{ij}`. Over any commutative ring:

* `phi_intertwines`: `Φ` is a map of `sl₂`-modules;
* `phi_comp_psi`, `psi_comp_phi`: an explicit integral `Ψ` has `Φ ∘ Ψ = 12 • id` and
  `Ψ ∘ Φ = 12 • id`;
* `comm_comp_Phi`: the swap `x ⊗ y ↦ y ⊗ x` acts as `+1` on the `V(0)` and `V(4)` summands and as
  `−1` on the `V(2)` summand.

When `6` is a unit (e.g. over `ℚ`, `ℝ`, `ℂ`), `Φ` is bijective (`tensor_V2_V2_decomposition`,
the Clebsch–Gordan rule `V₁ ⊗ V₁ ≅ V₀ ⊕ V₁ ⊕ V₂` with `V₀, V₂ ⊂ Sym²` and `V₁ ⊂ Λ²`), and the
symmetric tensors `Sym²(V₁) = {t | swap t = t}` are isomorphic, as an `sl₂`-module, to
`V₀ ⊕ V₂` (`sym2_adjoint_iso`). This is the plethysm of [fulton-harris1991, Lecture 11, §11.2].

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11, §11.2
-/

namespace Sl2Mod

open TensorProduct

variable (R : Type*) [CommRing R]

/-- The direct sum `V(0) × V(2) × V(4)`. -/
abbrev D := (Fin 1 → R) × (Fin 3 → R) × (Fin 5 → R)

/-- `V(2) ⊗ V(2)`. -/
abbrev T := (Fin 3 → R) ⊗[R] (Fin 3 → R)

/-- `t_{ij} = v_i ⊗ v_j`. -/
def t (i j : Fin 3) : T R := vb R 2 i ⊗ₜ vb R 2 j

/-- The inclusion of the `V(0)` summand. -/
def ι0 : (Fin 1 → R) →ₗ[R] D R := LinearMap.inl R _ _
/-- The inclusion of the `V(2)` summand. -/
def ι2 : (Fin 3 → R) →ₗ[R] D R := LinearMap.inr R _ _ ∘ₗ LinearMap.inl R _ _
/-- The inclusion of the `V(4)` summand. -/
def ι4 : (Fin 5 → R) →ₗ[R] D R := LinearMap.inr R _ _ ∘ₗ LinearMap.inr R _ _

/-- The `sl₂`-module `V(0) ⊕ V(2) ⊕ V(4)`. -/
def Dm : Rep R (D R) := (V 0).prod ((V 2).prod (V 4))

/-- The `sl₂`-module `V(2) ⊗ V(2)`. -/
noncomputable def Tm : Rep R (T R) := (V 2).tensor (V 2)

/-- The image of the basis of `V(0)`: the invariant symmetric tensor. -/
noncomputable def img0 (_ : Fin 1) : T R := (2 : R) • t R 0 2 - t R 1 1 + (2 : R) • t R 2 0

/-- The image of the basis of `V(2)`, indexed by `ℕ`. -/
noncomputable def img2N : ℕ → T R
  | 0 => t R 0 1 - t R 1 0
  | 1 => (2 : R) • t R 0 2 - (2 : R) • t R 2 0
  | _ => t R 1 2 - t R 2 1

/-- The image of the basis of `V(4)`, indexed by `ℕ`: `a_k = Σ_{i+j=k} t_{ij}`. -/
noncomputable def img4N : ℕ → T R
  | 0 => t R 0 0
  | 1 => t R 1 0 + t R 0 1
  | 2 => t R 2 0 + t R 1 1 + t R 0 2
  | 3 => t R 2 1 + t R 1 2
  | _ => t R 2 2

/-- The decomposition map `Φ : V(0) × V(2) × V(4) → V(2) ⊗ V(2)`. -/
noncomputable def Phi : D R →ₗ[R] T R :=
  LinearMap.coprod (Fintype.linearCombination R (img0 R))
    (LinearMap.coprod (Fintype.linearCombination R fun i : Fin 3 => img2N R i.val)
      (Fintype.linearCombination R fun i : Fin 5 => img4N R i.val))

/-- The integral inverse `12 • Φ⁻¹` on `t_{ij}`, indexed by `ℕ × ℕ`. -/
def psiN : ℕ → ℕ → D R
  | 0, 0 => (12 : R) • ι4 R (vb R 4 0)
  | 0, 1 => (6 : R) • ι4 R (vb R 4 1) + (6 : R) • ι2 R (vb R 2 0)
  | 1, 0 => (6 : R) • ι4 R (vb R 4 1) - (6 : R) • ι2 R (vb R 2 0)
  | 0, 2 => (2 : R) • ι4 R (vb R 4 2) + (2 : R) • ι0 R (vb R 0 0) + (3 : R) • ι2 R (vb R 2 1)
  | 1, 1 => (8 : R) • ι4 R (vb R 4 2) - (4 : R) • ι0 R (vb R 0 0)
  | 2, 0 => (2 : R) • ι4 R (vb R 4 2) + (2 : R) • ι0 R (vb R 0 0) - (3 : R) • ι2 R (vb R 2 1)
  | 1, 2 => (6 : R) • ι4 R (vb R 4 3) + (6 : R) • ι2 R (vb R 2 2)
  | 2, 1 => (6 : R) • ι4 R (vb R 4 3) - (6 : R) • ι2 R (vb R 2 2)
  | _, _ => (12 : R) • ι4 R (vb R 4 4)

/-- `Ψ : V(2) ⊗ V(2) → V(0) × V(2) × V(4)`, with `Ψ t_{ij} = psiN i j`. -/
noncomputable def Psi : T R →ₗ[R] D R :=
  ((Pi.basisFun R (Fin 3)).tensorProduct (Pi.basisFun R (Fin 3))).constr R
    fun p => psiN R p.1.val p.2.val

variable {R}

lemma basisFun_eq_vb (n : ℕ) (i : Fin (n + 1)) : Pi.basisFun R (Fin (n + 1)) i = vb R n i := by
  simp [vb]

@[simp] lemma phi_ι0 (i : Fin 1) : Phi R (ι0 R (vb R 0 i)) = img0 R i := by
  simp [Phi, ι0, vb, Fintype.linearCombination_apply_single]

@[simp] lemma phi_ι2 (i : Fin 3) : Phi R (ι2 R (vb R 2 i)) = img2N R i.val := by
  simp [Phi, ι2, vb, Fintype.linearCombination_apply_single]

@[simp] lemma phi_ι4 (i : Fin 5) : Phi R (ι4 R (vb R 4 i)) = img4N R i.val := by
  simp [Phi, ι4, vb, Fintype.linearCombination_apply_single]

@[simp] lemma psi_t (i j : Fin 3) : Psi R (t R i j) = psiN R i.val j.val := by
  have := ((Pi.basisFun R (Fin 3)).tensorProduct (Pi.basisFun R (Fin 3))).constr_basis R
    (fun p : Fin 3 × Fin 3 => psiN R p.1.val p.2.val) (i, j)
  simpa [Psi, Module.Basis.tensorProduct_apply, basisFun_eq_vb, t, vb] using this

section ActionOnSummands

variable {X : Type*} [AddCommGroup X] [Module R X]

lemma d_ext {F G : D R →ₗ[R] X}
    (h0 : ∀ i, F (ι0 R (vb R 0 i)) = G (ι0 R (vb R 0 i)))
    (h2 : ∀ i, F (ι2 R (vb R 2 i)) = G (ι2 R (vb R 2 i)))
    (h4 : ∀ i, F (ι4 R (vb R 4 i)) = G (ι4 R (vb R 4 i))) : F = G := by
  apply LinearMap.prod_ext
  · exact (Pi.basisFun R (Fin 1)).ext fun i => by simpa [basisFun_eq_vb, ι0, vb] using h0 i
  · apply LinearMap.prod_ext
    · exact (Pi.basisFun R (Fin 3)).ext fun i => by simpa [basisFun_eq_vb, ι2, vb] using h2 i
    · exact (Pi.basisFun R (Fin 5)).ext fun i => by simpa [basisFun_eq_vb, ι4, vb] using h4 i

@[simp] lemma dm_e_ι0 (x) : (Dm R).e (ι0 R x) = ι0 R (eV 0 x) := by
  simp [Dm, ι0]
@[simp] lemma dm_f_ι0 (x) : (Dm R).f (ι0 R x) = ι0 R (fV 0 x) := by
  simp [Dm, ι0]
@[simp] lemma dm_h_ι0 (x) : (Dm R).h (ι0 R x) = ι0 R (hV 0 x) := by
  simp [Dm, ι0]
@[simp] lemma dm_e_ι2 (x) : (Dm R).e (ι2 R x) = ι2 R (eV 2 x) := by
  simp [Dm, ι2]
@[simp] lemma dm_f_ι2 (x) : (Dm R).f (ι2 R x) = ι2 R (fV 2 x) := by
  simp [Dm, ι2]
@[simp] lemma dm_h_ι2 (x) : (Dm R).h (ι2 R x) = ι2 R (hV 2 x) := by
  simp [Dm, ι2]
@[simp] lemma dm_e_ι4 (x) : (Dm R).e (ι4 R x) = ι4 R (eV 4 x) := by
  simp [Dm, ι4]
@[simp] lemma dm_f_ι4 (x) : (Dm R).f (ι4 R x) = ι4 R (fV 4 x) := by
  simp [Dm, ι4]
@[simp] lemma dm_h_ι4 (x) : (Dm R).h (ι4 R x) = ι4 R (hV 4 x) := by
  simp [Dm, ι4]

end ActionOnSummands

/-- `Φ` is a map of `sl₂`-modules `V(0) ⊕ V(2) ⊕ V(4) → V(2) ⊗ V(2)`. -/
theorem phi_intertwines : Intertwines (Dm R) (Tm R) (Phi R) := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · apply d_ext <;> intro i <;> fin_cases i <;>
    simp [Tm, t, img0, img2N, img4N, ← smul_tmul', tmul_smul, neg_tmul, tmul_neg] <;> module

/-- `Φ ∘ Ψ = 12 • id`. -/
theorem phi_comp_psi : Phi R ∘ₗ Psi R = (12 : R) • LinearMap.id := by
  apply ((Pi.basisFun R (Fin 3)).tensorProduct (Pi.basisFun R (Fin 3))).ext
  rintro ⟨i, j⟩
  have hb : ((Pi.basisFun R (Fin 3)).tensorProduct (Pi.basisFun R (Fin 3))) (i, j) = t R i j := by
    simp [Module.Basis.tensorProduct_apply, t, vb]
  rw [hb]
  fin_cases i <;> fin_cases j <;>
  simp [psiN, img0, img2N, img4N] <;> module

/-- `Ψ ∘ Φ = 12 • id`. -/
theorem psi_comp_phi : Psi R ∘ₗ Phi R = (12 : R) • LinearMap.id := by
  apply d_ext <;> intro i <;> fin_cases i <;>
  simp [img0, img2N, img4N, psiN] <;> module

/-- The sign `(+1, −1, +1)` on `V(0) × V(2) × V(4)`. -/
def sgn : D R →ₗ[R] D R :=
  LinearMap.prodMap LinearMap.id (LinearMap.prodMap (-LinearMap.id) LinearMap.id)

@[simp] lemma sgn_ι0 (x) : sgn (ι0 R x) = ι0 R x := by simp [sgn, ι0]
@[simp] lemma sgn_ι2 (x) : sgn (ι2 R x) = -ι2 R x := by simp [sgn, ι2]
@[simp] lemma sgn_ι4 (x) : sgn (ι4 R x) = ι4 R x := by simp [sgn, ι4]

/-- The swap `x ⊗ y ↦ y ⊗ x` is `+1` on `V(0)` and `V(4)`, and `−1` on `V(2)`. -/
theorem comm_comp_Phi :
    (TensorProduct.comm R (Fin 3 → R) (Fin 3 → R)).toLinearMap ∘ₗ Phi R = Phi R ∘ₗ sgn := by
  apply d_ext <;> intro i <;> fin_cases i <;>
  simp [t, img0, img2N, img4N] <;> module

/-! ### Bijectivity when `6` is a unit -/

section Bijective

variable {X Y : Type*} [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y]

/-- Two maps whose composites both ways are multiplication by a unit `c` are bijective. -/
theorem bijective_of_comp_eq_smul (F : X →ₗ[R] Y) (G : Y →ₗ[R] X) {c : R} (hc : IsUnit c)
    (hFG : F ∘ₗ G = c • LinearMap.id) (hGF : G ∘ₗ F = c • LinearMap.id) :
    Function.Bijective F := by
  have hGF' : ∀ x, G (F x) = c • x := fun x => by
    simpa using congrArg (fun L : X →ₗ[R] X => L x) hGF
  have hFG' : ∀ y, F (G y) = c • y := fun y => by
    simpa using congrArg (fun L : Y →ₗ[R] Y => L y) hFG
  refine ⟨fun x y hxy => ?_, fun y => ⟨G ((↑hc.unit⁻¹ : R) • y), ?_⟩⟩
  · have := congrArg G hxy
    rw [hGF', hGF'] at this
    exact (hc.smul_left_cancel).mp this
  · rw [map_smul, map_smul, hFG', smul_smul, IsUnit.val_inv_mul, one_smul]

end Bijective

lemma isUnit_two_of_six {h6 : IsUnit (6 : R)} : IsUnit (2 : R) :=
  isUnit_of_mul_isUnit_left (x := (2 : R)) (y := 3) (by norm_num; exact h6)

lemma isUnit_twelve_of_six (h6 : IsUnit (6 : R)) : IsUnit (12 : R) := by
  have : (12 : R) = 2 * 6 := by norm_num
  rw [this]; exact (isUnit_two_of_six (h6 := h6)).mul h6

/-- **Clebsch–Gordan for `V₁ ⊗ V₁`.** When `6` is a unit, `Φ : V₀ ⊕ V₁ ⊕ V₂ → V₁ ⊗ V₁` is a
bijective map of `sl₂`-modules, and the swap acts as `+1` on `V₀` and `V₂` (the symmetric
square) and as `−1` on `V₁` (the alternating square). -/
theorem tensor_V2_V2_decomposition (h6 : IsUnit (6 : R)) :
    Function.Bijective (Phi R) ∧ Intertwines (Dm R) (Tm R) (Phi R) ∧
      (TensorProduct.comm R (Fin 3 → R) (Fin 3 → R)).toLinearMap ∘ₗ Phi R = Phi R ∘ₗ sgn :=
  ⟨bijective_of_comp_eq_smul _ _ (isUnit_twelve_of_six h6) phi_comp_psi psi_comp_phi,
    phi_intertwines, comm_comp_Phi⟩

/-! ### The symmetric square `Sym²(V₁)` -/

variable (R) in
/-- `Sym²(V(2))`, the symmetric tensors `{t | swap t = t}` in `V(2) ⊗ V(2)`. -/
def symSq : Submodule R (T R) :=
  LinearMap.eqLocus (TensorProduct.comm R (Fin 3 → R) (Fin 3 → R)).toLinearMap LinearMap.id

lemma mem_symSq {x : T R} : x ∈ symSq R ↔ TensorProduct.comm R _ _ x = x := Iff.rfl

/-- The restriction of an `sl₂`-module structure to a submodule stable under `e`, `f`, `h`. -/
def Rep.restrict {M : Type*} [AddCommGroup M] [Module R M] (ρ : Rep R M) (p : Submodule R M)
    (he : ∀ x ∈ p, ρ.e x ∈ p) (hf : ∀ x ∈ p, ρ.f x ∈ p) (hh : ∀ x ∈ p, ρ.h x ∈ p) : Rep R p :=
  Rep.ofApply (ρ.e.restrict he) (ρ.f.restrict hf) (ρ.h.restrict hh)
    (fun x => Subtype.ext <| by simp [LinearMap.restrict_apply, ρ.ef_apply])
    (fun x => Subtype.ext <| by simp [LinearMap.restrict_apply, ρ.he_apply])
    (fun x => Subtype.ext <| by simp [LinearMap.restrict_apply, ρ.hf_apply])

lemma symSq_stable (X : Module.End R (T R))
    (hX : (TensorProduct.comm R (Fin 3 → R) (Fin 3 → R)).toLinearMap ∘ₗ X =
      X ∘ₗ (TensorProduct.comm R (Fin 3 → R) (Fin 3 → R)).toLinearMap) :
    ∀ x ∈ symSq R, X x ∈ symSq R := by
  intro x hx
  rw [mem_symSq] at hx ⊢
  have := congrArg (fun L : T R →ₗ[R] T R => L x) hX
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at this
  rw [this, hx]

variable (R) in
/-- The `sl₂`-module `Sym²(V(2))`. -/
noncomputable def symRep : Rep R (symSq R) :=
  (Tm R).restrict (symSq R) (symSq_stable _ (tensor_comm_intertwines (V 2)).e)
    (symSq_stable _ (tensor_comm_intertwines (V 2)).f)
    (symSq_stable _ (tensor_comm_intertwines (V 2)).h)

variable (R) in
/-- `(a, b) ↦ (a, 0, b)`: `V(0) × V(4) → V(0) × V(2) × V(4)`. -/
def j04 : (Fin 1 → R) × (Fin 5 → R) →ₗ[R] D R :=
  (LinearMap.fst R _ _).prod ((0 : (Fin 1 → R) × (Fin 5 → R) →ₗ[R] Fin 3 → R).prod
    (LinearMap.snd R _ _))

lemma phi_j04_mem (y : (Fin 1 → R) × (Fin 5 → R)) : Phi R (j04 R y) ∈ symSq R := by
  rw [mem_symSq]
  have := congrArg (fun L : D R →ₗ[R] T R => L (j04 R y)) comm_comp_Phi
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at this
  rw [this]
  congr 1
  simp [sgn, j04]

variable (R) in
/-- `Θ : V(0) × V(4) → Sym²(V(2))`, the corestriction of `Φ ∘ j04`. -/
noncomputable def Theta : (Fin 1 → R) × (Fin 5 → R) →ₗ[R] symSq R :=
  (Phi R ∘ₗ j04 R).codRestrict (symSq R) phi_j04_mem

lemma theta_intertwines : Intertwines ((V 0).prod (V 4)) (symRep R) (Theta R) := by
  obtain ⟨he, hf, hh⟩ := phi_intertwines (R := R)
  refine ⟨?_, ?_, ?_⟩ <;> refine LinearMap.ext fun y => Subtype.ext ?_
  · have := congrArg (fun L : D R →ₗ[R] T R => L (j04 R y)) he
    simp only [LinearMap.comp_apply] at this
    simp only [Theta, symRep, Rep.restrict, Rep.ofApply, LinearMap.comp_apply,
      LinearMap.codRestrict_apply, LinearMap.restrict_apply]
    rw [← this]; congr 1; simp [Dm, j04]
  · have := congrArg (fun L : D R →ₗ[R] T R => L (j04 R y)) hf
    simp only [LinearMap.comp_apply] at this
    simp only [Theta, symRep, Rep.restrict, Rep.ofApply, LinearMap.comp_apply,
      LinearMap.codRestrict_apply, LinearMap.restrict_apply]
    rw [← this]; congr 1; simp [Dm, j04]
  · have := congrArg (fun L : D R →ₗ[R] T R => L (j04 R y)) hh
    simp only [LinearMap.comp_apply] at this
    simp only [Theta, symRep, Rep.restrict, Rep.ofApply, LinearMap.comp_apply,
      LinearMap.codRestrict_apply, LinearMap.restrict_apply]
    rw [← this]; congr 1; simp [Dm, j04]

lemma theta_bijective (h6 : IsUnit (6 : R)) : Function.Bijective (Theta R) := by
  obtain ⟨hinj, hsurj⟩ :=
    bijective_of_comp_eq_smul _ _ (isUnit_twelve_of_six h6) (phi_comp_psi (R := R)) psi_comp_phi
  refine ⟨fun a b hab => ?_, fun ⟨x, hx⟩ => ?_⟩
  · have h := congrArg Subtype.val hab
    simp only [Theta, LinearMap.codRestrict_apply, LinearMap.comp_apply] at h
    have := hinj h
    have h1 := congrArg (fun z : D R => z.1) this
    have h2 := congrArg (fun z : D R => z.2.2) this
    simp only [j04, LinearMap.prod_apply, Pi.prod, LinearMap.fst_apply,
      LinearMap.snd_apply] at h1 h2
    exact Prod.ext h1 h2
  · obtain ⟨y, rfl⟩ := hsurj x
    rw [mem_symSq] at hx
    have hc := congrArg (fun L : D R →ₗ[R] T R => L y) comm_comp_Phi
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe] at hc
    rw [hx] at hc
    have hy := hinj hc
    have hmid : y.2.1 = 0 := by
      have h1 : -y.2.1 = y.2.1 := by
        have := congrArg (fun z : D R => z.2.1) hy
        simpa [sgn] using this.symm
      have h2 : (2 : R) • y.2.1 = 0 := by
        rw [two_smul]; nth_rewrite 1 [← h1]; exact neg_add_cancel _
      have h2' : (2 : R) • y.2.1 = (2 : R) • 0 := by rw [h2, smul_zero]
      exact ((isUnit_two_of_six (h6 := h6)).smul_left_cancel).mp h2'
    refine ⟨(y.1, y.2.2), Subtype.ext ?_⟩
    simp only [Theta, LinearMap.codRestrict_apply, LinearMap.comp_apply]
    congr 1
    ext <;> simp [j04, hmid]

/-- **`Sym²(V₁) ≅ V₀ ⊕ V₂`.** Over any commutative ring in which `6` is a unit, the symmetric
tensors in `V(2) ⊗ V(2)` (spin `1 ⊗ 1`) are isomorphic, as an `sl₂`-module, to `V(0) ⊕ V(4)`
(spin `0 ⊕ 2`), by an explicit integral map. [fulton-harris1991, Lecture 11, §11.2] -/
theorem sym2_adjoint_iso (h6 : IsUnit (6 : R)) :
    ∃ Θ : ((Fin 1 → R) × (Fin 5 → R)) ≃ₗ[R] symSq R,
      Intertwines ((V 0).prod (V 4)) (symRep R) Θ.toLinearMap :=
  ⟨LinearEquiv.ofBijective (Theta R) (theta_bijective h6), theta_intertwines⟩

end Sl2Mod
