import BraidKnotOctonion.BraidClosureQuantumTrace
import QOU.PreTranscription.T3WeightedDual

/-!
# The mass of a closed braid is its quantum trace

Let `R` be a commutative ring, `q` a unit, and let `W = V^{⊗ n}` with `V = R^d`.  The object
`A = W ⊗ W*` is a Frobenius algebra (`MathlibExt.InternalEndFrobenius`) whose counit is
`ε (v ⊗ φ) = φ (K̃ v)`, with `K̃ = diag (q^{1-d}, …, q^{d-1})^{⊗ n}`.  Its counit is also its
integral, so its integrand map is the identity, and the mass of the cycle `R → A` that names an
operator `f` is `Tr (K̃ f)`.

* `mass_eq`: the mass of the name of the action of an element of the Hecke algebra is its quantum
  trace.
* `mass_braid`: for a braid this is the state sum of its closure.
* `mass_eq_markov`: it is `[d]^n` times the Markov trace.
* `scalar_of_commute`: the operators on `V` that commute with the `E_i` and `F_i` are the scalars.
  So closing a strand with such an operator inserted is a multiple of the cap, as
  `MathlibExt.InternalEndFrobenius.pow_smul_name_comp` requires.
-/

set_option autoImplicit false

universe w

namespace QOU.PreTranscription.T3BraidMassTrace

open CategoryTheory MonoidalCategory PLDiagram QOU.FreeFin MathlibExt.InternalEndFrobenius
open QOU.SchurWeyl QOU.SchurWeyl.JimboGLEnd QOU.SchurWeyl.QuantumGLEnd
open QOU.IwahoriHecke.TensorEmbedGLEnd BraidKnotOctonion.BraidClosureQuantumTrace
open QOU.SchurWeyl.JonesPolynomialClosure (heckeWord)

variable {R : Type w} [CommRing R] {d : ℕ}

/-- `V^{⊗ n}` as an object of the category of free modules of finite rank. -/
def tensorObj (R : Type w) [CommRing R] (d n : ℕ) : FreeFinModuleCat R :=
  ⟨ModuleCat.of R ((Fin n → Fin d) → R), inferInstanceAs (Module.Free R ((Fin n → Fin d) → R)),
    inferInstanceAs (Module.Finite R ((Fin n → Fin d) → R))⟩

theorem cartanE_mul_eq_one {n : ℕ} {b c : Fin d → R} (h : ∀ i, b i * c i = 1) :
    (cartanE b * cartanE c : Module.End R ((Fin n → Fin d) → R)) = 1 := by
  apply ext_δ
  intro a
  rw [Module.End.mul_apply, cartanE_δ, map_smul, cartanE_δ, smul_smul, ← Finset.prod_mul_distrib,
    Finset.prod_congr rfl fun k _ => (mul_comm _ _).trans (h (a k)), Finset.prod_const_one, one_smul]
  rfl

/-- The operator `K̃^{⊗ n}`, for any diagonal `K̃` with unit entries. -/
noncomputable def weight (n : ℕ) (k : Fin d → Rˣ) :
    (tensorObj R d n).obj ≃ₗ[R] (tensorObj R d n).obj :=
  LinearEquiv.ofLinear (cartanE fun i => (k i : R)) (cartanE fun i => ((k i)⁻¹ : Rˣ))
    (cartanE_mul_eq_one fun i => (k i).mul_inv) (cartanE_mul_eq_one fun i => (k i).inv_mul)

/-- The mass of a cycle `x : R → W ⊗ W*`, the value of the counit on it. -/
noncomputable def mass (n : ℕ) (k : Fin d → Rˣ)
    (x : 𝟙_ (FreeFinModuleCat R) ⟶ tensorObj R d n ⊗ dual (tensorObj R d n)) : R :=
  letI := weightedDual (tensorObj R d n) (weight n k)
  (x ≫ ε_ (dual (tensorObj R d n)) (tensorObj R d n)).hom (1 : R)

/-- **The mass of the cycle that names `f` is the weighted trace of `f`.** -/
theorem mass_name (n : ℕ) (k : Fin d → Rˣ) (f : Module.End R ((Fin n → Fin d) → R)) :
    mass n k (name (dual (tensorObj R d n)) (fh (X := tensorObj R d n) (Y := tensorObj R d n) f)) =
      LinearMap.trace R _ (cartanE (fun i => (k i : R)) * f) := by
  have h := closedTrace_weighted (tensorObj R d n) (weight n k) f
  letI := weightedDual (tensorObj R d n) (weight n k)
  have h2 := (name_counit (dual (tensorObj R d n))
    (fh (X := tensorObj R d n) (Y := tensorObj R d n) f)).trans h
  refine (congrArg (fun g : 𝟙_ (FreeFinModuleCat R) ⟶ 𝟙_ _ => g.hom (1 : R)) h2).trans ?_
  exact mul_one _

/-- The entries `q^{2i+1-d}` of the balanced weight. -/
def balancedUnit (d : ℕ) (q : Rˣ) (i : Fin d) : Rˣ := q ^ (2 * (i : ℤ) + 1 - d)

/-- The cycle of an element of the Hecke algebra: the name of its action on `V^{⊗ (m+1)}`. -/
noncomputable def cycle (d : ℕ) (q : Rˣ) (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    𝟙_ (FreeFinModuleCat R) ⟶ tensorObj R d (m + 1) ⊗ dual (tensorObj R d (m + 1)) :=
  name (dual (tensorObj R d (m + 1))) (fh (X := tensorObj R d (m + 1)) (Y := tensorObj R d (m + 1))
    (jimboE d (q : R) (↑q⁻¹ : R) (Units.mul_inv q) m x))

/-- **The mass of the cycle of `x` is the quantum trace of `x`.** -/
theorem mass_eq (q : Rˣ) (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    mass (m + 1) (balancedUnit d q) (cycle d q m x) = heckeTrace d q m x :=
  (mass_name _ _ _).trans (quantumTrace_eq_trace q _ _).symm

/-- **The mass of a braid is the state sum of its closure.** -/
theorem mass_braid [NeZero d] (q : Rˣ) (m : ℕ) (w : List (Fin m × Bool)) :
    mass (m + 1) (balancedUnit d q) (cycle d q m (heckeWord (q : R) (↑q⁻¹ : R) w)) =
      value (glModel d q) (braidClosure w) :=
  (mass_eq q m _).trans (glModel_braidClosure q w).symm

/-- **The mass is `[d]^n` times the Markov trace** with `z [d] = q^d`. -/
theorem mass_eq_markov (q : Rˣ) {z : R} (hz : z * quantumDim d q = ((q ^ d : Rˣ) : R))
    (T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) z) (m : ℕ)
    (x : Hecke R (q : R) (↑q⁻¹ : R) m) :
    mass (m + 1) (balancedUnit d q) (cycle d q m x) = quantumDim d q ^ (m + 1) * T.tr m x :=
  (mass_eq q m x).trans (heckeTrace_eq_markov q hz T m x)

/-! ### The endomorphisms of `V` -/

/-- On one strand the move `e_u ↦ e_v` reads the coefficient at `u` and writes it at `v`. -/
theorem siteOpE_one_apply (u v : Fin d) (w : Fin d → R) (f : (Fin 1 → Fin d) → R)
    (a : Fin 1 → Fin d) : siteOpE u v w f a = if a 0 = v then f fun _ => u else 0 := by
  have h : (LinearMap.proj a).comp (siteOpE (n := 1) u v w) =
      if a 0 = v then LinearMap.proj (R := R) (φ := fun _ => R) (fun _ : Fin 1 => u) else 0 := by
    refine (Pi.basisFun R _).ext fun b => ?_
    rw [Pi.basisFun_apply]
    change siteOpE u v w (δ b) a = _
    have hu : ∀ c : Fin 1 → Fin d, ∀ t, c 0 = t ↔ c = fun _ => t := fun c t =>
      ⟨fun h => funext fun i => by rw [Subsingleton.elim i 0, h], fun h => by rw [h]⟩
    have hv : Function.update b 0 v = fun _ => v := (hu _ v).mp (Function.update_self _ _ _)
    have hI : Finset.Ioi (0 : Fin 1) = ∅ := rfl
    rw [siteOpE, Fin.sum_univ_one, siteTermE_δ, hv, hI, Finset.prod_empty, one_smul]
    by_cases h1 : b 0 = u
    · rw [if_pos h1]
      by_cases h2 : a 0 = v
      · rw [if_pos h2, (hu a v).mp h2, (hu b u).mp h1]; simp [δ]
      · rw [if_neg h2, δ, Pi.single_eq_of_ne fun h => h2 ((hu a v).mpr h)]; rfl
    · rw [if_neg h1]
      split_ifs
      · exact ((Pi.single_apply b (1 : R) fun _ => u).trans
          (if_neg fun h => h1 ((hu b u).mpr h.symm))).symm
      · rfl
  have := LinearMap.congr_fun h f
  rw [LinearMap.comp_apply, LinearMap.proj_apply] at this
  rw [this]
  split_ifs <;> rfl

/-- **The endomorphisms of `V` are the scalars**: an operator on `V = R^d` that commutes with every
`E_i` and every `F_i` is a scalar. -/
theorem scalar_of_commute [NeZero d] (q qi : R) (k : Module.End R ((Fin 1 → Fin d) → R))
    (hE : ∀ i j : Fin d, (j : ℕ) = i + 1 → k * raiseE q qi i j = raiseE q qi i j * k)
    (hF : ∀ i j : Fin d, (j : ℕ) = i + 1 → k * lowerE q qi i j = lowerE q qi i j * k) :
    ∃ c : R, k = c • 1 := by
  -- if `k` commutes with the move `u ↦ v`, column `v` of `k` is `k u u` times that of the identity
  have key : ∀ (u v : Fin d) (w : Fin d → R), k * siteOpE u v w = siteOpE u v w * k →
      k (δ fun _ => v) = k (δ fun _ => u) (fun _ => u) • δ fun _ => v := by
    intro u v w h
    have h1 := LinearMap.congr_fun h (δ fun _ => u)
    have h2 : siteOpE u v w (δ fun _ : Fin 1 => u) = δ fun _ => v := by
      rw [siteOpE, Fin.sum_univ_one, siteTermE_δ, if_pos rfl, show Finset.Ioi (0 : Fin 1) = ∅ from rfl,
        Finset.prod_empty, one_smul]
      congr 1
      funext i
      rw [Subsingleton.elim i 0, Function.update_self]
    rw [Module.End.mul_apply, h2, Module.End.mul_apply] at h1
    rw [h1]
    funext a
    have ha : (δ (fun _ => v) : (Fin 1 → Fin d) → R) a = if a = fun _ => v then 1 else 0 := by
      rw [δ, Pi.single_apply]
    rw [siteOpE_one_apply, Pi.smul_apply, ha, smul_eq_mul, mul_ite, mul_one, mul_zero]
    exact if_congr ⟨fun h => funext fun i => by rw [Subsingleton.elim i 0, h], fun h => by rw [h]⟩
      rfl rfl
  have diag : ∀ n (hn : n < d), k (δ fun _ => ⟨n, hn⟩) (fun _ => ⟨n, hn⟩) = k (δ fun _ => 0) fun _ => 0 := by
    intro n
    induction n with
    | zero => intro hn; rfl
    | succ n ih =>
      intro hn
      rw [key ⟨n, Nat.lt_of_succ_lt hn⟩ ⟨n + 1, hn⟩ _ (hE _ _ rfl), ih]
      simp [δ]
  refine ⟨k (δ fun _ => 0) fun _ => 0, ext_δ fun b => ?_⟩
  obtain ⟨⟨n, hn⟩, rfl⟩ : ∃ i, b = fun _ => i := ⟨b 0, funext fun i => by rw [Subsingleton.elim i 0]⟩
  rw [LinearMap.smul_apply, Module.End.one_apply]
  by_cases h1 : n + 1 < d
  · rw [key ⟨n + 1, h1⟩ ⟨n, hn⟩ _ (hF ⟨n, hn⟩ ⟨n + 1, h1⟩ rfl), diag]
  · cases n with
    | zero =>
      funext a
      have ha : a = fun _ => 0 := funext fun i => Fin.ext (by have := (a i).2; simp; omega)
      subst ha
      show k (δ fun _ => 0) _ = _
      simp [δ]
    | succ n => rw [key ⟨n, Nat.lt_of_succ_lt hn⟩ ⟨n + 1, hn⟩ _ (hE _ _ rfl), diag]

/-- **The mass of a closed braid is its quantum trace.** Let `R` be a commutative ring, `q` a unit
and `d ≥ 1`, and let `W = (R^d)^{⊗ (m+1)}`.
0. The cap of the left duality is `w ⊗ φ ↦ φ (K̃ w)`, and the mass is the integral of the integrand
   of the cycle.
1. The mass of the cycle that names the action of `x` is the quantum trace of `x`.
2. For a braid word it is the state sum of the closure.
3. It is `[d]^(m+1)` times the Markov trace whose parameter satisfies `z [d] = q^d`.
4. An operator on `R^d` that commutes with every `E_i` and `F_i` is a scalar. -/
theorem mass_of_closed_braid [NeZero d] (q : Rˣ) :
    (∀ (n : ℕ) (w : (Fin n → Fin d) → R) (φ : Module.Dual R ((Fin n → Fin d) → R)),
      (letI := weightedDual (tensorObj R d n) (weight n (balancedUnit d q))
       (ε_ (dual (tensorObj R d n)) (tensorObj R d n)).hom (w ⊗ₜ[R] φ)) =
        φ (cartanE (fun i : Fin d => ((q ^ (2 * (i : ℤ) + 1 - d) : Rˣ) : R)) w)) ∧
    (∀ (n : ℕ) (x : 𝟙_ (FreeFinModuleCat R) ⟶ tensorObj R d n ⊗ dual (tensorObj R d n)),
      mass n (balancedUnit d q) x =
        (letI := weightedDual (tensorObj R d n) (weight n (balancedUnit d q))
         x ≫ (comul (tensorObj R d n) (dual (tensorObj R d n)) ≫
          ε_ (dual (tensorObj R d n)) (tensorObj R d n) ▷ _ ≫ (λ_ _).hom) ≫
            ε_ (dual (tensorObj R d n)) (tensorObj R d n)).hom (1 : R)) ∧
    (∀ (m : ℕ) (x : Hecke R (q : R) (↑q⁻¹ : R) m),
      mass (m + 1) (balancedUnit d q) (cycle d q m x) = heckeTrace d q m x) ∧
    (∀ (m : ℕ) (w : List (Fin m × Bool)),
      mass (m + 1) (balancedUnit d q) (cycle d q m (heckeWord (q : R) (↑q⁻¹ : R) w)) =
        value (glModel d q) (braidClosure w)) ∧
    (∀ z : R, z * quantumDim d q = ((q ^ d : Rˣ) : R) →
      ∀ T : HeckeCoset.MarkovTraceFamily R (q : R) (↑q⁻¹ : R) z, ∀ m x,
        mass (m + 1) (balancedUnit d q) (cycle d q m x) = quantumDim d q ^ (m + 1) * T.tr m x) ∧
    (∀ k : Module.End R ((Fin 1 → Fin d) → R),
      (∀ i j : Fin d, (j : ℕ) = i + 1 → k * raiseE (q : R) (↑q⁻¹ : R) i j =
          raiseE (q : R) (↑q⁻¹ : R) i j * k ∧
        k * lowerE (q : R) (↑q⁻¹ : R) i j = lowerE (q : R) (↑q⁻¹ : R) i j * k) →
      ∃ c : R, k = c • 1) := by
  refine ⟨fun n w φ => rfl, fun n x => ?_, mass_eq q, mass_braid q,
    fun z hz T m x => mass_eq_markov q hz T m x, fun k h =>
      scalar_of_commute _ _ k (fun i j hij => (h i j hij).1) fun i j hij => (h i j hij).2⟩
  letI := weightedDual (tensorObj R d n) (weight n (balancedUnit d q))
  rw [← form_id, integrand_form, id_whiskerRight, Category.id_comp, form_id]
  rfl

end QOU.PreTranscription.T3BraidMassTrace
