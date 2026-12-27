import BraidKnotOctonion.ArikiKoike.SimpleModules
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.RingTheory.TensorProduct.Free

/-!
# The basis of the Ariki–Koike algebra over every commutative ring

`wordBasis`: for every commutative ring `R`, every unit `q` and every monic polynomial `f` of degree
`r > 0`, the Ariki–Koike algebra on `n + 1` strands is a free `R`-module, with basis the
`r^{n+1} (n+1)!` words of `Gens.word`. No hypothesis is made on `q` or on the roots of `f`; the
case `f = ∏ (X - uᵢ)` is the theorem of Ariki and Koike.

The words span over every ring. For the independence:

* over the field of fractions of `ℤ[u₁, …, u_r][q, q⁻¹]` it is `sep_aux`;
* it descends to a subring (`indep_of_injective`), hence holds over `ℤ[u₁, …, u_r][q, q⁻¹]`;
* it passes along every ring homomorphism (`indep_map`): extend the scalars of the
  regular representation. So it holds when `f` is a product of linear factors;
* every monic polynomial is such a product over a larger ring (`exists_split`).
-/

namespace ArikiKoike

open Polynomial TensorProduct

namespace Gens

variable {R R' : Type*} [CommRing R] [CommRing R'] {q : Rˣ} {f : R[X]} {n : ℕ}
  {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R' B]

/-- The image of generators under a ring homomorphism `σ` that is semilinear along `φ`. -/
def map (G : Gens q f n A) (φ : R →+* R') (σ : A →+* B)
    (h : ∀ r : R, σ (algebraMap R A r) = algebraMap R' B (φ r)) :
    Gens (Units.map φ.toMonoidHom q) (f.map φ) n B where
  τ := σ G.τ
  g i := σ (G.g i)
  cyclotomic := by
    have := congrArg σ G.cyclotomic
    rw [map_zero, aeval_def, hom_eval₂] at this
    rw [aeval_def, eval₂_map, ← this]
    congr 1; ext r; exact (h r).symm
  quad i hi := by
    rw [← map_mul, G.quad i hi, map_add, map_one, Algebra.smul_def, map_mul, h, Algebra.smul_def,
      map_sub]
    rfl
  braid i hi := by simp only [← map_mul]; rw [G.braid i hi]
  far i j hi hj := by simp only [← map_mul]; rw [G.far i j hi hj]
  τ_far i hi hj := by simp only [← map_mul]; rw [G.τ_far i hi hj]
  τ_braid hi := by simp only [← map_mul]; rw [G.τ_braid hi]

section

variable (G : Gens q f n A) (φ : R →+* R') (σ : A →+* B)
  (h : ∀ r : R, σ (algebraMap R A r) = algebraMap R' B (φ r))

theorem map_x (k : ℕ) : (G.map φ σ h).x k = σ (G.x k) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [x_succ, x_succ, ih, map_mul, map_mul]; rfl

theorem map_desc (k d : ℕ) : (G.map φ σ h).desc k d = σ (G.desc k d) := by
  induction d with
  | zero => exact (map_one σ).symm
  | succ d ih => rw [desc_succ, desc_succ, ih, map_mul]; rfl

theorem map_word (r : ℕ) (m : ℕ) (I : Index r m) : (G.map φ σ h).word r m I = σ (G.word r m I) := by
  induction m with
  | zero => exact (map_one σ).symm
  | succ m ih =>
    obtain ⟨I, k, a⟩ := I
    rw [word, word, ih, map_desc, map_x, map_mul, map_mul, map_pow]

end

/-- The words depend only on the elements `τ`, `g i`, not on the base ring. -/
theorem word_congr {q' : R'ˣ} {f' : R'[X]} [Algebra R' A] (G : Gens q f n A) (G' : Gens q' f' n A)
    (h1 : G.τ = G'.τ) (h2 : G.g = G'.g) (r m : ℕ) (I : Index r m) :
    G.word r m I = G'.word r m I := by
  have hx : ∀ k, G.x k = G'.x k := fun k => by
    induction k with
    | zero => exact h1
    | succ k ih => rw [x_succ, x_succ, ih, h2]
  have hd : ∀ k d, G.desc k d = G'.desc k d := fun k d => by
    induction d with
    | zero => rfl
    | succ d ih => rw [desc_succ, desc_succ, ih, h2]
  induction m with
  | zero => rfl
  | succ m ih =>
    obtain ⟨I, k, a⟩ := I
    rw [word, word, ih, hd, hx]

end Gens

namespace Alg

variable {R : Type*} [CommRing R] {q : Rˣ} {f : R[X]} {n : ℕ} {A : Type*} [Ring A] [Algebra R A]

theorem lift_desc (G : Gens q f n A) (k d : ℕ) (hd : k + d ≤ n) :
    lift G ((gens q f n).desc k d) = G.desc k d := by
  induction d with
  | zero => exact map_one _
  | succ d ih => rw [Gens.desc_succ, Gens.desc_succ, map_mul, ih (by omega), lift_g G (by omega)]

theorem lift_word (G : Gens q f n A) (r m : ℕ) (hm : m ≤ n + 1) (I : Gens.Index r m) :
    lift G ((gens q f n).word r m I) = G.word r m I := by
  induction m with
  | zero => exact map_one _
  | succ m ih =>
    obtain ⟨I, k, a⟩ := I
    rw [Gens.word, Gens.word, map_mul, ih (by omega), map_mul, map_pow, lift_desc G _ _ (by omega),
      lift_x G (by omega)]

end Alg

/-- The words in the generators of the algebra. -/
noncomputable abbrev words {R : Type*} [CommRing R] (q : Rˣ) (f : R[X]) (n r : ℕ) :
    Gens.Index r (n + 1) → Alg q f n := (Alg.gens q f n).word r (n + 1)

section change

variable {R R' : Type*} [CommRing R] [CommRing R'] {q : Rˣ} {f : R[X]} {n r : ℕ}

/-- Independence over an extension ring gives independence over the ring. -/
theorem indep_of_injective (φ : R →+* R') (hφ : Function.Injective φ)
    (h : LinearIndependent R' (words (Units.map φ.toMonoidHom q) (f.map φ) n r)) :
    LinearIndependent R (words q f n r) := by
  letI : Algebra R (Alg (Units.map φ.toMonoidHom q) (f.map φ) n) := Algebra.compHom _ φ
  let G := Alg.gens (Units.map φ.toMonoidHom q) (f.map φ) n
  let G₀ : Gens q f n (Alg (Units.map φ.toMonoidHom q) (f.map φ) n) :=
    { τ := G.τ
      g := G.g
      cyclotomic := by
        have := G.cyclotomic
        rwa [aeval_def, eval₂_map] at this
      quad := fun i hi => by
        rw [G.quad i hi]
        change 1 + (φ q - φ ((q⁻¹ : Rˣ) : R)) • G.g i = 1 + φ ((q : R) - ((q⁻¹ : Rˣ) : R)) • G.g i
        rw [map_sub]
      braid := G.braid
      far := G.far
      τ_far := G.τ_far
      τ_braid := G.τ_braid }
  have hw : ∀ I, Alg.lift G₀ (words q f n r I)
      = words (Units.map φ.toMonoidHom q) (f.map φ) n r I := fun I =>
    (Alg.lift_word G₀ r (n + 1) le_rfl I).trans (Gens.word_congr G₀ G rfl rfl r (n + 1) I)
  rw [Fintype.linearIndependent_iff] at h ⊢
  intro c hc I
  refine hφ ((h (fun I => φ (c I)) ?_ I).trans (map_zero φ).symm)
  have := congrArg (Alg.lift G₀) hc
  rw [map_sum, map_zero] at this
  rw [← this]
  refine Finset.sum_congr rfl fun I _ => ?_
  rw [map_smul, hw]; rfl

/-- Independence passes along every ring homomorphism. -/
theorem indep_map (φ : R →+* R') (hf : f.Monic) (hr : 0 < f.natDegree)
    (h : LinearIndependent R (words q f n f.natDegree)) :
    LinearIndependent R' (words (Units.map φ.toMonoidHom q) (f.map φ) n f.natDegree) := by
  let b := Module.Basis.mk h (Alg.span_eq_top hf hr).ge
  letI : Algebra R R' := φ.toAlgebra
  let σ : Alg q f n →ₐ[R] Module.End R' (R' ⊗[R] Alg q f n) :=
    (Module.End.baseChangeHom R R' (Alg q f n)).comp (Algebra.lmul R (Alg q f n))
  let σ' : Alg q f n →+* Module.End R' (R' ⊗[R] Alg q f n) := σ.toRingHom
  have ha : ∀ c : R, σ' (algebraMap R _ c) = algebraMap R' _ (φ c) := fun c => by
    refine (σ.commutes c).trans (LinearMap.ext fun x => ?_)
    exact (algebraMap_smul R' c x).symm
  let G : Gens (Units.map φ.toMonoidHom q) (f.map φ) n (Module.End R' (R' ⊗[R] Alg q f n)) :=
    (Alg.gens q f n).map φ σ' ha
  have hw : ∀ I, Alg.lift G (words (Units.map φ.toMonoidHom q) (f.map φ) n f.natDegree I) (1 ⊗ₜ 1)
      = b.baseChange R' I := fun I => by
    have h1 : Alg.lift G (words (Units.map φ.toMonoidHom q) (f.map φ) n f.natDegree I)
        = σ (words q f n f.natDegree I) := by
      have h0 := Gens.map_word (R' := R') (B := Module.End R' (R' ⊗[R] Alg q f n))
        (Alg.gens q f n) φ σ' ha f.natDegree (n + 1) I
      exact (Alg.lift_word G _ (n + 1) le_rfl I).trans h0
    rw [h1, Module.Basis.baseChange_apply, Module.Basis.mk_apply]
    change (1 : R') ⊗ₜ[R] (words q f n f.natDegree I * 1) = _
    rw [mul_one]
  let e : Alg (Units.map φ.toMonoidHom q) (f.map φ) n →ₗ[R'] (R' ⊗[R] Alg q f n) :=
    (LinearMap.applyₗ (R := R') ((1 : R') ⊗ₜ[R] (1 : Alg q f n))).comp (Alg.lift G).toLinearMap
  refine LinearIndependent.of_comp e ?_
  convert (b.baseChange R').linearIndependent using 1
  exact funext hw

end change

/-- Every monic polynomial is a product of linear factors over a larger commutative ring. -/
theorem exists_split.{v} (r : ℕ) : ∀ (R : Type v) [CommRing R] (f : R[X]), f.Monic →
    f.natDegree = r →
    ∃ (R' : Type v) (_ : CommRing R') (φ : R →+* R'), Function.Injective φ ∧
      ∃ u : Fin r → R', f.map φ = ∏ c, (X - C (u c)) := by
  induction r with
  | zero =>
    intro R _ f hf hr
    refine ⟨R, inferInstance, RingHom.id R, fun _ _ h => h, Fin.elim0, ?_⟩
    rw [Polynomial.map_id, hf.natDegree_eq_zero_iff_eq_one.1 hr]; rfl
  | succ r ih =>
    intro R _ f hf hr
    rcases subsingleton_or_nontrivial R with hs | hs
    · haveI : Subsingleton R[X] := inferInstance
      exact ⟨R, inferInstance, RingHom.id R, fun _ _ h => h, fun _ => 0, Subsingleton.elim _ _⟩
    have inj : Function.Injective (AdjoinRoot.of f) := by
      rw [injective_iff_map_eq_zero]
      intro a ha
      by_contra h0
      have hd : f ∣ C a := AdjoinRoot.mk_eq_zero.1 ha
      exact hf.not_dvd_of_natDegree_lt (C_ne_zero.2 h0) (by rw [natDegree_C]; omega) hd
    haveI := inj.nontrivial
    have hroot : (f.map (AdjoinRoot.of f)).IsRoot (AdjoinRoot.root f) := by
      rw [IsRoot, eval_map]; exact AdjoinRoot.eval₂_root f
    obtain ⟨g, hg⟩ := dvd_iff_isRoot.2 hroot
    have hfm := hf.map (AdjoinRoot.of f)
    have hgm : g.Monic := (monic_X_sub_C _).of_mul_monic_left (hg ▸ hfm)
    have hgr : g.natDegree = r := by
      have := congrArg natDegree hg
      rw [hf.natDegree_map, hr, (monic_X_sub_C _).natDegree_mul hgm, natDegree_X_sub_C] at this
      omega
    obtain ⟨R', _, φ, hφ, u, hu⟩ := ih (AdjoinRoot f) g hgm hgr
    refine ⟨R', inferInstance, φ.comp (AdjoinRoot.of f), hφ.comp inj,
      Fin.cons (φ (AdjoinRoot.root f)) u, ?_⟩
    rw [← Polynomial.map_map, hg, Polynomial.map_mul, hu, Fin.prod_univ_succ]
    simp

section universal

/-- The ring `ℤ[u₁, …, u_r][q, q⁻¹]`. -/
abbrev Univ (r : ℕ) := LaurentPolynomial (MvPolynomial (Fin r) ℤ)

variable (r : ℕ)

/-- The unit `q`. -/
noncomputable def qU : (Univ r)ˣ := (LaurentPolynomial.isUnit_T 1).unit

/-- The elements `u_c`. -/
noncomputable def uU (c : Fin r) : Univ r := LaurentPolynomial.C (MvPolynomial.X c)

/-- Evaluation of the universal parameters. -/
noncomputable def ev {r : ℕ} {R : Type*} [CommRing R] (q : Rˣ) (u : Fin r → R) : Univ r →+* R :=
  LaurentPolynomial.eval₂ (MvPolynomial.eval₂Hom (Int.castRingHom R) u) q

variable {r}

theorem ev_u {R : Type*} [CommRing R] (q : Rˣ) (u : Fin r → R) (c : Fin r) :
    ev q u (uU r c) = u c := by
  rw [ev, uU, LaurentPolynomial.eval₂_C]; simp

theorem ev_q {R : Type*} [CommRing R] (q : Rˣ) (u : Fin r → R) :
    Units.map (ev q u).toMonoidHom (qU r) = q := by
  ext
  change ev q u (LaurentPolynomial.T 1) = q
  rw [ev, LaurentPolynomial.eval₂_T]; simp

/-- The field of fractions of the universal ring. -/
abbrev UnivField (r : ℕ) := FractionRing (Univ r)

theorem uU_ne (c : Fin r) : uU r c ≠ 0 := fun h => by
  have := congrArg (ev (R := ℚ) 1 fun _ => 1) h
  rw [ev_u, map_zero] at this
  exact one_ne_zero this

/-- `q` in the field of fractions. -/
noncomputable def qF (r : ℕ) : (UnivField r)ˣ :=
  Units.map (algebraMap (Univ r) (UnivField r)).toMonoidHom (qU r)

/-- `u_c` in the field of fractions. -/
noncomputable def uF (r : ℕ) (c : Fin r) : (UnivField r)ˣ :=
  Units.mk0 (algebraMap (Univ r) (UnivField r) (uU r c)) (by
    rw [Ne, FaithfulSMul.algebraMap_eq_zero_iff]; exact uU_ne c)

theorem qU_pow_ne (r : ℕ) {d : ℕ} (h0 : 0 < d) : qU r ^ (2 * d) ≠ 1 := fun h1 => by
  have h2 := congrArg
    (Units.map (ev (R := ℚ) (Units.mk0 2 two_ne_zero) fun _ => 1).toMonoidHom) h1
  rw [map_pow, ev_q, map_one] at h2
  have h3 : (2 : ℚ) ^ (2 * d) = 1 := by simpa using congrArg Units.val h2
  exact absurd h3 (one_lt_pow₀ (by norm_num) (by omega)).ne'

theorem uU_mul_ne (r : ℕ) {c c' : Fin r} (hc : c ≠ c') (d : ℤ) :
    uU r c * ((qU r ^ (2 * d) : (Univ r)ˣ) : Univ r) ≠ uU r c' := fun h1 => by
  have h2 := congrArg (ev (R := ℚ) 1 fun x => if x = c then 0 else 1) h1
  rw [map_mul, ev_u, ev_u, if_pos rfl, if_neg (Ne.symm hc), zero_mul] at h2
  exact zero_ne_one h2

/-- **The parameters of the paper, over any coefficients**: let every nonzero element of `R` be a
unit, and let `q` and the `u_c` be algebraically independent over `ℤ`, for example indeterminates
over `ℂ`. Then `Sep` holds for every `n`. -/
theorem sep_of_injective {r : ℕ} {R : Type*} [CommRing R] (hR : ∀ x : R, x ≠ 0 → IsUnit x) (q : Rˣ)
    (u : Fin r → Rˣ) (h : Function.Injective (ev q fun c => (u c : R))) (n : ℕ) :
    Sep q u (n + 1) := by
  refine sep_of_isUnit hR (fun d h0 _ h' => ?_) (fun c c' hc d _ h' => ?_)
  · refine qU_pow_ne r h0 (Units.map_injective (f := (ev q fun c => (u c : R)).toMonoidHom) h ?_)
    rw [map_pow, map_one, ev_q]
    exact h'
  · refine uU_mul_ne r hc d (h ?_)
    have h2 := congrArg Units.val h'
    have e := congrArg Units.val (map_zpow (Units.map (ev q fun c => (u c : R)).toMonoidHom) (qU r)
      (2 * d))
    rw [ev_q] at e
    rw [map_mul, ev_u, ev_u, ← h2, Units.val_mul, ← e]
    rfl

/-- **The parameters of the paper**: for indeterminates `q`, `u₁, …, u_r` over `ℚ` the hypothesis
`Sep` holds for every `n`. -/
theorem sep_univ (r n : ℕ) : Sep (R := UnivField r) (qF r) (uF r) (n + 1) := by
  have inj := FaithfulSMul.algebraMap_injective (Univ r) (UnivField r)
  refine sep_of_isUnit (fun x => IsUnit.mk0 x) (fun d h0 _ h => ?_) (fun c c' hc d _ h => ?_)
  · exact qU_pow_ne r h0 (Units.map_injective (f := (algebraMap (Univ r)
      (UnivField r)).toMonoidHom) inj (by rw [map_pow, map_one]; exact h))
  · refine uU_mul_ne r hc d (inj ?_)
    have h2 := congrArg Units.val h
    rw [qF, ← map_zpow] at h2
    rw [map_mul]; exact h2

/-- The polynomial `∏ (X - u_c)` of the universal ring. -/
noncomputable def fU (r : ℕ) : (Univ r)[X] := ∏ c, (X - C (uU r c))

theorem indep_univ (r n : ℕ) (hr : 0 < r) :
    LinearIndependent (Univ r) (words (qU r) (fU r) n r) := by
  haveI : Nonempty (Fin r) := ⟨⟨0, hr⟩⟩
  have h := (sep_aux (sep_univ r n)).1
  rw [natDegree_prod, Fintype.card_fin] at h
  have e : ∏ c, (X - C (uF r c : UnivField r))
      = (fU r).map (algebraMap (Univ r) (UnivField r)) := by
    rw [fU, Polynomial.map_prod]
    simp only [Polynomial.map_sub, map_X, map_C]; rfl
  rw [e] at h
  exact indep_of_injective _ (FaithfulSMul.algebraMap_injective _ _) h

end universal

/-- Over every commutative ring, for every unit `q` and every monic `f` of positive degree, the
words are linearly independent. -/
theorem words_independent.{v} {R : Type v} [CommRing R] (q : Rˣ) (f : R[X]) (n : ℕ) (hf : f.Monic)
    (hr : 0 < f.natDegree) : LinearIndependent R (words q f n f.natDegree) := by
  obtain ⟨R', _, φ, hφ, u, hu⟩ := exists_split f.natDegree R f hf rfl
  refine indep_of_injective φ hφ ?_
  have hd : (fU f.natDegree).natDegree = f.natDegree := by
    haveI : Nontrivial (Univ f.natDegree) := inferInstance
    rw [fU, natDegree_prod, Fintype.card_fin]
  have h := indep_univ f.natDegree n hr
  have h' : LinearIndependent (Univ f.natDegree)
      (words (qU f.natDegree) (fU f.natDegree) n (fU f.natDegree).natDegree) := by rwa [hd]
  have h2 := indep_map (f := fU f.natDegree) (ev (Units.map φ.toMonoidHom q) u) (monic_prod _)
    (by rwa [hd]) h'
  rw [ev_q, hd] at h2
  have e : (fU f.natDegree).map (ev (Units.map φ.toMonoidHom q) u) = f.map φ := by
    rw [hu, fU, Polynomial.map_prod]
    simp only [Polynomial.map_sub, map_X, map_C, ev_u]
  rwa [e] at h2

/-- **The Ariki–Koike algebra is free over every commutative ring**, with basis the
`r^{n+1} (n+1)!` words, for every unit `q` and every monic `f` of degree `r > 0`. -/
noncomputable def wordBasis {R : Type*} [CommRing R] (q : Rˣ) (f : R[X]) (n : ℕ) (hf : f.Monic)
    (hr : 0 < f.natDegree) : Module.Basis (Gens.Index f.natDegree (n + 1)) R (Alg q f n) :=
  Module.Basis.mk (words_independent q f n hf hr) (Alg.span_eq_top hf hr).ge

theorem wordBasis_apply {R : Type*} [CommRing R] (q : Rˣ) (f : R[X]) (n : ℕ) (hf : f.Monic)
    (hr : 0 < f.natDegree) (I) : wordBasis q f n hf hr I = words q f n f.natDegree I :=
  Module.Basis.mk_apply _ _ I

/-- **The rank of the Ariki–Koike algebra on `n + 1` strands is `r^{n+1} (n+1)!`**. -/
theorem finrank_alg {R : Type*} [CommRing R] [Nontrivial R] (q : Rˣ) (f : R[X]) (n : ℕ)
    (hf : f.Monic) (hr : 0 < f.natDegree) :
    Module.finrank R (Alg q f n) = f.natDegree ^ (n + 1) * (n + 1).factorial := by
  rw [Module.finrank_eq_card_basis (wordBasis q f n hf hr), Gens.card_index]

end ArikiKoike
