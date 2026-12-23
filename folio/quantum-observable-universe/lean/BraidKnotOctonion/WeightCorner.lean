import BraidKnotOctonion.PowerCommute
import BraidKnotOctonion.SiteFamily

/-!
# Cutting a weight module out of a sum of copies of another, and naturality of the braiding

Let `ρ` be a weight module of `U_q(sl₂)` on `M`, and `J_s : V → M`, `I_s : M → V` finitely many maps with
`Σ_s I_s J_s = 1` and `J_s I_t = 0` for `s ≠ t`, such that every `J_s I_s` commutes with the action on `M`.

* `corner`: `x ↦ Σ_s I_s x J_s` makes `V` a weight module of `U_q(sl₂)`, and `J_s`, `I_s` are module maps
  (`isWtHom_J`, `isWtHom_I`);
* **`pt_pairR`**: a tensor product of module maps, one at each point, commutes with the R-matrix of two points.

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.WeightCorner

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.SiteFamily
  QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

variable {R : Type*} [CommRing R] {s si : R} {hsi : s * si = 1}

theorem sum_lcomp {A B C ι : Type*} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C]
    (S : Finset ι) (f : ι → B →ₗ[R] C) (g : A →ₗ[R] B) : (∑ i ∈ S, f i) ∘ₗ g = ∑ i ∈ S, f i ∘ₗ g :=
  LinearMap.ext fun x => by simp only [LinearMap.comp_apply, LinearMap.sum_apply]

theorem lcomp_sum {A B C ι : Type*} [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C]
    (S : Finset ι) (f : ι → A →ₗ[R] B) (g : B →ₗ[R] C) : g ∘ₗ (∑ i ∈ S, f i) = ∑ i ∈ S, g ∘ₗ f i :=
  LinearMap.ext fun x => by simp only [LinearMap.comp_apply, LinearMap.sum_apply, map_sum]

section Corner

variable {M V : Type*} [AddCommGroup M] [Module R M] [AddCommGroup V] [Module R V] {m : ℕ} (J : Fin m → V →ₗ[R] M)
  (I : Fin m → M →ₗ[R] V)

/-- `x ↦ Σ_s I_s x J_s`. -/
def fam (x : Module.End R M) : Module.End R V := ∑ t, I t ∘ₗ x ∘ₗ J t

theorem fam_smul (c : R) (x : Module.End R M) : fam J I (c • x) = c • fam J I x := by
  rw [fam, fam, Finset.smul_sum]
  exact Finset.sum_congr rfl fun t _ => by rw [LinearMap.smul_comp, LinearMap.comp_smul]

theorem fam_sub (x y : Module.End R M) : fam J I (x - y) = fam J I x - fam J I y := by
  rw [fam, fam, fam, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun t _ => by rw [LinearMap.sub_comp, LinearMap.comp_sub]

theorem fam_sum {ι : Type*} (S : Finset ι) (x : ι → Module.End R M) : fam J I (∑ i ∈ S, x i) = ∑ i ∈ S, fam J I (x i) := by
  simp only [fam]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [sum_lcomp, lcomp_sum]

/-- The maps `J_s, I_s` split `V` off copies of `M`. -/
structure Splits : Prop where
  orth : ∀ t u, t ≠ u → J t ∘ₗ I u = 0
  sum : ∑ t, I t ∘ₗ J t = LinearMap.id

variable {J I} (h : Splits J I)

include h

theorem Splits.IJI (t : Fin m) : I t ∘ₗ J t ∘ₗ I t = I t := by
  have e := congrArg (· ∘ₗ I t) h.sum
  simp only [sum_lcomp, LinearMap.id_comp] at e
  rw [Finset.sum_eq_single t (fun u _ hu => by rw [LinearMap.comp_assoc, h.orth u t hu, LinearMap.comp_zero])
    (fun h => absurd (Finset.mem_univ _) h)] at e
  exact e

theorem Splits.JIJ (t : Fin m) : J t ∘ₗ I t ∘ₗ J t = J t := by
  have e := congrArg (J t ∘ₗ ·) h.sum
  simp only [lcomp_sum, LinearMap.comp_id] at e
  rw [Finset.sum_eq_single t (fun u _ hu => by rw [← LinearMap.comp_assoc, h.orth t u hu.symm, LinearMap.zero_comp])
    (fun h => absurd (Finset.mem_univ _) h)] at e
  exact e

/-- `J_s` is a module map for `x ↦ Σ I x J`. -/
theorem Splits.J_fam {x : Module.End R M} (hx : ∀ t, Commute (J t ∘ₗ I t : Module.End R M) x) (t : Fin m) :
    J t ∘ₗ fam J I x = x ∘ₗ J t := by
  rw [fam, lcomp_sum, Finset.sum_eq_single t (fun u _ hu => by
    rw [← LinearMap.comp_assoc, h.orth t u hu.symm, LinearMap.zero_comp]) fun h => absurd (Finset.mem_univ _) h]
  calc _ = ((J t ∘ₗ I t : Module.End R M) * x) ∘ₗ J t := rfl
    _ = x ∘ₗ (J t ∘ₗ I t ∘ₗ J t) := by rw [(hx t).eq]; rfl
    _ = _ := by rw [h.JIJ]

theorem Splits.fam_I {x : Module.End R M} (hx : ∀ t, Commute (J t ∘ₗ I t : Module.End R M) x) (t : Fin m) :
    I t ∘ₗ x = fam J I x ∘ₗ I t := by
  rw [fam, sum_lcomp, Finset.sum_eq_single t (fun u _ hu => by
    rw [LinearMap.comp_assoc, LinearMap.comp_assoc, h.orth u t hu, LinearMap.comp_zero, LinearMap.comp_zero])
    fun h => absurd (Finset.mem_univ _) h]
  symm
  calc _ = I t ∘ₗ (x * (J t ∘ₗ I t : Module.End R M)) := rfl
    _ = (I t ∘ₗ J t ∘ₗ I t) ∘ₗ x := by rw [← (hx t).eq]; rfl
    _ = _ := by rw [h.IJI]

theorem Splits.fam_mul (x : Module.End R M) {y : Module.End R M} (hy : ∀ t, Commute (J t ∘ₗ I t : Module.End R M) y) :
    fam J I (x * y) = fam J I x * fam J I y := by
  rw [fam, fam, Finset.sum_mul]
  refine Finset.sum_congr rfl fun t _ => ?_
  change _ = I t ∘ₗ x ∘ₗ (J t ∘ₗ fam J I y)
  rw [h.J_fam hy]; rfl

theorem Splits.fam_one : fam J I (1 : Module.End R M) = 1 := h.sum

variable {ρ : WtRep hsi (Module.End R M)}

/-- **The weight module cut out by the maps `J_s, I_s`.** -/
def corner (hc : ∀ t, Com ρ (J t ∘ₗ I t)) : WtRep hsi (Module.End R V) where
  E := fam J I ρ.E
  F := fam J I ρ.F
  Kp := fam J I ρ.Kp
  Km := fam J I ρ.Km
  Kp_Km := by rw [← h.fam_mul _ fun t => (hc t).Km, ρ.Kp_Km, h.fam_one]
  Km_Kp := by rw [← h.fam_mul _ fun t => (hc t).Kp, ρ.Km_Kp, h.fam_one]
  KE := by rw [← h.fam_mul _ fun t => (hc t).E, ← h.fam_mul _ fun t => (hc t).Km, ρ.KE, fam_smul]
  KF := by rw [← h.fam_mul _ fun t => (hc t).F, ← h.fam_mul _ fun t => (hc t).Km, ρ.KF, fam_smul]
  EF := by
    rw [← h.fam_mul _ fun t => (hc t).F, ← h.fam_mul _ fun t => (hc t).E, ← fam_sub, ← fam_smul, ρ.EF, fam_sub]
  S := ρ.S
  P a := fam J I (ρ.P a)
  P_mul a b := by
    rw [← h.fam_mul _ fun t => (hc t).P b, ρ.P_mul]
    split_ifs
    · rfl
    · simp [fam]
  P_sum := by rw [← fam_sum, ρ.P_sum, h.fam_one]
  Kp_P a := by rw [← h.fam_mul _ fun t => (hc t).P a, ρ.Kp_P, fam_smul]
  E_P a := by rw [← h.fam_mul _ fun t => (hc t).P a, ← h.fam_mul _ fun t => (hc t).E, ρ.E_P]
  F_P a := by rw [← h.fam_mul _ fun t => (hc t).P a, ← h.fam_mul _ fun t => (hc t).F, ρ.F_P]

theorem isWtHom_J (hc : ∀ t, Com ρ (J t ∘ₗ I t)) (t : Fin m) : IsWtHom (corner h hc) ρ (J t) :=
  ⟨h.J_fam (fun t => (hc t).E) t, h.J_fam (fun t => (hc t).F) t, fun a => h.J_fam (fun t => (hc t).P a) t⟩

theorem isWtHom_I (hc : ∀ t, Com ρ (J t ∘ₗ I t)) (t : Fin m) : IsWtHom ρ (corner h hc) (I t) :=
  ⟨h.fam_I (fun t => (hc t).E) t, h.fam_I (fun t => (hc t).F) t, fun a => h.fam_I (fun t => (hc t).P a) t⟩

end Corner

/-! ### Naturality at two points -/

section Natural

variable {d d' n r r' N N' : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} {ι' : Fin n → (Fin r' ↪ Fin N')}

/-- The sum over the weights in `theta` may run over any larger sets. -/
theorem theta_eq {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (ρ : WtRep hsi A) (σ : WtRep hsi B)
    {S S' : Finset ℤ} (hS : ρ.S ⊆ S) (hS' : σ.S ⊆ S') :
    theta ρ σ = ∑ a ∈ S, ∑ b ∈ S', zpowOf s si hsi (a * b) • (ρ.P a ⊗ₜ[R] σ.P b) := by
  rw [theta]
  refine (Finset.sum_subset hS fun a _ ha => ?_).trans (Finset.sum_congr rfl fun a _ => ?_)
  · exact Finset.sum_eq_zero fun b _ => by rw [ρ.P_eq_zero ha, TensorProduct.zero_tmul, smul_zero]
  · exact Finset.sum_subset hS' fun b _ hb => by rw [σ.P_eq_zero hb, TensorProduct.tmul_zero, smul_zero]

/-- `T_a X = Y T_a` and `T_b X' = Y' T_b` give the same for the operators at the points `a, b`. -/
theorem pt_tmul (h : IsSplit ι) (h' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a b : Fin n}
    (hab : Disj (ι a) (ι b)) (hab' : Disj (ι' a) (ι' b)) {X X' : Module.End R (Tensor R d r)}
    {Y Y' : Module.End R (Tensor R d' r')} (hX : T a ∘ₗ X = Y ∘ₗ T a) (hX' : T b ∘ₗ X' = Y' ∘ₗ T b) :
    pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (X ⊗ₜ X') = pairHom (ι' a) (ι' b) hab' (Y ⊗ₜ Y') ∘ₗ pt ι ι' T := by
  rw [pairHom_tmul, pairHom_tmul]
  calc _ = (pt ι ι' T ∘ₗ siteEnd (ι a) X) ∘ₗ siteEnd (ι b) X' := rfl
    _ = siteEnd (ι' a) Y ∘ₗ (pt ι ι' T ∘ₗ siteEnd (ι b) X') := by rw [pt_siteEnd h h' T hX]; rfl
    _ = _ := by rw [pt_siteEnd h h' T hX']; rfl

/-- **A tensor product of module maps commutes with the R-matrix of two points.** -/
theorem pt_pairR (h : IsSplit ι) (h' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a b : Fin n}
    (hab : Disj (ι a) (ι b)) (hab' : Disj (ι' a) (ι' b)) {ρ : WtRep hsi (Module.End R (Tensor R d r))}
    {σ : WtRep hsi (Module.End R (Tensor R d' r'))} (hT : ∀ c, IsWtHom ρ σ (T c)) (k : ℕ) :
    pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (rmat ρ ρ k) = pairHom (ι' a) (ι' b) hab' (rmat σ σ k) ∘ₗ pt ι ι' T := by
  have hpow : ∀ (c : Fin n) {e : Module.End R (Tensor R d r)} {e' : Module.End R (Tensor R d' r')} (_ : T c ∘ₗ e = e' ∘ₗ T c)
      (i : ℕ), T c ∘ₗ (e ^ i : Module.End R (Tensor R d r)) = (e' ^ i : Module.End R (Tensor R d' r')) ∘ₗ T c := fun c _ _ he i => LinearMap.ext fun x => apply_pow_of_comp he i x
  have h1 : pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (theta ρ ρ) = pairHom (ι' a) (ι' b) hab' (theta σ σ) ∘ₗ pt ι ι' T := by
    rw [theta_eq ρ ρ (S := ρ.S ∪ σ.S) (S' := ρ.S ∪ σ.S) Finset.subset_union_left Finset.subset_union_left,
      theta_eq σ σ (S := ρ.S ∪ σ.S) (S' := ρ.S ∪ σ.S) Finset.subset_union_right Finset.subset_union_right,
      map_sum, map_sum, lcomp_sum, sum_lcomp]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [map_sum, map_sum, lcomp_sum, sum_lcomp]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [map_smul, map_smul, LinearMap.comp_smul, LinearMap.smul_comp,
      pt_tmul h h' T hab hab' ((hT a).P x) ((hT b).P y)]
  have h2 : pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (rSum s si ρ.E ρ.F k) =
      pairHom (ι' a) (ι' b) hab' (rSum s si σ.E σ.F k) ∘ₗ pt ι ι' T := by
    rw [rSum, rSum, map_sum, map_sum, lcomp_sum, sum_lcomp]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, map_smul, LinearMap.comp_smul, LinearMap.smul_comp,
      pt_tmul h h' T hab hab' (hpow a (hT a).E i) (hpow b (hT b).F i)]
  rw [rmat, rmat, map_mul, map_mul]
  calc _ = (pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (theta ρ ρ)) ∘ₗ pairHom (ι a) (ι b) hab (rSum s si ρ.E ρ.F k) := rfl
    _ = pairHom (ι' a) (ι' b) hab' (theta σ σ) ∘ₗ (pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (rSum s si ρ.E ρ.F k)) := by
      rw [h1]; rfl
    _ = _ := by rw [h2]; rfl

end Natural

end QOU.SchurWeyl.WeightCorner
