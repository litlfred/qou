import MathlibExt.AffineGroupPoints
import MathlibExt.TangentHopfAlgebra
import MathlibExt.CosemisimpleIntegral
import Mathlib.Algebra.Lie.UniversalEnveloping
import Mathlib.RingTheory.Derivation.Lie

/-!
# The vacuum functional `α ↦ ε(α(1))` of a tower of Hopf algebras

Let `A` be a commutative Hopf algebra over a commutative ring `R`, the coordinate algebra of a group `G`, and `Aₙ` the levels of its
tangent tower. The vacuum functional of level `n` is `φₙ(α) = ε(α(1))` on all endomorphisms `α` of the module `Aₙ`.

* `cj p`: conjugation `f ↦ f(p⁻¹ x p)` by a point `p` of `G`, an automorphism of the algebra.
* `vacuum_every_item`: the values of `φₙ`, its compatibility with the restriction of an endomorphism to the level below, its uniqueness
  with a given part at level `0`, its invariance under conjugation by every point of every level, and its variance under translations: it
  is invariant under the translation by `p` only for `p = 1`.
* `second_functional`: a normalised two-sided integral `h` on `A` gives the functionals `hₙ(α) = h(rₙ(α(1)))`, `rₙ` the restriction to
  the level `0`. They are normalised, compatible, and invariant under conjugation by every point of `G`.
-/

set_option autoImplicit false

open TensorProduct Coalgebra

attribute [local instance 100] LieRing.ofAssociativeRing

namespace MathlibExt.VacuumFunctional

open MathlibExt.AffineGroupPoints MathlibExt.CosemisimpleIntegral TangentAlgebra

universe u v

section Points

variable {R : Type*} [CommRing R] {A B : Type*} [CommRing A] [HopfAlgebra R A] [CommRing B] [HopfAlgebra R B]

/-- The identity of `A`, as a point. -/
def idP : Pts R A A := AlgHom.id R A

/-- A point over `R` as a point over `S`. -/
noncomputable def eta (S : Type*) [CommRing S] [Algebra R S] : Pts R A R →* Pts R A S := Pts.map (Algebra.ofId R S)

/-- Composition of points with a map of bialgebras. -/
noncomputable def comap {S : Type*} [CommRing S] [Algebra R S] (r : B →ₐc[R] A) : Pts R A S →* Pts R B S where
  toFun f := f.toAlgHom.comp (r : B →ₐ[R] A)
  map_one' := AlgHom.ext fun b => by
    change algebraMap R S (counit (R := R) (r b)) = algebraMap R S (counit (R := R) b)
    rw [CoalgHomClass.counit_comp_apply]
  map_mul' f g := AlgHom.ext fun b => by
    change Algebra.TensorProduct.productMap f.toAlgHom g.toAlgHom (comul (R := R) (r b)) =
      Algebra.TensorProduct.productMap (f.toAlgHom.comp (r : B →ₐ[R] A)) (g.toAlgHom.comp (r : B →ₐ[R] A)) (comul (R := R) b)
    rw [← CoalgHomClass.map_comp_comul_apply]
    generalize comul (R := R) b = y
    induction y using TensorProduct.induction_on with
    | zero => simp
    | tmul c d => rfl
    | add y z hy hz => simp only [map_add, hy, hz]

/-- Conjugation of a function: `f ↦ (x ↦ f(p⁻¹ x p))`. -/
noncomputable def cj (p : Pts R A R) : A →ₐ[R] A := (eta A p⁻¹ * idP * eta A p : Pts R A A).toAlgHom

/-- Right translation `f ↦ (x ↦ f(x p))` and left translation `f ↦ (x ↦ f(p x))`. -/
noncomputable def rt (p : Pts R A R) : A →ₐ[R] A := (idP * eta A p : Pts R A A).toAlgHom

/-- Left translation. -/
noncomputable def lt (p : Pts R A R) : A →ₐ[R] A := (eta A p * idP : Pts R A A).toAlgHom

theorem map_eta {S S' : Type*} [CommRing S] [Algebra R S] [CommRing S'] [Algebra R S'] (k : S →ₐ[R] S') (p : Pts R A R) :
    Pts.map k (eta S p) = eta S' p := AlgHom.ext fun _ => k.commutes _

theorem map_idP (k : A →ₐ[R] A) : (Pts.map k idP : Pts R A A) = k := AlgHom.ext fun _ => rfl

theorem cj_mul (p q : Pts R A R) : (cj p).comp (cj q) = cj (p * q) := by
  have h : (Pts.map (cj p) (eta A q⁻¹ * idP * eta A q) : Pts R A A) = eta A (p * q)⁻¹ * idP * eta A (p * q) := by
    rw [map_mul, map_mul, map_eta, map_eta, map_idP]
    change _ * (eta A p⁻¹ * idP * eta A p : Pts R A A) * _ = _
    rw [mul_inv_rev, map_mul, map_mul]
    simp only [mul_assoc]
  exact h

theorem cj_one : cj (1 : Pts R A R) = AlgHom.id R A := by
  have h : (eta A (1 : Pts R A R)⁻¹ * idP * eta A 1 : Pts R A A) = idP := by rw [inv_one, map_one, one_mul, mul_one]
  exact h

/-- Conjugation as an automorphism. -/
noncomputable def cjE (p : Pts R A R) : A ≃ₐ[R] A :=
  AlgEquiv.ofAlgHom (cj p) (cj p⁻¹) (by rw [cj_mul, mul_inv_cancel, cj_one]) (by rw [cj_mul, inv_mul_cancel, cj_one])

theorem cj_eq (p : Pts R A R) : cj p = (lt p⁻¹).comp (rt p) := by
  have h : (Pts.map (lt p⁻¹) (idP * eta A p) : Pts R A A) = eta A p⁻¹ * idP * eta A p := by rw [map_mul, map_eta, map_idP]; rfl
  exact h.symm

theorem rt_mul (p q : Pts R A R) : (rt p).comp (rt q) = rt (p * q) := by
  have h : (Pts.map (rt p) (idP * eta A q) : Pts R A A) = idP * eta A (p * q) := by
    rw [map_mul, map_eta, map_idP, map_mul, ← mul_assoc]; rfl
  exact h

theorem rt_one : rt (1 : Pts R A R) = AlgHom.id R A := by
  have h : (idP * eta A 1 : Pts R A A) = idP := by rw [map_one, mul_one]
  exact h

theorem lt_mul (p q : Pts R A R) : (lt p).comp (lt q) = lt (q * p) := by
  have h : (Pts.map (lt p) (eta A q * idP) : Pts R A A) = eta A (q * p) * idP := by
    rw [map_mul, map_eta, map_idP, map_mul, mul_assoc]; rfl
  exact h

theorem lt_one : lt (1 : Pts R A R) = AlgHom.id R A := by
  have h : (eta A 1 * idP : Pts R A A) = idP := by rw [map_one, one_mul]
  exact h

/-- Right translation as an automorphism. -/
noncomputable def rtE (p : Pts R A R) : A ≃ₐ[R] A :=
  AlgEquiv.ofAlgHom (rt p) (rt p⁻¹) (by rw [rt_mul, mul_inv_cancel, rt_one]) (by rw [rt_mul, inv_mul_cancel, rt_one])

/-- Left translation as an automorphism. -/
noncomputable def ltE (p : Pts R A R) : A ≃ₐ[R] A :=
  AlgEquiv.ofAlgHom (lt p) (lt p⁻¹) (by rw [lt_mul, inv_mul_cancel, lt_one]) (by rw [lt_mul, mul_inv_cancel, lt_one])

theorem cj_fixed {p : Pts R A R} {a : A} (h : rt p a = lt p a) : cj p a = a := by
  rw [cj_eq, AlgHom.comp_apply, h]
  exact (DFunLike.congr_fun (lt_mul p⁻¹ p) a).trans (by rw [mul_inv_cancel, lt_one]; rfl)

theorem counit_idP : (Pts.map (Bialgebra.counitAlgHom R A) idP : Pts R A R) = 1 := AlgHom.ext fun _ => rfl

theorem eta_self (p : Pts R A R) : eta R p = p := AlgHom.ext fun _ => rfl

theorem counit_cj (p : Pts R A R) (a : A) : counit (R := R) (cj p a) = counit (R := R) a := by
  have h : (Pts.map (Bialgebra.counitAlgHom R A) (eta A p⁻¹ * idP * eta A p) : Pts R A R) = 1 := by
    rw [map_mul, map_mul, map_eta, map_eta, eta_self, eta_self, counit_idP, mul_one, inv_mul_cancel]
  exact DFunLike.congr_fun (F := A →ₐ[R] R) h a

theorem counit_rt (p : Pts R A R) (a : A) : counit (R := R) (rt p a) = p.toAlgHom a := by
  have h : (Pts.map (Bialgebra.counitAlgHom R A) (idP * eta A p) : Pts R A R) = p := by
    rw [map_mul, map_eta, eta_self, counit_idP, one_mul]
  exact DFunLike.congr_fun (F := A →ₐ[R] R) h a

theorem counit_lt (p : Pts R A R) (a : A) : counit (R := R) (lt p a) = p.toAlgHom a := by
  have h : (Pts.map (Bialgebra.counitAlgHom R A) (eta A p * idP) : Pts R A R) = p := by
    rw [map_mul, map_eta, eta_self, counit_idP, mul_one]
  exact DFunLike.congr_fun (F := A →ₐ[R] R) h a

/-- A map of bialgebras commutes with conjugation by a point of the target. -/
theorem comap_cj (r : B →ₐc[R] A) (p : Pts R A R) (b : B) : r (cj (comap r p) b) = cj p (r b) := by
  have h : (Pts.map (r : B →ₐ[R] A) (eta B (comap r p)⁻¹ * idP * eta B (comap r p)) : Pts R B A) =
      comap r (eta A p⁻¹ * idP * eta A p) := by
    rw [map_mul, map_mul, map_eta, map_eta, map_mul, map_mul, ← map_inv (comap r)]
    rfl
  exact DFunLike.congr_fun (F := B →ₐ[R] A) h b

theorem swap (f g : A →ₗ[R] R) (a : A) : f (lo g a) = g (ro f a) := by
  have h : f ∘ₗ (TensorProduct.rid R A).toLinearMap ∘ₗ g.lTensor A = g ∘ₗ (TensorProduct.lid R A).toLinearMap ∘ₗ f.rTensor A :=
    TensorProduct.ext' fun a b => by simp [mul_comm]
  exact LinearMap.congr_fun h _

theorem rt_eq (p : Pts R A R) (a : A) : rt p a = lo p.toAlgHom.toLinearMap a := by
  have h : (Algebra.TensorProduct.productMap (AlgHom.id R A) (eta A p).toAlgHom).toLinearMap =
      (TensorProduct.rid R A).toLinearMap ∘ₗ p.toAlgHom.toLinearMap.lTensor A := TensorProduct.ext' fun a b => by
    rw [AlgHom.toLinearMap_apply, Algebra.TensorProduct.productMap_apply_tmul]
    exact (mul_comm _ _).trans (Algebra.smul_def (p.toAlgHom b) a).symm
  exact LinearMap.congr_fun h _

theorem lt_eq (p : Pts R A R) (a : A) : lt p a = ro p.toAlgHom.toLinearMap a := by
  have h : (Algebra.TensorProduct.productMap (eta A p).toAlgHom (AlgHom.id R A)).toLinearMap =
      (TensorProduct.lid R A).toLinearMap ∘ₗ p.toAlgHom.toLinearMap.rTensor A := TensorProduct.ext' fun a b => by
    rw [AlgHom.toLinearMap_apply, Algebra.TensorProduct.productMap_apply_tmul]
    exact (Algebra.smul_def (p.toAlgHom a) b).symm
  exact LinearMap.congr_fun h _

theorem integral_cj {h : A →ₗ[R] R} (i : IsIntegral₂ h) (p : Pts R A R) (a : A) : h (cj p a) = h a := by
  have h1 : ∀ (p : Pts R A R) a, h (rt p a) = h a := fun p a => by
    rw [rt_eq, swap, i.2, map_smul, AlgHom.toLinearMap_apply, map_one, smul_eq_mul, mul_one]
  have h2 : ∀ (p : Pts R A R) a, h (lt p a) = h a := fun p a => by
    rw [lt_eq, ← swap, i.1, map_smul, AlgHom.toLinearMap_apply, map_one, smul_eq_mul, mul_one]
  rw [cj_eq, AlgHom.comp_apply, h2, h1]

variable (R A) in
/-- **The vacuum functional** `α ↦ ε(α(1))`. -/
noncomputable def phi : Module.End R A →ₗ[R] R := counit ∘ₗ LinearMap.applyₗ 1

theorem phi_apply (α : Module.End R A) : phi R A α = counit (R := R) (α 1) := rfl

/-- The action of an automorphism on the endomorphisms, `α ↦ σ α σ⁻¹`. -/
def adE (σ : A ≃ₐ[R] A) (α : Module.End R A) : Module.End R A := σ.toLinearMap ∘ₗ α ∘ₗ σ.symm.toLinearMap

theorem adE_one (σ : A ≃ₐ[R] A) (α : Module.End R A) : adE σ α 1 = σ (α 1) := congrArg (fun a => σ (α a)) (map_one σ.symm)

theorem adE_mulLeft (σ : A ≃ₐ[R] A) (f : A) : adE σ (LinearMap.mulLeft R f) = LinearMap.mulLeft R (σ f) := LinearMap.ext fun a => by
  change σ (f * σ.symm a) = σ f * a
  rw [map_mul, σ.apply_symm_apply]

theorem phi_translate (p : Pts R A R) (α : Module.End R A) :
    phi R A (adE (rtE p) α) = p.toAlgHom (α 1) ∧ phi R A (adE (ltE p) α) = p.toAlgHom (α 1) := by
  rw [phi_apply, phi_apply, adE_one, adE_one]
  exact ⟨counit_rt p _, counit_lt p _⟩

theorem phi_translate_iff (p : Pts R A R) :
    ((∀ α, phi R A (adE (rtE p) α) = phi R A α) ↔ p = 1) ∧ ((∀ α, phi R A (adE (ltE p) α) = phi R A α) ↔ p = 1) := by
  have k : (∀ α : Module.End R A, p.toAlgHom (α 1) = phi R A α) ↔ p = 1 := by
    refine ⟨fun h => AlgHom.ext fun a => ?_, fun h α => by subst h; rfl⟩
    have e := h (LinearMap.mulLeft R a)
    rwa [phi_apply, LinearMap.mulLeft_apply, mul_one] at e
  rw [← k]
  exact ⟨forall_congr' fun α => by rw [(phi_translate p α).1], forall_congr' fun α => by rw [(phi_translate p α).2]⟩

/-- The vacuum functional on the operators of a Lie algebra that kill constants is the counit of the enveloping algebra. -/
theorem phi_enveloping {g : Type*} [LieRing g] [LieAlgebra R g] (ρ : g →ₗ⁅R⁆ Module.End R A) (hρ : ∀ X, ρ X 1 = 0)
    (w : UniversalEnvelopingAlgebra R g) :
    phi R A (UniversalEnvelopingAlgebra.lift R ρ w) = UniversalEnvelopingAlgebra.lift R (0 : g →ₗ⁅R⁆ R) w := by
  let S : Subalgebra R (UniversalEnvelopingAlgebra R g) :=
    { carrier := {w | UniversalEnvelopingAlgebra.lift R ρ w 1 = algebraMap R A (UniversalEnvelopingAlgebra.lift R (0 : g →ₗ⁅R⁆ R) w)}
      mul_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        rw [map_mul, Module.End.mul_apply, hb, Algebra.algebraMap_eq_smul_one, map_smul, ha, map_mul, map_mul, Algebra.smul_def, mul_comm]
      add_mem' := fun {a b} ha hb => by
        simp only [Set.mem_setOf_eq] at ha hb ⊢
        rw [map_add, LinearMap.add_apply, ha, hb, map_add, map_add]
      algebraMap_mem' := fun r => by
        simp only [Set.mem_setOf_eq]
        rw [AlgHom.commutes, AlgHom.commutes, Module.algebraMap_end_apply, Algebra.algebraMap_self_apply, Algebra.algebraMap_eq_smul_one] }
  let k : UniversalEnvelopingAlgebra R g →ₐ[R] S := UniversalEnvelopingAlgebra.lift R
    { toFun := fun X => ⟨UniversalEnvelopingAlgebra.ι R X, by
        change UniversalEnvelopingAlgebra.lift R ρ _ 1 = algebraMap R A (UniversalEnvelopingAlgebra.lift R (0 : g →ₗ⁅R⁆ R) _)
        rw [UniversalEnvelopingAlgebra.lift_ι_apply, UniversalEnvelopingAlgebra.lift_ι_apply, hρ, LieHom.zero_apply, map_zero]⟩
      map_add' := fun X Y => Subtype.ext (map_add _ X Y)
      map_smul' := fun r X => Subtype.ext (map_smul _ r X)
      map_lie' := fun {X Y} => Subtype.ext (LieHom.map_lie _ X Y) }
  have hk : S.val.comp k = AlgHom.id R _ := UniversalEnvelopingAlgebra.hom_ext R (LieHom.ext fun X =>
    congrArg Subtype.val (UniversalEnvelopingAlgebra.lift_ι_apply R _ X))
  have m : w ∈ S := (show ((k w : S) : UniversalEnvelopingAlgebra R g) = w from DFunLike.congr_fun hk w) ▸ (k w).2
  change counit (R := R) (UniversalEnvelopingAlgebra.lift R ρ w 1) = _
  rw [show UniversalEnvelopingAlgebra.lift R ρ w 1 = _ from m, Bialgebra.counit_algebraMap]

end Points

section Tower

variable {R : Type u} [CommRing R] (A : CommHopf.{u, v} R)

/-- The restriction `rₙ : Aₙ → A₀` to the level `0`. -/
noncomputable def toZero : ∀ n, (tower A n).carrier →ₐc[R] (tower A 0).carrier
  | 0 => BialgHom.id R _
  | n + 1 => (toZero n).comp (towerRetr A n)

/-- The endomorphism of the level below: `α ↦ r α ℓ`. -/
noncomputable def desc (n : ℕ) (α : Module.End R (tower A (n + 1)).carrier) : Module.End R (tower A n).carrier :=
  (towerRetr A n : _ →ₐ[R] _).toLinearMap ∘ₗ α ∘ₗ (towerIncl A n : _ →ₐ[R] _).toLinearMap

theorem desc_one (n : ℕ) (α : Module.End R (tower A (n + 1)).carrier) : desc A n α 1 = towerRetr A n (α 1) :=
  congrArg (fun a => towerRetr A n (α a)) (map_one (towerIncl A n))

theorem phi_desc (n : ℕ) (α : Module.End R (tower A (n + 1)).carrier) :
    phi R (tower A n).carrier (desc A n α) = phi R (tower A (n + 1)).carrier α := by
  rw [phi_apply, phi_apply, desc_one, CoalgHomClass.counit_comp_apply]

/-- A compatible family is determined by its part at level `0`. -/
theorem family_unique {ψ χ : ∀ n, Module.End R (tower A n).carrier → R} (h1 : ∀ n α, ψ n (desc A n α) = ψ (n + 1) α)
    (h2 : ∀ n α, χ n (desc A n α) = χ (n + 1) α) (h0 : ψ 0 = χ 0) : ψ = χ := by
  funext n
  induction n with
  | zero => exact h0
  | succ n ih => funext α; rw [← h1, ← h2, ih]

/-- **The vacuum functional of the tower.** -/
theorem vacuum_every_item :
    (∀ n α, phi R (tower A n).carrier α = counit (R := R) (α 1)) ∧
    (∀ n α, phi R (tower A n).carrier (desc A n α) = phi R (tower A (n + 1)).carrier α) ∧
    (∀ ψ : ∀ n, Module.End R (tower A n).carrier → R, (∀ n α, ψ n (desc A n α) = ψ (n + 1) α) →
      ψ 0 = phi R (tower A 0).carrier → ∀ n α, ψ n α = phi R (tower A n).carrier α) ∧
    (∀ n, phi R (tower A n).carrier LinearMap.id = 1) ∧
    (∀ n f, phi R (tower A n).carrier (LinearMap.mulLeft R f) = counit (R := R) f) ∧
    (∀ n (D : Derivation R (tower A n).carrier (tower A n).carrier), phi R (tower A n).carrier D.toLinearMap = 0) ∧
    (∀ n (g : Type u) [LieRing g] [LieAlgebra R g] (ρ : g →ₗ⁅R⁆ Derivation R (tower A n).carrier (tower A n).carrier)
      (ρ' : g →ₗ⁅R⁆ Module.End R (tower A n).carrier), (∀ X, ρ' X = (ρ X).toLinearMap) →
      ∀ w, phi R (tower A n).carrier (UniversalEnvelopingAlgebra.lift R ρ' w) = UniversalEnvelopingAlgebra.lift R (0 : g →ₗ⁅R⁆ R) w) ∧
    (∀ n (p : Pts R (tower A n).carrier R) α, phi R (tower A n).carrier (adE (cjE p) α) = phi R (tower A n).carrier α) ∧
    ∀ n (p : Pts R (tower A n).carrier R),
      ((∀ α, phi R (tower A n).carrier (adE (rtE p) α) = phi R (tower A n).carrier α) ↔ p = 1) ∧
      ((∀ α, phi R (tower A n).carrier (adE (ltE p) α) = phi R (tower A n).carrier α) ↔ p = 1) := by
  refine ⟨fun _ _ => rfl, phi_desc A, fun ψ h1 h0 n α => congrFun (congrFun (family_unique A h1 (phi_desc A) h0) n) α,
    fun n => Bialgebra.counit_one, fun n f => ?_, fun n D => ?_, fun n g _ _ ρ ρ' h w => phi_enveloping ρ' (fun X => ?_) w, fun n p α => ?_,
    fun n p => phi_translate_iff p⟩
  · rw [phi_apply, LinearMap.mulLeft_apply, mul_one]
  · exact (congrArg (counit (R := R)) D.map_one_eq_zero).trans (map_zero _)
  · rw [h]; exact (ρ X).map_one_eq_zero
  · rw [phi_apply, adE_one]; exact counit_cj p _

/-- **The functionals of an integral**: `hₙ(α) = h(rₙ(α(1)))`. -/
theorem second_functional {h : (tower A 0).carrier →ₗ[R] R} (i : IsIntegral₂ h) (h1 : h 1 = 1) :
    ∃ H : ∀ n, Module.End R (tower A n).carrier →ₗ[R] R, (∀ α, H 0 α = h (α 1)) ∧ (∀ n, H n LinearMap.id = 1) ∧
      (∀ n α, H n (desc A n α) = H (n + 1) α) ∧
      ∀ n (p : Pts R (tower A 0).carrier R) α, H n (adE (cjE (comap (toZero A n) p)) α) = H n α := by
  refine ⟨fun n => h ∘ₗ (toZero A n : _ →ₐ[R] _).toLinearMap ∘ₗ LinearMap.applyₗ 1, fun α => rfl, fun n => ?_, fun n α => ?_,
    fun n p α => ?_⟩
  · exact (congrArg h (map_one (toZero A n))).trans h1
  · change h (toZero A n (desc A n α 1)) = h (toZero A n (towerRetr A n (α 1)))
    rw [desc_one]
  · change h (toZero A n (adE (cjE (comap (toZero A n) p)) α 1)) = h (toZero A n (α 1))
    rw [adE_one]
    exact (congrArg h (comap_cj (toZero A n) p _)).trans (integral_cj i p _)

end Tower

end MathlibExt.VacuumFunctional
