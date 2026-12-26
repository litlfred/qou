import BraidKnotOctonion.WeightCorner

/-!
# Gluing an operator on a tensor power from its pieces

`M` and `V` are free modules, `U` an invertible operator on `M^{⊗n}`, and `V` splits in two ways into pieces of `M`:

* `V —J_s→ M —I_s→ V` with `Σ_s I_s J_s = 1` and `y_s J_s = J_s`;
* `V —J'_s→ M —I'_s→ V` with `J'_s I'_t = 0` for `s ≠ t` and `J'_s I'_s = z_s`.

Suppose that `U` carries `y_s` at any point to `z_s` at the same point. A colouring `f` puts a piece at each point.

* `glued`: `Φ = Σ_f (⊗_a I'_{f(a)}) U (⊗_a J_{f(a)})` on `V^{⊗n}`;
* **`isUnit_glued`**: `Φ` is invertible;
* **`glued_semiconj`**: if the maps `J` and `I'` intertwine two operators on `M^{⊗n}` with two on `V^{⊗n}`, up to a
  permutation of the points, and `U` conjugates the first pair, then `Φ` conjugates the second.

*Proof.* In `Σ_g (⊗ I_g) U⁻¹ (⊗ J'_g) · Φ` only `f = g` survives. There `U⁻¹ (⊗ z_f) U = ⊗ y_f`, which `⊗ J_f` absorbs,
and `Σ_f ⊗_a I_{f(a)} J_{f(a)} = ⊗_a Σ_s I_s J_s = 1`. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.ClusterAssembly

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.SiteFamily QOU.SchurWeyl.WeightCorner

variable {R : Type*} [CommRing R] {d d' n r r' N N' p : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} {ι' : Fin n → (Fin r' ↪ Fin N')}

/-- **`Φ = Σ_f (⊗ I'_f) U (⊗ J_f)`.** -/
noncomputable def glued (ι : Fin n → (Fin r ↪ Fin N)) (ι' : Fin n → (Fin r' ↪ Fin N'))
    (J : Fin p → (Tensor R d r →ₗ[R] Tensor R d' r')) (I' : Fin p → (Tensor R d' r' →ₗ[R] Tensor R d r))
    (U : Module.End R (Tensor R d' N')) : Module.End R (Tensor R d N) :=
  ∑ f : Fin n → Fin p, pt ι' ι (fun a => I' (f a)) ∘ₗ U ∘ₗ pt ι ι' (fun a => J (f a))

variable {J J' : Fin p → (Tensor R d r →ₗ[R] Tensor R d' r')} {I I' : Fin p → (Tensor R d' r' →ₗ[R] Tensor R d r)}
  {y z : Fin p → Module.End R (Tensor R d' r')}

theorem glued_mul_glued (hs : IsSplit ι) (hs' : IsSplit ι') (hsum : ∑ s, I s ∘ₗ J s = LinearMap.id)
    (hy : ∀ s, y s ∘ₗ J s = J s) (horth : ∀ s t, s ≠ t → J' s ∘ₗ I' t = 0) (hz : ∀ s, J' s ∘ₗ I' s = z s)
    (U : (Module.End R (Tensor R d' N'))ˣ)
    (hU : ∀ a s, (U : Module.End R (Tensor R d' N')) * siteEnd (ι' a) (y s) = siteEnd (ι' a) (z s) * U) :
    glued ι ι' J' I (↑U⁻¹ : Module.End R (Tensor R d' N')) * glued ι ι' J I' U = 1 := by
  have key : ∀ g f : Fin n → Fin p, (pt ι' ι (fun a => I (g a)) ∘ₗ (↑U⁻¹ : Module.End R (Tensor R d' N')) ∘ₗ
      pt ι ι' (fun a => J' (g a))) * (pt ι' ι (fun a => I' (f a)) ∘ₗ (U : Module.End R (Tensor R d' N')) ∘ₗ
        pt ι ι' (fun a => J (f a))) = if g = f then pt ι ι (fun a => I (f a) ∘ₗ J (f a)) else 0 := by
    intro g f
    have h1 : (pt ι' ι (fun a => I (g a)) ∘ₗ (↑U⁻¹ : Module.End R (Tensor R d' N')) ∘ₗ
      pt ι ι' (fun a => J' (g a))) * (pt ι' ι (fun a => I' (f a)) ∘ₗ (U : Module.End R (Tensor R d' N')) ∘ₗ
        pt ι ι' (fun a => J (f a))) = pt ι' ι (fun a => I (g a)) ∘ₗ (↑U⁻¹ : Module.End R (Tensor R d' N')) ∘ₗ
          (pt ι ι' (fun a => J' (g a)) ∘ₗ pt ι' ι (fun a => I' (f a))) ∘ₗ (U : Module.End R (Tensor R d' N')) ∘ₗ
            pt ι ι' (fun a => J (f a)) := rfl
    rw [h1, pt_comp hs]
    split_ifs with hgf
    · subst hgf
      have h2 : (pt ι' ι' fun a => J' (g a) ∘ₗ I' (g a)) = pt ι' ι' fun a => z (g a) :=
        congrArg _ (funext fun a => hz (g a))
      have h3 := semiconj_pt hs' (U := (U : Module.End R (Tensor R d' N'))) (X := fun a => y (g a))
        (X' := fun a => z (g a)) fun a => hU a (g a)
      have h4 : (↑U⁻¹ : Module.End R (Tensor R d' N')) * ((pt ι' ι' (fun a => z (g a)) : Module.End R (Tensor R d' N')) *
          (U : Module.End R (Tensor R d' N'))) = pt ι' ι' fun a => y (g a) := by
        rw [← h3, ← mul_assoc, Units.inv_mul, one_mul]
      rw [h2]
      change pt ι' ι _ ∘ₗ ((↑U⁻¹ : Module.End R (Tensor R d' N')) * ((pt ι' ι' (fun a => z (g a)) :
        Module.End R (Tensor R d' N')) * (U : Module.End R (Tensor R d' N')))) ∘ₗ _ = _
      rw [h4, pt_comp hs', pt_comp hs']
      exact congrArg _ (funext fun a => congrArg (I (g a) ∘ₗ ·) (hy (g a)))
    · obtain ⟨a, ha⟩ := Function.ne_iff.1 hgf
      rw [pt_eq_zero (a := a) (fun a => J' (g a) ∘ₗ I' (f a)) (horth _ _ ha), LinearMap.zero_comp, LinearMap.comp_zero, LinearMap.comp_zero]
  rw [glued, glued, Finset.sum_mul_sum]
  simp only [key, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [← pt_sum fun s _ => I s ∘ₗ J s, hsum]
  exact pt_one hs

theorem isUnit_of_mul_eq_one' {M : Type*} [AddCommGroup M] [Module R M] [Module.Finite R M] {A B : Module.End R M}
    (h : A * B = 1) : IsUnit B := by
  have hinj := OrzechProperty.injective_of_surjective_endomorphism A fun x => ⟨B x, LinearMap.congr_fun h x⟩
  exact ⟨⟨B, A, LinearMap.ext fun x => hinj (LinearMap.congr_fun h (A x)), h⟩, rfl⟩

/-- **`Φ` is invertible.** -/
theorem isUnit_glued (hs : IsSplit ι) (hs' : IsSplit ι') (hsum : ∑ s, I s ∘ₗ J s = LinearMap.id)
    (hy : ∀ s, y s ∘ₗ J s = J s) (horth : ∀ s t, s ≠ t → J' s ∘ₗ I' t = 0) (hz : ∀ s, J' s ∘ₗ I' s = z s)
    (U : (Module.End R (Tensor R d' N'))ˣ)
    (hU : ∀ a s, (U : Module.End R (Tensor R d' N')) * siteEnd (ι' a) (y s) = siteEnd (ι' a) (z s) * U) :
    IsUnit (glued ι ι' J I' (U : Module.End R (Tensor R d' N'))) := by
  have h := glued_mul_glued hs hs' hsum hy horth hz U hU
  exact isUnit_of_mul_eq_one' h

/-- **`Φ` conjugates the operators that the pieces intertwine.** -/
theorem glued_semiconj {U AM BM : Module.End R (Tensor R d' N')} {AV BV : Module.End R (Tensor R d N)}
    (σ : Equiv.Perm (Fin n)) (hJ : ∀ f : Fin n → Fin p, AM ∘ₗ pt ι ι' (fun a => J (f a)) =
      pt ι ι' (fun a => J (f (σ a))) ∘ₗ AV)
    (hI : ∀ f : Fin n → Fin p, BV ∘ₗ pt ι' ι (fun a => I' (f a)) = pt ι' ι (fun a => I' (f (σ a))) ∘ₗ BM)
    (hU : U * AM = BM * U) : glued ι ι' J I' U * AV = BV * glued ι ι' J I' U := by
  rw [glued, Finset.sum_mul, Finset.mul_sum, ← Equiv.sum_comp (Equiv.arrowCongr σ.symm (Equiv.refl (Fin p)))]
  refine Finset.sum_congr rfl fun f _ => ?_
  change pt ι' ι (fun a => I' (f (σ a))) ∘ₗ U ∘ₗ (pt ι ι' (fun a => J (f (σ a))) ∘ₗ AV) =
    (BV ∘ₗ pt ι' ι (fun a => I' (f a))) ∘ₗ U ∘ₗ pt ι ι' (fun a => J (f a))
  rw [← hJ, hI]
  change pt ι' ι (fun a => I' (f (σ a))) ∘ₗ (U * AM) ∘ₗ pt ι ι' (fun a => J (f a)) = _
  rw [hU]; rfl

end QOU.SchurWeyl.ClusterAssembly
