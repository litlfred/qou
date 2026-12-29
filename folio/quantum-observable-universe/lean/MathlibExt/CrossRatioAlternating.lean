import MathlibExt.PlaneConfiguration
import Mathlib.GroupTheory.Perm.Sign

/-!
# The class of the cross-ratio is alternating up to torsion

Let `R` be a commutative ring with general position in the plane, and let `k` be a `ℚ`-algebra. In
`k ⊗ P(R)`, with `P(R)` the pre-Bloch group, the class of the cross-ratio of four vectors changes sign under a
transposition of two of the vectors.

* `CrossRatioAlternating.class_swap₀₁`, `class_swap₁₂`, `class_swap₂₃`: the adjacent transpositions.
* `CrossRatioAlternating.class_perm`: a permutation acts by its sign.

The proof uses only the five-term relation and the invariance of the cross-ratio under the four double
transpositions.
-/

open TensorProduct MathlibExt.PlaneConfiguration MathlibExt.BlochSuslinAndGoncharovB3

namespace CrossRatioAlternating

variable {R : Type*} [CommRing R]

theorem isBasis_symm {u v : Fin 2 → R} (h : IsBasis u v) : IsBasis v u := by
  have : area v u = -area u v := by simp only [area]; ring
  rw [IsBasis, this]
  exact h.neg

theorem areaUnit_symm {u v : Fin 2 → R} (h : IsBasis u v) : areaUnit (isBasis_symm h) = -areaUnit h :=
  Units.ext (by
    rw [Units.val_neg, coe_areaUnit, coe_areaUnit]
    simp only [area]; ring)

noncomputable section

section Klein

variable {a b c d : Fin 2 → R} (hab : IsBasis a b) (hac : IsBasis a c) (had : IsBasis a d) (hbc : IsBasis b c)
  (hbd : IsBasis b d) (hcd : IsBasis c d)

include hab hac had hbc hbd hcd in
theorem crossClass_klein₁ : crossClass [b, a, d, c] = crossClass [a, b, c, d] := by
  rw [crossClass_apply hab hac had hbc hbd hcd,
    crossClass_apply (isBasis_symm hab) hbd hbc had hac (isBasis_symm hcd)]
  refine congrArg preBlochClass (AdmissibleUnit.ext_u ?_)
  change _ / _ = _ / _
  rw [mul_comm (areaUnit hbc), mul_comm (areaUnit hbd)]

include hab hac had hbc hbd hcd in
theorem crossClass_klein₂ : crossClass [c, d, a, b] = crossClass [a, b, c, d] := by
  rw [crossClass_apply hab hac had hbc hbd hcd,
    crossClass_apply hcd (isBasis_symm hac) (isBasis_symm hbc) (isBasis_symm had) (isBasis_symm hbd) hab]
  refine congrArg preBlochClass (AdmissibleUnit.ext_u ?_)
  change _ / _ = _ / _
  rw [areaUnit_symm hbc, areaUnit_symm had, areaUnit_symm hac, areaUnit_symm hbd, neg_mul_neg, neg_mul_neg,
    mul_comm (areaUnit hbc)]

end Klein

variable (k : Type*) [CommRing k] [Algebra ℚ k]

/-- The class of the cross-ratio in `k ⊗ P(R)`. -/
def cls (a b c d : Fin 2 → R) : k ⊗[ℤ] PreBlochGroup₂ R := 1 ⊗ₜ crossClass [a, b, c, d]

/-- Four vectors of which any two form a basis. -/
structure Gen₄ (a b c d : Fin 2 → R) : Prop where
  ab : IsBasis a b
  ac : IsBasis a c
  ad : IsBasis a d
  bc : IsBasis b c
  bd : IsBasis b d
  cd : IsBasis c d

theorem Gen₄.swap₀₁ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : Gen₄ b a c d :=
  ⟨isBasis_symm h.ab, h.bc, h.bd, h.ac, h.ad, h.cd⟩

theorem Gen₄.swap₁₂ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : Gen₄ a c b d :=
  ⟨h.ac, h.ab, h.ad, isBasis_symm h.bc, h.cd, h.bd⟩

theorem Gen₄.swap₂₃ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : Gen₄ a b d c :=
  ⟨h.ab, h.ad, h.ac, h.bd, h.bc, isBasis_symm h.cd⟩

variable {k} in
theorem eq_zero_of_nsmul {M : Type*} [AddCommGroup M] [Module k M] {n : ℕ} (hn : n ≠ 0) {x : M}
    (h : n • x = 0) : x = 0 := by
  have hu := (IsUnit.mk0 (n : ℚ) (Nat.cast_ne_zero.2 hn)).map (algebraMap ℚ k)
  rw [map_natCast] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  rw [← one_smul k x, ← hc, mul_smul, Nat.cast_smul_eq_nsmul, h, smul_zero]

omit [Algebra ℚ k] in
theorem cls_five {a b c d e : Fin 2 → R} (h : Gen₄ a b c d) (hae : IsBasis a e) (hbe : IsBasis b e)
    (hce : IsBasis c e) (hde : IsBasis d e) :
    cls k a b c d - cls k a b c e + cls k a b d e - cls k a c d e + cls k b c d e = 0 := by
  rw [cls, cls, cls, cls, cls, ← tmul_sub, ← tmul_add, ← tmul_sub, ← tmul_add,
    crossClass_five h.ab h.ac h.ad hae h.bc h.bd hbe h.cd hce hde, tmul_zero]

omit [Algebra ℚ k] in
theorem cls_klein₁ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k b a d c = cls k a b c d :=
  congrArg (1 ⊗ₜ ·) (crossClass_klein₁ h.ab h.ac h.ad h.bc h.bd h.cd)

omit [Algebra ℚ k] in
theorem cls_klein₂ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k c d a b = cls k a b c d :=
  congrArg (1 ⊗ₜ ·) (crossClass_klein₂ h.ab h.ac h.ad h.bc h.bd h.cd)

variable [HasGeneralPosition R]

theorem exists_fifth {a b c d : Fin 2 → R} (h : Gen₄ a b c d) :
    ∃ e, IsBasis a e ∧ IsBasis b e ∧ IsBasis c e ∧ IsBasis d e := by
  obtain ⟨e, -, he⟩ := HasGeneralPosition.exists_isBasis (s := {a, b, c, d}) (Set.toFinite _) (by
    rintro u (rfl | rfl | rfl | rfl)
    · exact ⟨_, h.ab⟩
    · exact ⟨_, h.bc⟩
    · exact ⟨_, h.cd⟩
    · exact ⟨_, isBasis_symm h.cd⟩)
  exact ⟨e, isBasis_symm (he a (by simp)), isBasis_symm (he b (by simp)), isBasis_symm (he c (by simp)),
    isBasis_symm (he d (by simp))⟩

theorem class_swap₀₁ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k b a c d = -cls k a b c d := by
  obtain ⟨e, hae, hbe, hce, hde⟩ := exists_fifth h
  have key {c d e : Fin 2 → R} (h : Gen₄ a b c d) (hae : IsBasis a e) (hbe : IsBasis b e)
      (hce : IsBasis c e) (hde : IsBasis d e) : (cls k a b c d + cls k b a c d) -
        (cls k a b c e + cls k b a c e) + (cls k a b d e + cls k b a d e) = 0 := by
    have h₁ := cls_five k h hae hbe hce hde
    have h₂ := cls_five k h.swap₀₁ hbe hae hce hde
    rw [← add_zero (0 : k ⊗[ℤ] PreBlochGroup₂ R)]
    nth_rw 1 [← h₁]
    rw [← h₂]
    abel
  have hs {c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k a b d c + cls k b a d c = cls k a b c d + cls k b a c d := by
    rw [cls_klein₁ k h, ← cls_klein₁ k h.swap₂₃, add_comm]
  have k₁ := key h hae hbe hce hde
  have k₃ := key h.swap₂₃ hae hbe hde hce
  rw [hs h] at k₃
  refine eq_neg_of_add_eq_zero_right (eq_zero_of_nsmul (k := k) (n := 2) (by norm_num) ?_)
  generalize cls k a b c d + cls k b a c d = x at *
  generalize cls k a b c e + cls k b a c e = y at *
  generalize cls k a b d e + cls k b a d e = z at *
  have : 2 • x = (x - y + z) + (x - z + y) := by abel
  rw [this, k₁, k₃, add_zero]

theorem class_swap₂₃ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k a b d c = -cls k a b c d := by
  rw [← cls_klein₁ k h.swap₂₃, class_swap₀₁ k h]

/-- The sum of a class and of the class with the middle vectors exchanged. -/
def mid (a b c d : Fin 2 → R) : k ⊗[ℤ] PreBlochGroup₂ R := cls k a b c d + cls k a c b d

theorem class_swap₁₂ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : cls k a c b d = -cls k a b c d := by
  obtain ⟨e, hae, hbe, hce, hde⟩ := exists_fifth h
  have m₁ {a b c d e : Fin 2 → R} (h : Gen₄ a b c d) (hae : IsBasis a e) (hbe : IsBasis b e)
      (hce : IsBasis c e) (hde : IsBasis d e) : mid k a b c d = mid k a b c e := by
    have h₁ := cls_five k h hae hbe hce hde
    have h₂ := cls_five k h.swap₁₂ hae hce hbe hde
    rw [class_swap₀₁ k (⟨h.bc, h.bd, hbe, h.cd, hce, hde⟩ : Gen₄ b c d e)] at h₂
    rw [mid, mid, ← sub_eq_zero, ← add_zero (0 : k ⊗[ℤ] PreBlochGroup₂ R)]
    nth_rw 1 [← h₁]
    rw [← h₂]
    abel
  have m₂ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : mid k d b c a = mid k a b c d := by
    have e₁ : cls k d c b a = cls k a b c d := by
      rw [cls_klein₁ k (⟨h.cd, isBasis_symm h.ac, isBasis_symm h.bc, isBasis_symm h.ad, isBasis_symm h.bd,
        h.ab⟩ : Gen₄ c d a b), cls_klein₂ k h]
    have h' := h.swap₁₂
    have e₂ : cls k d b c a = cls k a c b d := by
      rw [cls_klein₁ k (⟨h'.cd, isBasis_symm h'.ac, isBasis_symm h'.bc, isBasis_symm h'.ad, isBasis_symm h'.bd,
        h'.ab⟩ : Gen₄ b d a c), cls_klein₂ k h']
    rw [mid, mid, e₁, e₂, add_comm]
  have m₃ {a b c d : Fin 2 → R} (h : Gen₄ a b c d) : mid k b a d c = mid k a b c d := by
    rw [mid, mid, cls_klein₁ k h, cls_klein₂ k h.swap₁₂]
  have hba := isBasis_symm h.ab
  have hca := isBasis_symm h.ac
  have hda := isBasis_symm h.ad
  have hcb := isBasis_symm h.bc
  have hdb := isBasis_symm h.bd
  have hdc := isBasis_symm h.cd
  have hea := isBasis_symm hae
  have heb := isBasis_symm hbe
  have hec := isBasis_symm hce
  have hed := isBasis_symm hde
  -- the value is the same for all four vectors among five
  have key {a b c d e : Fin 2 → R} (h : Gen₄ a b c d) (hae : IsBasis a e) (hbe : IsBasis b e)
      (hce : IsBasis c e) (hde : IsBasis d e) : mid k c a b d = mid k a b c d := by
    have hba := isBasis_symm h.ab
    have hca := isBasis_symm h.ac
    have hda := isBasis_symm h.ad
    have hcb := isBasis_symm h.bc
    have hdb := isBasis_symm h.bd
    have hdc := isBasis_symm h.cd
    have hea := isBasis_symm hae
    have heb := isBasis_symm hbe
    have hec := isBasis_symm hce
    have hed := isBasis_symm hde
    calc mid k c a b d = mid k c a b e := m₁ ⟨hca, hcb, h.cd, h.ab, h.ad, h.bd⟩ hce hae hbe hde
      _ = mid k e a b c := (m₂ ⟨hca, hcb, hce, h.ab, hae, hbe⟩).symm
      _ = mid k a e c b := (m₃ ⟨hea, heb, hec, h.ab, h.ac, h.bc⟩).symm
      _ = mid k a e c d := m₁ ⟨hae, h.ac, h.ab, hec, heb, hcb⟩ h.ad hed h.cd h.bd
      _ = mid k e a d c := (m₃ ⟨hae, h.ac, h.ad, hec, hed, h.cd⟩).symm
      _ = mid k e a d b := m₁ ⟨hea, hed, hec, h.ad, h.ac, hdc⟩ heb h.ab hdb hcb
      _ = mid k b a d e := (m₂ ⟨hea, hed, heb, h.ad, h.ab, hdb⟩).symm
      _ = mid k b a d c := m₁ ⟨hba, h.bd, hbe, h.ad, hae, hde⟩ h.bc h.ac hdc hec
      _ = mid k a b c d := m₃ h
  have g₁ := key h hae hbe hce hde
  have g₂ := key (⟨hca, hcb, h.cd, h.ab, h.ad, h.bd⟩ : Gen₄ c a b d) hce hae hbe hde
  have s₁ := class_swap₀₁ k h
  have s₂ := class_swap₀₁ k h.swap₁₂
  have s₃ := class_swap₀₁ k (⟨hcb, hca, h.cd, hba, h.bd, h.ad⟩ : Gen₄ c b a d)
  rw [g₁] at g₂
  rw [mid, mid] at g₁ g₂
  refine eq_neg_of_add_eq_zero_right (eq_zero_of_nsmul (k := k) (n := 3) (by norm_num) ?_)
  have : 3 • (cls k a b c d + cls k a c b d) = (cls k a b c d + cls k a c b d) +
      (cls k c a b d + cls k c b a d) + (cls k b c a d + cls k b a c d) := by
    rw [g₁, g₂]; abel
  rw [this, s₁, s₂, s₃]
  abel

/-- The class of the cross-ratio of a family of four vectors. -/
def clsV (v : Fin 4 → Fin 2 → R) : k ⊗[ℤ] PreBlochGroup₂ R := cls k (v 0) (v 1) (v 2) (v 3)

omit [HasGeneralPosition R] in
theorem gen₄_of {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) :
    Gen₄ (v 0) (v 1) (v 2) (v 3) :=
  ⟨hv _ _ (by decide), hv _ _ (by decide), hv _ _ (by decide), hv _ _ (by decide), hv _ _ (by decide),
    hv _ _ (by decide)⟩

/-- **A permutation of the four vectors acts by its sign.** -/
theorem class_perm (σ : Equiv.Perm (Fin 4)) : ∀ {v : Fin 4 → Fin 2 → R}, (∀ i j, i ≠ j → IsBasis (v i) (v j)) →
    clsV k (v ∘ σ) = Equiv.Perm.sign σ • clsV k v := by
  have hσ : σ ∈ Submonoid.closure (Set.range fun i : Fin 3 => Equiv.swap i.castSucc i.succ) := by
    rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial
  induction hσ using Submonoid.closure_induction with
  | mem σ hσ =>
    obtain ⟨i, rfl⟩ := hσ
    intro v hv
    have h := gen₄_of hv
    rw [Equiv.Perm.sign_swap (Fin.castSucc_lt_succ (i := i)).ne, Units.neg_smul, one_smul]
    fin_cases i
    · exact class_swap₀₁ k h
    · exact class_swap₁₂ k h
    · exact class_swap₂₃ k h
  | one => intro v _; rw [Equiv.Perm.sign_one, one_smul]; rfl
  | mul σ τ _ _ hσ hτ =>
    intro v hv
    have h := hτ (v := v ∘ σ) fun i j hij => hv _ _ fun h => hij (σ.injective h)
    rw [Equiv.Perm.sign_mul, mul_comm, mul_smul, ← hσ hv]
    exact h

end

end CrossRatioAlternating
