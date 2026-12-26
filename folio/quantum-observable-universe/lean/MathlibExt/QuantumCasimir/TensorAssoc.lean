import MathlibExt.QuantumCasimir.RMatrixFiniteType

/-!
# Associativity of the tensor product of weight modules, and the trivial module

* `assoc_tE`, `assoc_tF`, `assoc_tP`: the two bracketings of `ρ ⊗ σ ⊗ τ` have the same operators;
* `QWt.trivialModule`: the trivial module, in any algebra;
* `intertwines_assocOf`: the change of brackets is a map of modules;
* `QWt.Comm`, `Comm.left`, `Comm.right`, `Comm.conj`: operators that commute with the action of the quantum group, on
  tensor products and along isomorphisms.

-- Ref: [lusztig1993introduction] Lusztig, "Introduction to Quantum Groups", §3.1
-/

open TensorProduct

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {A : Type*} [CommRing A] {q : Aˣ}
  {a : I → I → ℤ} {d : I → ℕ}

namespace QWt

/-- The trivial module. -/
def trivialModule (𝓔 : Type*) [Ring 𝓔] [Algebra A 𝓔] : QWt q a d 𝓔 where
  E _ := 0
  F _ := 0
  S := {0}
  P μ := if μ = 0 then 1 else 0
  P_mul μ ν := by
    by_cases h : μ = 0 <;> by_cases h' : ν = 0 <;> simp [h, h', eq_comm]
  P_sum := by simp
  E_P i μ := by simp
  F_P i μ := by simp
  EF i j μ := by
    by_cases h : μ = 0
    · subst h; simp [qIntZ]
    · simp [h]
  serre_E i j _ := by simp [serre]
  serre_F i j _ := by simp [serre]

variable {𝓔₁ 𝓔₂ 𝓔₃ : Type*} [Ring 𝓔₁] [Algebra A 𝓔₁] [Ring 𝓔₂] [Algebra A 𝓔₂] [Ring 𝓔₃] [Algebra A 𝓔₃]
  (ρ : QWt q a d 𝓔₁) (σ : QWt q a d 𝓔₂) (τ : QWt q a d 𝓔₃)
  (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hT : TensorSerre ρ σ) (hT' : TensorSerre σ τ)

/-- `K_i^z` acts on the tensor product by `K_i^z ⊗ K_i^z`. -/
lemma tensR_Kz (i : I) (z : ℤ) : (ρ.tensR σ hs hT).Kz i z = ρ.Kz i z ⊗ₜ σ.Kz i z :=
  ext_tP ρ σ fun μ ν => by
    rw [← tensR_P_mul hs hT, ← mul_assoc, Kz_P, smul_mul_assoc, tensR_P_mul, Algebra.TensorProduct.tmul_mul_tmul,
      Kz_P, Kz_P, smul_tmul_smul, ← Units.val_mul, ← zpow_add, Pi.add_apply, mul_add]

/-- The change of brackets. -/
noncomputable abbrev assoc₃ : (𝓔₁ ⊗[A] 𝓔₂) ⊗[A] 𝓔₃ ≃ₐ[A] 𝓔₁ ⊗[A] (𝓔₂ ⊗[A] 𝓔₃) :=
  Algebra.TensorProduct.assoc A A A 𝓔₁ 𝓔₂ 𝓔₃

lemma assoc_tE (i : I) : assoc₃ (tE (ρ.tensR σ hs hT) τ i) = tE ρ (σ.tensR τ hs hT') i := by
  rw [tE, tE, tensR_Kz]
  change assoc₃ (tE ρ σ i ⊗ₜ τ.Kz i 1 + _) = _ + 1 ⊗ₜ tE σ τ i
  rw [tE, tE, add_tmul, tmul_add, map_add, map_add, add_assoc]; rfl

lemma assoc_tF (i : I) : assoc₃ (tF (ρ.tensR σ hs hT) τ i) = tF ρ (σ.tensR τ hs hT') i := by
  rw [tF, tF, tensR_Kz]
  change assoc₃ (tF ρ σ i ⊗ₜ 1 + _) = _ + _ ⊗ₜ tF σ τ i
  rw [tF, tF, add_tmul, tmul_add, map_add, map_add, add_assoc]; rfl

lemma assoc_tP (μ : I → ℤ) : assoc₃ (tP (ρ.tensR σ hs hT) τ μ) = tP ρ (σ.tensR τ hs hT') μ := by
  rw [← AlgEquiv.eq_symm_apply]
  refine ext_three (ρ := ρ) (σ := σ) (τ := τ) fun ν κ l => ?_
  have e1 : (ρ.P ν ⊗ₜ[A] σ.P κ) ⊗ₜ[A] τ.P l = ((ρ.tensR σ hs hT).P (ν + κ) ⊗ₜ τ.P l) *
      ((ρ.P ν ⊗ₜ σ.P κ) ⊗ₜ 1) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, tensR_P_mul, mul_one]
  have e2 : ρ.P ν ⊗ₜ[A] (σ.P κ ⊗ₜ[A] τ.P l) = (ρ.P ν ⊗ₜ (σ.tensR τ hs hT').P (κ + l)) *
      (1 ⊗ₜ (σ.P κ ⊗ₜ τ.P l)) := by
    rw [Algebra.TensorProduct.tmul_mul_tmul, tensR_P_mul, mul_one]
  have e3 : (ρ.P ν ⊗ₜ[A] σ.P κ) ⊗ₜ[A] τ.P l = assoc₃.symm (ρ.P ν ⊗ₜ[A] (σ.P κ ⊗ₜ[A] τ.P l)) := rfl
  have h1 : tP (ρ.tensR σ hs hT) τ μ * ((ρ.P ν ⊗ₜ σ.P κ) ⊗ₜ τ.P l) =
      if μ = ν + κ + l then (ρ.P ν ⊗ₜ σ.P κ) ⊗ₜ τ.P l else 0 := by
    rw [e1, ← mul_assoc, tP_mul', ite_mul, zero_mul]
  have h2 : tP ρ (σ.tensR τ hs hT') μ * (ρ.P ν ⊗ₜ (σ.P κ ⊗ₜ τ.P l)) =
      if μ = ν + (κ + l) then ρ.P ν ⊗ₜ (σ.P κ ⊗ₜ τ.P l) else 0 := by
    rw [e2, ← mul_assoc, tP_mul', ite_mul, zero_mul]
  rw [h1, e3, ← map_mul, h2, add_assoc]
  split_ifs
  · rfl
  · rw [map_zero]

variable {σ} in
/-- An operator that commutes with the weight projections commutes with `K_i^z`. -/
lemma commute_Kz {x : 𝓔₂} (h : ∀ μ, Commute x (σ.P μ)) (i : I) (z : ℤ) : Commute x (σ.Kz i z) :=
  Commute.sum_right _ _ _ fun ν _ => (h ν).smul_right _

/-- `x` commutes with the action of the quantum group. -/
structure Comm (x : 𝓔₂) : Prop where
  E : ∀ i, Commute x (σ.E i)
  F : ∀ i, Commute x (σ.F i)
  P : ∀ μ, Commute x (σ.P μ)

variable {σ} (hT₂ : TensorSerre ρ σ) in
/-- `1 ⊗ x` commutes with the action on `ρ ⊗ σ`. -/
lemma Comm.right {x : 𝓔₂} (h : σ.Comm x) : (ρ.tensR σ hs hT₂).Comm (1 ⊗ₜ x) where
  E i := ((Commute.one_left _).tmul (commute_Kz h.P i 1)).add_right ((Commute.one_left _).tmul (h.E i))
  F i := ((Commute.one_left _).tmul (Commute.one_right _)).add_right ((Commute.one_left _).tmul (h.F i))
  P _ := Commute.sum_right _ _ _ fun _ _ => (Commute.one_left _).tmul (h.P _)

variable {ρ} (hT₂ : TensorSerre ρ σ) in
/-- `x ⊗ 1` commutes with the action on `ρ ⊗ σ`. -/
lemma Comm.left {x : 𝓔₁} (h : ρ.Comm x) : (ρ.tensR σ hs hT₂).Comm (x ⊗ₜ 1) where
  E i := ((h.E i).tmul (Commute.one_left _)).add_right ((Commute.one_right _).tmul (Commute.one_left _))
  F i := ((h.F i).tmul (Commute.one_left _)).add_right ((commute_Kz h.P i (-1)).tmul (Commute.one_left _))
  P _ := Commute.sum_right _ _ _ fun _ _ => (h.P _).tmul (Commute.one_left _)

/-! ### Modules -/

/-- `Δ(E_i)`, `Δ(F_i)`, `Δ(P_μ)` under a map of algebras in each factor. -/
lemma map_tE {𝓕₁ 𝓕₂ : Type*} [Ring 𝓕₁] [Algebra A 𝓕₁] [Ring 𝓕₂] [Algebra A 𝓕₂] {ρ : QWt q a d 𝓔₁} {σ : QWt q a d 𝓔₂}
    {ρ' : QWt q a d 𝓕₁} {σ' : QWt q a d 𝓕₂} {φ : 𝓔₁ →ₐ[A] 𝓕₁} {ψ : 𝓔₂ →ₐ[A] 𝓕₂}
    (hφ : ρ'.S = ρ.S ∧ ∀ μ, φ (ρ.P μ) = ρ'.P μ) (hψ : σ'.S = σ.S ∧ ∀ μ, ψ (σ.P μ) = σ'.P μ) :
    (∀ i, φ (ρ.E i) = ρ'.E i → ψ (σ.E i) = σ'.E i →
      Algebra.TensorProduct.map φ ψ (tE ρ σ i) = tE ρ' σ' i) ∧
    (∀ i, φ (ρ.F i) = ρ'.F i → ψ (σ.F i) = σ'.F i →
      Algebra.TensorProduct.map φ ψ (tF ρ σ i) = tF ρ' σ' i) ∧
    ∀ μ, Algebra.TensorProduct.map φ ψ (tP ρ σ μ) = tP ρ' σ' μ := by
  have h1 : ∀ i z, φ (ρ.Kz i z) = ρ'.Kz i z := fun i z => by
    rw [Kz, Kz, map_sum, hφ.1]; exact Finset.sum_congr rfl fun μ _ => by rw [map_smul, hφ.2]
  have h2 : ∀ i z, ψ (σ.Kz i z) = σ'.Kz i z := fun i z => by
    rw [Kz, Kz, map_sum, hψ.1]; exact Finset.sum_congr rfl fun μ _ => by rw [map_smul, hψ.2]
  refine ⟨fun i hE hE' => ?_, fun i hF hF' => ?_, fun μ => ?_⟩
  · rw [tE, tE, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, hE, hE', h2, map_one]
  · rw [tF, tF, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, hF, hF', h1, map_one]
  · rw [tP, tP, map_sum, hφ.1]
    exact Finset.sum_congr rfl fun ν _ => by rw [Algebra.TensorProduct.map_tmul, hφ.2, hψ.2]

variable {M N Q : Type*} [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N] [AddCommGroup Q] [Module A Q]

/-- `End M ⊗ End N → End (M ⊗ N)`. -/
noncomputable abbrev eT (M N : Type*) [AddCommGroup M] [Module A M] [AddCommGroup N] [Module A N] :
    Module.End A M ⊗[A] Module.End A N →ₐ[A] Module.End A (M ⊗[A] N) :=
  Module.endTensorEndAlgHom (R := A) (S := A) (A := A)

lemma assoc_eT (y : (Module.End A M ⊗[A] Module.End A N) ⊗[A] Module.End A Q) (t : (M ⊗[A] N) ⊗[A] Q) :
    TensorProduct.assoc A M N Q
        (eT (M ⊗[A] N) Q (Algebra.TensorProduct.map (eT M N) (AlgHom.id A (Module.End A Q)) y) t) =
      eT M (N ⊗[A] Q) (Algebra.TensorProduct.map (AlgHom.id A (Module.End A M)) (eT N Q) (assoc₃ y))
        (TensorProduct.assoc A M N Q t) := by
  let W := (M ⊗[A] N) ⊗[A] Q
  let W' := M ⊗[A] (N ⊗[A] Q)
  let L₁ : (Module.End A M ⊗[A] Module.End A N) ⊗[A] Module.End A Q →ₗ[A] W →ₗ[A] W' :=
    LinearMap.llcomp A W W W' (TensorProduct.assoc A M N Q).toLinearMap ∘ₗ (eT (M ⊗[A] N) Q).toLinearMap ∘ₗ
      TensorProduct.map (eT M N).toLinearMap LinearMap.id
  let L₂ : (Module.End A M ⊗[A] Module.End A N) ⊗[A] Module.End A Q →ₗ[A] W →ₗ[A] W' :=
    LinearMap.lcomp A W' (TensorProduct.assoc A M N Q).toLinearMap ∘ₗ (eT M (N ⊗[A] Q)).toLinearMap ∘ₗ
      TensorProduct.map LinearMap.id (eT N Q).toLinearMap ∘ₗ (TensorProduct.assoc A _ _ _).toLinearMap
  have h : L₁ = L₂ := TensorProduct.ext_threefold fun x y z => TensorProduct.ext_threefold fun _ _ _ => rfl
  exact LinearMap.congr_fun (LinearMap.congr_fun h y) t

/-- **The tensor product of modules is associative.** -/
theorem intertwines_assocOf (ρ : QWt q a d (Module.End A M)) (σ : QWt q a d (Module.End A N))
    (τ : QWt q a d (Module.End A Q)) (hs : ∀ i j, (d i : ℤ) * a i j = d j * a j i) (hT : TensorSerre ρ σ)
    (hT' : TensorSerre σ τ) (hT₃ : TensorSerre (ρ.tensorOf σ hs hT) τ) (hT₄ : TensorSerre ρ (σ.tensorOf τ hs hT')) :
    Intertwines ((ρ.tensorOf σ hs hT).tensorOf τ hs hT₃) (ρ.tensorOf (σ.tensorOf τ hs hT') hs hT₄)
      (TensorProduct.assoc A M N Q).toLinearMap := by
  have hl := map_tE (ρ := ρ.tensR σ hs hT) (ρ' := ρ.tensorOf σ hs hT) (σ := τ) (σ' := τ) (φ := eT M N)
    (ψ := AlgHom.id A _) ⟨rfl, fun _ => rfl⟩ ⟨rfl, fun _ => rfl⟩
  have hr := map_tE (ρ := ρ) (ρ' := ρ) (σ := σ.tensR τ hs hT') (σ' := σ.tensorOf τ hs hT') (φ := AlgHom.id A _)
    (ψ := eT N Q) ⟨rfl, fun _ => rfl⟩ ⟨rfl, fun _ => rfl⟩
  refine ⟨fun i x => ?_, fun i x => ?_, fun μ x => ?_⟩
  · have h := assoc_eT (tE (ρ.tensR σ hs hT) τ i) x
    rw [assoc_tE ρ σ τ hs hT hT', hl.1 i rfl rfl, hr.1 i rfl rfl] at h
    exact h
  · have h := assoc_eT (tF (ρ.tensR σ hs hT) τ i) x
    rw [assoc_tF ρ σ τ hs hT hT', hl.2.1 i rfl rfl, hr.2.1 i rfl rfl] at h
    exact h
  · have h := assoc_eT (tP (ρ.tensR σ hs hT) τ μ) x
    rw [assoc_tP ρ σ τ hs hT hT', hl.2.2, hr.2.2] at h
    exact h

/-- Commuting with the action, for the tensor product in the endomorphisms of `M ⊗ N`. -/
lemma Comm.eT {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)} {hs} {hT : TensorSerre ρ σ}
    {x : Module.End A M ⊗[A] Module.End A N} (h : (ρ.tensR σ hs hT).Comm x) :
    (ρ.tensorOf σ hs hT).Comm (QWt.eT M N x) :=
  ⟨fun i => (h.E i).map (QWt.eT M N), fun i => (h.F i).map (QWt.eT M N), fun μ => (h.P μ).map (QWt.eT M N)⟩

/-- Transport of a commuting operator along an isomorphism of modules. -/
lemma Comm.conj {ρ : QWt q a d (Module.End A M)} {σ : QWt q a d (Module.End A N)} {e : M ≃ₗ[A] N}
    (he : Intertwines ρ σ e.toLinearMap) {x : Module.End A N} (h : σ.Comm x) :
    ρ.Comm (e.symm.toLinearMap ∘ₗ x ∘ₗ e.toLinearMap) := by
  have key : ∀ {S : Module.End A M} {T : Module.End A N}, (∀ y, e (S y) = T (e y)) → Commute x T →
      Commute (e.symm.toLinearMap ∘ₗ x ∘ₗ e.toLinearMap) S := fun {S T} h1 h2 => LinearMap.ext fun y => by
    change e.symm (x (e (S y))) = S (e.symm (x (e y)))
    rw [LinearEquiv.symm_apply_eq, h1, h1, LinearEquiv.apply_symm_apply]
    exact LinearMap.congr_fun h2 (e y)
  exact ⟨fun i => key (he.E i) (h.E i), fun i => key (he.F i) (h.F i), fun μ => key (he.P μ) (h.P μ)⟩

end QWt

end QuantumWeight
