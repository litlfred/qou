import MathlibExt.Electrical.ElectricalLiePresentation

/-!
# Electrical Lie algebras of a Cartan matrix (Lam–Pylyavskyy, Section 5)

For an integer matrix `a` with rows and columns indexed by `ι`, the electrical Lie algebra has
generators `eᵢ` and, for `i ≠ j`, the relation `ad(eᵢ)^{1 - aᵢⱼ}(eⱼ) = 0` if `aᵢⱼ ≠ -1` and
`ad(eᵢ)²(eⱼ) = -2 eᵢ` if `aᵢⱼ = -1` (`ElectricalLieCartan R a`). For the Cartan matrix of type
`A_m` it is `ElectricalLie R m` (`ElectricalLieCartan.equivTypeA`).

`eq_top_of_lie_mem` is the criterion for a spanning set, and `bijective_of_words` recognises a
presented Lie algebra as a given one with a finite basis.

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Section 5. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

noncomputable section

variable {R L ι : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- The electrical Serre relations for the matrix `a`. -/
def IsElectricalCartan (a : ι → ι → ℤ) (e : ι → L) : Prop :=
  ∀ i j, i ≠ j → (a i j ≠ -1 → (fun z => ⁅e i, z⁆)^[(1 - a i j).toNat] (e j) = 0) ∧
    (a i j = -1 → ⁅e i, ⁅e i, e j⁆⁆ = (-2 : ℤ) • e i)

variable (R) in
open FreeLieAlgebra (of) in
/-- The relators of the electrical Lie algebra of the matrix `a`. -/
def cartanRelators (a : ι → ι → ℤ) : Set (FreeLieAlgebra R ι) :=
  {z | ∃ i j, i ≠ j ∧ ((a i j ≠ -1 ∧ z = (fun z => ⁅of R i, z⁆)^[(1 - a i j).toNat] (of R j)) ∨
    (a i j = -1 ∧ z = ⁅of R i, ⁅of R i, of R j⁆⁆ - (-2 : ℤ) • of R i))}

variable (R) in
/-- The electrical Lie algebra of the matrix `a`. -/
abbrev ElectricalLieCartan (a : ι → ι → ℤ) : Type _ := PresentedLie R (cartanRelators R a)

theorem lieHom_iterate {L' : Type*} [LieRing L'] [LieAlgebra R L'] (f : L' →ₗ⁅R⁆ L) (x y : L')
    (n : ℕ) : f ((fun z => ⁅x, z⁆)^[n] y) = (fun z => ⁅f x, z⁆)^[n] (f y) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', LieHom.map_lie, ih]

theorem isElectricalCartan_iff (a : ι → ι → ℤ) (f : FreeLieAlgebra R ι →ₗ⁅R⁆ L) :
    IsElectricalCartan a (fun i => f (FreeLieAlgebra.of R i)) ↔
      ∀ z ∈ cartanRelators R a, f z = 0 := by
  constructor
  · rintro h z ⟨i, j, hij, ⟨ha, rfl⟩ | ⟨ha, rfl⟩⟩
    · rw [lieHom_iterate]; exact (h i j hij).1 ha
    · rw [LieHom.map_sub, lieHom_map_zsmul, LieHom.map_lie, LieHom.map_lie, sub_eq_zero]
      exact (h i j hij).2 ha
  · refine fun h i j hij => ⟨fun ha => ?_, fun ha => ?_⟩
    · rw [← lieHom_iterate]; exact h _ ⟨i, j, hij, .inl ⟨ha, rfl⟩⟩
    · rw [← sub_eq_zero, ← LieHom.map_lie, ← LieHom.map_lie, ← lieHom_map_zsmul, ← LieHom.map_sub]
      exact h _ ⟨i, j, hij, .inr ⟨ha, rfl⟩⟩

namespace ElectricalLieCartan

variable (R) in
/-- The generators. -/
def gen (a : ι → ι → ℤ) (i : ι) : ElectricalLieCartan R a :=
  PresentedLie.mk R _ (FreeLieAlgebra.of R i)

variable (R) in
theorem isElectricalCartan (a : ι → ι → ℤ) : IsElectricalCartan a (gen R a) :=
  (isElectricalCartan_iff a (PresentedLie.mk R _)).mpr fun _ hz => PresentedLie.mk_eq_zero hz

variable (R) in
theorem lieSpan_gen (a : ι → ι → ℤ) :
    LieSubalgebra.lieSpan R (ElectricalLieCartan R a) (Set.range (gen R a)) = ⊤ :=
  PresentedLie.lieSpan_range

/-- The universal property: elements that satisfy the relations define a map. -/
def lift {a : ι → ι → ℤ} {e : ι → L} (h : IsElectricalCartan a e) :
    ElectricalLieCartan R a →ₗ⁅R⁆ L :=
  PresentedLie.lift e ((isElectricalCartan_iff a (FreeLieAlgebra.lift R e)).mp (by
    rwa [show (fun i => FreeLieAlgebra.lift R e (FreeLieAlgebra.of R i)) = e from
      FreeLieAlgebra.of_comp_lift e]))

@[simp] theorem lift_gen {a : ι → ι → ℤ} {e : ι → L} (h : IsElectricalCartan a e) (i : ι) :
    lift (R := R) h (gen R a i) = e i := PresentedLie.lift_of _ _ i

theorem hom_ext {a : ι → ι → ℤ} {f g : ElectricalLieCartan R a →ₗ⁅R⁆ L}
    (h : ∀ i, f (gen R a i) = g (gen R a i)) : f = g := PresentedLie.hom_ext h

end ElectricalLieCartan

/-! ## Type `A` -/

/-- The Cartan matrix of type `A_m`. -/
def cartanA (m : ℕ) (i j : Fin m) : ℤ :=
  if i = j then 2 else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then -1 else 0

/-- For type `A` the relations are those of Section 3. -/
theorem isElectricalCartan_cartanA {m : ℕ} (e : Fin m → L) :
    IsElectricalCartan (cartanA m) e ↔ IsElectrical e := by
  constructor
  · refine fun h => ⟨fun i j hij => ?_, fun i j hij => ?_⟩
    · have hne : i ≠ j := fun h => by subst h; omega
      have ha : cartanA m i j = 0 := by rw [cartanA, if_neg hne, if_neg (by omega)]
      have := (h i j hne).1 (by rw [ha]; decide)
      rwa [ha] at this
    · have hne : i ≠ j := fun h => by subst h; omega
      exact (h i j hne).2 (by rw [cartanA, if_neg hne, if_pos hij])
  · refine fun h i j hne => ⟨fun ha => ?_, fun ha => ?_⟩
    · by_cases hij : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
      · exact absurd (by rw [cartanA, if_neg hne, if_pos hij]) ha
      · have h0 : cartanA m i j = 0 := by rw [cartanA, if_neg hne, if_neg hij]
        have hv : (i : ℕ) ≠ j := fun h => hne (Fin.ext h)
        rw [h0]
        exact h.far i j (by omega)
    · by_cases hij : (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i
      · exact h.near i j hij
      · rw [cartanA, if_neg hne, if_neg hij] at ha; exact absurd ha (by decide)

variable (R) in
/-- The electrical Lie algebra of type `A_m` is the one of Section 3. -/
def ElectricalLieCartan.equivTypeA (m : ℕ) :
    ElectricalLieCartan R (cartanA m) ≃ₗ⁅R⁆ ElectricalLie R m :=
  { ElectricalLieCartan.lift ((isElectricalCartan_cartanA _).mpr (ElectricalLie.isElectrical R m)) with
    invFun := ElectricalLie.lift
      ((isElectricalCartan_cartanA _).mp (ElectricalLieCartan.isElectricalCartan R (cartanA m)))
    left_inv := fun z => LieHom.congr_fun (f := (ElectricalLie.lift
      ((isElectricalCartan_cartanA _).mp
        (ElectricalLieCartan.isElectricalCartan R (cartanA m)))).comp
      (ElectricalLieCartan.lift
        ((isElectricalCartan_cartanA _).mpr (ElectricalLie.isElectrical R m)))) (g := LieHom.id)
      (ElectricalLieCartan.hom_ext fun i => by simp) z
    right_inv := fun z => LieHom.congr_fun (f := (ElectricalLieCartan.lift
      ((isElectricalCartan_cartanA _).mpr (ElectricalLie.isElectrical R m))).comp
      (ElectricalLie.lift ((isElectricalCartan_cartanA _).mp
        (ElectricalLieCartan.isElectricalCartan R (cartanA m))))) (g := LieHom.id)
      (ElectricalLie.hom_ext fun i => by simp) z }

/-! ## Recognising a presented Lie algebra -/

/-- A submodule that contains generators of a Lie algebra and is stable under their adjoint action
is everything. -/
theorem eq_top_of_lie_mem {s : Set L} (hs : LieSubalgebra.lieSpan R L s = ⊤) (M : Submodule R L)
    (h1 : s ⊆ M) (h2 : ∀ x ∈ s, ∀ w ∈ M, ⁅x, w⁆ ∈ M) : M = ⊤ := by
  let N : LieSubalgebra R L :=
    { carrier := {z | ∀ w ∈ M, ⁅z, w⁆ ∈ M}
      zero_mem' := fun w _ => by rw [zero_lie]; exact zero_mem _
      add_mem' := fun ha hb w hw => by rw [add_lie]; exact add_mem (ha w hw) (hb w hw)
      smul_mem' := fun c x hx w hw => by rw [smul_lie]; exact M.smul_mem c (hx w hw)
      lie_mem' := fun {x y} hx hy w hw => by
        rw [lie_lie]; exact sub_mem (hx _ (hy w hw)) (hy _ (hx w hw)) }
  have hN : LieSubalgebra.lieSpan R L s ≤ N := LieSubalgebra.lieSpan_le.mpr h2
  refine eq_top_iff.mpr fun z _ => ?_
  have hz : z ∈ LieSubalgebra.lieSpan R L s := by rw [hs]; exact LieSubalgebra.mem_top z
  induction hz using LieSubalgebra.lieSpan_induction with
  | mem x hx => exact h1 hx
  | zero => exact zero_mem _
  | smul c x _ hx => exact M.smul_mem c (hx trivial)
  | add x y _ _ hx hy => exact add_mem (hx trivial) (hy trivial)
  | lie x y hx _ _ hy => exact hN hx y (hy trivial)

/-- A map is bijective if it sends a family whose span is stable under generators to a basis. -/
theorem bijective_of_words {L' : Type*} [LieRing L'] [LieAlgebra R L'] {κ : Type*} [Fintype κ]
    {e : ι → L} (hs : LieSubalgebra.lieSpan R L (Set.range e) = ⊤) (w : κ → L)
    (h1 : ∀ i, e i ∈ Submodule.span R (Set.range w))
    (h2 : ∀ i j, ⁅e i, w j⁆ ∈ Submodule.span R (Set.range w))
    (f : L →ₗ⁅R⁆ L') (b : Module.Basis κ R L') (hf : ∀ j, f (w j) = b j) :
    Function.Bijective f := by
  have htop : Submodule.span R (Set.range w) = ⊤ := by
    refine eq_top_of_lie_mem hs _ (by rintro _ ⟨i, rfl⟩; exact h1 i) ?_
    rintro _ ⟨i, rfl⟩ z hz
    induction hz using Submodule.span_induction with
    | mem x hx => obtain ⟨j, rfl⟩ := hx; exact h2 i j
    | zero => rw [lie_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [lie_add]; exact add_mem hx hy
    | smul c x _ hx => rw [lie_smul]; exact Submodule.smul_mem _ c hx
  constructor
  · refine (injective_iff_map_eq_zero (f : L →ₗ[R] L')).mpr fun z hz => ?_
    have hz' : z ∈ Submodule.span R (Set.range w) := htop ▸ Submodule.mem_top
    obtain ⟨c, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun R).mp hz'
    have h3 : ∑ j, c j • b j = 0 := by
      rw [← hz, map_sum]
      exact Finset.sum_congr rfl fun j _ => by rw [map_smul]; exact congrArg _ (hf j).symm
    have h4 := Fintype.linearIndependent_iff.mp b.linearIndependent c h3
    exact Finset.sum_eq_zero fun j _ => by rw [h4 j, zero_smul]
  · intro y
    refine ⟨∑ j, b.repr y j • w j, ?_⟩
    have h3 : f (∑ j, b.repr y j • w j) = ∑ j, b.repr y j • f (w j) := by
      refine (map_sum (f : L →ₗ[R] L') _ _).trans (Finset.sum_congr rfl fun j _ => ?_)
      exact map_smul (f : L →ₗ[R] L') _ _
    rw [h3]
    simp only [hf]
    exact b.sum_repr y

end

end MathlibExt.Electrical
