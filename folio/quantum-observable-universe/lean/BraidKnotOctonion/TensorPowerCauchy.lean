import BraidKnotOctonion.HeckeCauchyPairing
import BraidKnotOctonion.QuantumGLNotRootOfUnity
import BraidKnotOctonion.WeylModuleSeparatedRing
import MathlibExt.PiTensorMonomialBasis
import MathlibExt.PiTensorOfTensor

/-!
# The Cauchy decomposition of the symmetric tensors of `V ⊗ W`

`R` is a commutative ring in which `n!` is a unit, `n = m + 1`, and `V_λ`, `λ ⊢ n`, are the
seminormal modules of the symmetric group `S_n` over `R`.

* `cauchy`: **for all `R`-modules `V`, `W`, the symmetric tensors of `(V ⊗ W)^{⊗ n}` are**
  `⨁_λ Hom_{S_n} (V_λ, V^{⊗ n}) ⊗ Hom_{S_n} (V_λ, W^{⊗ n})`. The isomorphism is given by
  `f ⊗ g ↦ ∑ᵢ f (b i) ⊗ g (b' i)`, with two bases of `V_λ` that do not depend on `V`, `W`; so it
  commutes with linear maps of `V` and `W` (`sum_multMap`).
* `multiplicity_free`: for `V = R^d` the module `Hom_{S_n} (V_λ, V^{⊗ n})` is free, with rank the
  number of semistandard tableaux of shape `λ` with `d` letters.
* `cauchy_decomposition`: both facts, and the naturality, in one statement.
* `cauchy_three`: three factors, with `V` of rank two and `W` of rank three. The ranks for
  `λ = (3), (2,1), (1,1,1)` are `4, 2, 0` and `10, 8, 1`, and the symmetric tensors have rank
  `4 · 10 + 2 · 8 + 0 · 1 = 56`.

-- Ref: [fulton-harris1991] §6.1
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.CauchyPairing

open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.SemisimpleCriterion hiding rep rep_σ rep_qJM repAll repAll_apply repAll_bijective
  repAll_surjective diagAlg isUnit_coupling single_elem_mem single_elem_self_mem
open MathlibExt.SplitPairing MathlibExt.PiTensor QOU.SchurWeyl.TableauCount
open scoped TensorProduct

universe u v w

noncomputable section

variable {R : Type u} [CommRing R]

/-! ## Tensor powers as modules of the symmetric group -/

/-- `V^{⊗ n}`, with the group algebra of `S_n` acting by permutations of the factors. -/
def PowMod (R : Type u) (V : Type v) [CommRing R] [AddCommGroup V] [Module R V] (n : ℕ) :
    Type (max u v) := Pow R V n

section Action

variable (V : Type v) [AddCommGroup V] [Module R V] (n : ℕ)

instance : AddCommGroup (PowMod R V n) := inferInstanceAs (AddCommGroup (Pow R V n))
instance : Module R (PowMod R V n) := inferInstanceAs (Module R (Pow R V n))

instance : Module (MonoidAlgebra R (Equiv.Perm (Fin n))) (PowMod R V n) :=
  Module.compHom (Pow R V n) (perm R V n).asAlgebraHom.toRingHom

variable {V n} in
theorem powMod_smul (a : MonoidAlgebra R (Equiv.Perm (Fin n))) (t : PowMod R V n) :
    a • t = (perm R V n).asAlgebraHom a t := rfl

variable {V n} in
theorem powMod_of_smul (σ : Equiv.Perm (Fin n)) (t : PowMod R V n) :
    MonoidAlgebra.of R _ σ • t = perm R V n σ t := by
  rw [powMod_smul, Representation.asAlgebraHom_of]

instance : IsScalarTower R (MonoidAlgebra R (Equiv.Perm (Fin n))) (PowMod R V n) where
  smul_assoc r a t := by rw [powMod_smul, powMod_smul, map_smul]; rfl

variable (R) in
/-- The symmetric tensors: those fixed by all permutations of the factors. -/
def symTensors : Submodule R (Pow R V n) where
  carrier := {t | ∀ σ, perm R V n σ t = t}
  add_mem' ht hu σ := by rw [map_add, ht σ, hu σ]
  zero_mem' σ := map_zero _
  smul_mem' c t ht σ := by rw [map_smul, ht σ]

variable (W : Type w) [AddCommGroup W] [Module R W]

/-- The symmetric tensors of `V ⊗ W` are the invariants in `V^{⊗ n} ⊗ W^{⊗ n}`. -/
def symEquiv : symTensors R (V ⊗[R] W) n
    ≃ₗ[R] invariants R (Equiv.Perm (Fin n)) (PowMod R V n) (PowMod R W n) :=
  LinearEquiv.ofSubmodules (distrib R V W n) _ _ (by
    have hd : ∀ (σ : Equiv.Perm (Fin n)) (t : Pow R V n ⊗[R] Pow R W n),
        diagAct R _ (PowMod R V n) (PowMod R W n) σ t
          = TensorProduct.map (perm R V n σ) (perm R W n σ) t := fun σ t => by
      have h1 : Algebra.lsmul R R (PowMod R V n) (MonoidAlgebra.of R _ σ) = perm R V n σ :=
        LinearMap.ext (powMod_of_smul σ)
      have h2 : Algebra.lsmul R R (PowMod R W n) (MonoidAlgebra.of R _ σ) = perm R W n σ :=
        LinearMap.ext (powMod_of_smul σ)
      rw [diagAct, h1, h2]
      rfl
    ext t
    constructor
    · rintro ⟨s, hs, rfl⟩ σ
      exact (hd σ _).trans ((distrib_perm n σ s).symm.trans (congrArg _ (hs σ)))
    · intro ht
      refine ⟨(distrib R V W n).symm t, fun σ => (distrib R V W n).injective ?_,
        (distrib R V W n).apply_symm_apply t⟩
      rw [distrib_perm, LinearEquiv.apply_symm_apply]
      exact (hd σ t).symm.trans (ht σ))

theorem symEquiv_coe (t : symTensors R (V ⊗[R] W) n) :
    (show Pow R V n ⊗[R] Pow R W n from (symEquiv V n W t).1) = distrib R V W n t := rfl

end Action

/-! ## The decomposition -/

variable {m : ℕ} (h : IsUnit ((m + 1).factorial : R))

/-- The multiplicity module `Hom_{S_n} (V_λ, V^{⊗ n})`, `n = m + 1`. -/
abbrev Mult (V : Type v) [AddCommGroup V] [Module R V] (lam : Nat.Partition (m + 1)) : Type _ :=
  YoungModule h lam →ₗ[MonoidAlgebra R (G m)] PowMod R V (m + 1)

/-- **The Cauchy decomposition.** If `n!` is a unit of `R`, `n = m + 1`, then for all modules `V`,
`W` the symmetric tensors of `(V ⊗ W)^{⊗ n} = V^{⊗ n} ⊗ W^{⊗ n}` are the direct sum over the
partitions `λ` of `n` of `Hom_{S_n} (V_λ, V^{⊗ n}) ⊗ Hom_{S_n} (V_λ, W^{⊗ n})`. -/
theorem cauchy : ∃ b b' : ∀ lam, Module.Basis
    (SeminormalGeneral.SYT (partitionShape lam) (m + 1)) R (YoungModule h lam),
    ∀ (V : Type v) (W : Type w) [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W],
    ∃ e : (∀ lam, Mult h V lam ⊗[R] Mult h W lam) ≃ₗ[R] symTensors R (V ⊗[R] W) (m + 1),
      ∀ lam f g, distrib R V W (m + 1) (e (Pi.single lam (f ⊗ₜ g)))
        = ∑ i, (show Pow R V (m + 1) from f (b lam i))
            ⊗ₜ (show Pow R W (m + 1) from g (b' lam i)) := by
  obtain ⟨b, b', hb⟩ := invariantsPairing.{max u v, max u w} h
  refine ⟨b, b', fun V W _ _ _ _ => ?_⟩
  obtain ⟨e, he⟩ := hb (PowMod R V (m + 1)) (PowMod R W (m + 1))
  refine ⟨e.trans (symEquiv V (m + 1) W).symm, fun lam f g => ?_⟩
  refine Eq.trans ?_ (he lam f g)
  exact congrArg Subtype.val ((symEquiv V (m + 1) W).apply_symm_apply _)

section Natural

variable {V V' : Type v} [AddCommGroup V] [Module R V] [AddCommGroup V'] [Module R V']

/-- A linear map `φ : V → V'` acts on the multiplicity modules through `φ^{⊗ n}`. -/
def multMap (lam : Nat.Partition (m + 1)) (φ : V →ₗ[R] V') : Mult h V lam →ₗ[R] Mult h V' lam where
  toFun f :=
    { toFun := fun x => PiTensorProduct.map (fun _ => φ) (f x)
      map_add' := fun x y => by rw [map_add]; exact map_add _ _ _
      map_smul' := fun a x => by
        rw [map_smul, RingHom.id_apply]
        let α : MonoidAlgebra R (G m) →ₗ[R] Pow R V' (m + 1) :=
          (PiTensorProduct.map fun _ => φ).comp
            ((Algebra.lsmul R R (PowMod R V (m + 1))).toLinearMap.flip (f x))
        let β : MonoidAlgebra R (G m) →ₗ[R] Pow R V' (m + 1) :=
          (Algebra.lsmul R R (PowMod R V' (m + 1))).toLinearMap.flip
            (PiTensorProduct.map (fun _ => φ) (f x))
        have key : α = β := by
          refine MonoidAlgebra.lhom_ext' fun σ => LinearMap.ext_ring ?_
          show PiTensorProduct.map (fun _ => φ) (MonoidAlgebra.of R (G m) σ • f x)
            = MonoidAlgebra.of R (G m) σ • (show PowMod R V' (m + 1) from
              PiTensorProduct.map (fun _ => φ) (f x))
          rw [powMod_of_smul, powMod_of_smul]
          exact map_perm (m + 1) φ σ (f x)
        exact LinearMap.congr_fun key a }
  map_add' f g := LinearMap.ext fun x => map_add (PiTensorProduct.map fun _ => φ) (f x) (g x)
  map_smul' r f := LinearMap.ext fun x => map_smul (PiTensorProduct.map fun _ => φ) r (f x)

variable {W W' : Type w} [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']

/-- The formula of `cauchy` commutes with linear maps `φ : V → V'` and `ψ : W → W'`. -/
theorem sum_multMap {lam : Nat.Partition (m + 1)} {ι : Type*} [Fintype ι]
    (b b' : ι → YoungModule h lam)
    (φ : V →ₗ[R] V') (ψ : W →ₗ[R] W') (f : Mult h V lam) (g : Mult h W lam) :
    ∑ i, (show Pow R V' (m + 1) from multMap h lam φ f (b i))
        ⊗ₜ[R] (show Pow R W' (m + 1) from multMap h lam ψ g (b' i))
      = TensorProduct.map (PiTensorProduct.map fun _ => φ) (PiTensorProduct.map fun _ => ψ)
        (∑ i, (show Pow R V (m + 1) from f (b i)) ⊗ₜ (show Pow R W (m + 1) from g (b' i))) := by
  rw [map_sum]; rfl

end Natural

/-! ## The ranks -/

section Rank

open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL_σ)
open QOU.SchurWeyl.SeparatedRing Module.SplitIsotypic PiTensorMonomialBasis

variable {d : ℕ}

/-- The coordinates on `(R^d)^{⊗ n}` in the basis of words. -/
def coords (R : Type u) [CommRing R] (d m : ℕ) :
    PowMod R (Fin d → R) (m + 1) ≃ₗ[R] Tensor R d (m + 1) :=
  monoEquiv (R := R) (α := Fin (m + 1)) (κ := Fin d)

theorem coords_perm (σ : G m) (t : PowMod R (Fin d → R) (m + 1)) (w : Fin (m + 1) → Fin d) :
    coords R d m (perm R (Fin d → R) (m + 1) σ t) w = coords R d m t (w ∘ σ) := by
  have key : (LinearMap.proj w).comp ((coords R d m).toLinearMap ∘ₗ perm R (Fin d → R) (m + 1) σ)
      = (LinearMap.proj (w ∘ σ)).comp (coords R d m).toLinearMap := by
    refine PiTensorProduct.ext (MultilinearMap.ext fun v => ?_)
    show coords R d m (perm R (Fin d → R) (m + 1) σ (PiTensorProduct.tprod R v)) w
      = coords R d m (PiTensorProduct.tprod R v) (w ∘ σ)
    rw [perm_tprod]
    show toMono (PiTensorProduct.tprod R _) w = toMono (PiTensorProduct.tprod R v) (w ∘ σ)
    rw [toMono_tprod, toMono_tprod]
    exact (Equiv.prod_comp σ fun i => v (σ.symm i) (w i)).symm.trans (by simp)
  exact LinearMap.congr_fun key t

/-- In the coordinates by words, the group algebra acts as `H_n(1)` does through Jimbo's formula. -/
theorem coords_groupEquiv_smul (x : H (1 : Rˣ) m) (t : PowMod R (Fin d → R) (m + 1)) :
    coords R d m (groupEquiv R m x • t) = act d m 1 x (coords R d m t) := by
  have key : (LinearEquiv.conjAlgEquiv R (coords R d m)).toAlgHom.comp
      ((Algebra.lsmul R R (PowMod R (Fin d → R) (m + 1))).comp (groupEquiv R m).toAlgHom)
      = act d m 1 := by
    refine Hecke.hom_ext R _ _ m fun i => LinearMap.ext fun v => funext fun w => ?_
    show coords R d m (groupEquiv R m (Hecke.σ R _ _ m i) • (coords R d m).symm v) w = _
    rw [groupEquiv_σ, powMod_of_smul, coords_perm, LinearEquiv.apply_symm_apply, act, rhoGL_σ,
      QuantumGL.braidEnd_apply_word]
    split_ifs with h1 h2
    · rw [Units.val_one, one_mul]
      congr 1
      funext k
      simp only [Function.comp_apply, Equiv.swap_apply_def]
      split_ifs with h3 h4
      · rw [h3, h1]
      · rw [h4, h1]
      · rfl
    · simp
    · simp
  have := LinearMap.congr_fun (AlgHom.congr_fun key x) (coords R d m t)
  rw [← this]
  show _ = coords R d m (groupEquiv R m x • (coords R d m).symm (coords R d m t))
  rw [LinearEquiv.symm_apply_apply]

theorem unitA_eq (h1 : QIntUnits (1 : Rˣ) (m + 1)) (lam : Nat.Partition (m + 1))
    (S T : SeminormalGeneral.SYT (partitionShape lam) (m + 1)) :
    unitA (wed h1) lam S T = unit (splitting h1) lam S T := by
  refine (wed h1).injective ?_
  rw [W_unitA]
  funext nu
  ext A B
  rw [wed_apply]
  have e : rep h1 (partitionShape nu) (unit (splitting h1) lam S T)
      = (Pi.single lam (elem S T) : Blocks R m) nu :=
    congrFun ((splitting h1).apply_symm_apply (Pi.single lam (elem S T))) nu
  rw [e]
  by_cases hn : nu = lam
  · subst hn
    rw [Pi.single_eq_same, Pi.single_eq_same, elem_apply]
    by_cases hA : S = A
    · subst hA
      by_cases hB : T = B
      · subst hB; simp
      · simp [hB]
    · simp [hA, Pi.single_apply, Ne.symm hA]
  · rw [Pi.single_eq_of_ne hn, Pi.single_eq_of_ne hn]; rfl

/-- **The multiplicity modules of `(R^d)^{⊗ n}` are free**, with a basis indexed by the semistandard
tableaux of shape `λ` with `d` letters. -/
theorem multiplicity_free (d : ℕ) (lam : Nat.Partition (m + 1)) :
    Nonempty (Mult h (Fin d → R) lam ≃ₗ[R]
      ({T : MajStandardization.Cell (partitionShape lam) → Fin d // IsSemistandard T} → R)) := by
  set h1 := qIntUnits_one_iff.2 h
  choose b _ using fun lam => exists_true_iff_nonempty.2 (nonempty_syt (m := m) lam)
  obtain ⟨e⟩ := weyl_module_free (d := d) h1 b lam
  refine ⟨((matrixUnits (groupSplitting h)).homEquiv lam (b lam)).trans
    ((LinearEquiv.ofSubmodules (coords R d m) _ _ ?_).trans e)⟩
  have hc : ∀ t, coords R d m (unit (groupSplitting h) lam (b lam) (b lam) • t)
      = E (wed h1) (act d m 1) lam (b lam) (b lam) (coords R d m t) := fun t => by
    rw [E, unitA_eq]
    exact coords_groupEquiv_smul (unit (splitting h1) lam (b lam) (b lam)) t
  ext y
  constructor
  · rintro ⟨_, ⟨t, rfl⟩, rfl⟩
    exact ⟨coords R d m t, (hc t).symm⟩
  · rintro ⟨z, rfl⟩
    refine ⟨_, ⟨(coords R d m).symm z, rfl⟩, ?_⟩
    refine (hc _).trans ?_
    rw [LinearEquiv.apply_symm_apply]

theorem finrank_mult [Nontrivial R] (d : ℕ) (lam : Nat.Partition (m + 1)) :
    Module.finrank R (Mult h (Fin d → R) lam) = tabCount (partitionShape lam) d := by
  obtain ⟨e⟩ := multiplicity_free h d lam
  haveI := Fintype.ofFinite
    {T : MajStandardization.Cell (partitionShape lam) → Fin d // IsSemistandard T}
  rw [e.finrank_eq, Module.finrank_fintype_fun_eq_card, ← Nat.card_eq_fintype_card,
    card_semistandard]

include h in
/-- **The Cauchy decomposition for `R^d ⊗ R^{d'}`**: the symmetric tensors are free, and their rank
is the sum over `λ` of the products of the numbers of semistandard tableaux. -/
theorem finrank_symTensors [Nontrivial R] (d d' : ℕ) :
    Module.finrank R (symTensors R ((Fin d → R) ⊗[R] (Fin d' → R)) (m + 1))
      = ∑ lam : Nat.Partition (m + 1),
          tabCount (partitionShape lam) d * tabCount (partitionShape lam) d' := by
  obtain ⟨b, b', hb⟩ := cauchy.{u, u, u} h
  obtain ⟨e, -⟩ := hb (Fin d → R) (Fin d' → R)
  haveI : ∀ d lam, Module.Free R (Mult h (Fin d → R) lam) := fun d lam =>
    (multiplicity_free h d lam).elim fun e => Module.Free.of_equiv e.symm
  haveI : ∀ d lam, Module.Finite R (Mult h (Fin d → R) lam) := fun d lam =>
    (multiplicity_free h d lam).elim fun e => Module.Finite.equiv e.symm
  rw [← e.finrank_eq, Module.finrank_pi_fintype]
  exact Finset.sum_congr rfl fun lam _ => by
    rw [Module.finrank_tensorProduct, finrank_mult, finrank_mult]

/-- **The Cauchy decomposition is natural and free on free modules.** If `n!` is a unit of `R`,
`n = m + 1`, there are isomorphisms
`⨁_λ Hom_{S_n} (V_λ, V^{⊗ n}) ⊗ Hom_{S_n} (V_λ, W^{⊗ n}) ≃ Sym^n (V ⊗ W)` for all modules `V`, `W`,
which commute with all linear maps of `V` and of `W`; and `Hom_{S_n} (V_λ, (R^d)^{⊗ n})` is free,
with a basis indexed by the semistandard tableaux of shape `λ` with `d` letters. -/
theorem cauchy_decomposition :
    (∃ e : ∀ (V : Type v) (W : Type w) [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W],
        (∀ lam, Mult h V lam ⊗[R] Mult h W lam) ≃ₗ[R] symTensors R (V ⊗[R] W) (m + 1),
      ∀ (V V' : Type v) (W W' : Type w) [AddCommGroup V] [Module R V] [AddCommGroup V']
        [Module R V'] [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']
        (φ : V →ₗ[R] V') (ψ : W →ₗ[R] W') (x : ∀ lam, Mult h V lam ⊗[R] Mult h W lam),
        (e V' W' fun lam => TensorProduct.map (multMap h lam φ) (multMap h lam ψ) (x lam)
          : Pow R (V' ⊗[R] W') (m + 1))
          = PiTensorProduct.map (fun _ => TensorProduct.map φ ψ) (e V W x).1) ∧
    ∀ (d : ℕ) (lam : Nat.Partition (m + 1)), Nonempty (Mult h (Fin d → R) lam ≃ₗ[R]
      ({T : MajStandardization.Cell (partitionShape lam) → Fin d // IsSemistandard T} → R)) := by
  refine ⟨?_, multiplicity_free h⟩
  obtain ⟨b, b', hb⟩ := cauchy.{u, v, w} h
  choose e he using hb
  refine ⟨fun V W _ _ _ _ => e V W, fun V V' W W' _ _ _ _ _ _ _ _ φ ψ x => ?_⟩
  let l : (∀ lam, Mult h V lam ⊗[R] Mult h W lam) →ₗ[R] Pow R (V' ⊗[R] W') (m + 1) :=
    (symTensors R (V' ⊗[R] W') (m + 1)).subtype.comp ((e V' W').toLinearMap.comp
      (LinearMap.pi fun lam => (TensorProduct.map (multMap h lam φ) (multMap h lam ψ)).comp
        (LinearMap.proj lam)))
  let r : (∀ lam, Mult h V lam ⊗[R] Mult h W lam) →ₗ[R] Pow R (V' ⊗[R] W') (m + 1) :=
    (PiTensorProduct.map fun _ => TensorProduct.map φ ψ).comp
      ((symTensors R (V ⊗[R] W) (m + 1)).subtype.comp (e V W).toLinearMap)
  have key : l = r := by
    refine LinearMap.pi_ext' fun lam => TensorProduct.ext' fun f g => ?_
    apply (distrib R V' W' (m + 1)).injective
    have h1 : (fun mu => TensorProduct.map (multMap h mu φ) (multMap h mu ψ)
        ((Pi.single lam (f ⊗ₜ[R] g) : ∀ lam, Mult h V lam ⊗[R] Mult h W lam) mu))
        = Pi.single lam (multMap h lam φ f ⊗ₜ[R] multMap h lam ψ g) := by
      funext mu
      by_cases hm : mu = lam
      · subst hm; rw [Pi.single_eq_same, Pi.single_eq_same, TensorProduct.map_tmul]
      · rw [Pi.single_eq_of_ne hm, Pi.single_eq_of_ne hm, map_zero]
    refine (congrArg (fun y => distrib R V' W' (m + 1) (e V' W' y).1) h1).trans ?_
    rw [he V' W' lam (multMap h lam φ f) (multMap h lam ψ g), sum_multMap, ← he V W lam f g]
    exact (distrib_map (m + 1) φ ψ _).symm
  exact LinearMap.congr_fun key x

end Rank

/-! ## Three factors -/

/-- **Spin and flavour of three quarks.** Let `6` be a unit of `R`, `A = R²` and `B = R³`, and let
`a = (3)`, `b = (2, 1)`, `c = (1, 1, 1)`. The symmetric tensors of `(A ⊗ B)^{⊗ 3}` are the direct
sum of the `Hom (V_λ, A^{⊗ 3}) ⊗ Hom (V_λ, B^{⊗ 3})`, naturally in `A` and `B` (`cauchy`), and the
ranks of the factors are `4, 10` for `a`, `2, 8` for `b` and `0, 1` for `c`. So spin `3/2` (rank
`4`) occurs with the decuplet, spin `1/2` (rank `2`) with the octet, and the singlet does not occur.
-/
theorem cauchy_three [Nontrivial R] (h6 : IsUnit ((2 + 1).factorial : R)) {a b c : Nat.Partition 3}
    (ha : a.parts = {3}) (hb : b.parts = {2, 1}) (hc : c.parts = {1, 1, 1}) :
    (Module.finrank R (Mult h6 (Fin 2 → R) a) = 4 ∧ Module.finrank R (Mult h6 (Fin 3 → R) a) = 10) ∧
    (Module.finrank R (Mult h6 (Fin 2 → R) b) = 2 ∧ Module.finrank R (Mult h6 (Fin 3 → R) b) = 8) ∧
    (Module.finrank R (Mult h6 (Fin 2 → R) c) = 0 ∧ Module.finrank R (Mult h6 (Fin 3 → R) c) = 1) ∧
    Module.finrank R (symTensors R ((Fin 2 → R) ⊗[R] (Fin 3 → R)) 3) = 56 := by
  have ta := tabCount_three a ha
  have tb := tabCount_two_one b hb
  have tc := tabCount_one_one_one c hc
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · rw [finrank_mult, ta]; decide
  · rw [finrank_mult, ta]; decide
  · rw [finrank_mult, tb]; decide
  · rw [finrank_mult, tb]; decide
  · rw [finrank_mult, tc]; decide
  · rw [finrank_mult, tc]; decide
  · refine (finrank_symTensors (m := 2) h6 2 3).trans ?_
    rw [sum_partition_three _ ha hb hc, ta, ta, tb, tb, tc, tc]
    decide

end

end QOU.SchurWeyl.CauchyPairing
