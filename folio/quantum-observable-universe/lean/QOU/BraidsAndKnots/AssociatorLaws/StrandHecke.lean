import QOU.BraidsAndKnots.AssociatorLaws.StrandCongruence
import HeckeTemperleyLieb.CoxeterCasimir

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Hecke objects of a deformed category, and the comparison of their braids

Bean `qou-kzjb`. Let `C` be a `K`-linear symmetric category with infinitesimal braiding `t`, and `X`
an object on which `t_{X,X} = λ β + μ`, where `β` is the symmetry of `X ⊗ X`. For the vector
representation of `gl_d` the invariant tensor acts by the flip, so `λ = 1`, `μ = 0`; for `sl_d`,
`λ = 1`, `μ = −1/d`.

* `flip_exp_hecke`: with `e(x) = E(x)`, `q = e(hλ)` and `s = e(−hμ)`, the element
  `g = s β E(h t)` satisfies `g² = (q − e(−hλ)) g + 1`.
* `deformedCross_hecke`: a Hecke relation for the deformed braiding of `X ⊗ X` holds for every
  crossing of `X^{⊗(n+1)}`.
* `exists_conj_cross`: **the comparison**. Let `ρ` be a representation of `End (X^{⊗(n+1)})`
  by a `K`-algebra `A`, and `J₁, …, J_n ∈ A` elements with the braid relations and the same Hecke
  relation, congruent to the permutations `ρ(σ_i)` modulo `h`. Then the crossings of the deformed
  category and the `J_i` are conjugate by a unit `U ≡ 1` modulo `h`.
* `exists_conj_cross_cross`: any two formal associators give conjugate braids on `X^{⊗(n+1)}`, inside
  `C` itself.

The proof is the rigidity theorem of `HeckeTemperleyLieb/CoxeterCasimir.lean`, so `U` is explicit:
`(n + 1)!⁻¹ Σ_w σ_w J_{w⁻¹}`.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `K`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2–3
-- Ref: [kohno1987] Ann. Inst. Fourier 37 (1987) 139–160
-/

universe v u w

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.BraidsAndKnots.RationalAssociator
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction QOU.Hecke.CoxeterCasimir

/-! ## 1. The exponential of a flip -/

section Flip

variable {K R : Type*} [CommRing K] [Algebra ℚ K] [Ring R] [Algebra K R]

/-- `(x, y) ↦ x (1 + P)/2 + y (1 − P)/2`, a ring homomorphism for an involution `P`. -/
def flipHom {P : R} (hP : P * P = 1) : K × K →+* R where
  toFun p := algebraMap ℚ K (1 / 2) • ((p.1 + p.2) • (1 : R) + (p.1 - p.2) • P)
  map_one' := by
    have h : algebraMap ℚ K (1 / 2) * (1 + 1) = 1 := by
      rw [← map_one (algebraMap ℚ K), ← map_add, ← map_mul]; norm_num
    simp only [Prod.fst_one, Prod.snd_one, sub_self, zero_smul, add_zero, smul_smul, h, one_smul]
  map_mul' p p' := by
    have h : algebraMap ℚ K (1 / 2) * algebraMap ℚ K (1 / 2) * 2 = algebraMap ℚ K (1 / 2) := by
      rw [← map_ofNat (algebraMap ℚ K) 2, ← map_mul, ← map_mul]; norm_num
    rw [smul_mul_smul_comm]
    simp only [mul_add, add_mul, smul_mul_smul_comm, hP, mul_one, one_mul, Prod.fst_mul,
      Prod.snd_mul]
    generalize algebraMap ℚ K (1 / 2) = H at h
    have h' : ∀ x : R, H • x = (H * H * 2) • x := fun x => by rw [h]
    rw [h' (_ + _)]
    module
  map_zero' := by simp
  map_add' p p' := by simp only [Prod.fst_add, Prod.snd_add]; module

theorem flipHom_apply {P : R} (hP : P * P = 1) (p : K × K) : flipHom hP p =
    algebraMap ℚ K (1 / 2) • ((p.1 + p.2) • (1 : R) + (p.1 - p.2) • P) := rfl

theorem flipHom_add_sub {P : R} (hP : P * P = 1) (x y : K) :
    flipHom hP (y + x, y - x) = x • P + y • (1 : R) := by
  have h : algebraMap ℚ K (1 / 2) * 2 = 1 := by
    rw [← map_ofNat (algebraMap ℚ K) 2, ← map_mul, ← map_one (algebraMap ℚ K)]; norm_num
  rw [flipHom_apply, show y + x + (y - x) = 2 * y by ring, show y + x - (y - x) = 2 * x by ring,
    smul_add, smul_smul, smul_smul, ← mul_assoc, ← mul_assoc, h, one_mul, one_mul, add_comm]

/-- **The Hecke relation of `P E(T P + m)`** for an involution `P`. Here `e(x) = E(x)` is
multiplicative on `T, m`, which holds for a formal associator (`formal_add`). -/
theorem flip_exp_hecke [Algebra ℚ R] {P : R} (hP : P * P = 1) {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
    (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) {S : AddSubgroup K}
    (hS : WordsVanish N S) {T m : K} (hT : T ∈ S) (hm : m ∈ S) :
    let g := eval (-m) 0 E • (P * eval (T • P + m • (1 : R)) 0 E)
    g * g = (eval T 0 E - eval (-T) 0 E) • g + 1 := by
  intro g
  have mul : ∀ {x y : K}, x ∈ S → y ∈ S → eval (x + y) 0 E = eval x 0 E * eval y 0 E :=
    fun hx hy => formal_add hΦ hS hx hy (Commute.all _ _)
  have e0 : eval (0 : K) 0 E = 1 := by rw [eval_zero_zero, hE, map_one]
  have h1 : eval (-m) 0 E * eval m 0 E = 1 := by rw [← mul (neg_mem hm) hm, neg_add_cancel, e0]
  have h2 : eval T 0 E * eval (-T) 0 E = 1 := by rw [← mul hT (neg_mem hT), add_neg_cancel, e0]
  have hPφ : P = flipHom (K := K) hP (1, -1) := by
    have := flipHom_add_sub (K := K) hP 1 0
    simpa using this.symm
  have hc : ∀ x : K, x • (1 : R) = flipHom hP (x, x) := fun x => by
    have := flipHom_add_sub hP 0 x
    simpa using this.symm
  have hs : ∀ (x : K) (r : R), x • r = flipHom hP (x, x) * r := fun x r => by
    rw [← hc, smul_mul_assoc, one_mul]
  have hev : eval (T • P + m • (1 : R)) 0 E =
      flipHom hP (eval (m + T) 0 E, eval (m - T) 0 E) := by
    rw [← flipHom_add_sub hP]
    have h := map_eval (flipHom (K := K) hP).toRatAlgHom ((m + T, m - T) : K × K) 0 E
    have h1 := map_eval (RingHom.fst K K).toRatAlgHom ((m + T, m - T) : K × K) 0 E
    have h2 := map_eval (RingHom.snd K K).toRatAlgHom ((m + T, m - T) : K × K) 0 E
    rw [map_zero] at h h1 h2
    exact h.symm.trans (congrArg _ (Prod.ext h1 h2))
  have hg : g = flipHom hP (eval T 0 E, -eval (-T) 0 E) := by
    simp only [g]
    have hP' : ∀ p : K × K, P * flipHom hP p = flipHom hP ((1, -1) * p) := fun p => by
      rw [map_mul]; exact congrArg (· * _) hPφ
    rw [hev, hs, hP', ← map_mul, sub_eq_add_neg, mul hm hT, mul hm (neg_mem hT)]
    congr 1
    ext
    · simp only [Prod.fst_mul]; linear_combination eval T 0 E * h1
    · simp only [Prod.snd_mul]; linear_combination -eval (-T) 0 E * h1
  rw [hg, hs, ← map_one (flipHom (K := K) hP), ← map_mul, ← map_mul, ← map_add]
  congr 1
  ext
  · simp only [Prod.fst_mul, Prod.fst_add, Prod.fst_one]; linear_combination h2
  · simp only [Prod.snd_mul, Prod.snd_add, Prod.snd_one]; linear_combination h2

end Flip

/-! ## 2. The Hecke relation for every crossing -/

section Category

variable {K : Type w} [CommRing K] {C : Type u} [Category.{v} C] [Preadditive C] [Linear K C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C] [SymmetricCategory C]
  {Ψ : CatAssociator C} {I : InfBraiding C}

/-- **A Hecke relation for the braiding of `X ⊗ X` holds for every crossing.** -/
theorem deformedCross_hecke (F : AdmFamily Ψ I) {X : C} {s z : K}
    (h : (s • (AdmFamily.braid F X X).hom) ≫ (s • (AdmFamily.braid F X X).hom) =
      z • (s • (AdmFamily.braid F X X).hom) + 𝟙 _) :
    ∀ (n : ℕ) (i : Fin n), (s • (deformedCross F X n i).hom) ≫ (s • (deformedCross F X n i).hom) =
      z • (s • (deformedCross F X n i).hom) + 𝟙 _
  | 0, i => i.elim0
  | n + 1, i => by
    rcases Fin.eq_zero_or_eq_succ i with rfl | ⟨i, rfl⟩
    · set a := F.assoc X X (strandPow X n)
      have e : s • (deformedCross F X (n + 1) 0).hom =
          a.inv ≫ ((s • (AdmFamily.braid F X X).hom) ▷ strandPow X n) ≫ a.hom := by
        rw [deformedCross_zero, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
          Linear.comp_smul]
      rw [e]
      calc _ = a.inv ≫ (((s • (AdmFamily.braid F X X).hom) ≫ (s • (AdmFamily.braid F X X).hom)) ▷
            strandPow X n) ≫ a.hom := by simp
        _ = _ := by
          rw [h, MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight,
            Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]
          simp
          rfl
    · have e : s • (deformedCross F X (n + 1) i.succ).hom =
          X ◁ (s • (deformedCross F X n i).hom) := by
        rw [deformedCross_succ, MonoidalLinear.whiskerLeft_smul]
      rw [e, ← MonoidalCategory.whiskerLeft_comp, deformedCross_hecke F h n i,
        MonoidalPreadditive.whiskerLeft_add, MonoidalLinear.whiskerLeft_smul,
        MonoidalCategory.whiskerLeft_id]
      rfl

omit [MonoidalLinear K C] in
/-- The scaled crossings satisfy the braid relations. -/
theorem isBraidFamily_deformedCross (F : AdmFamily Ψ I) (X : C) (s : K) (n : ℕ) :
    IsBraidFamily (A := End (strandPow X (n + 1))) (CoxeterMatrix.A n)
      fun i => End.of (s • (deformedCross F X n i).hom) := by
  refine isBraidFamily_typeA (fun i j h => End.ext ?_) (fun i j h => End.ext ?_)
  · have := deformedCross_comm F X n i j h
    change (s • _) ≫ (s • _) = (s • _) ≫ (s • _)
    simp only [Linear.smul_comp, Linear.comp_smul]
    rw [this]
  · have := deformedCross_braid F X n i j h
    change (s • _) ≫ (s • _) ≫ (s • _) = (s • _) ≫ (s • _) ≫ (s • _)
    simp only [Linear.smul_comp, Linear.comp_smul]
    rw [this]

/-! ## 3. The comparison -/

variable [Algebra ℚ K] {A : Type*} [Ring A] [Algebra K A]

omit [Algebra ℚ K] in
/-- The multiples of a nilpotent scalar in an algebra. -/
def multiples (A : Type*) [Ring A] [Algebra K A] (h : K) : Ideal A where
  carrier := {x | ∃ y : A, x = h • y}
  add_mem' := by rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩; exact ⟨a + b, (smul_add _ _ _).symm⟩
  zero_mem' := ⟨0, (smul_zero _).symm⟩
  smul_mem' := by rintro c _ ⟨a, rfl⟩; exact ⟨c * a, mul_smul_comm _ _ _⟩

instance (h : K) : (multiples A h).IsTwoSided where
  mul_mem_of_left b := by rintro ⟨y, rfl⟩; exact ⟨y * b, smul_mul_assoc _ _ _⟩

omit [Algebra ℚ K] in
theorem isUnit_one_add_of_mem_multiples {h : K} (hh : IsNilpotent h) {x : A}
    (hx : x ∈ multiples A h) : IsUnit (1 + x) := by
  obtain ⟨y, rfl⟩ := hx
  obtain ⟨n, hn⟩ := hh
  exact IsNilpotent.isUnit_one_add ⟨n, by rw [smul_pow, hn, zero_smul]⟩

omit [Algebra ℚ K] in
theorem smul_sub_mem_multiples {h s : K} (hs : s - 1 ∈ multiples K h) {x y : A}
    (hxy : x - y ∈ multiples A h) : s • x - y ∈ multiples A h := by
  obtain ⟨r, hr⟩ := hs
  have e : s • x - y = h • (r • x) + (x - y) := by
    rw [smul_smul, ← smul_eq_mul, ← hr, sub_smul, one_smul]; abel
  rw [e]
  exact add_mem ⟨_, rfl⟩ hxy

theorem isUnit_factorial (n : ℕ) : IsUnit (n.factorial : K) := by
  have := (IsUnit.mk0 (n.factorial : ℚ) (by exact_mod_cast n.factorial_ne_zero)).map
    (algebraMap ℚ K)
  rwa [map_natCast] at this

/-- **The comparison of the braids of a deformed category with a second Hecke family.** -/
theorem exists_conj_cross (F : AdmFamily Ψ I) {h : K} (hh : IsNilpotent h)
    (hα : ∀ X Y Z : C, (F.assoc X Y Z).hom - (α_ X Y Z).hom ∈ (NilIdeal.ofNilpotent C h hh).J _ _)
    (hβ : ∀ X Y : C, (AdmFamily.braid F X Y).hom - (β_ X Y).hom ∈
      (NilIdeal.ofNilpotent C h hh).J _ _)
    {X : C} {s z : K} (hs : s - 1 ∈ multiples K h)
    (hecke : (s • (AdmFamily.braid F X X).hom) ≫ (s • (AdmFamily.braid F X X).hom) =
      z • (s • (AdmFamily.braid F X X).hom) + 𝟙 _)
    {n : ℕ} (ρ : End (strandPow X (n + 1)) →ₐ[K] A) {J : Fin n → A}
    (hJ : IsBraidFamily (CoxeterMatrix.A n) J) (hJz : ∀ i, J i * J i = z • J i + 1)
    (hJ1 : ∀ i, J i - ρ (End.of (cross X n i).hom) ∈ multiples A h) :
    ∃ U : Aˣ, (U : A) - 1 ∈ multiples A h ∧
      ∀ i, (s • ρ (End.of (deformedCross F X n i).hom)) * U = U * J i := by
  have hρ : ∀ x : End (strandPow X (n + 1)), x.asHom ∈ (NilIdeal.ofNilpotent C h hh).J _ _ →
      ρ x ∈ multiples A h := by
    rintro ⟨_⟩ ⟨y, rfl⟩; exact ⟨ρ (End.of y), map_smul ρ h (End.of y)⟩
  have ec : ∀ i, s • ρ (End.of (deformedCross F X n i).hom) =
      ρ (End.of (s • (deformedCross F X n i).hom)) := fun i => (map_smul ρ s _).symm
  have h0 : ∀ i, s • ρ (End.of (deformedCross F X n i).hom) - ρ (End.of (cross X n i).hom) ∈ multiples A h :=
    fun i => smul_sub_mem_multiples hs (by
      rw [← map_sub]; exact hρ _ (cross_sub_mem F _ hα hβ X n i))
  have hsym : ∀ i, ρ (End.of (cross X n i).hom) * ρ (End.of (cross X n i).hom) = 1 := fun i => by
    rw [← map_mul, ← map_one ρ]
    exact congrArg ρ (End.ext (cross_sq_of_symmetric (SymmetricCategory.symmetry X X) n i))
  refine exists_conj_of_congr_typeA (z := z) ?_ hJ ?_ hJz (multiples A h)
    (fun x hx => isUnit_one_add_of_mem_multiples hh hx) (fun i => ?_) (fun i => ?_)
    (isUnit_factorial (n + 1))
  · simp only [ec]
    exact (isBraidFamily_deformedCross F X s n).map (ρ : _ →* A)
  · intro i
    rw [ec, ← map_mul, ← map_smul, ← map_one ρ, ← map_add]
    exact congrArg ρ (End.ext (deformedCross_hecke F hecke n i))
  · have := sub_mem (h0 i) (hJ1 i)
    rwa [sub_sub_sub_cancel_right] at this
  · rw [← hsym i]
    have e : ∀ a b : A, a * a - b * b = a * (a - b) + (a - b) * b := fun a b => by noncomm_ring
    rw [e]
    exact add_mem ((multiples A h).mul_mem_left _ (h0 i)) ((multiples A h).mul_mem_right _ (h0 i))

end Category

/-! ## 4. Formal associators -/

section Formal

variable {K : Type w} [CommRing K] [Algebra ℚ K] {C : Type u} [Category.{v} C] [Preadditive C]
  [Linear K C] [Linear ℚ C] [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear K C]
  [SymmetricCategory C] {N : ℕ} {E Φ : FreeAlgebra ℚ (Fin 2)}
  (hE : FreeAlgebra.algebraMapInv E = 1) (hΦ : AssocU4 N E Φ) (I : InfBraiding C) {h : K}
  (hN : h ^ N = 0)

omit [Algebra ℚ K] in
theorem multiples_wordsVanish [Algebra ℚ K] (hN : h ^ N = 0) :
    WordsVanish N (multiples K h).toAddSubgroup := by
  intro l hl hm
  have p : ∀ l : List K, (∀ a ∈ l, a ∈ multiples K h) → ∃ y, l.prod = h ^ l.length * y := by
    intro l
    induction l with
    | nil => intro _; exact ⟨1, by simp⟩
    | cons a l ih =>
      intro H
      obtain ⟨y, rfl⟩ := H a (by simp)
      obtain ⟨y', e⟩ := ih fun b hb => H b (by simp [hb])
      exact ⟨y * y', by rw [List.prod_cons, e, List.length_cons, smul_eq_mul]; ring⟩
  obtain ⟨y, e⟩ := p l hm
  rw [e, hl, hN, zero_mul]

theorem eval_sub_one_mem (hE : FreeAlgebra.algebraMapInv E = 1) {x : K}
    (hx : x ∈ multiples K h) : eval x 0 E - 1 ∈ multiples K h := by
  have key : ∀ p : FreeAlgebra ℚ (Fin 2), eval x 0 p - eval (0 : K) 0 p ∈ multiples K h := by
    intro p
    induction p using FreeAlgebra.induction with
    | grade0 r => rw [AlgHom.commutes, AlgHom.commutes, sub_self]; exact zero_mem _
    | grade1 i => fin_cases i <;> simp [eval, hx]
    | mul p q hp hq =>
      rw [map_mul, map_mul, show ∀ a b c d : K, a * b - c * d = b * (a - c) + c * (b - d) from
        fun a b c d => by ring]
      exact add_mem (Ideal.mul_mem_left _ _ hp) (Ideal.mul_mem_left _ _ hq)
    | add p q hp hq => rw [map_add, map_add, add_sub_add_comm]; exact add_mem hp hq
  have := key E
  rwa [eval_zero_zero, hE, map_one] at this

/-- **The Drinfeld deformation** of `C` in the direction `h t`, with the half-twist `E(h t)`. -/
def drinfeld := (AdmFamily.formalScale hE hΦ I h hN).rev

omit [Algebra ℚ K] in
theorem drinfeld_assoc_sub_mem (X Y Z : C) :
    ((drinfeld hE hΦ I hN).assoc X Y Z).hom - (α_ X Y Z).hom ∈
      (NilIdeal.ofNilpotent C h ⟨N, hN⟩).J _ _ :=
  formal_assoc_sub_mem hE hΦ (I.scale h) _ (NilIdeal.ofNilpotent_words hN)
    (I.scale_mem h ⟨N, hN⟩) X Y Z

omit [Algebra ℚ K] in
/-- The braiding of the Drinfeld deformation is `E(h t)` followed by the symmetry. -/
theorem drinfeld_braid (X Y : C) : ((drinfeld hE hΦ I hN).braid X Y).hom =
    (eval (h • I.t X Y) 0 E).asHom ≫ (β_ X Y).hom := by
  change (eval (- -(h • I.t X Y)) 0 E).asHom ≫ _ = _
  rw [neg_neg]

omit [Algebra ℚ K] in
theorem drinfeld_braid_sub_mem (X Y : C) :
    ((drinfeld hE hΦ I hN).braid X Y).hom - (β_ X Y).hom ∈
      (NilIdeal.ofNilpotent C h ⟨N, hN⟩).J _ _ := by
  have ht : (h • I.t X Y).asHom ∈ (NilIdeal.ofNilpotent C h ⟨N, hN⟩).J (X ⊗ Y) (X ⊗ Y) :=
    ⟨(I.t X Y).asHom, rfl⟩
  have h' := eval_sub_mem (NilIdeal.ofNilpotent C h ⟨N, hN⟩) ht (zero_mem _) E
  rw [eval_zero_zero, hE, map_one] at h'
  have := NilIdeal.comp_congr _ h' (NilIdeal.self_congr _ (β_ X Y).hom)
  rw [show End.homEquiv.toFun (1 : End (X ⊗ Y)) = 𝟙 _ from rfl, Category.id_comp] at this
  rw [drinfeld_braid]
  exact this

/-- **The braiding of a Hecke object satisfies the Hecke relation**, with `q = E(hλ)`, after
rescaling by `E(−hμ)`. -/
theorem drinfeld_hecke {X : C} {l m : K}
    (ht : (I.t X X).asHom = l • (β_ X X).hom + m • 𝟙 _) :
    (eval (-(h * m)) 0 E • ((drinfeld hE hΦ I hN).braid X X).hom) ≫
        (eval (-(h * m)) 0 E • ((drinfeld hE hΦ I hN).braid X X).hom) =
      (eval (h * l) 0 E - eval (-(h * l)) 0 E) •
        (eval (-(h * m)) 0 E • ((drinfeld hE hΦ I hN).braid X X).hom) + 𝟙 _ := by
  have hP : End.of (β_ X X).hom * End.of (β_ X X).hom = 1 :=
    End.ext (SymmetricCategory.symmetry X X)
  have := flip_exp_hecke hP hE hΦ (multiples_wordsVanish hN) (T := h * l) (m := h * m)
    ⟨l, rfl⟩ ⟨m, rfl⟩
  have e : h • I.t X X =
      (h * l) • End.of (β_ X X).hom + (h * m) • (1 : End (X ⊗ X)) := by
    rw [mul_smul, mul_smul, ← smul_add]
    exact congrArg (h • ·) (End.ext ht)
  rw [drinfeld_braid, e]
  exact congrArg End.asHom this

variable {A : Type*} [Ring A] [Algebra K A]

/-- **The braids of the Drinfeld category against a second Hecke family.** The object `X` has
`t_{X,X} = λ β + μ`. The elements `J_i` satisfy the braid relations and the Hecke relation at
`q = E(hλ)` and agree with the permutations modulo `h`. Then the braids of `X^{⊗(n+1)}`, rescaled by
`E(−hμ)` for every crossing, are conjugate to the `J_i` by a unit congruent to `1` modulo `h`. -/
theorem exists_conj_drinfeld {X : C} {l m : K}
    (ht : (I.t X X).asHom = l • (β_ X X).hom + m • 𝟙 _) {n : ℕ}
    (ρ : End (strandPow X (n + 1)) →ₐ[K] A) {J : Fin n → A}
    (hJ : IsBraidFamily (CoxeterMatrix.A n) J)
    (hJz : ∀ i, J i * J i = (eval (h * l) 0 E - eval (-(h * l)) 0 E) • J i + 1)
    (hJ1 : ∀ i, J i - ρ (End.of (cross X n i).hom) ∈ multiples A h) :
    ∃ U : Aˣ, (U : A) - 1 ∈ multiples A h ∧ ∀ i,
      (eval (-(h * m)) 0 E • ρ (End.of (deformedCross (drinfeld hE hΦ I hN) X n i).hom)) * U = U * J i :=
  exists_conj_cross _ ⟨N, hN⟩ (drinfeld_assoc_sub_mem hE hΦ I hN)
    (drinfeld_braid_sub_mem hE hΦ I hN) (eval_sub_one_mem hE ⟨-m, by rw [smul_eq_mul, mul_neg]⟩)
    (drinfeld_hecke hE hΦ I hN ht) ρ hJ hJz hJ1

/-- **The braids do not depend on the associator** on a Hecke object: two associators with the same
exponential give conjugate braids on every strand power, by an automorphism of `C` congruent to the
identity modulo `h`. -/
theorem exists_conj_drinfeld_drinfeld {Φ' : FreeAlgebra ℚ (Fin 2)} (hΦ' : AssocU4 N E Φ') {X : C}
    {l m : K} (ht : (I.t X X).asHom = l • (β_ X X).hom + m • 𝟙 _) (n : ℕ) :
    ∃ U : Aut (strandPow X (n + 1)),
      U.asIso.hom - 𝟙 _ ∈ (NilIdeal.ofNilpotent C h ⟨N, hN⟩).J _ _ ∧ ∀ i,
        U.asIso.hom ≫ (deformedCross (drinfeld hE hΦ I hN) X n i).hom =
          (deformedCross (drinfeld hE hΦ' I hN) X n i).hom ≫ U.asIso.hom := by
  set s := eval (-(h * m)) 0 E
  have hs1 : s - 1 ∈ multiples K h := eval_sub_one_mem hE ⟨-m, by rw [smul_eq_mul, mul_neg]⟩
  have hsu : IsUnit s := by
    have := isUnit_one_add_of_mem_multiples ⟨N, hN⟩ hs1
    rwa [add_sub_cancel] at this
  obtain ⟨U, hU, hU'⟩ := exists_conj_drinfeld hE hΦ I hN ht (n := n)
    (AlgHom.id K (End (strandPow X (n + 1))))
    (J := fun i => End.of (s • (deformedCross (drinfeld hE hΦ' I hN) X n i).hom))
    (isBraidFamily_deformedCross _ X s n)
    (fun i => End.ext (deformedCross_hecke _ (drinfeld_hecke hE hΦ' I hN ht) n i))
    (fun i => smul_sub_mem_multiples hs1
      (x := End.of (deformedCross (drinfeld hE hΦ' I hN) X n i).hom) (y := End.of (cross X n i).hom)
      (let ⟨y, hy⟩ := cross_sub_mem _ _ (drinfeld_assoc_sub_mem hE hΦ' I hN)
        (drinfeld_braid_sub_mem hE hΦ' I hN) X n i
      ⟨End.of y, End.ext hy⟩))
  refine ⟨Aut.of ⟨U.1.asHom, U.2.asHom, congrArg End.asHom U.inv_mul, congrArg End.asHom U.mul_inv⟩,
    ⟨hU.choose.asHom, congrArg End.asHom hU.choose_spec⟩, fun i => ?_⟩
  have e := hU' i
  rw [AlgHom.id_apply, smul_mul_assoc] at e
  replace e := e.trans (mul_smul_comm s (U : End (strandPow X (n + 1)))
    (End.of (deformedCross (drinfeld hE hΦ' I hN) X n i).hom))
  exact congrArg End.asHom (hsu.smul_left_cancel.1 e)

end Formal

end QOU.KZ.AssociatorLaws
