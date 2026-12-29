import MathlibExt.GolodShafarevichDegree

/-!
# A form of degree at least four on three or more letters never gives a Noetherian ring

`VolumeFormRing.not_isNoetherianRing_of_three_letters`: over every nonzero commutative ring, and for
*every* form of degree at least four on three or more letters, the ring cut out by the first
derivatives is not left Noetherian. Nothing is assumed about repeated letters.

Reduce modulo a maximal ideal. There are at most as many relations as letters, all of one degree at
least three, so the ranks at least double (`GolodShafarevich.golodShafarevich_degree`), against the
growth theorem of Stephenson and Zhang (`GolodShafarevich.not_isNoetherianRing_quotient`).
-/

set_option autoImplicit false

namespace MathlibExt.VolumeFormRing

open GolodShafarevich

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ}

section Transfer

variable (K : Type*) [CommRing K] [Algebra R K]

/-- The word of a tuple of letters. -/
def word (v : Fin m → ι) : FreeMonoid ι := FreeMonoid.ofList (List.ofFn v)

/-- Send letters to letters and coefficients to `K`. -/
noncomputable def toF : FreeAlgebra R ι →ₐ[R] MonoidAlgebra K (FreeMonoid ι) :=
  FreeAlgebra.lift R fun i => MonoidAlgebra.single (FreeMonoid.of i) 1

omit [Fintype ι] [DecidableEq ι] in
theorem toF_mono (v : Fin m → ι) : toF K (mono R v) = MonoidAlgebra.single (word v) (1 : K) := by
  have h : ∀ l : List ι, toF (R := R) K ((l.map (FreeAlgebra.ι R)).prod) =
      MonoidAlgebra.single (FreeMonoid.ofList l) (1 : K) := by
    intro l
    induction l with
    | nil => simp [MonoidAlgebra.one_def]
    | cons a l ih =>
      rw [List.map_cons, List.prod_cons, map_mul, ih, toF, FreeAlgebra.lift_ι_apply,
        MonoidAlgebra.single_mul_single, one_mul, FreeMonoid.ofList_cons]
  have := h (List.ofFn v)
  rwa [List.map_ofFn] at this

omit [Fintype ι] [DecidableEq ι] in
theorem toF_surjective (hK : Function.Surjective (algebraMap R K)) :
    Function.Surjective (toF (R := R) (ι := ι) K) := by
  intro f
  induction f using MonoidAlgebra.induction_linear with
  | zero => exact ⟨0, map_zero _⟩
  | add f g hf hg =>
    obtain ⟨x, rfl⟩ := hf; obtain ⟨y, rfl⟩ := hg
    exact ⟨x + y, map_add _ _ _⟩
  | single w c =>
    obtain ⟨r, rfl⟩ := hK c
    refine ⟨r • mono R w.toList.get, ?_⟩
    rw [map_smul, toF_mono, MonoidAlgebra.smul_single, Algebra.smul_def, mul_one]
    congr 1
    simp [word]

omit [DecidableEq ι] in
/-- A first derivative is a combination of words of length `m`. -/
theorem toF_relator_mem (w : (Fin (1 + m) → ι) → R) (u : Fin 1 → ι) :
    toF K (relator w u) ∈
      MonoidAlgebra.supported K K {x : FreeMonoid ι | x.length = m} := by
  simp only [relator, map_sum, map_smul, toF_mono]
  refine Submodule.sum_mem _ fun v _ => ?_
  rw [← algebraMap_smul K]
  refine Submodule.smul_mem _ _ ?_
  refine Finsupp.single_mem_supported K _ ?_
  show (word v).length = m
  simp [word, FreeMonoid.length]

end Transfer

/-- **A form of degree four or more on three or more letters, or of degree three or more on four or
more, never gives a Noetherian ring.** The form is arbitrary, over any nonzero commutative ring:
letters may repeat. -/
theorem not_isNoetherianRing_of_card [Nontrivial R] (hm : 2 ≤ m)
    (hn : 3 ≤ Fintype.card ι ∧ 3 ≤ m ∨ 4 ≤ Fintype.card ι)
    (w : (Fin (1 + m) → ι) → R) : ¬ IsNoetherianRing (DerivRing w) := by
  intro hN
  obtain ⟨M, hM⟩ := Ideal.exists_maximal R
  let P : MaximalPoint := ⟨R, ⟨M, hM⟩⟩
  letI : Algebra R (Residue P) := (toResidue P).toAlgebra
  let K := Residue P
  obtain ⟨d, rfl⟩ : ∃ d, m = d + 1 := ⟨m - 1, by omega⟩
  let Rel : Submodule K (F K ι) :=
    Submodule.span K (Set.range fun u : Fin 1 → ι => toF K (relator w u))
  have hRel : Rel ≤ D K ι (d + 1) := by
    refine Submodule.span_le.2 ?_
    rintro _ ⟨u, rfl⟩
    exact toF_relator_mem K w u
  let φ : DerivRing w →ₐ[R] F K ι ⧸ relIdeal Rel :=
    RingQuot.liftAlgHom R ⟨((toQuot Rel).restrictScalars R).comp (toF K), by
      rintro _ _ ⟨u⟩
      rw [map_zero]
      exact toQuot_eq_zero.2 (rel_le_relIdeal (Submodule.subset_span ⟨u, rfl⟩))⟩
  have hφ : Function.Surjective φ := by
    intro y
    obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective y
    obtain ⟨x, rfl⟩ := toF_surjective (R := R) K (toResidue_surjective P) f
    exact ⟨RingQuot.mkAlgHom R _ x, RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _⟩
  have hr : Module.finrank K Rel ≤ Module.finrank K (D K ι 1) := by
    rw [finrank_D_one]
    refine (finrank_range_le_card _).trans ?_
    simp
  have hN' := isNoetherianRing_of_surjective _ _ φ.toRingHom hφ
  by_cases hd : 2 ≤ d
  · exact not_isNoetherianRing_quotient (Rel := Rel) (d := d) hRel hd
      (by rw [finrank_D_one]; omega) hr hN'
  · obtain rfl : d = 1 := by omega
    exact not_isNoetherianRing_quotient_quadratic (Rel := Rel) hRel
      (by rw [finrank_D_one]; omega) hr hN'

/-- **A form of degree four or more on three or more letters never gives a Noetherian ring.** -/
theorem not_isNoetherianRing_of_three_letters [Nontrivial R] (hn : 3 ≤ Fintype.card ι) (hm : 3 ≤ m)
    (w : (Fin (1 + m) → ι) → R) : ¬ IsNoetherianRing (DerivRing w) :=
  not_isNoetherianRing_of_card (by omega) (Or.inl ⟨hn, hm⟩) w

/-- **A form of degree three or more on four or more letters never gives a Noetherian ring.** -/
theorem not_isNoetherianRing_of_four_letters [Nontrivial R] (hn : 4 ≤ Fintype.card ι) (hm : 2 ≤ m)
    (w : (Fin (1 + m) → ι) → R) : ¬ IsNoetherianRing (DerivRing w) :=
  not_isNoetherianRing_of_card hm (Or.inr hn) w

/-- **Degree at most three, for every form.** If the critical points of a form of degree `1 + m`
on at least three letters have a left Noetherian ring, the degree is at most three. -/
theorem degree_le_three_of_three_letters [Nontrivial R] (hn : 3 ≤ Fintype.card ι)
    {w : (Fin (1 + m) → ι) → R} (h : IsNoetherianRing (DerivRing w)) : 1 + m ≤ 3 := by
  by_contra hc
  exact not_isNoetherianRing_of_three_letters hn (by omega) w h

end MathlibExt.VolumeFormRing
