import MathlibExt.BringMirrorCohomology

/-!
# The two eigenspaces of a complex structure on the first cohomology of Bring's map

`R` is a commutative ring in which `30` is a unit, with an element `ι` such that `ι² = -1`, for
instance `ℂ`. Let `J` be an endomorphism of `H¹(Bring; R)` with `J² = -1` that commutes with `S₅`
and is carried to `-J` by the mirror.

`hodge_splitting`: `H¹` is the direct sum of the eigenspaces `J = ι` and `J = -ι`, the mirror
exchanges them, and each of them is the space of vectors `y ∈ R⁵` with coordinate sum `0`, on which
`σ` acts by `y ↦ sgn(σ) · y ∘ σ⁻¹`.
-/

set_option autoImplicit false

namespace MathlibExt.BringHodgeSplitting

open Equiv Equiv.Perm QOU.BringRegularMap QOU.BringsSurface.BringH1Standard
open MathlibExt.BringMirrorCohomology

variable {R : Type*} [CommRing R]

/-! ## Charge vectors -/

variable (R) in
/-- Vectors on the five letters with coordinate sum `0`. -/
def Charge : Submodule R (Fin 5 → R) where
  carrier := {y | ∑ i, y i = 0}
  add_mem' {a b} ha hb := by
    have ha' : ∑ i, a i = 0 := ha
    have hb' : ∑ i, b i = 0 := hb
    show ∑ i, (a i + b i) = 0
    rw [Finset.sum_add_distrib, ha', hb', add_zero]
  zero_mem' := by simp
  smul_mem' c a ha := by
    have ha' : ∑ i, a i = 0 := ha
    show ∑ i, c * a i = 0
    rw [← Finset.mul_sum, ha', mul_zero]

theorem mem_Charge {y : Fin 5 → R} : y ∈ Charge R ↔ ∑ i, y i = 0 := Iff.rfl

/-- A charge vector from its first four coordinates. -/
def ofFour : (Fin 4 → R) ≃ₗ[R] Charge R where
  toFun w := ⟨Fin.snoc (α := fun _ => R) w (-∑ i, w i), mem_Charge.2 (by
    rw [Fin.sum_univ_castSucc]; simp only [Fin.snoc_castSucc, Fin.snoc_last]; ring)⟩
  map_add' v w := Subtype.ext (funext fun i => by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simp only [Fin.snoc_last, Submodule.coe_add, Pi.add_apply, Finset.sum_add_distrib]; ring
    · simp only [Fin.snoc_castSucc, Submodule.coe_add, Pi.add_apply])
  map_smul' c w := Subtype.ext (funext fun i => by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simp only [Fin.snoc_last, Submodule.coe_smul, Pi.smul_apply, smul_eq_mul, RingHom.id_apply,
        ← Finset.mul_sum]; ring
    · simp only [Fin.snoc_castSucc, Submodule.coe_smul, Pi.smul_apply, RingHom.id_apply])
  invFun y i := y.1 i.castSucc
  left_inv w := funext fun i => by simp only [Fin.snoc_castSucc]
  right_inv y := Subtype.ext (funext fun i => by
    have h := mem_Charge.1 y.2
    rw [Fin.sum_univ_castSucc] at h
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simp only [Fin.snoc_last]; linear_combination -h
    · simp only [Fin.snoc_castSucc])

theorem ofFour_castSucc (w : Fin 4 → R) (i : Fin 4) : (ofFour w).1 i.castSucc = w i :=
  Fin.snoc_castSucc (α := fun _ => R) _ _ _

theorem ofFour_last (w : Fin 4 → R) : (ofFour w).1 (Fin.last 4) = -∑ i, w i :=
  Fin.snoc_last (α := fun _ => R) (-∑ i, w i) w

/-- Relabelling the letters, twisted by the sign. -/
def relabel (σ : Dart) (y : Charge R) : Charge R :=
  ⟨fun i => sgnR σ * y.1 (σ⁻¹ i), mem_Charge.2 (by
    rw [← Finset.mul_sum, Equiv.sum_comp σ⁻¹ y.1, mem_Charge.1 y.2, mul_zero])⟩

theorem relabel_apply (σ : Dart) (y : Charge R) (i : Fin 5) :
    (relabel σ y).1 i = sgnR σ * y.1 (σ⁻¹ i) := rfl

/-- The array `stdR σ` is the relabelling `y ↦ y ∘ σ⁻¹` in the first four coordinates. -/
theorem sum_stdR (σ : Dart) (w : Fin 4 → R) (i : Fin 4) :
    ∑ k, stdR (R := R) σ i k * w k = (ofFour w).1 (σ⁻¹ i.castSucc) := by
  have h : ∀ y : Fin 5 → R, y (σ⁻¹ i.castSucc) = ∑ l, (if σ l = i.castSucc then 1 else 0) * y l := by
    intro y
    rw [Finset.sum_eq_single (σ⁻¹ i.castSucc)]
    · simp
    · intro l _ hl
      rw [if_neg fun e => hl (by rw [← e, Perm.inv_def, Equiv.symm_apply_apply]), zero_mul]
    · intro hi; exact absurd (Finset.mem_univ _) hi
  rw [h (ofFour w).1, Fin.sum_univ_castSucc (n := 4), ofFour_last, mul_neg, Finset.mul_sum, ← sub_eq_add_neg,
    ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [stdR_apply, ofFour_castSucc, sub_mul]

theorem ofFour_equivariant (σ : Dart) (w : Fin 4 → R) :
    ofFour (fun i => sgnR σ * ∑ k, stdR (R := R) σ i k * w k) = relabel σ (ofFour w) := by
  refine ofFour.symm.injective (funext fun i => ?_)
  show (ofFour _).1 i.castSucc = (relabel σ (ofFour w)).1 i.castSucc
  rw [ofFour_castSucc, relabel_apply, sum_stdR]

/-! ## The splitting -/

variable {inv30 : R} (h30 : (30 : R) * inv30 = 1)

/-- The eigenspace `J x = c x`. -/
def eig (J : H1 R →ₗ[R] H1 R) (c : R) : Submodule R (H1 R) := LinearMap.ker (J - c • LinearMap.id)

theorem mem_eig {J : H1 R →ₗ[R] H1 R} {c : R} {x : H1 R} : x ∈ eig J c ↔ J x = c • x := by
  rw [eig, LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]; rfl

include h30

/-- **One eigenspace is the sign-twisted charge space.** `c` is either square root of `-1`. -/
theorem exists_eig_equiv {J : H1 R →ₗ[R] H1 R}
    (hJ : ∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) (hJ2 : ∀ x, J (J x) = -x)
    (hm : ∀ x, mirH R (J x) = -J (mirH R x)) {c : R} (hc : c * c = -1) :
    ∃ e : eig J c ≃ₗ[R] Charge R, ∀ σ (x y : eig J c),
      y.1 = h1Rep (R := R) σ x.1 → e y = relabel σ (e x) := by
  obtain ⟨e, he, heJ, -⟩ := exists_normal_form h30 hJ hJ2 hm
  -- in the eigenspace the second coordinate is `-c` times the first
  have h1 : ∀ x ∈ eig J c, ∀ i, e x (1, i) = -c * e x (0, i) := fun x hx i => by
    have h := (heJ x i).1
    rw [mem_eig.1 hx, map_smul, Pi.smul_apply, smul_eq_mul] at h
    linear_combination h
  let back : (Fin 4 → R) → (Fin 2 × Fin 4 → R) := fun w p => if p.1 = 0 then w p.2 else -c * w p.2
  have hb : ∀ w, e.symm (back w) ∈ eig J c := fun w => mem_eig.2 (e.injective (funext fun ⟨a, i⟩ => by
    rw [map_smul, e.apply_symm_apply, Pi.smul_apply, smul_eq_mul]
    fin_cases a
    · show e (J _) (0, i) = c * w i
      rw [(heJ _ i).1, e.apply_symm_apply]; show -(-c * w i) = _; ring
    · show e (J _) (1, i) = c * (-c * w i)
      rw [(heJ _ i).2, e.apply_symm_apply]; show w i = _; linear_combination w i * hc))
  let f : eig J c ≃ₗ[R] (Fin 4 → R) :=
    { toFun := fun x i => e x.1 (0, i)
      map_add' := fun x y => funext fun i => by simp
      map_smul' := fun t x => funext fun i => by simp
      invFun := fun w => ⟨e.symm (back w), hb w⟩
      left_inv := fun x => Subtype.ext (e.injective (funext fun ⟨a, i⟩ => by
        show e (e.symm _) (a, i) = _
        rw [e.apply_symm_apply]
        fin_cases a
        · rfl
        · exact (h1 x.1 x.2 i).symm))
      right_inv := fun w => funext fun i => by
        show e (e.symm (back w)) (0, i) = w i
        rw [e.apply_symm_apply]; rfl }
  refine ⟨f.trans ofFour, fun σ x y hy => ?_⟩
  rw [LinearEquiv.trans_apply, LinearEquiv.trans_apply, ← ofFour_equivariant]
  refine congrArg _ (funext fun i => ?_)
  show e y.1 (0, i) = sgnR σ * ∑ k, stdR σ i k * e x.1 (0, k)
  rw [hy, he, tgt_apply]

/-- **The splitting of `H¹(Bring; R)`.** `R` is a commutative ring in which `30` is a unit, with
`ι² = -1`, and `J` is an endomorphism of `H¹` that commutes with `S₅`, has `J² = -1` and is carried
to `-J` by the mirror. Then

1. `H¹` is the direct sum of the eigenspaces `J = ι` and `J = -ι`;
2. the mirror maps each of them into the other;
3. each of them is stable under `S₅` and isomorphic, as an `S₅`-module, to the vectors of `R⁵` with
   coordinate sum `0` and the action `y ↦ sgn(σ) · y ∘ σ⁻¹`. -/
theorem hodge_splitting {J : H1 R →ₗ[R] H1 R}
    (hJ : ∀ σ x, J (h1Rep (R := R) σ x) = h1Rep (R := R) σ (J x)) (hJ2 : ∀ x, J (J x) = -x)
    (hm : ∀ x, mirH R (J x) = -J (mirH R x)) {ι : R} (hι : ι * ι = -1) :
    IsCompl (eig J ι) (eig J (-ι)) ∧
    (∀ x, (x ∈ eig J ι → mirH R x ∈ eig J (-ι)) ∧ (x ∈ eig J (-ι) → mirH R x ∈ eig J ι)) ∧
    ∀ c, c = ι ∨ c = -ι →
      (∀ σ, ∀ x ∈ eig J c, h1Rep (R := R) σ x ∈ eig J c) ∧
      ∃ e : eig J c ≃ₗ[R] Charge R, ∀ σ (x y : eig J c),
        y.1 = h1Rep (R := R) σ x.1 → e y = relabel σ (e x) := by
  have h2 : (2 : R) * (15 * inv30) = 1 := by linear_combination h30
  refine ⟨⟨?_, ?_⟩, fun x => ⟨fun hx => ?_, fun hx => ?_⟩, fun c hc => ⟨fun σ x hx => ?_, ?_⟩⟩
  · rw [Submodule.disjoint_def]
    intro x hx hx'
    have h := (mem_eig.1 hx).symm.trans (mem_eig.1 hx')
    have h' : (2 * ι) • x = 0 := by rw [two_mul, add_smul]; nth_rw 1 [h]; rw [neg_smul, neg_add_cancel]
    have h3 := congrArg (fun z => (-(15 * inv30) * ι) • z) h'
    simp only [smul_smul, smul_zero] at h3
    rwa [show -(15 * inv30) * ι * (2 * ι) = 1 by linear_combination (-(30 * inv30)) * hι + h30,
      one_smul] at h3
  · rw [codisjoint_iff_le_sup]
    intro x _
    -- `x = ½(x - ι J x) + ½(x + ι J x)`
    refine Submodule.mem_sup.2 ⟨(15 * inv30) • (x - ι • J x), mem_eig.2 ?_,
      (15 * inv30) • (x + ι • J x), mem_eig.2 ?_, ?_⟩
    · rw [map_smul, map_sub, map_smul, hJ2, smul_comm ι, smul_sub ι, smul_smul ι ι, hι]
      congr 1; rw [smul_neg, neg_smul, one_smul, sub_neg_eq_add, sub_neg_eq_add, add_comm]
    · rw [map_smul, map_add, map_smul, hJ2, smul_comm (-ι), smul_add (-ι), smul_smul (-ι) ι, neg_mul,
        hι]
      congr 1; rw [smul_neg, neg_smul, neg_neg, one_smul, add_comm]
    · rw [← smul_add, sub_add_add_cancel, ← two_smul R x, smul_smul, mul_comm, h2, one_smul]
  · have h := hm x
    rw [mem_eig.1 hx, map_smul] at h
    exact mem_eig.2 (by rw [neg_smul, h, neg_neg])
  · have h := hm x
    rw [mem_eig.1 hx, map_smul, neg_smul] at h
    exact mem_eig.2 (neg_injective h).symm
  · exact mem_eig.2 (by rw [hJ, mem_eig.1 hx, map_smul])
  · refine exists_eig_equiv h30 hJ hJ2 hm ?_
    rcases hc with rfl | rfl
    · exact hι
    · rw [neg_mul_neg, hι]

end MathlibExt.BringHodgeSplitting
