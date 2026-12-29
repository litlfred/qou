import Mathlib.RepresentationTheory.Basic
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.RingTheory.Finiteness.Basic
import Mathlib.Algebra.Algebra.Operations
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.Dimension.Free

/-!
# Monoidal natural families on representations are determined by one representation

`G` is a monoid, `R` a commutative ring, and `P` a property of representations of `G` on `R`-modules. A `Family P` is a natural family of
endomorphisms of the modules of the representations with `P`, compatible with tensor products and the identity on the trivial one:
an endomorphism of the fibre functor as a monoidal functor.

* `family_ext`: let the class of representations contain `V`, the trivial one, the modules `Eⁿ` of the proof and their tensor products
  `Eᵐ ⊗ Eⁿ`. Two families on the class that agree on `V` agree on every finitely generated `W` in it whose matrix coefficients are
  polynomials in those of `V`, and whose elements are separated by linear functionals. No invertibility is needed.
* `ofPoint`: an algebra homomorphism from the algebra of coefficients to `R` gives a family on the free modules of finite rank.

*Proof.* Let `E` be the module of functions on `G` spanned by `1` and the coefficients of `V`, with right translation. A coefficient map
`V → E` commutes with `G`, so the families agree on `E`; multiplication `Eᵐ ⊗ Eⁿ → Eᵐ⁺ⁿ` commutes with `G`, so they agree on every `Eⁿ`.
A functional `l` on `W` gives a map `W → Eⁿ`, `w ↦ l(g w)`, and the value at `1` is `l(w)`. ∎
-/

set_option autoImplicit false

open TensorProduct

namespace MathlibExt.TannakaFamilies

universe u

variable {R G : Type u} [CommRing R] [Monoid G]

/-- A natural family of endomorphisms, compatible with tensor products, on the representations with the property `P`. -/
structure Family (P : ∀ (W : Type u) [AddCommGroup W] [Module R W], Representation R G W → Prop) where
  /-- The endomorphism of the module of a representation. -/
  app : ∀ {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W), P W ρ → Module.End R W
  nat : ∀ {W W' : Type u} [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W'] (ρ : Representation R G W)
    (ρ' : Representation R G W') (h : P W ρ) (h' : P W' ρ') (f : W →ₗ[R] W'), (∀ g, f ∘ₗ ρ g = ρ' g ∘ₗ f) → f ∘ₗ app ρ h = app ρ' h' ∘ₗ f
  tens : ∀ {W W' : Type u} [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W'] (ρ : Representation R G W)
    (ρ' : Representation R G W') (h : P W ρ) (h' : P W' ρ') (h'' : P (W ⊗[R] W') (ρ.tprod ρ')),
    app (ρ.tprod ρ') h'' = TensorProduct.map (app ρ h) (app ρ' h')
  unit : ∀ h : P R (Representation.trivial R G R), app (Representation.trivial R G R) h = LinearMap.id

section Functions

/-- Right translation of functions, an algebra homomorphism. -/
def tr (g : G) : (G → R) →ₐ[R] (G → R) :=
  { toFun := fun f x => f (x * g), map_one' := rfl, map_mul' := fun _ _ => rfl, map_zero' := rfl, map_add' := fun _ _ => rfl,
    commutes' := fun _ => rfl }

/-- Right translation on a stable module of functions. -/
def trRep (F : Submodule R (G → R)) (hF : ∀ g, ∀ f ∈ F, tr g f ∈ F) : Representation R G F where
  toFun g := (tr g).toLinearMap.restrict (hF g)
  map_one' := LinearMap.ext fun f => Subtype.ext (funext fun x => congrArg f.1 (mul_one x))
  map_mul' g h := LinearMap.ext fun f => Subtype.ext (funext fun x => congrArg f.1 (mul_assoc x g h).symm)

variable {V : Type u} [AddCommGroup V] [Module R V] (σ : Representation R G V)

/-- The matrix coefficient `g ↦ l(g v)`. -/
def co {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W) (l : Module.Dual R W) : W →ₗ[R] (G → R) :=
  LinearMap.pi fun g => l ∘ₗ ρ g

theorem tr_co {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W) (l : Module.Dual R W) (g : G) (w : W) :
    tr g (co ρ l w) = co ρ l (ρ g w) := funext fun x => by
  change l (ρ (x * g) w) = l (ρ x (ρ g w))
  rw [map_mul]; rfl

/-- The span of `1` and the matrix coefficients. -/
def E : Submodule R (G → R) := Submodule.span R ({1} ∪ {f | ∃ l v, f = co σ l v})

theorem one_mem_E : (1 : G → R) ∈ E σ := Submodule.subset_span (Or.inl rfl)

theorem co_mem_E (l : Module.Dual R V) (v : V) : co σ l v ∈ E σ := Submodule.subset_span (Or.inr ⟨l, v, rfl⟩)

theorem E_stable (n : ℕ) (g : G) (f : G → R) (hf : f ∈ E σ ^ n) : tr g f ∈ E σ ^ n := by
  have h : (E σ).map (tr g).toLinearMap ≤ E σ := by
    rw [E, Submodule.map_span, Submodule.span_le]
    rintro _ ⟨f, rfl | ⟨l, v, rfl⟩, rfl⟩
    · exact one_mem_E σ
    · rw [AlgHom.toLinearMap_apply, tr_co]; exact co_mem_E σ l _
  have k : (E σ ^ n).map (tr g).toLinearMap ≤ E σ ^ n := by rw [Submodule.map_pow]; exact pow_le_pow_left' h n
  exact k ⟨f, hf, rfl⟩

/-- The representation on the polynomials of degree at most `n` in the coefficients. -/
def polyRep (n : ℕ) : Representation R G (E σ ^ n : Submodule R (G → R)) := trRep _ (E_stable σ n)

theorem pow_mono {m n : ℕ} (h : m ≤ n) : E σ ^ m ≤ E σ ^ n := pow_le_pow_right' (Submodule.one_le.2 (one_mem_E σ)) h

theorem mem_pow_of_adjoin {f : G → R} (hf : f ∈ Algebra.adjoin R {f | ∃ l v, f = co σ l v}) : ∃ n, f ∈ E σ ^ n := by
  induction hf using Algebra.adjoin_induction with
  | mem f h => obtain ⟨l, v, rfl⟩ := h; exact ⟨1, by rw [pow_one]; exact co_mem_E σ l v⟩
  | algebraMap r => exact ⟨0, by rw [pow_zero]; exact Submodule.algebraMap_mem r⟩
  | add f g _ _ hf hg =>
    obtain ⟨m, hm⟩ := hf; obtain ⟨n, hn⟩ := hg
    exact ⟨m + n, add_mem (pow_mono σ (Nat.le_add_right m n) hm) (pow_mono σ (Nat.le_add_left n m) hn)⟩
  | mul f g _ _ hf hg =>
    obtain ⟨m, hm⟩ := hf; obtain ⟨n, hn⟩ := hg
    exact ⟨m + n, by rw [pow_add]; exact Submodule.mul_mem_mul hm hn⟩

/-- The product of functions, as a map of representations. -/
def mulMap (m n : ℕ) : (E σ ^ m : Submodule R (G → R)) ⊗[R] (E σ ^ n : Submodule R (G → R)) →ₗ[R] (E σ ^ (m + n) : Submodule R (G → R)) :=
  TensorProduct.lift (LinearMap.mk₂ R (fun f g => ⟨f.1 * g.1, by rw [pow_add]; exact Submodule.mul_mem_mul f.2 g.2⟩)
    (fun _ _ _ => Subtype.ext (add_mul _ _ _)) (fun _ _ _ => Subtype.ext (smul_mul_assoc _ _ _))
    (fun _ _ _ => Subtype.ext (mul_add _ _ _)) fun _ _ _ => Subtype.ext (mul_smul_comm _ _ _))

variable {P : ∀ (W : Type u) [AddCommGroup W] [Module R W], Representation R G W → Prop}

/-- The families agree on the polynomials in the coefficients. -/
theorem agree_poly (h1 : P R (Representation.trivial R G R)) (hV : P V σ) (hE : ∀ n, P _ (polyRep σ n))
    (hT : ∀ m n, P ((E σ ^ m : Submodule R (G → R)) ⊗[R] (E σ ^ n : Submodule R (G → R))) ((polyRep σ m).tprod (polyRep σ n))) (γ γ' :
        Family P) (h : γ.app σ hV = γ'.app σ hV) (n : ℕ) :
    γ.app _ (hE n) = γ'.app _ (hE n) := by
  have c : ∀ (n : ℕ) (r : R) (hr : (algebraMap R (G → R) r) ∈ E σ ^ n), γ.app _ (hE n) ⟨_, hr⟩ = γ'.app _ (hE n) ⟨_, hr⟩ := fun n r hr => by
    have m : ∀ r, algebraMap R (G → R) r ∈ E σ ^ n := fun r =>
        pow_mono σ (Nat.zero_le n) (by rw [pow_zero]; exact Submodule.algebraMap_mem r)
    let f : R →ₗ[R] (E σ ^ n : Submodule R (G → R)) := (Algebra.linearMap R (G → R)).codRestrict _ m
    have k : ∀ δ : Family P, δ.app _ (hE n) (f r) = f r := fun δ => by
      have e := LinearMap.congr_fun (δ.nat _ _ h1 (hE n) f fun g => rfl) r
      rw [δ.unit] at e
      exact e.symm
    exact (k γ).trans (k γ').symm
  induction n with
  | zero =>
    refine LinearMap.ext fun ⟨f, hf⟩ => ?_
    have hf' := hf
    rw [pow_zero] at hf'
    obtain ⟨r, rfl⟩ := Submodule.mem_one.1 hf'
    exact c 0 r hf
  | succ n ih =>
    have a1 : γ.app _ (hE 1) = γ'.app _ (hE 1) := by
      refine LinearMap.ext fun ⟨f, hf⟩ => ?_
      have hf' := hf
      rw [pow_one] at hf'
      refine Submodule.span_induction (p := fun f _ => ∀ hf : f ∈ E σ ^ 1, γ.app _ (hE 1) ⟨f, hf⟩ = γ'.app _ (hE 1) ⟨f, hf⟩)
        ?_ ?_ ?_ ?_ hf' hf
      · rintro _ (rfl | ⟨l, v, rfl⟩) hf
        · have e := c 1 1 (by rw [map_one]; exact hf)
          simp only [map_one] at e
          exact e
        · let φ : V →ₗ[R] (E σ ^ 1 : Submodule R (G → R)) := (co σ l).codRestrict _ fun v => by rw [pow_one]; exact co_mem_E σ l v
          have hφ : ∀ g, φ ∘ₗ σ g = polyRep σ 1 g ∘ₗ φ := fun g => LinearMap.ext fun v => Subtype.ext (tr_co σ l g v).symm
          have e := LinearMap.congr_fun (γ.nat σ _ hV (hE 1) φ hφ) v
          have e' := LinearMap.congr_fun (γ'.nat σ _ hV (hE 1) φ hφ) v
          rw [h] at e
          exact e.symm.trans e'
      · intro hf; exact (map_zero _).trans (map_zero _).symm
      · intro f g hf0 hg0 hf hg hfg
        have x := hf (by rw [pow_one]; exact hf0)
        have y := hg (by rw [pow_one]; exact hg0)
        exact (map_add (γ.app _ (hE 1)) ⟨f, _⟩ ⟨g, _⟩).trans ((congrArg₂ (· + ·) x y).trans (map_add (γ'.app _ (hE 1)) ⟨f, _⟩ ⟨g, _⟩).symm)
      · intro r f hf0 hf hrf
        have x := hf (by rw [pow_one]; exact hf0)
        exact (map_smul (γ.app _ (hE 1)) r ⟨f, _⟩).trans ((congrArg (r • ·) x).trans (map_smul (γ'.app _ (hE 1)) r ⟨f, _⟩).symm)
    have hm : ∀ g, mulMap σ n 1 ∘ₗ ((polyRep σ n).tprod (polyRep σ 1)) g = polyRep σ (n + 1) g ∘ₗ mulMap σ n 1 := fun g =>
      TensorProduct.ext' fun f f' => rfl
    have e : γ.app _ (hE (n + 1)) ∘ₗ mulMap σ n 1 = γ'.app _ (hE (n + 1)) ∘ₗ mulMap σ n 1 := by
      rw [← γ.nat _ _ (hT n 1) (hE (n + 1)) (mulMap σ n 1) hm, ← γ'.nat _ _ (hT n 1) (hE (n + 1)) (mulMap σ n 1) hm,
        γ.tens _ _ (hE n) (hE 1), γ'.tens _ _ (hE n) (hE 1), ih, a1]
    refine LinearMap.ext fun ⟨f, hf⟩ => ?_
    have hf' := hf
    rw [pow_succ] at hf'
    refine Submodule.mul_induction_on' (C := fun f _ => ∀ hf : f ∈ E σ ^ (n + 1), γ.app _ (hE (n + 1)) ⟨f, hf⟩ =
        γ'.app _ (hE (n + 1)) ⟨f, hf⟩)
      ?_ ?_ hf' hf
    · intro a ha b hb hab
      exact LinearMap.congr_fun e (⟨a, ha⟩ ⊗ₜ ⟨b, by rw [pow_one]; exact hb⟩)
    · intro f hf0 g hg0 hf hg hfg
      have x := hf (by rw [pow_succ]; exact hf0)
      have y := hg (by rw [pow_succ]; exact hg0)
      exact (map_add (γ.app _ (hE (n + 1))) ⟨f, _⟩ ⟨g, _⟩).trans
        ((congrArg₂ (· + ·) x y).trans (map_add (γ'.app _ (hE (n + 1))) ⟨f, _⟩ ⟨g, _⟩).symm)

/-- **Two monoidal natural families that agree on `V` agree.** -/
theorem family_ext (h1 : P R (Representation.trivial R G R)) (hV : P V σ) (hE : ∀ n, P _ (polyRep σ n))
    (hT : ∀ m n, P ((E σ ^ m : Submodule R (G → R)) ⊗[R] (E σ ^ n : Submodule R (G → R))) ((polyRep σ m).tprod (polyRep σ n))) (γ γ' :
        Family P) (h : γ.app σ hV = γ'.app σ hV)
    {W : Type u} [AddCommGroup W] [Module R W] [Module.Finite R W] (ρ : Representation R G W) (hW : P W ρ)
    (hc : ∀ l w, co ρ l w ∈ Algebra.adjoin R {f | ∃ l v, f = co σ l v}) (hs : ∀ w : W, (∀ l : Module.Dual R W, l w = 0) → w = 0) :
    γ.app ρ hW = γ'.app ρ hW := by
  refine LinearMap.ext fun w => sub_eq_zero.1 (hs _ fun l => ?_)
  obtain ⟨s, hsp⟩ := (Module.Finite.fg_top (R := R) (M := W))
  choose N hN using fun w => mem_pow_of_adjoin σ (hc l w)
  have m : ∀ w, co ρ l w ∈ E σ ^ s.sup N := fun w => by
    have k : (⊤ : Submodule R W) ≤ (E σ ^ s.sup N).comap (co ρ l) := by
      rw [← hsp]
      exact Submodule.span_le.2 fun v hv => pow_mono σ (Finset.le_sup hv) (hN v)
    exact k trivial
  let φ : W →ₗ[R] (E σ ^ s.sup N : Submodule R (G → R)) := (co ρ l).codRestrict _ m
  have hφ : ∀ g, φ ∘ₗ ρ g = polyRep σ (s.sup N) g ∘ₗ φ := fun g => LinearMap.ext fun v => Subtype.ext (tr_co ρ l g v).symm
  have e := LinearMap.congr_fun (γ.nat ρ _ hW (hE _) φ hφ) w
  have e' := LinearMap.congr_fun (γ'.nat ρ _ hW (hE _) φ hφ) w
  rw [agree_poly σ h1 hV hE hT γ γ' h] at e
  have q : ∀ v, (φ v).1 1 = l v := fun v => by change l (ρ 1 v) = l v; rw [map_one]; rfl
  have r := congrArg (fun f => f.1 1) (e.trans e'.symm)
  change (φ (γ.app ρ hW w)).1 1 = (φ (γ'.app ρ hW w)).1 1 at r
  rw [q, q] at r
  rw [map_sub, r, sub_self]

/-- An invariant bilinear form is preserved by every family. -/
theorem family_form (h1 : P R (Representation.trivial R G R)) (hV : P V σ) (hVV : P (V ⊗[R] V) (σ.tprod σ)) (γ : Family P)
    (B : V →ₗ[R] V →ₗ[R] R) (hB : ∀ g v w, B (σ g v) (σ g w) = B v w) (v w : V) :
    B (γ.app σ hV v) (γ.app σ hV w) = B v w := by
  have e := γ.nat _ _ hVV h1 (TensorProduct.lift B) fun g => TensorProduct.ext' fun a b => hB g a b
  rw [γ.unit, γ.tens _ _ hV hV] at e
  exact LinearMap.congr_fun e (v ⊗ₜ w)

/-- The value of a point on a matrix coefficient. -/
def pv {A : Subalgebra R (G → R)} (p : A →ₐ[R] R) {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W)
    (hc : ∀ l w, co ρ l w ∈ A) (l : Module.Dual R W) : W →ₗ[R] R :=
  p.toLinearMap ∘ₗ (co ρ l).codRestrict (Subalgebra.toSubmodule A) (hc l)

/-- The endomorphism of a free module of finite rank given by a point. -/
noncomputable def pe {A : Subalgebra R (G → R)} (p : A →ₐ[R] R) {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W)
    (hc : ∀ l w, co ρ l w ∈ A) {ι : Type*} [Fintype ι] (b : Module.Basis ι R W) : Module.End R W :=
  ∑ i, (pv p ρ hc (b.coord i)).smulRight (b i)

theorem dual_pe {A : Subalgebra R (G → R)} (p : A →ₐ[R] R) {W : Type u} [AddCommGroup W] [Module R W] (ρ : Representation R G W)
    (hc : ∀ l w, co ρ l w ∈ A) {ι : Type*} [Fintype ι] (b : Module.Basis ι R W) (l : Module.Dual R W) (w : W) :
    l (pe p ρ hc b w) = p ⟨co ρ l w, hc l w⟩ := by
  have e : (⟨co ρ l w, hc l w⟩ : A) = ∑ i, l (b i) • ⟨co ρ (b.coord i) w, hc _ w⟩ := Subtype.ext (by
    rw [AddSubmonoidClass.coe_finset_sum]
    funext g
    rw [Finset.sum_apply]
    change l (ρ g w) = ∑ i, l (b i) * b.repr (ρ g w) i
    conv_lhs => rw [← b.sum_repr (ρ g w)]
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm])
  rw [e, map_sum, pe, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_smul, LinearMap.smulRight_apply, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
  rfl

/-- **A point of the algebra of coefficients gives a family.** -/
theorem exists_ofPoint {A : Subalgebra R (G → R)} (p : A →ₐ[R] R)
    (hP : ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W), P W ρ →
      Module.Free R W ∧ Module.Finite R W ∧ ∀ l w, co ρ l w ∈ A) :
    ∃ γ : Family P, ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W) (h : P W ρ) (l : Module.Dual R W) (w : W),
      l (γ.app ρ h w) = p ⟨co ρ l w, (hP W ρ h).2.2 l w⟩ := by
  have hB : ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W), P W ρ →
      ∃ n : ℕ, Nonempty (Module.Basis (Fin n) R W) := fun W _ _ ρ h => by
    haveI := (hP W ρ h).1
    haveI := (hP W ρ h).2.1
    exact (subsingleton_or_nontrivial R).elim (fun _ => ⟨0, ⟨haveI := Module.subsingleton R W; Module.Basis.empty W⟩⟩)
      fun _ => ⟨_, ⟨Module.finBasis R W⟩⟩
  choose n bb using hB
  let a : ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W), P W ρ → Module.End R W := fun W _ _ ρ h =>
    pe p ρ (hP W ρ h).2.2 (bb W ρ h).some
  have ha : ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W) (h : P W ρ) (l : Module.Dual R W) (w : W),
      l (a W ρ h w) = p ⟨co ρ l w, (hP W ρ h).2.2 l w⟩ := fun W _ _ ρ h l w => dual_pe p ρ _ _ l w
  have sep : ∀ (W : Type u) [AddCommGroup W] [Module R W] (ρ : Representation R G W), P W ρ → ∀ x y : W,
      (∀ l : Module.Dual R W, l x = l y) → x = y := fun W _ _ ρ h x y e => (bb W ρ h).some.ext_elem fun i => e ((bb W ρ h).some.coord i)
  refine ⟨{ app := fun ρ h => a _ ρ h, nat := ?_, tens := ?_, unit := ?_ }, ha⟩
  · intro W W' _ _ _ _ ρ ρ' h h' f hf
    refine LinearMap.ext fun w => sep W' ρ' h' _ _ fun l => ?_
    change (l ∘ₗ f) (a W ρ h w) = l (a W' ρ' h' (f w))
    rw [ha, ha]
    exact congrArg p (Subtype.ext (funext fun g => congrArg l (LinearMap.congr_fun (hf g) w)))
  · intro W W' _ _ _ _ ρ ρ' h h' h''
    refine TensorProduct.ext' fun v w => ((bb W ρ h).some.tensorProduct (bb W' ρ' h').some).ext_elem fun ij => ?_
    let l := (bb W ρ h).some.coord ij.1
    let l' := (bb W' ρ' h').some.coord ij.2
    let L : Module.Dual R (W ⊗[R] W') := (TensorProduct.lid R R).toLinearMap ∘ₗ TensorProduct.map l l'
    have hL : ∀ z, ((bb W ρ h).some.tensorProduct (bb W' ρ' h').some).repr z ij = L z := fun z => by
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul x y =>
        refine (Module.Basis.tensorProduct_repr_tmul_apply _ _ x y ij.1 ij.2).trans ?_
        rw [smul_eq_mul, mul_comm]; rfl
      | add x y hx hy => rw [map_add, map_add, Finsupp.add_apply, hx, hy]
    rw [hL, hL, ha, TensorProduct.map_tmul]
    change _ = l (a W ρ h v) * l' (a W' ρ' h' w)
    rw [ha, ha, ← map_mul]
    exact congrArg p (Subtype.ext (funext fun g => rfl))
  · intro h
    refine LinearMap.ext fun r => (ha R _ h LinearMap.id r).trans ?_
    have e : (⟨co (Representation.trivial R G R) LinearMap.id r, (hP R _ h).2.2 _ r⟩ : A) = algebraMap R A r := Subtype.ext rfl
    rw [e, AlgHom.commutes]; rfl

end Functions

end MathlibExt.TannakaFamilies
