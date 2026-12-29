import FothLeitner2003.HP1LieGroup

/-!
# The Schouten bracket of related multivector fields

Let `π : G → P` be a smooth map of manifolds. Multivector fields `W` on `G` and `Z` on `P` are
**`π`-related** (`Related`) if `π_* W(h) = Z(π(h))` for every `h`. If `W, Z` and `W', Z'` are related,
so are the brackets `[W, W']` and `[Z, Z']` (`related_br`). No lift of the fields of `P` to `G` is used.

The proof is by induction on the degree. Contraction with `df` is the bracket with the function `f`, so
the Jacobi identity gives `df ⌋ [W, W']` in terms of the brackets of `df ⌋ W` with `W'` and of `W` with
`df ⌋ W'`, which have smaller degree. A multivector of positive degree is zero if its contractions with
all covectors are zero (`eq_zero_of_cl`), and it is assumed that the covectors at the points `π(h)` are
differentials of smooth functions.
-/

set_option autoImplicit false

namespace FothLeitner2003.QuatrissonAction

open ExteriorAlgebra VectorFields Multivector SchoutenLie
open scoped Manifold ContDiff

section Algebra

variable {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- Contraction commutes with the map on multivectors. -/
lemma map_cl (T : V →ₗ[K] W) (φ : Module.Dual K W) (w : ExteriorAlgebra K V) :
    map T (cl (φ ∘ₗ T) w) = cl φ (map T w) := by
  induction w using left_induction with
  | alg a => rw [cl_alg, map_zero, AlgHom.commutes, cl_alg]
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | mul u x hx => rw [cl_mul, map_sub, map_smul, map_mul, map_mul, map_apply_ι, cl_mul, hx]; rfl

/-- `Σ e_i ∧ (e^i ⌋ w) = n w` for `w` of degree `n`. -/
lemma sum_ι_cl {β : Type*} [Fintype β] (b : Module.Basis β K V) {n : ℕ} {w : ExteriorAlgebra K V}
    (hw : w ∈ ⋀[K]^n V) : ∑ i, ι K (b i) * cl (b.coord i) w = (n : K) • w := by
  refine hom_ind (C := fun n w => ∑ i, ι K (b i) * cl (b.coord i) w = (n : K) • w) (fun a => ?_)
    (fun n x y hx hy => ?_) (fun n u x _ hx => ?_) hw
  · simp [cl_alg]
  · simp only [map_add, mul_add, Finset.sum_add_distrib, hx, hy, smul_add]
  · have h1 : ∀ i, ι K (b i) * cl (b.coord i) (ι K u * x) =
        b.coord i u • (ι K (b i) * x) + ι K u * (ι K (b i) * cl (b.coord i) x) := fun i => by
      have h2 : ι K (b i) * ι K u = -(ι K u * ι K (b i)) :=
        eq_neg_of_add_eq_zero_left (ι_add_mul_swap _ _)
      rw [cl_mul, mul_sub, mul_smul_comm, ← mul_assoc, h2, neg_mul, sub_neg_eq_add, mul_assoc]
    have h3 : ∑ i, b.coord i u • (ι K (b i) * x) = ι K u * x := by
      simp only [← smul_mul_assoc, ← map_smul, ← Finset.sum_mul, ← map_sum]
      congr 2
      exact b.sum_repr u
    rw [Finset.sum_congr rfl fun i _ => h1 i, Finset.sum_add_distrib, h3, ← Finset.mul_sum, hx,
      mul_smul_comm, Nat.cast_succ, add_smul, one_smul, add_comm]

/-- A multivector of positive degree is zero if all its contractions are zero. -/
lemma eq_zero_of_cl [CharZero K] [FiniteDimensional K V] {n : ℕ} {w : ExteriorAlgebra K V}
    (hw : w ∈ ⋀[K]^(n + 1) V) (h : ∀ φ : Module.Dual K V, cl φ w = 0) : w = 0 := by
  have h1 := sum_ι_cl (Module.finBasis K V) hw
  simp only [h, mul_zero, Finset.sum_const_zero] at h1
  exact (smul_eq_zero.1 h1.symm).resolve_left (Nat.cast_ne_zero.2 n.succ_ne_zero)

end Algebra

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  {J : ModelWithCorners ℝ E HG} {G : Type*} [TopologicalSpace G] [ChartedSpace HG G]
  [IsManifold J ∞ G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  {I : ModelWithCorners ℝ V HP} {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]
  [IsManifold I ∞ P]

/-- The differential of a smooth function at a point, in the model space. -/
noncomputable def dFn (f : Fn I P) (p : P) : Module.Dual ℝ V :=
  (show V →L[ℝ] ℝ from mfderiv I 𝓘(ℝ, ℝ) f p).toLinearMap

section Value

variable [I.Boundaryless] [CompleteSpace V]

/-- The value of `df ⌋ Z` is the contraction of the value of `Z`. -/
lemma evalAt_cl (f : Fn I P) (p : P) (Z : ExteriorAlgebra (Fn I P) (VF I P)) :
    (evalAt p (cl (dif ℝ f) Z) : ExteriorAlgebra ℝ V) =
      cl (dFn f p) (evalAt p Z : ExteriorAlgebra ℝ V) := by
  induction Z using left_induction with
  | alg a =>
    have h : (evalAt p (algebraMap (Fn I P) (ExteriorAlgebra (Fn I P) (VF I P)) a) :
      ExteriorAlgebra ℝ V) = algebraMap ℝ (ExteriorAlgebra ℝ V) (a p) := evalAt_algebraMap p a
    rw [cl_alg, h, cl_alg]; exact RingHom.map_zero (evalAt p)
  | add x y hx hy =>
    rw [map_add]
    refine (RingHom.map_add (evalAt p) _ _).trans ?_
    refine (congrArg₂ (fun x y : ExteriorAlgebra ℝ V => x + y) hx hy).trans ?_
    exact (map_add (cl (dFn f p)) _ _).symm.trans
      (congrArg (cl (dFn f p)) (RingHom.map_add (evalAt p) x y).symm)
  | mul u x hx =>
    have h1 : (evalAt p (ι (Fn I P) u * x) : ExteriorAlgebra ℝ V) =
        ι ℝ (u p : V) * (evalAt p x : ExteriorAlgebra ℝ V) :=
      (RingHom.map_mul (evalAt p) _ _).trans (congrArg (· * _) (evalAt_ι p u))
    have h2 : (evalAt p (ι (Fn I P) u * cl (dif ℝ f) x) : ExteriorAlgebra ℝ V) =
        ι ℝ (u p : V) * (evalAt p (cl (dif ℝ f) x) : ExteriorAlgebra ℝ V) :=
      (RingHom.map_mul (evalAt p) _ _).trans (congrArg (· * _) (evalAt_ι p u))
    have h3 : (evalAt p (dif (L := VF I P) ℝ f u • x) : ExteriorAlgebra ℝ V) =
        (dFn f p (u p)) • (evalAt p x : ExteriorAlgebra ℝ V) := by
      rw [Algebra.smul_def, Algebra.smul_def]
      exact (RingHom.map_mul (evalAt p) _ _).trans
        (congrArg (· * _) (evalAt_algebraMap p (dif (L := VF I P) ℝ f u)))
    have h4 := cl_mul (dFn f p) (u p : V) (evalAt p x : ExteriorAlgebra ℝ V)
    rw [← hx] at h4
    rw [h1, cl_mul]
    refine (RingHom.map_sub (evalAt p) (dif (L := VF I P) ℝ f u • x)
      (ι (Fn I P) u * cl (dif ℝ f) x)).trans ?_
    exact (congrArg₂ (fun x y : ExteriorAlgebra ℝ V => x - y) h3 h2).trans h4.symm

end Value

/-- `W` on `G` and `Z` on `P` are **`π`-related**: `π_* W(h) = Z(π(h))`. -/
def Related (π : G → P) (W : ExteriorAlgebra (Fn J G) (VF J G))
    (Z : ExteriorAlgebra (Fn I P) (VF I P)) : Prop :=
  ∀ h, (map (show E →L[ℝ] V from mfderiv J I π h).toLinearMap
    (evalAt h W : ExteriorAlgebra ℝ E) : ExteriorAlgebra ℝ V) = evalAt (π h) Z

variable {π : G → P}

lemma Related.sub {W W' : ExteriorAlgebra (Fn J G) (VF J G)}
    {Z Z' : ExteriorAlgebra (Fn I P) (VF I P)} (h : Related π W Z) (h' : Related π W' Z') :
    Related π (W - W') (Z - Z') := fun x => by
  have h1 : (evalAt x (W - W') : ExteriorAlgebra ℝ E) = (evalAt x W : ExteriorAlgebra ℝ E) -
    (evalAt x W' : ExteriorAlgebra ℝ E) := RingHom.map_sub (evalAt x) W W'
  have key : ∀ (T : E →L[ℝ] V) (a b c : ExteriorAlgebra ℝ E) (y z : ExteriorAlgebra ℝ V), c = a - b →
      map T.toLinearMap a = y → map T.toLinearMap b = z → map T.toLinearMap c = y - z :=
    fun T a b c y z hc hy hz => by rw [hc, map_sub, hy, hz]
  exact (key _ _ _ _ _ _ h1 (h x) (h' x)).trans (RingHom.map_sub (evalAt (π x)) Z Z').symm

lemma Related.neg {W : ExteriorAlgebra (Fn J G) (VF J G)}
    {Z : ExteriorAlgebra (Fn I P) (VF I P)} (h : Related π W Z) : Related π (-W) (-Z) := fun x => by
  have h1 : (evalAt x (-W) : ExteriorAlgebra ℝ E) = -(evalAt x W : ExteriorAlgebra ℝ E) :=
    RingHom.map_neg (evalAt x) W
  have key : ∀ (T : E →L[ℝ] V) (a c : ExteriorAlgebra ℝ E) (y : ExteriorAlgebra ℝ V), c = -a →
      map T.toLinearMap a = y → map T.toLinearMap c = -y :=
    fun T a c y hc hy => by rw [hc, map_neg, hy]
  exact (key _ _ _ _ h1 (h x)).trans (RingHom.map_neg (evalAt (π x)) Z).symm

lemma Related.sign {W : ExteriorAlgebra (Fn J G) (VF J G)}
    {Z : ExteriorAlgebra (Fn I P) (VF I P)} (h : Related π W Z) (n : ℕ) :
    Related π ((-1 : Fn J G) ^ n • W) ((-1 : Fn I P) ^ n • Z) := by
  rcases Nat.even_or_odd n with hn | hn
  · rw [hn.neg_one_pow, hn.neg_one_pow, one_smul, one_smul]; exact h
  · rw [hn.neg_one_pow, hn.neg_one_pow, neg_one_smul, neg_one_smul]; exact h.neg

/-- The function `f ∘ π`. -/
def pull (hπ : ContMDiff J I ∞ π) (f : Fn I P) : Fn J G := ⟨f ∘ π, f.contMDiff.comp hπ⟩

omit [IsManifold J ∞ G] [IsManifold I ∞ P] in
lemma dFn_pull (hπ : ContMDiff J I ∞ π) (f : Fn I P) (h : G) :
    dFn (pull hπ f) h =
      dFn f (π h) ∘ₗ (show E →L[ℝ] V from mfderiv J I π h).toLinearMap := by
  have h1 := mfderiv_comp (I := J) (I' := I) (I'' := 𝓘(ℝ, ℝ)) h
    (f.contMDiff.mdifferentiableAt (x := π h) (by simp)) (hπ.mdifferentiableAt (x := h) (by simp))
  exact LinearMap.ext fun v => congrArg (fun T : E →L[ℝ] ℝ => T v) h1

lemma eq_pull (hπ : ContMDiff J I ∞ π) {g : Fn J G} {f : Fn I P}
    (h : Related π (algebraMap _ (ExteriorAlgebra (Fn J G) (VF J G)) g)
      (algebraMap _ (ExteriorAlgebra (Fn I P) (VF I P)) f)) : g = pull hπ f := by
  refine ContMDiffMap.ext fun x => ?_
  have h1 := h x
  have h2 : (evalAt x (algebraMap (Fn J G) (ExteriorAlgebra (Fn J G) (VF J G)) g) :
    ExteriorAlgebra ℝ E) = algebraMap ℝ (ExteriorAlgebra ℝ E) (g x) := evalAt_algebraMap x g
  rw [h2, AlgHom.commutes] at h1
  exact (algebraMap_leftInverse V).injective (h1.trans (evalAt_algebraMap (π x) f))

variable [J.Boundaryless] [CompleteSpace E] [I.Boundaryless] [CompleteSpace V]

lemma Related.cl (hπ : ContMDiff J I ∞ π) (f : Fn I P) {W : ExteriorAlgebra (Fn J G) (VF J G)}
    {Z : ExteriorAlgebra (Fn I P) (VF I P)} (h : Related π W Z) :
    Related π (SchoutenLie.cl (dif ℝ (pull hπ f)) W) (SchoutenLie.cl (dif ℝ f) Z) := fun x => by
  have key : ∀ (T : E →L[ℝ] V) (φ : V →ₗ[ℝ] ℝ) (φ' : E →ₗ[ℝ] ℝ) (w w' : ExteriorAlgebra ℝ E)
      (z : ExteriorAlgebra ℝ V), φ' = φ ∘ₗ T.toLinearMap → w' = SchoutenLie.cl φ' w →
      map T.toLinearMap w = z → map T.toLinearMap w' = SchoutenLie.cl φ z :=
    fun T φ φ' w w' z h1 h2 h3 => by rw [h2, h1, map_cl, h3]
  exact (key _ _ _ _ _ _ (dFn_pull hπ f x) (evalAt_cl (pull hπ f) x W) (h x)).trans
    (evalAt_cl f (π x) Z).symm

/-- The contraction of a bracket, from the Jacobi identity. -/
lemma cl_br {K A L : Type*} [CommRing K] [CommRing A] [Algebra K A] [LieRing L] [Module A L]
    [LieRinehart K A L] {p q : ℕ} {P Q : ExteriorAlgebra A L} (hP : P ∈ ⋀[A]^p L)
    (hQ : Q ∈ ⋀[A]^q L) (f : A) : SchoutenLie.cl (dif K f) (br K P Q) =
      (-1 : A) ^ (p + 1) • (br K P (SchoutenLie.cl (dif K f) Q) -
        (-1 : A) ^ ((p + 1) * (q + 1)) • br K Q (SchoutenLie.cl (dif K f) P)) := by
  have h := Multivector.jac K hP hQ (algebraMap A _ f)
  unfold Multivector.Jac at h
  rw [br_alg, br_alg, br_alg] at h
  rw [h, add_sub_cancel_right, smul_smul, sgn_sq, one_smul]

/-- **The Schouten bracket of related fields**: if `π_* W = Z` and `π_* W' = Z'`, then
`π_* [W, W'] = [Z, Z']`. -/
theorem related_br [FiniteDimensional ℝ V] (hπ : ContMDiff J I ∞ π)
    (hd : ∀ h (φ : Module.Dual ℝ V), ∃ f : Fn I P, dFn f (π h) = φ) (n : ℕ) :
    ∀ {p q : ℕ}, p + q = n → ∀ {W W' : ExteriorAlgebra (Fn J G) (VF J G)}
      {Z Z' : ExteriorAlgebra (Fn I P) (VF I P)}, W ∈ ⋀[Fn J G]^p (VF J G) →
      W' ∈ ⋀[Fn J G]^q (VF J G) → Z ∈ ⋀[Fn I P]^p (VF I P) → Z' ∈ ⋀[Fn I P]^q (VF I P) →
      Related π W Z → Related π W' Z' → Related π (br ℝ W W') (br ℝ Z Z') := by
  induction n with
  | zero =>
    intro p q hpq W W' Z Z' hW hW' hZ hZ' h h'
    obtain ⟨rfl, rfl⟩ : p = 0 ∧ q = 0 := by omega
    obtain ⟨g, rfl⟩ := mem_zero.1 hW
    obtain ⟨f, rfl⟩ := mem_zero.1 hZ
    rw [alg_br, alg_br, eq_pull hπ h]
    exact h'.cl hπ f
  | succ n ih =>
    intro p q hpq W W' Z Z' hW hW' hZ hZ' h h'
    rcases p with _ | p
    · obtain ⟨g, rfl⟩ := mem_zero.1 hW
      obtain ⟨f, rfl⟩ := mem_zero.1 hZ
      rw [alg_br, alg_br, eq_pull hπ h]
      exact h'.cl hπ f
    rcases q with _ | q
    · obtain ⟨g, rfl⟩ := mem_zero.1 hW'
      obtain ⟨f, rfl⟩ := mem_zero.1 hZ'
      rw [br_alg, br_alg, eq_pull hπ h']
      exact h.cl hπ f
    intro x
    have hf : ∀ f : Fn I P, Related π (SchoutenLie.cl (dif ℝ (pull hπ f)) (br ℝ W W'))
        (SchoutenLie.cl (dif ℝ f) (br ℝ Z Z')) := fun f => by
      rw [cl_br hW hW', cl_br hZ hZ']
      have h1 := ih (p := p + 1) (q := q) (by omega) hW (cl_low (dif ℝ (pull hπ f)) hW') hZ
        (cl_low (dif ℝ f) hZ') h (h'.cl hπ f)
      have h2 := ih (p := q + 1) (q := p) (by omega) hW' (cl_low (dif ℝ (pull hπ f)) hW) hZ'
        (cl_low (dif ℝ f) hZ) h' (h.cl hπ f)
      exact (h1.sub (h2.sign _)).sign _
    have m1 : (evalAt x (br ℝ W W') : ExteriorAlgebra ℝ E) ∈ ⋀[ℝ]^(p + 1 + q) E :=
      evalAt_mem x (br_mem ℝ hW hW')
    have m2 : (evalAt (π x) (br ℝ Z Z') : ExteriorAlgebra ℝ V) ∈ ⋀[ℝ]^(p + 1 + q) V :=
      evalAt_mem (π x) (br_mem ℝ hZ hZ')
    have m3 := Submodule.sub_mem _ (map_mem_pow
      (show E →L[ℝ] V from mfderiv J I π x).toLinearMap m1) m2
    refine sub_eq_zero.1 (eq_zero_of_cl (n := p + q) (by rwa [add_right_comm] at m3) fun φ => ?_)
    obtain ⟨f, rfl⟩ := hd x φ
    have key : ∀ (T : E →L[ℝ] V) (φ : V →ₗ[ℝ] ℝ) (φ' : E →ₗ[ℝ] ℝ) (w w' : ExteriorAlgebra ℝ E)
        (z z' : ExteriorAlgebra ℝ V), φ' = φ ∘ₗ T.toLinearMap → w' = SchoutenLie.cl φ' w →
        z' = SchoutenLie.cl φ z → map T.toLinearMap w' = z' →
        SchoutenLie.cl φ (map T.toLinearMap w - z) = 0 :=
      fun T φ φ' w w' z z' h1 h2 h3 h4 => by
        rw [map_sub, sub_eq_zero, ← h3, ← h4, h2, h1, map_cl]
    exact key _ _ _ _ _ _ _ (dFn_pull hπ f x) (evalAt_cl (pull hπ f) x (br ℝ W W'))
      (evalAt_cl f (π x) (br ℝ Z Z')) (hf f x)

end FothLeitner2003.QuatrissonAction
