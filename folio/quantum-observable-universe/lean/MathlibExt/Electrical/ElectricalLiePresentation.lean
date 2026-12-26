import MathlibExt.Electrical.ElectricalLieAlgebra

/-!
# The electrical Lie algebra by generators and relations

`ElectricalLie R m` is the Lie algebra over a commutative ring `R` with generators `e₀, …, e_{m-1}`
and the relations `[eᵢ, eⱼ] = 0` for `|i - j| > 1` and `[eᵢ, [eᵢ, eⱼ]] = -2 eᵢ` for `|i - j| = 1`
(Lam–Pylyavskyy, Section 3, where `R = ℝ` and `m = 2n`). `ElectricalLieInt R m` has the further
relation `IsMiddle` on three consecutive generators. Both have the universal property
(`lift`, `hom_ext`).

## References

* T. Lam, P. Pylyavskyy, *Electrical networks and Lie theory*, Algebra Number Theory 9 (2015),
  Section 3. [lam-pylyavskyy2015]
-/

namespace MathlibExt.Electrical

noncomputable section

/-! ## Quotients of a free Lie algebra by relations -/

section Presented

variable (R : Type*) [CommRing R] {X : Type*} (r : Set (FreeLieAlgebra R X))

/-- The Lie algebra with generators `X` and relators `r`. -/
def PresentedLie : Type _ := FreeLieAlgebra R X ⧸ (LieSubmodule.lieSpan R (FreeLieAlgebra R X) r)

namespace PresentedLie

instance : LieRing (PresentedLie R r) :=
  inferInstanceAs (LieRing (FreeLieAlgebra R X ⧸ LieSubmodule.lieSpan R (FreeLieAlgebra R X) r))

instance : LieAlgebra R (PresentedLie R r) :=
  inferInstanceAs (LieAlgebra R (FreeLieAlgebra R X ⧸ LieSubmodule.lieSpan R (FreeLieAlgebra R X) r))

/-- The quotient map. -/
def mk : FreeLieAlgebra R X →ₗ⁅R⁆ PresentedLie R r :=
  { (LieSubmodule.lieSpan R (FreeLieAlgebra R X) r).toSubmodule.mkQ with
    map_lie' := rfl }

theorem mk_surjective : Function.Surjective (mk R r) := Submodule.mkQ_surjective _

variable {R r}

theorem mk_eq_zero {z : FreeLieAlgebra R X} (hz : z ∈ r) : mk R r z = 0 :=
  (Submodule.Quotient.mk_eq_zero _).mpr (LieSubmodule.subset_lieSpan hz)

variable {L : Type*} [LieRing L] [LieAlgebra R L]

/-- A map that sends the relators to zero factors through the quotient. -/
def lift (f : X → L) (hf : ∀ z ∈ r, FreeLieAlgebra.lift R f z = 0) : PresentedLie R r →ₗ⁅R⁆ L :=
  have hle : LieSubmodule.lieSpan R (FreeLieAlgebra R X) r ≤ (FreeLieAlgebra.lift R f).ker :=
    LieSubmodule.lieSpan_le.mpr fun z hz => (LieHom.mem_ker).mpr (hf z hz)
  { Submodule.liftQ (LieSubmodule.lieSpan R (FreeLieAlgebra R X) r).toSubmodule
      (FreeLieAlgebra.lift R f : FreeLieAlgebra R X →ₗ[R] L) fun z hz =>
        (LieHom.mem_ker).mp (hle hz) with
    map_lie' := fun {x y} => by
      obtain ⟨x, rfl⟩ := mk_surjective R r x
      obtain ⟨y, rfl⟩ := mk_surjective R r y
      exact (FreeLieAlgebra.lift R f).map_lie x y }

theorem lift_mk (f : X → L) (hf : ∀ z ∈ r, FreeLieAlgebra.lift R f z = 0) (z : FreeLieAlgebra R X) :
    lift f hf (mk R r z) = FreeLieAlgebra.lift R f z := rfl

@[simp] theorem lift_of (f : X → L) (hf : ∀ z ∈ r, FreeLieAlgebra.lift R f z = 0) (x : X) :
    lift f hf (mk R r (FreeLieAlgebra.of R x)) = f x := by
  rw [lift_mk, FreeLieAlgebra.lift_of_apply]

/-- Two maps that agree on the generators are equal. -/
theorem hom_ext {f g : PresentedLie R r →ₗ⁅R⁆ L}
    (h : ∀ x, f (mk R r (FreeLieAlgebra.of R x)) = g (mk R r (FreeLieAlgebra.of R x))) : f = g := by
  have h1 : f.comp (mk R r) = g.comp (mk R r) := FreeLieAlgebra.hom_ext h
  ext z
  obtain ⟨z, rfl⟩ := mk_surjective R r z
  exact congrArg (fun F : FreeLieAlgebra R X →ₗ⁅R⁆ L => F z) h1

/-- The generators generate. -/
theorem lieSpan_range :
    LieSubalgebra.lieSpan R (PresentedLie R r)
      (Set.range fun x => mk R r (FreeLieAlgebra.of R x)) = ⊤ := by
  set S := LieSubalgebra.lieSpan R (PresentedLie R r)
      (Set.range fun x => mk R r (FreeLieAlgebra.of R x)) with hS
  let g : X → S := fun x => ⟨mk R r (FreeLieAlgebra.of R x), LieSubalgebra.subset_lieSpan ⟨x, rfl⟩⟩
  have h1 : S.incl.comp (FreeLieAlgebra.lift R g) = mk R r := FreeLieAlgebra.hom_ext fun x => by
    rw [LieHom.comp_apply, FreeLieAlgebra.lift_of_apply]; rfl
  refine eq_top_iff.mpr fun z _ => ?_
  obtain ⟨z, rfl⟩ := mk_surjective R r z
  rw [← h1]
  exact (FreeLieAlgebra.lift R g z).2

end PresentedLie

end Presented

/-! ## The electrical Lie algebra -/

section Electrical

variable (R : Type*) [CommRing R] (m : ℕ)

open FreeLieAlgebra (of)

/-- The relators `[eᵢ, eⱼ]` for `|i - j| > 1` and `[eᵢ, [eᵢ, eⱼ]] + 2 eᵢ` for `|i - j| = 1`. -/
def electricalRelators : Set (FreeLieAlgebra R (Fin m)) :=
  {z | (∃ i j : Fin m, ((i : ℕ) + 1 < j ∨ (j : ℕ) + 1 < i) ∧ z = ⁅of R i, of R j⁆) ∨
    ∃ i j : Fin m, ((i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i) ∧
      z = ⁅of R i, ⁅of R i, of R j⁆⁆ - (-2 : ℤ) • of R i}

/-- The relators for three consecutive generators. -/
def middleRelators : Set (FreeLieAlgebra R (Fin m)) :=
  {z | ∃ i j l : Fin m, (i : ℕ) + 1 = j ∧ (j : ℕ) + 1 = l ∧
    z = ⁅of R j, ⁅of R i, ⁅of R j, of R l⁆⁆⁆ - (⁅of R j, of R l⁆ - ⁅of R i, of R j⁆)}

/-- The electrical Lie algebra on `m` generators: `el_{2n}` of the paper is
`ElectricalLie ℝ (2 * n)`. -/
abbrev ElectricalLie : Type _ := PresentedLie R (electricalRelators R m)

/-- The electrical Lie algebra with the relation on three consecutive generators included. -/
abbrev ElectricalLieInt : Type _ := PresentedLie R (electricalRelators R m ∪ middleRelators R m)

variable {R m} {L : Type*} [LieRing L] [LieAlgebra R L]

theorem lieHom_map_zsmul {L' : Type*} [LieRing L'] [LieAlgebra R L'] (f : L' →ₗ⁅R⁆ L) (c : ℤ)
    (z : L') : f (c • z) = c • f z := map_zsmul (f : L' →ₗ[R] L) c z

/-- A family satisfies the relations exactly when the map of the free Lie algebra kills the
relators. -/
theorem isElectrical_iff (f : FreeLieAlgebra R (Fin m) →ₗ⁅R⁆ L) :
    IsElectrical (fun i => f (of R i)) ↔ ∀ z ∈ electricalRelators R m, f z = 0 := by
  constructor
  · rintro h z (⟨i, j, hij, rfl⟩ | ⟨i, j, hij, rfl⟩)
    · rw [LieHom.map_lie]; exact h.far i j hij
    · rw [LieHom.map_sub, lieHom_map_zsmul, LieHom.map_lie, LieHom.map_lie, sub_eq_zero]; exact h.near i j hij
  · refine fun h => ⟨fun i j hij => ?_, fun i j hij => ?_⟩
    · rw [← LieHom.map_lie]; exact h _ (.inl ⟨i, j, hij, rfl⟩)
    · rw [← sub_eq_zero, ← LieHom.map_lie, ← LieHom.map_lie, ← lieHom_map_zsmul, ← LieHom.map_sub]
      exact h _ (.inr ⟨i, j, hij, rfl⟩)

theorem isMiddle_iff (f : FreeLieAlgebra R (Fin m) →ₗ⁅R⁆ L) :
    IsMiddle (fun i => f (of R i)) ↔ ∀ z ∈ middleRelators R m, f z = 0 := by
  constructor
  · rintro h z ⟨i, j, l, hij, hjl, rfl⟩
    simp only [LieHom.map_sub, LieHom.map_lie, sub_eq_zero]
    exact h i j l hij hjl
  · intro h i j l hij hjl
    have := h _ ⟨i, j, l, hij, hjl, rfl⟩
    simpa only [LieHom.map_sub, LieHom.map_lie, sub_eq_zero] using this

theorem lift_of_eq (e : Fin m → L) : (fun i => FreeLieAlgebra.lift R e (of R i)) = e :=
  FreeLieAlgebra.of_comp_lift e

namespace ElectricalLie

variable (R) in
/-- The generators. -/
def gen (i : Fin m) : ElectricalLie R m := PresentedLie.mk R _ (of R i)

variable (R m) in
theorem isElectrical : IsElectrical (gen R : Fin m → ElectricalLie R m) :=
  (isElectrical_iff (PresentedLie.mk R _)).mpr fun _ hz => PresentedLie.mk_eq_zero hz

variable (R m) in
theorem lieSpan_gen : LieSubalgebra.lieSpan R (ElectricalLie R m) (Set.range (gen R)) = ⊤ :=
  PresentedLie.lieSpan_range

/-- The universal property: elements that satisfy the relations define a map. -/
def lift {e : Fin m → L} (h : IsElectrical e) : ElectricalLie R m →ₗ⁅R⁆ L :=
  PresentedLie.lift e ((isElectrical_iff (FreeLieAlgebra.lift R e)).mp ((lift_of_eq (R := R) e).symm ▸ h))

@[simp] theorem lift_gen {e : Fin m → L} (h : IsElectrical e) (i : Fin m) :
    lift (R := R) h (gen R i) = e i := PresentedLie.lift_of _ _ i

theorem hom_ext {f g : ElectricalLie R m →ₗ⁅R⁆ L} (h : ∀ i, f (gen R i) = g (gen R i)) : f = g :=
  PresentedLie.hom_ext h

end ElectricalLie

namespace ElectricalLieInt

variable (R) in
/-- The generators. -/
def gen (i : Fin m) : ElectricalLieInt R m := PresentedLie.mk R _ (of R i)

variable (R m) in
theorem isElectrical : IsElectrical (gen R : Fin m → ElectricalLieInt R m) :=
  (isElectrical_iff (PresentedLie.mk R _)).mpr fun _ hz => PresentedLie.mk_eq_zero (.inl hz)

variable (R m) in
theorem isMiddle : IsMiddle (gen R : Fin m → ElectricalLieInt R m) :=
  (isMiddle_iff (PresentedLie.mk R _)).mpr fun _ hz => PresentedLie.mk_eq_zero (.inr hz)

variable (R m) in
theorem lieSpan_gen : LieSubalgebra.lieSpan R (ElectricalLieInt R m) (Set.range (gen R)) = ⊤ :=
  PresentedLie.lieSpan_range

/-- The universal property: elements that satisfy the relations define a map. -/
def lift {e : Fin m → L} (h : IsElectrical e) (h' : IsMiddle e) : ElectricalLieInt R m →ₗ⁅R⁆ L :=
  PresentedLie.lift e fun z hz => hz.elim
    ((isElectrical_iff (FreeLieAlgebra.lift R e)).mp ((lift_of_eq (R := R) e).symm ▸ h) z)
    ((isMiddle_iff (FreeLieAlgebra.lift R e)).mp ((lift_of_eq (R := R) e).symm ▸ h') z)

@[simp] theorem lift_gen {e : Fin m → L} (h : IsElectrical e) (h' : IsMiddle e) (i : Fin m) :
    lift (R := R) h h' (gen R i) = e i := PresentedLie.lift_of _ _ i

theorem hom_ext {f g : ElectricalLieInt R m →ₗ⁅R⁆ L} (h : ∀ i, f (gen R i) = g (gen R i)) : f = g :=
  PresentedLie.hom_ext h

end ElectricalLieInt

end Electrical

end

end MathlibExt.Electrical
