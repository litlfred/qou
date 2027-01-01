import MathlibExt.ThreeSymmetricSymmetryAlgebra
import MathlibExt.ThreeSymmetricCircle

/-!
# The isotropy algebras of Butruille's Lemma 5.1 in standard form

Let `V` be a real space of dimension 6 with a nearly Kähler tensor `P` that is not zero, and let `H`
be a Lie algebra of infinitesimal symmetries of `(g, J, P)` of dimension `d > 1`. Then `d` is 2, 3,
4 or 8, and in some adapted basis `H` is one of the following (`IsAdapted.exists_standard`).

* `d = 2`: the diagonal torus.
* `d = 3`: the rotations `𝔰𝔬(3)`, or the algebra `𝔰𝔲(2)` that kills `e 2`.
* `d = 4`: the algebra `𝔲(2)` of the symmetries that preserve the complex line of `e 2`.
* `d = 8`: all symmetries.

So `H` is known from `d` up to an adapted basis, except that there are two cases for `d = 3`.
Conversely, each trace-free skew coefficient scheme is a symmetry (`IsAdapted.exists_symmetry`).

The proof uses the list of the subalgebras of `𝔰𝔲(3)` and the standard forms of the triples in
`ThreeSymmetricRotationForm`. In dimension 4 the algebra is the sum of a central element and an
algebra of dimension 3.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1.
-/

namespace MathlibExt.ThreeSymmetric

open Module

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

section ring

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {g : LinearMap.BilinForm R M} {J : Module.End R M} {P : M →ₗ[R] M →ₗ[R] M} {μ : R}
  {b : Basis (Fin 3 ⊕ Fin 3) R M}

/-- **Every trace-free skew coefficient scheme is a symmetry.** In an adapted basis let
`A (e i) = ∑ j, (p i j • e j + q i j • J (e j))` with `p` skew, `q` symmetric and the trace of `q`
zero. Then `A` is an infinitesimal symmetry of `g`, `J` and `P`. -/
theorem IsAdapted.exists_symmetry (h : IsAdapted g J P μ b) (hJ : ∀ x, J (J x) = -x)
    (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x) (hP0 : ∀ x, P x x = 0)
    (hPJ : ∀ x y, P x (J y) = -J (P x y)) {p q : Fin 3 → Fin 3 → R} (hp : ∀ i j, p j i = -p i j)
    (hp0 : ∀ i, p i i = 0) (hq : ∀ i j, q j i = q i j) (hq0 : q 0 0 + q 1 1 + q 2 2 = 0) :
    ∃ A, IsSymmetry g J P A ∧
      ∀ i, A (b (Sum.inl i)) = ∑ j, (p i j • b (Sum.inl j) + q i j • J (b (Sum.inl j))) := by
  obtain ⟨v, hv⟩ : ∃ v : Fin 3 → M, v = fun i => ∑ j, (p i j • b (Sum.inl j) +
    q i j • J (b (Sum.inl j))) := ⟨_, rfl⟩
  let A : Module.End R M := b.constr R (Sum.elim v fun i => J (v i))
  have A0 : ∀ i, A (b (Sum.inl i)) = v i := fun i => by simp [A]
  have A1 : ∀ i, A (J (b (Sum.inl i))) = J (v i) := fun i => by rw [← h.inr]; simp [A]
  have AJ : ∀ x, A (J x) = J (A x) := LinearMap.congr_fun (b.ext fun s => by
    rcases s with i | i
    · change A (J (b (Sum.inl i))) = J (A (b (Sum.inl i))); rw [A0, A1]
    · change A (J (b (Sum.inr i))) = J (A (b (Sum.inr i)))
      rw [h.inr, hJ, map_neg, A0, A1, hJ] : A ∘ₗ J = J ∘ₗ A)
  have JP := apply_J_left hP hPJ
  have k : ∀ x y, g x (J y) = -g (J x) y := fun x y => by rw [hgJ, neg_neg]
  have ee : ∀ i j, g (b (Sum.inl i)) (b (Sum.inl j)) = if i = j then 1 else 0 := fun i j => by
    rw [h.orthonormal]; simp
  have eJ : ∀ i j, g (J (b (Sum.inl i))) (b (Sum.inl j)) = 0 := fun i j => by
    rw [← h.inr, h.orthonormal]; simp
  have sk0 : ∀ i j, g (v i) (b (Sum.inl j)) = -g (b (Sum.inl i)) (v j) := fun i j => by
    rw [hv]
    simp only [Fin.sum_univ_three, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, ee,
      eJ, k, smul_eq_mul, mul_zero, neg_zero, add_zero]
    fin_cases i <;> fin_cases j <;> simp [hp0] <;> rw [hp]
  have sk1 : ∀ i j, g (J (v i)) (b (Sum.inl j)) = -g (J (b (Sum.inl i))) (v j) := fun i j => by
    rw [hv]
    simp only [Fin.sum_univ_three, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, ee,
      eJ, k, hJ, map_neg, LinearMap.neg_apply, smul_eq_mul, mul_zero, zero_add, neg_neg]
    fin_cases i <;> fin_cases j <;> simp <;> rw [hq]
  have skew : ∀ x y, g (A x) y = -g x (A y) := LinearMap.congr_fun₂ (LinearMap.ext_basis b b
    fun s t => by
      change g (A (b s)) (b t) = -g (b s) (A (b t))
      rcases s with i | i <;> rcases t with j | j
      · rw [A0, A0, sk0]
      · rw [h.inr, A0, A1, k, sk1, k, hgJ, k]
      · rw [h.inr, A0, A1, sk1]
      · rw [h.inr, h.inr, A1, A1, hgJ, hJ, map_neg, neg_neg, hgJ, hJ, map_neg, neg_neg, sk0] :
    g ∘ₗ A = (-(LinearMap.compl₂ g A) : LinearMap.BilinForm R M))
  have q10 := hP (b (Sum.inl 1)) (b (Sum.inl 0))
  have q21 := hP (b (Sum.inl 2)) (b (Sum.inl 1))
  have q02 := hP (b (Sum.inl 0)) (b (Sum.inl 2))
  rw [h.p01] at q10
  rw [h.p12] at q21
  rw [h.p20] at q02
  have d0 : ∀ i j, A (P (b (Sum.inl i)) (b (Sum.inl j))) = P (v i) (b (Sum.inl j)) +
      P (b (Sum.inl i)) (v j) := fun i j => by
    have e10 := hp 0 1
    have e20 := hp 0 2
    have e21 := hp 1 2
    have f10 := hq 0 1
    have f20 := hq 0 2
    have f21 := hq 1 2
    have f22 : q 2 2 = -(q 0 0 + q 1 1) := by linear_combination hq0
    fin_cases i <;> fin_cases j <;>
      simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, h.p01, h.p12, h.p20, q10, q21, q02, hP0,
        map_zero, map_neg, map_smul, A0, hv, Fin.sum_univ_three, map_add, LinearMap.add_apply,
        LinearMap.smul_apply, JP, hPJ, hp0, e10, e20, e21, f10, f20, f21, f22] <;> module
  have der : ∀ x y, A (P x y) = P (A x) y + P x (A y) := LinearMap.congr_fun₂
    (LinearMap.ext_basis b b fun s t => by
      change A (P (b s) (b t)) = P (A (b s)) (b t) + P (b s) (A (b t))
      rcases s with i | i <;> rcases t with j | j <;>
        simp only [h.inr, A0, A1, JP, hPJ, map_neg, AJ, d0, map_add, neg_add, neg_neg, hJ] :
      P.compr₂ A = P ∘ₗ A + P.compl₂ A)
  exact ⟨A, ⟨skew, AJ, der⟩, fun i => by rw [A0, hv]⟩

end ring

section triple

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

/-- **A real Lie algebra of dimension 3 with an invariant inner product is `𝔰𝔬(3)`** if only
dependent elements commute. -/
theorem exists_so3_triple {T : LinearMap.BilinForm ℝ L} (hT : ∀ x y, T x y = T y x)
    (hpos : ∀ x, x ≠ 0 → 0 < T x x) (hinv : ∀ x y z : L, T ⁅x, y⁆ z = -T y ⁅x, z⁆)
    (h3 : finrank ℝ L = 3) (hdep : ∀ x y : L, ⁅x, y⁆ = 0 → ¬ LinearIndependent ℝ ![x, y]) :
    ∃ X : Fin 3 → L, ⁅X 0, X 1⁆ = X 2 ∧ ⁅X 1, X 2⁆ = X 0 ∧ ⁅X 2, X 0⁆ = X 1 ∧ X 0 ≠ 0 ∧
      ∀ a, ∃ c : Fin 3 → ℝ, a = ∑ i, c i • X i := by
  letI := (coreOfForm T hT hpos).toNormedAddCommGroup
  letI := InnerProductSpace.ofCore (coreOfForm T hT hpos).toCore
  have hc : IsCompactBracket (lieBilin L) := ⟨fun x y => (lie_skew x y).symm,
    fun x y z => leibniz_lie x y z, hinv, fun x hx => by
      by_contra hx0
      obtain ⟨y, hy⟩ := exists_linearIndependent_pair_of_one_lt_finrank (R := ℝ) (by omega) hx0
      exact hdep x y (hx y) hy⟩
  obtain ⟨e, l, hl, e01, e12, e20⟩ := hc.exists_basis (I := ⊤) (fun _ _ _ => trivial)
    (fun x hx y _ => by
      rw [Submodule.top_orthogonal_eq_bot, Submodule.mem_bot] at hx
      rw [hx, map_zero, LinearMap.zero_apply]) (by rw [finrank_top, h3])
  have br : ∀ i j k, lieBilin L (e i) (e j) = l • (e k : L) →
      ⁅l⁻¹ • (e i : L), l⁻¹ • (e j : L)⁆ = l⁻¹ • (e k : L) := fun i j k h => by
    rw [smul_lie, lie_smul, show ⁅(e i : L), (e j : L)⁆ = l • (e k : L) from h,
      inv_smul_smul₀ hl]
  refine ⟨fun i => l⁻¹ • (e i : L), br _ _ _ e01, br _ _ _ e12, br _ _ _ e20, fun h => ?_,
    fun a => ⟨fun i => l * e.repr ⟨a, trivial⟩ i, ?_⟩⟩
  · have := e.toBasis.ne_zero 0
    rw [e.coe_toBasis] at this
    exact this (Subtype.ext ((smul_eq_zero.1 h).resolve_left (inv_ne_zero hl)))
  · have := congrArg Subtype.val (e.sum_repr ⟨a, trivial⟩)
    rw [AddSubmonoidClass.coe_finset_sum] at this
    conv_lhs => rw [show a = _ from this.symm]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_smul]
    change _ = (l * e.repr ⟨a, trivial⟩ i * l⁻¹) • _
    rw [mul_right_comm, mul_inv_cancel₀ hl, one_mul]
    rfl

/-- The orthogonal complement of a central element in a subalgebra of dimension 4 is a subalgebra of
dimension 3. -/
theorem exists_complement_of_center {B : LinearMap.BilinForm ℝ L} (hB : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : L, B ⁅x, y⁆ z = -B y ⁅x, z⁆) (H : LieSubalgebra ℝ L) (h4 : finrank ℝ H = 4)
    {c : L} (hc : c ∈ H) (bc : B c c ≠ 0) (hcen : ∀ x ∈ H, ⁅c, x⁆ = 0) :
    ∃ K : LieSubalgebra ℝ L, (∀ x, x ∈ K ↔ x ∈ H ∧ B c x = 0) ∧ finrank ℝ K = 3 ∧
      ∀ x ∈ H, x - (B c x * (B c c)⁻¹) • c ∈ K := by
  refine ⟨{ H.toSubmodule ⊓ LinearMap.ker (B c) with
      lie_mem' := fun {x y} hx hy => ⟨H.lie_mem hx.1 hy.1, by
        have e := hinv x y c
        have e2 : ⁅x, c⁆ = 0 := by rw [← lie_skew, hcen x hx.1, neg_zero]
        rw [e2, map_zero, neg_zero, hB] at e
        exact e⟩ }, fun x => Iff.rfl, ?_, fun x hx => ⟨H.sub_mem hx (H.smul_mem _ hc), ?_⟩⟩
  · let f : H →ₗ[ℝ] ℝ := B c ∘ₗ H.toSubmodule.subtype
    have r1 : finrank ℝ (LinearMap.range f) + finrank ℝ (LinearMap.ker f) = 4 :=
      f.finrank_range_add_finrank_ker.trans h4
    have r2 : finrank ℝ (LinearMap.range f) = 1 := by
      rw [LinearMap.range_eq_top.2 (LinearMap.surjective fun h0 => bc
        (LinearMap.congr_fun h0 (⟨c, hc⟩ : H))), finrank_top, finrank_self]
    have r3 : (LinearMap.ker f).map H.toSubmodule.subtype =
        H.toSubmodule ⊓ LinearMap.ker (B c) := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩; exact ⟨y.2, hy⟩
      · intro hx; exact ⟨⟨x, hx.1⟩, hx.2, rfl⟩
    have r4 := Submodule.finrank_map_subtype_eq H.toSubmodule (LinearMap.ker f)
    rw [r3] at r4
    rw [r2] at r1
    exact r4.trans (Nat.add_left_cancel (r1 : 1 + _ = 1 + 3))
  · change B c _ = 0
    rw [map_sub, map_smul, smul_eq_mul, mul_assoc, inv_mul_cancel₀ bc, mul_one, sub_self]

end triple

section real

variable {V : Type*} [AddCommGroup V] [Module ℝ V]
  {g : LinearMap.BilinForm ℝ V} {J : Module.End ℝ V} {P : V →ₗ[ℝ] V →ₗ[ℝ] V}
  {μ : ℝ} {b : Basis (Fin 3 ⊕ Fin 3) ℝ V}

/-- The equations of the standard isotropy algebra of dimension `d` in an adapted basis. In
dimension 2 it is the diagonal torus, in dimension 3 the real rotations `𝔰𝔬(3)`, in dimension 4 the
algebra `𝔲(2)` that preserves the complex line of `e 2`, and in dimension 8 all of `𝔰𝔲(3)`. -/
def IsStandard (g : LinearMap.BilinForm ℝ V) (J : Module.End ℝ V) (b : Basis (Fin 3 ⊕ Fin 3) ℝ V)
    (d : ℕ) (A : Module.End ℝ V) : Prop :=
  (d = 2 → ∀ i j, i ≠ j → g (A (b (Sum.inl i))) (b (Sum.inl j)) = 0 ∧
    g (A (b (Sum.inl i))) (J (b (Sum.inl j))) = 0) ∧
  (d = 3 → ∀ i j, g (A (b (Sum.inl i))) (J (b (Sum.inl j))) = 0) ∧
  (d = 4 → ∀ i, i ≠ 2 → g (A (b (Sum.inl i))) (b (Sum.inl 2)) = 0 ∧
    g (A (b (Sum.inl i))) (J (b (Sum.inl 2))) = 0)

/-- The standard isotropy algebra as a space of symmetries. -/
def standardIsotropy (g : LinearMap.BilinForm ℝ V) (J : Module.End ℝ V) (P : V →ₗ[ℝ] V →ₗ[ℝ] V)
    (b : Basis (Fin 3 ⊕ Fin 3) ℝ V) (d : ℕ) : Submodule ℝ (symmetryAlgebra g J P) where
  carrier := {A | IsStandard g J b d A.1}
  add_mem' {A B} hA hB := by
    refine ⟨fun hd i j hij => ?_, fun hd i j => ?_, fun hd i hi => ?_⟩
    · have h1 := hA.1 hd i j hij
      have h2 := hB.1 hd i j hij
      constructor <;> change g (A.1 _ + B.1 _) _ = 0 <;> rw [map_add, LinearMap.add_apply]
      · rw [h1.1, h2.1, add_zero]
      · rw [h1.2, h2.2, add_zero]
    · change g (A.1 _ + B.1 _) _ = 0
      rw [map_add, LinearMap.add_apply, hA.2.1 hd, hB.2.1 hd, add_zero]
    · have h1 := hA.2.2 hd i hi
      have h2 := hB.2.2 hd i hi
      constructor <;> change g (A.1 _ + B.1 _) _ = 0 <;> rw [map_add, LinearMap.add_apply]
      · rw [h1.1, h2.1, add_zero]
      · rw [h1.2, h2.2, add_zero]
  zero_mem' := by
    refine ⟨fun hd i j hij => ?_, fun hd i j => ?_, fun hd i hi => ?_⟩
    · constructor <;> change g 0 _ = 0 <;> rw [map_zero, LinearMap.zero_apply]
    · change g 0 _ = 0; rw [map_zero, LinearMap.zero_apply]
    · constructor <;> change g 0 _ = 0 <;> rw [map_zero, LinearMap.zero_apply]
  smul_mem' c A hA := by
    refine ⟨fun hd i j hij => ?_, fun hd i j => ?_, fun hd i hi => ?_⟩
    · have h1 := hA.1 hd i j hij
      constructor <;> change g (c • A.1 _) _ = 0 <;> rw [map_smul, LinearMap.smul_apply]
      · rw [h1.1, smul_zero]
      · rw [h1.2, smul_zero]
    · change g (c • A.1 _) _ = 0
      rw [map_smul, LinearMap.smul_apply, hA.2.1 hd, smul_zero]
    · have h1 := hA.2.2 hd i hi
      constructor <;> change g (c • A.1 _) _ = 0 <;> rw [map_smul, LinearMap.smul_apply]
      · rw [h1.1, smul_zero]
      · rw [h1.2, smul_zero]

theorem mem_standardIsotropy {d : ℕ} {A : symmetryAlgebra g J P} :
    A ∈ standardIsotropy g J P b d ↔ IsStandard g J b d A.1 := Iff.rfl

variable (h : IsAdapted g J P μ b) (hμ : μ ≠ 0) (hsymm : ∀ x y, g x y = g y x)
  (hJ : ∀ x, J (J x) = -x) (hgJ : ∀ x y, g (J x) y = -g x (J y)) (hP : ∀ x y, P x y = -P y x)
  (hPJ : ∀ x y, P x (J y) = -J (P x y)) (hPg : ∀ x y z, g (P x y) z = -g (P x z) y)
include h hμ

/-- A symmetry is zero if it kills two vectors of an adapted basis. -/
theorem IsAdapted.symmetry_eq_zero {A : Module.End ℝ V} (hA : IsSymmetry g J P A)
    (h0 : A (b (Sum.inl 0)) = 0) (h1 : A (b (Sum.inl 1)) = 0) : A = 0 := by
  have h2 : A (b (Sum.inl 2)) = 0 := by
    have k := hA.derivation (b (Sum.inl 0)) (b (Sum.inl 1))
    rw [h0, h1, map_zero, map_zero, LinearMap.zero_apply, add_zero, h.p01, map_smul] at k
    exact (smul_eq_zero.1 k).resolve_left hμ
  have h' : ∀ i, A (b (Sum.inl i)) = 0 := fun i => by fin_cases i; exacts [h0, h1, h2]
  refine b.ext fun s => ?_
  rcases s with i | i
  · rw [h', LinearMap.zero_apply]
  · rw [h.inr, hA.complex, h', map_zero, LinearMap.zero_apply]

include hsymm hgJ in
/-- The coefficients of a symmetry are known from the products `g (A (e i)) (e j)` and
`g (A (e i)) (J (e j))`. The dimension of the standard algebra is at most `d`. -/
theorem IsAdapted.finrank_standard_le {d : ℕ} (hd : d = 2 ∨ d = 3 ∨ d = 4) :
    finrank ℝ (standardIsotropy g J P b d) ≤ d := by
  let f : Fin 3 → Fin 3 → standardIsotropy g J P b d →ₗ[ℝ] ℝ := fun i j =>
    (g.flip (b (Sum.inl j))) ∘ₗ (LinearMap.applyₗ (b (Sum.inl i))) ∘ₗ
      (symmetryAlgebra g J P).toSubmodule.subtype ∘ₗ (standardIsotropy g J P b d).subtype
  let f' : Fin 3 → Fin 3 → standardIsotropy g J P b d →ₗ[ℝ] ℝ := fun i j =>
    (g.flip (J (b (Sum.inl j)))) ∘ₗ (LinearMap.applyₗ (b (Sum.inl i))) ∘ₗ
      (symmetryAlgebra g J P).toSubmodule.subtype ∘ₗ (standardIsotropy g J P b d).subtype
  have hf : ∀ i j A, f i j A = g (A.1.1 (b (Sum.inl i))) (b (Sum.inl j)) := fun _ _ _ => rfl
  have hf' : ∀ i j A, f' i j A = g (A.1.1 (b (Sum.inl i))) (J (b (Sum.inl j))) := fun _ _ _ => rfl
  have sk : ∀ i j A, f j i A = -f i j A := fun i j A => by
    rw [hf, hf, A.1.2.skew, hsymm]
  have sk' : ∀ i j A, f' j i A = f' i j A := fun i j A => by
    rw [hf', hf', A.1.2.skew, A.1.2.complex, hsymm, hgJ, neg_neg]
  have dg : ∀ i A, f i i A = 0 := fun i A => by have := sk i i A; linarith
  have vec : ∀ i A, (∀ j, f i j A = 0) → (∀ j, f' i j A = 0) → A.1.1 (b (Sum.inl i)) = 0 :=
    fun i A h1 h2 => by
      rw [← h.sum_eq (A.1.1 (b (Sum.inl i)))]
      refine Finset.sum_eq_zero fun s _ => ?_
      rcases s with j | j
      · rw [hsymm, ← hf, h1, zero_smul]
      · rw [h.inr, hsymm, ← hf', h2, zero_smul]
  have zero : ∀ A : standardIsotropy g J P b d, A.1.1 (b (Sum.inl 0)) = 0 →
      A.1.1 (b (Sum.inl 1)) = 0 → A = 0 := fun A h0 h1 =>
    Subtype.ext (Subtype.ext (h.symmetry_eq_zero hμ A.1.2 h0 h1))
  have bound : ∀ {n : ℕ} (F : Fin n → standardIsotropy g J P b d →ₗ[ℝ] ℝ),
      (∀ A, (∀ i, F i A = 0) → A = 0) → finrank ℝ (standardIsotropy g J P b d) ≤ n := fun F hF => by
    have := LinearMap.finrank_le_finrank_of_injective (f := LinearMap.pi F)
      (LinearMap.ker_eq_bot.1 (LinearMap.ker_eq_bot'.2 fun A hA => hF A fun i => congrFun hA i))
    rwa [finrank_fin_fun] at this
  rcases hd with rfl | rfl | rfl
  · refine bound ![f' 0 0, f' 1 1] fun A hA => ?_
    have a0 : f' 0 0 A = 0 := hA 0
    have a1 : f' 1 1 A = 0 := hA 1
    have s := fun i j hij => (A.2.1 rfl i j hij)
    refine zero A (vec 0 A (fun j => ?_) fun j => ?_) (vec 1 A (fun j => ?_) fun j => ?_) <;>
      fin_cases j
    exacts [dg _ _, (s 0 1 (by decide)).1, (s 0 2 (by decide)).1, a0, (s 0 1 (by decide)).2,
      (s 0 2 (by decide)).2, (s 1 0 (by decide)).1, dg _ _, (s 1 2 (by decide)).1,
      (s 1 0 (by decide)).2, a1, (s 1 2 (by decide)).2]
  · refine bound ![f 0 1, f 0 2, f 1 2] fun A hA => ?_
    have a0 : f 0 1 A = 0 := hA 0
    have a1 : f 0 2 A = 0 := hA 1
    have a2 : f 1 2 A = 0 := hA 2
    refine zero A (vec 0 A (fun j => ?_) fun j => A.2.2.1 rfl 0 j)
      (vec 1 A (fun j => ?_) fun j => A.2.2.1 rfl 1 j) <;> fin_cases j
    exacts [dg _ _, a0, a1, by change f 1 0 A = 0; rw [sk 0 1, a0, neg_zero], dg _ _, a2]
  · refine bound ![f' 0 0, f' 1 1, f 0 1, f' 0 1] fun A hA => ?_
    have a0 : f' 0 0 A = 0 := hA 0
    have a1 : f' 1 1 A = 0 := hA 1
    have a2 : f 0 1 A = 0 := hA 2
    have a3 : f' 0 1 A = 0 := hA 3
    have s := fun i hi => (A.2.2.2 rfl i hi)
    refine zero A (vec 0 A (fun j => ?_) fun j => ?_) (vec 1 A (fun j => ?_) fun j => ?_) <;>
      fin_cases j
    exacts [dg _ _, a2, (s 0 (by decide)).1, a0, a3, (s 0 (by decide)).2,
      by change f 1 0 A = 0; rw [sk 0 1, a2, neg_zero], dg _ _, (s 1 (by decide)).1,
      by change f' 1 0 A = 0; rw [sk' 0 1, a3], a1, (s 1 (by decide)).2]

omit h hμ in
include hgJ in
/-- If a symmetry multiplies `e j` by a multiple of `J`, then it maps the other vectors of the basis
to the orthogonal complement of `e j` and `J (e j)`. -/
theorem IsAdapted.orth_of_eigen (h : IsAdapted g J P μ b) {A : Module.End ℝ V}
    (hA : IsSymmetry g J P A) {j : Fin 3} {γ : ℝ} (hj : A (b (Sum.inl j)) = γ • J (b (Sum.inl j)))
    {i : Fin 3} (hij : i ≠ j) : g (A (b (Sum.inl i))) (b (Sum.inl j)) = 0 ∧
      g (A (b (Sum.inl i))) (J (b (Sum.inl j))) = 0 := by
  have o1 : g (b (Sum.inl i)) (J (b (Sum.inl j))) = 0 := by rw [← h.inr, h.orthonormal]; simp
  have o2 : g (J (b (Sum.inl i))) (J (b (Sum.inl j))) = 0 := by
    rw [← h.inr, ← h.inr, h.orthonormal]; simp [hij]
  constructor
  · rw [hA.skew, hj, map_smul, o1, smul_zero, neg_zero]
  · have o3 := hgJ (b (Sum.inl i)) (J (b (Sum.inl j)))
    rw [o2] at o3
    rw [hA.skew, hA.complex, hj, map_smul, map_smul, neg_eq_zero.1 o3.symm, smul_zero, neg_zero]

omit hμ in
include hsymm hJ hgJ hP hPJ hPg in
/-- **The isotropy algebras of dimension 3 in standard form.** The algebra is spanned by an
`𝔰𝔲(2)`-triple that is standard in an adapted basis. -/
theorem IsAdapted.exists_triple (hμ0 : 0 < μ) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (H : LieSubalgebra ℝ (symmetryAlgebra g J P)) (h3 : finrank ℝ H = 3)
    (hdep : ∀ x ∈ H, ∀ y ∈ H, ⁅x, y⁆ = 0 → ¬ LinearIndependent ℝ ![x, y]) :
    ∃ (X : Fin 3 → symmetryAlgebra g J P) (b' : Basis (Fin 3 ⊕ Fin 3) ℝ V), (∀ i, X i ∈ H) ∧
      (∀ A ∈ H, ∃ c : Fin 3 → ℝ, A = ∑ i, c i • X i) ∧ IsAdapted g J P μ b' ∧
      (((X 0).1 (b' (Sum.inl 0)) = (2 : ℝ)⁻¹ • J (b' (Sum.inl 0)) ∧
        (X 0).1 (b' (Sum.inl 1)) = -(2 : ℝ)⁻¹ • J (b' (Sum.inl 1)) ∧
        (X 1).1 (b' (Sum.inl 0)) = (2 : ℝ)⁻¹ • b' (Sum.inl 1) ∧
        (X 1).1 (b' (Sum.inl 1)) = -(2 : ℝ)⁻¹ • b' (Sum.inl 0) ∧
        ∀ i, (X i).1 (b' (Sum.inl 2)) = 0) ∨
      IsRotation (fun i => b' (Sum.inl i)) fun i => (X i).1) := by
  have := Module.Finite.of_basis b
  have fH : Module.Finite ℝ H := finite_of_finrank_pos (by omega)
  let ρ : H →ₗ[ℝ] Module.End ℝ V := (symmetryAlgebra g J P).toSubmodule.subtype ∘ₗ
    H.toSubmodule.subtype
  let T : LinearMap.BilinForm ℝ H :=
    -((LinearMap.mul ℝ (Module.End ℝ V)).compl₁₂ ρ ρ).compr₂ (LinearMap.trace ℝ V)
  have hT : ∀ x y, T x y = -LinearMap.trace ℝ V (ρ x * ρ y) := fun x y => rfl
  have ρl : ∀ x y : H, ρ ⁅x, y⁆ = ρ x * ρ y - ρ y * ρ x := fun x y => rfl
  have hTs : ∀ x y, T x y = T y x := fun x y => by rw [hT, hT, LinearMap.trace_mul_comm]
  have hTp : ∀ x, x ≠ 0 → 0 < T x x := fun x hx => by
    have nn : ∀ v, 0 ≤ g v v := fun v => by
      by_cases hv : v = 0
      · rw [hv, map_zero]
      · exact (hpos v hv).le
    have e : T x x = ∑ s, g (ρ x (b s)) (ρ x (b s)) := by
      rw [hT, h.trace_eq, ← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun s _ => (x.1.2.skew _ _).symm
    rw [e]
    refine lt_of_le_of_ne (Finset.sum_nonneg fun s _ => nn _) fun h0 => hx ?_
    have h1 := (Finset.sum_eq_zero_iff_of_nonneg fun s _ => nn _).1 h0.symm
    refine Subtype.ext (Subtype.ext (b.ext fun s => ?_))
    by_contra hne
    exact (hpos _ hne).ne' (h1 s (Finset.mem_univ _))
  have hTi : ∀ x y z : H, T ⁅x, y⁆ z = -T y ⁅x, z⁆ := fun x y z => by
    rw [hT, hT, ρl, ρl, sub_mul, mul_sub, map_sub, map_sub, mul_assoc, mul_assoc,
      LinearMap.trace_mul_comm ℝ (ρ x), mul_assoc, ← mul_assoc (ρ y) (ρ x)]
    ring
  obtain ⟨Y, y01, y12, y20, y0, hY⟩ := exists_so3_triple hTs hTp hTi h3 fun x y hxy hli => by
    refine hdep x x.2 y y.2 (congrArg Subtype.val hxy) ?_
    have := hli.map' H.toSubmodule.subtype (Submodule.ker_subtype _)
    convert this using 1
    funext i; fin_cases i <;> rfl
  obtain ⟨b', hb', hf⟩ := h.exists_form_of_triple hμ0 hsymm hpos hJ hgJ hP hPJ hPg
    (X := fun i => (Y i).1.1) (fun i => (Y i).1.2) (fun v => LinearMap.congr_fun (congrArg ρ y01) v)
    (fun v => LinearMap.congr_fun (congrArg ρ y12) v)
    (fun v => LinearMap.congr_fun (congrArg ρ y20) v)
    fun h0 => y0 (Subtype.ext (Subtype.ext h0))
  refine ⟨fun i => (Y i).1, b', fun i => (Y i).2, fun A hA => ?_, hb', hf⟩
  obtain ⟨c, hc⟩ := hY ⟨A, hA⟩
  refine ⟨c, (congrArg Subtype.val hc).trans ?_⟩
  rw [AddSubmonoidClass.coe_finset_sum]
  rfl

include hsymm hJ hgJ hP hPJ hPg in
/-- **The isotropy algebras of dimension 4 in standard form.** The algebra is the sum of a central
element and an algebra of dimension 3. The latter is the standard `𝔰𝔲(2)`, because no symmetry
commutes with the standard `𝔰𝔬(3)`. -/
theorem IsAdapted.exists_standard_four (hμ0 : 0 < μ) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (H : LieSubalgebra ℝ (symmetryAlgebra g J P)) (hd : finrank ℝ H = 4)
    {B : LinearMap.BilinForm ℝ (symmetryAlgebra g J P)} (hB : ∀ x y, B x y = B y x)
    (hinv : ∀ x y z : symmetryAlgebra g J P, B ⁅x, y⁆ z = -B y ⁅x, z⁆) {c : symmetryAlgebra g J P}
    (hc : c ∈ H) (bc : B c c ≠ 0) (hcen : ∀ x ∈ H, ⁅c, x⁆ = 0)
    (hcomm : ∀ x ∈ H, ∀ y ∈ H, B c x = 0 → B c y = 0 → ⁅x, y⁆ = 0 →
      ¬ LinearIndependent ℝ ![x, y]) :
    ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧
      ∀ A ∈ H, IsStandard g J b' (finrank ℝ H) A.1 := by
  have := Module.Finite.of_basis b
  have fS : Module.Finite ℝ (symmetryAlgebra g J P) :=
    Module.Finite.of_injective (symmetryAlgebra g J P).toSubmodule.subtype Subtype.val_injective
  obtain ⟨K, hK, hK3, dec⟩ := exists_complement_of_center hB hinv H hd hc bc hcen
  have hK4 : ∀ x ∈ K, ∀ y ∈ K, ⁅x, y⁆ = 0 → ¬ LinearIndependent ℝ ![x, y] := fun x hx y hy =>
    hcomm x ((hK x).1 hx).1 y ((hK y).1 hy).1 ((hK x).1 hx).2 ((hK y).1 hy).2
  obtain ⟨X, b', hXK, hX, hb', hf⟩ := h.exists_triple hsymm hJ hgJ hP hPJ hPg hμ0 hpos K hK3 hK4
  have cX : ∀ i v, c.1 ((X i).1 v) = (X i).1 (c.1 v) := fun i v =>
    sub_eq_zero.1 (LinearMap.congr_fun (congrArg Subtype.val (hcen _ ((hK _).1 (hXK i)).1)) v)
  have ex : ∀ v, v = ∑ j, (g (b' (Sum.inl j)) v • b' (Sum.inl j) +
      g (J (b' (Sum.inl j))) v • J (b' (Sum.inl j))) := fun v => by
    conv_lhs => rw [← hb'.sum_eq v]
    rw [Fintype.sum_sum_type, ← Finset.sum_add_distrib]
    simp only [hb'.inr]
  have cs : ∀ i, g (b' (Sum.inl i)) (c.1 (b' (Sum.inl i))) = 0 := fun i => by
    have e1 := c.2.skew (b' (Sum.inl i)) (b' (Sum.inl i))
    rw [hsymm] at e1; linarith
  rcases hf with ⟨f1, f2, f3, f4, f5⟩ | hf
  · -- the unitary algebra
    have w0 : (X 0).1 (c.1 (b' (Sum.inl 2))) = (0 : ℝ) • J (c.1 (b' (Sum.inl 2))) := by
      rw [← cX, f5, map_zero, zero_smul]
    have o0 := weight_orth hJ hgJ (X 0).2 (by norm_num) f1 w0
    have o1 := weight_orth hJ hgJ (X 0).2 (by norm_num) f2 w0
    have c2 : ∃ γ : ℝ, c.1 (b' (Sum.inl 2)) = γ • J (b' (Sum.inl 2)) := by
      refine ⟨g (J (b' (Sum.inl 2))) (c.1 (b' (Sum.inl 2))), ?_⟩
      conv_lhs => rw [ex (c.1 (b' (Sum.inl 2)))]
      rw [Fin.sum_univ_three, o0.1, o0.2, o1.1, o1.2, cs]
      simp only [zero_smul, zero_add]
    obtain ⟨γ, hγ⟩ := c2
    refine ⟨b', hb', fun A hA => ⟨fun h => absurd h (by omega), fun h => absurd h (by omega),
      fun _ i hi => hb'.orth_of_eigen hgJ A.2 (γ := B c A * (B c c)⁻¹ * γ) ?_ hi⟩⟩
    obtain ⟨d, hd'⟩ := hX _ (dec A hA)
    have e := LinearMap.congr_fun (congrArg Subtype.val hd') (b' (Sum.inl 2))
    rw [Fin.sum_univ_three] at e
    change A.1 _ - (B c A * (B c c)⁻¹) • c.1 _ =
      d 0 • (X 0).1 _ + d 1 • (X 1).1 _ + d 2 • (X 2).1 _ at e
    rw [f5, f5, f5, hγ, smul_zero, smul_zero, smul_zero, add_zero, add_zero, sub_eq_zero,
      smul_smul] at e
    exact e
  · -- nothing commutes with `𝔰𝔬(3)`
    exfalso
    have r0 : ∀ i, (X i).1 (b' (Sum.inl i)) = 0 := hf.self
    have r1 : (X 0).1 (b' (Sum.inl 1)) = b' (Sum.inl 2) := hf.x01
    have r6 : (X 0).1 (b' (Sum.inl 2)) = -b' (Sum.inl 1) := hf.x02
    have r3 : (X 2).1 (b' (Sum.inl 0)) = b' (Sum.inl 1) := hf.x20
    have r4 : (X 1).1 (b' (Sum.inl 0)) = -b' (Sum.inl 2) := hf.x10
    have k0 : (X 0).1 (c.1 (b' (Sum.inl 0))) = 0 := by rw [← cX, r0, map_zero]
    have o1 : g (b' (Sum.inl 1)) (c.1 (b' (Sum.inl 0))) = 0 := by
      rw [← neg_eq_iff_eq_neg.2 r6, map_neg, LinearMap.neg_apply, (X 0).2.skew, k0, map_zero]
      simp
    have o1' : g (J (b' (Sum.inl 1))) (c.1 (b' (Sum.inl 0))) = 0 := by
      rw [← neg_eq_iff_eq_neg.2 r6, map_neg, map_neg, LinearMap.neg_apply, ← (X 0).2.complex,
        (X 0).2.skew, k0, map_zero]
      simp
    have o2 : g (b' (Sum.inl 2)) (c.1 (b' (Sum.inl 0))) = 0 := by
      rw [← r1, (X 0).2.skew, k0, map_zero, neg_zero]
    have o2' : g (J (b' (Sum.inl 2))) (c.1 (b' (Sum.inl 0))) = 0 := by
      rw [← r1, ← (X 0).2.complex, (X 0).2.skew, k0, map_zero, neg_zero]
    obtain ⟨γ, hγ⟩ : ∃ γ : ℝ, c.1 (b' (Sum.inl 0)) = γ • J (b' (Sum.inl 0)) := by
      refine ⟨g (J (b' (Sum.inl 0))) (c.1 (b' (Sum.inl 0))), ?_⟩
      conv_lhs => rw [ex (c.1 (b' (Sum.inl 0)))]
      rw [Fin.sum_univ_three, o1, o1', o2, o2', cs]
      simp only [zero_smul, zero_add, add_zero]
    have hγ1 : c.1 (b' (Sum.inl 1)) = γ • J (b' (Sum.inl 1)) := by
      rw [← r3, cX, hγ, map_smul, (X 2).2.complex]
    have hγ2 := hb'.diagonal_two hP hPJ hμ c.2 hγ hγ1
    have hγ2' : c.1 (b' (Sum.inl 2)) = γ • J (b' (Sum.inl 2)) := by
      rw [← neg_eq_iff_eq_neg.2 r4, map_neg, cX, hγ, map_smul, (X 1).2.complex, map_neg, smul_neg]
    have h0 : γ = 0 := by
      have k := congrArg (g (J (b' (Sum.inl 2)))) (hγ2.symm.trans hγ2')
      rw [map_smul, map_smul, ← hb'.inr, hb'.orthonormal, if_pos rfl, smul_eq_mul, smul_eq_mul]
        at k
      linarith
    rw [h0, zero_smul] at hγ hγ1
    exact bc (by rw [show c = 0 from Subtype.ext (hb'.symmetry_eq_zero hμ c.2 hγ hγ1), map_zero])

include hsymm hJ hgJ hP hPJ hPg in
/-- **The isotropy algebras in standard form.** An algebra of symmetries of dimension `d > 1` is
the standard algebra of dimension `d` in some adapted basis, or it is the standard `𝔰𝔲(2)`, which
kills the vector `e 2`. -/
theorem IsAdapted.exists_standard (hμ0 : 0 < μ) (hpos : ∀ x, x ≠ 0 → 0 < g x x)
    (H : LieSubalgebra ℝ (symmetryAlgebra g J P)) (h1 : 1 < finrank ℝ H) :
    ∃ b' : Basis (Fin 3 ⊕ Fin 3) ℝ V, IsAdapted g J P μ b' ∧
      ((finrank ℝ H = 2 ∨ finrank ℝ H = 3 ∨ finrank ℝ H = 4 ∨ finrank ℝ H = 8) ∧
        H.toSubmodule = standardIsotropy g J P b' (finrank ℝ H) ∨
      ∃ X : Fin 2 → symmetryAlgebra g J P, (∀ i, X i ∈ H) ∧
        (X 0).1 (b' (Sum.inl 0)) = J (b' (Sum.inl 0)) ∧
        (X 0).1 (b' (Sum.inl 1)) = -J (b' (Sum.inl 1)) ∧
        (X 1).1 (b' (Sum.inl 0)) = b' (Sum.inl 1) ∧
        (X 1).1 (b' (Sum.inl 1)) = -b' (Sum.inl 0) ∧ ∀ A ∈ H, A.1 (b' (Sum.inl 2)) = 0) := by
  have := Module.Finite.of_basis b
  obtain ⟨h8, B, hB, hinv, han, hH⟩ := h.subalgebra_symmetry hμ hsymm hJ hgJ hP hPJ hPg
  have fS : Module.Finite ℝ (symmetryAlgebra g J P) :=
    Module.Finite.of_injective (symmetryAlgebra g J P).toSubmodule.subtype Subtype.val_injective
  have le8 : finrank ℝ H ≤ 8 := (Submodule.finrank_le H.toSubmodule).trans h8
  -- an algebra in the standard one is equal to it
  have eq : ∀ {b' : Basis (Fin 3 ⊕ Fin 3) ℝ V}, IsAdapted g J P μ b' →
      (finrank ℝ H = 2 ∨ finrank ℝ H = 3 ∨ finrank ℝ H = 4) →
      (∀ A ∈ H, IsStandard g J b' (finrank ℝ H) A.1) →
      H.toSubmodule = standardIsotropy g J P b' (finrank ℝ H) := fun hb' hd hs =>
    Submodule.eq_of_le_of_finrank_le (fun A hA => hs A hA)
      (hb'.finrank_standard_le hμ hsymm hgJ hd)
  by_cases h8' : finrank ℝ H = 8
  · refine ⟨b, h, Or.inl ⟨Or.inr (Or.inr (Or.inr h8')), ?_⟩⟩
    have e1 : H.toSubmodule = ⊤ := Submodule.eq_top_of_finrank_eq
      (le_antisymm (Submodule.finrank_le _) (h8.trans h8'.ge))
    rw [e1, h8']
    exact (eq_top_iff.2 fun A _ => ⟨fun h => absurd h (by decide), fun h => absurd h (by decide),
      fun h => absurd h (by decide)⟩).symm
  obtain ⟨hle, hH2, hH3, hH4⟩ := hH H (by omega)
  have hd : finrank ℝ H = 2 ∨ finrank ℝ H = 3 ∨ finrank ℝ H = 4 := by omega
  rcases hd with hd | hd | hd
  · -- two commuting elements
    let e := finBasisOfFinrankEq ℝ H hd
    obtain ⟨b', hb', α, β, hα, hβ, -, -⟩ := h.exists_diagonal hμ0 hsymm hJ hgJ hP hPJ hPg hpos
      (e 0).1.2 (e 1).1.2 fun v => by
        have := hH2 hd.le (e 0).1 (e 0).2 (e 1).1 (e 1).2
        exact sub_eq_zero.1 (LinearMap.congr_fun (congrArg Subtype.val this) v)
    refine ⟨b', hb', Or.inl ⟨Or.inl hd, eq hb' (Or.inl hd) fun A hA => ?_⟩⟩
    have hA' : ∀ j, A.1 (b' (Sum.inl j)) = (e.repr ⟨A, hA⟩ 0 * α j + e.repr ⟨A, hA⟩ 1 * β j) •
        J (b' (Sum.inl j)) := fun j => by
      have k := e.sum_repr ⟨A, hA⟩
      rw [Fin.sum_univ_two] at k
      have k2 := LinearMap.congr_fun (congrArg (fun x : H => x.1.1) k) (b' (Sum.inl j))
      rw [← show _ = A.1 (b' (Sum.inl j)) from k2]
      change e.repr ⟨A, hA⟩ 0 • (e 0).1.1 _ + e.repr ⟨A, hA⟩ 1 • (e 1).1.1 _ = _
      rw [hα, hβ]; module
    exact ⟨fun _ i j hij => hb'.orth_of_eigen hgJ A.2 (hA' j) hij,
      fun h => absurd h (by omega), fun h => absurd h (by omega)⟩
  · obtain ⟨X, b', hXH, hX, hb', hf | hf⟩ := h.exists_triple hsymm hJ hgJ hP hPJ hPg hμ0 hpos H
      hd (hH3 hd)
    · obtain ⟨f1, f2, f3, f4, f5⟩ := hf
      refine ⟨b', hb', Or.inr ⟨![(2 : ℝ) • X 0, (2 : ℝ) • X 1], fun i => ?_, ?_, ?_, ?_, ?_,
        fun A hA => ?_⟩⟩
      · fin_cases i
        exacts [H.smul_mem _ (hXH 0), H.smul_mem _ (hXH 1)]
      · change (2 : ℝ) • (X 0).1 _ = _; rw [f1]; module
      · change (2 : ℝ) • (X 0).1 _ = _; rw [f2]; module
      · change (2 : ℝ) • (X 1).1 _ = _; rw [f3]; module
      · change (2 : ℝ) • (X 1).1 _ = _; rw [f4]; module
      · obtain ⟨c, rfl⟩ := hX A hA
        rw [Fin.sum_univ_three]
        change c 0 • (X 0).1 _ + c 1 • (X 1).1 _ + c 2 • (X 2).1 _ = 0
        rw [f5, f5, f5]; simp
    · refine ⟨b', hb', Or.inl ⟨Or.inr (Or.inl hd), eq hb' (Or.inr (Or.inl hd)) fun A hA =>
        ⟨fun h => absurd h (by omega), fun _ k l => ?_, fun h => absurd h (by omega)⟩⟩⟩
      obtain ⟨c, rfl⟩ := hX A hA
      have oJ : ∀ i j, g (b' (Sum.inl i)) (J (b' (Sum.inl j))) = 0 := fun i j => by
        rw [← hb'.inr, hb'.orthonormal]; simp
      have hr : ∀ i, g ((X i).1 (b' (Sum.inl k))) (J (b' (Sum.inl l))) = 0 := fun i => by
        have r0 := hf.self
        have r1 := hf.x01
        have r2 := hf.x12
        have r3 := hf.x20
        have r4 := hf.x10
        have r5 := hf.x21
        have r6 := hf.x02
        have s0 := r0 0
        have s1 := r0 1
        have s2 := r0 2
        beta_reduce at r1 r2 r3 r4 r5 r6 s0 s1 s2
        fin_cases i <;> fin_cases k <;>
          simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, s0, s1, s2, r1, r2, r3, r4, r5, r6,
            map_neg, map_zero, LinearMap.neg_apply, LinearMap.zero_apply, oJ, neg_zero]
      rw [Fin.sum_univ_three]
      change g (c 0 • (X 0).1 _ + c 1 • (X 1).1 _ + c 2 • (X 2).1 _) _ = 0
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, hr, smul_zero,
        add_zero]
  · obtain ⟨c, hc, c0, hcen, hcomm⟩ := hH4 hd
    obtain ⟨b', hb', hs⟩ := h.exists_standard_four hμ hsymm hJ hgJ hP hPJ hPg hμ0 hpos H hd hB hinv
      hc (fun h => c0 (han c h)) hcen hcomm
    exact ⟨b', hb', Or.inl ⟨Or.inr (Or.inr (Or.inl hd)), eq hb' (Or.inr (Or.inr hd)) hs⟩⟩

end real

end MathlibExt.ThreeSymmetric
