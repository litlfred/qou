import MathlibExt.MixedPartialRing
import MathlibExt.FibreBraidingRankOne
import MathlibExt.Ribbon
import MathlibExt.VacuumSnake

/-!
# Fundamental strands

A fundamental strand of degree `k ≥ 2` in a braided monoidal category is an object `Y` with a volume
form `Y^{⊗k} ↠ Λᵏ Y ≅ 𝟙` and a coform `𝟙 ⟶ Y^{⊗k}`. In degree two the form and the coform satisfy
the two snake identities, so `Y` is a fundamental object.

After a monoidal functor `F` to modules, `Y` has two kinds of vacuum rings:

* for each pairing `Y ⊗ Y ⟶ 𝟙` with a coform `η` that satisfies the snake identities, the tensor
  algebra of `F Y` modulo `F η`;
* the tensor algebra of `F Y` modulo all mixed partials of the coform that have length two, that is,
  modulo its derivatives of order `k - 2`.

`NoetherianVacuum` says that all of them are Noetherian. Its consequences, over a nonzero ring:

* `three_le_degree`: if `F Y` is free of rank at least three, the degree is at least three;
* `rank_le_three`: in degree three the rank is at most three;
* `no_pairing`: such a strand is not its own antistrand;
* `rank_le_two`: in degree two the rank is at most two.

`noetherianVacuum_of_degree_two`: in degree two, with `F Y` free of rank at most two, one Noetherian
vacuum algebra gives all of them. Every degree is allowed. So for the strand of degree two nothing is asked beyond its own
vacuum algebra.
-/

set_option autoImplicit false

universe w v u v₀ u₀

namespace MathlibExt

open CategoryTheory MonoidalCategory TensorProduct CriticalPoint VacuumAlgebra Module

section Defs

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The two snake identities for a pairing and a coform on `Y`. -/
def Snakes {Y : C} (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y) : Prop :=
  ((λ_ Y).inv ≫ c ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ e ≫ (ρ_ Y).hom = 𝟙 Y) ∧
    ((ρ_ Y).inv ≫ Y ◁ c ≫ (α_ Y Y Y).inv ≫ e ▷ Y ≫ (λ_ Y).hom = 𝟙 Y)

/-- In degree two the volume form and the coform satisfy the snake identities. -/
def DegreeTwoSnakes {Y : C} : ∀ i, (pow Y (i + 1) ⟶ 𝟙_ C) → (𝟙_ C ⟶ pow Y (i + 1)) → Prop
  | 0, e, c => Snakes (Y := Y) e c
  | _ + 1, _, _ => True

/-- **Volume form** of degree `index + 2` on `Y`. -/
structure VolumeForm (Y : C) where
  /-- The degree is `index + 2`. -/
  index : ℕ
  /-- The top exterior power `Λᵏ Y`. -/
  topPower : C
  /-- The quotient `Y^{⊗k} ↠ Λᵏ Y`. -/
  topProj : pow Y (index + 1) ⟶ topPower
  topProj_epi : Epi topProj
  /-- `Λᵏ Y ≅ 𝟙`. -/
  volumeIso : topPower ≅ 𝟙_ C
  /-- The coform of degree `k`. -/
  coform : 𝟙_ C ⟶ pow Y (index + 1)
  snakes : DegreeTwoSnakes index (topProj ≫ volumeIso.hom) coform

namespace VolumeForm

variable {Y : C} (S : VolumeForm Y)

/-- The degree of the form. -/
def degree : ℕ := S.index + 2

/-- The volume form `Y^{⊗k} ⟶ 𝟙`. -/
def volume : pow Y (S.index + 1) ⟶ 𝟙_ C := S.topProj ≫ S.volumeIso.hom

/-- A volume form of degree two. -/
def ofSnakes {Y L : C} (π : Y ⊗ Y ⟶ L) (hπ : Epi π) (i : L ≅ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y)
    (h : Snakes (π ≫ i.hom) c) : VolumeForm Y :=
  ⟨0, L, π, hπ, i, c, h⟩

end VolumeForm

/-- The crossings of neighbouring strands on `Y^{⊗(m+1)}`, the last one first. -/
def crossings [BraidedCategory C] (Y : C) : ∀ m, List (pow Y m ⟶ pow Y m)
  | 0 => []
  | 1 => [(β_ Y Y).hom]
  | m + 2 => ((α_ (pow Y m) Y Y).hom ≫ pow Y m ◁ (β_ Y Y).hom ≫ (α_ (pow Y m) Y Y).inv) ::
      (crossings Y (m + 1)).map (· ▷ Y)

/-- **Antisymmetry of the volume form**, with `s` one turn of the strand and `c` the value of a
crossing: every crossing of neighbours multiplies the volume form by `c`, and
`(-c)^(k-1) * s = 1`. In degree two this says `c = -s⁻¹`. From degree three on, `c` is not the
symmetric value `1`. -/
structure Antisymmetric {R : Type w} [CommRing R] [BraidedCategory C] [BalancedCategory C]
    [Preadditive C] [Linear R C] {Y : C} (S : VolumeForm Y) (s : Rˣ) (c : R) : Prop where
  turn : BalancedCategory.twist Y = (s : R) • 𝟙 Y
  crossing : ∀ x ∈ crossings Y (S.index + 1), x ≫ S.topProj = c • S.topProj
  normalised : (-c) ^ (S.index + 1) * (s : R) = 1
  regular : 0 < S.index → ∀ f : 𝟙_ C ⟶ 𝟙_ C, (1 - c) • f = 0 → f = 0

/-- In degree two the crossing has the value `-s⁻¹`. -/
theorem Antisymmetric.eq_neg_inv {R : Type w} [CommRing R] [BraidedCategory C] [BalancedCategory C]
    [Preadditive C] [Linear R C] {Y : C} {S : VolumeForm Y} {s : Rˣ} {c : R}
    (h : Antisymmetric S s c) (h0 : S.index = 0) : c = -((s⁻¹ : Rˣ) : R) := by
  have h1 := h.normalised
  rw [h0, zero_add, pow_one] at h1
  rw [← neg_eq_iff_eq_neg]
  calc -c = -c * (s : R) * ((s⁻¹ : Rˣ) : R) := by rw [mul_assoc, Units.mul_inv, mul_one]
    _ = _ := by rw [h1, one_mul]

end Defs

section Noether

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] {Y : C}

/-- **Noether's vacuum axiom for one strand**: its vacuum rings are Noetherian. -/
structure NoetherianVacuum (S : VolumeForm Y) : Prop where
  /-- (a) The strand modulo a non-degenerate pairing. -/
  pairing : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), Snakes e c →
    IsNoetherianAlg (Vac R (transcribedCoform F c))
  /-- (b) The strand modulo all mixed partials of length two of its volume form. -/
  partials : IsNoetherianAlg (MixedPartialRing F Y S.coform)

namespace NoetherianVacuum

variable {F} {S : VolumeForm Y} (h : NoetherianVacuum F S) {n : ℕ}
  (b : Basis (Fin n) R (F.obj Y))

include h b

/-- A strand that is its own antistrand has rank at most two. -/
theorem rank_le_two_of_pairing [Nontrivial R] {e : Y ⊗ Y ⟶ 𝟙_ C} {c : 𝟙_ C ⟶ Y ⊗ Y}
    (hs : Snakes e c) : n ≤ 2 :=
  rank_le_two_of_isNoetherianRing b _ (h.pairing e c hs).1

/-- **A strand of rank at least three is not its own antistrand.** -/
theorem no_pairing [Nontrivial R] (hn : 3 ≤ n) (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y) :
    ¬ Snakes e c := fun hs => by
  have := h.rank_le_two_of_pairing b hs
  omega

/-- In degree two the rank is at most two. -/
theorem rank_le_two [Nontrivial R] (h2 : S.degree = 2) : n ≤ 2 := by
  obtain ⟨i, L, π, hπ, v, c, hs⟩ := S
  obtain rfl : i = 0 := by simpa [VolumeForm.degree] using h2
  exact h.rank_le_two_of_pairing b hs

/-- **A strand of rank at least three has degree at least three.** -/
theorem three_le_degree [Nontrivial R] (hn : 3 ≤ n) : 3 ≤ S.degree := by
  have h2 : S.degree ≠ 2 := fun h2 => by have := h.rank_le_two b h2; omega
  unfold VolumeForm.degree at *
  omega

/-- **A strand of degree three has rank at most three.** -/
theorem rank_le_three [Nontrivial R] (h3 : S.degree = 3) : n ≤ 3 := by
  obtain ⟨i, L, π, hπ, v, c, hs⟩ := S
  obtain rfl : i = 1 := by
    have : i + 2 = 3 := h3
    omega
  exact rank_le_three_of_mixed F Y b c h.partials

end NoetherianVacuum

/-- **In degree two, one Noetherian vacuum algebra gives all vacuum rings.** -/
theorem noetherianVacuum_of_degree_two {S : VolumeForm Y} (h2 : S.degree = 2) {n : ℕ}
    (hn : n ≤ 2) (b : Basis (Fin n) R (F.obj Y)) [IsNoetherianRing R] : NoetherianVacuum F S := by
  obtain ⟨i, L, π, hπ, v, c, hs⟩ := S
  obtain rfl : i = 0 := by simpa [VolumeForm.degree] using h2
  have key : ∀ (e : Y ⊗ Y ⟶ 𝟙_ C) (c : 𝟙_ C ⟶ Y ⊗ Y), Snakes e c →
      IsNoetherianAlg (Vac R (transcribedCoform F c)) := fun e c hs =>
    isNoetherianAlg_of_le_two hn b
      (nondegenerate_of_snake b _ _ (FibreLoopScalar.snake_transport F c e hs.1))
  exact ⟨key, isNoetherianAlg_mixed_of_vac F Y c (key _ c hs)⟩

end Noether

section Strand

variable {R : Type w} [CommRing R] {B : Type u₀} [Category.{v₀} B] [MonoidalCategory B] [BraidedCategory B]
  {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C] [BalancedCategory C]
  [Preadditive C] [Linear R C] (G : B ⥤ C) (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- **Fundamental strand.** A strand `Y` of a braided category `B`, with a transcription
`G : B ⥤ C` and a fibre functor `F` to modules: a volume form of some degree `k ≥ 2` on `G Y` that
satisfies Noether's vacuum axiom (N0), antisymmetry (W2) and chirality (W3). -/
structure FundamentalStrand (Y : B) where
  /-- The volume form. -/
  form : VolumeForm (G.obj Y)
  /-- One turn of the strand in time. -/
  turn : Rˣ
  /-- The value of a crossing on the volume form. -/
  crossing : R
  /-- **N0 (Noether's vacuum axiom)**. -/
  vacuum : NoetherianVacuum F form
  /-- **W2 (Antisymmetry)**. -/
  antisymmetric : Antisymmetric form turn crossing
  /-- **W3 (Chirality)**: one strand carried once around another is not the identity. -/
  chirality : (G ⋙ F).map ((β_ Y Y).hom ≫ (β_ Y Y).hom) ≠ 𝟙 ((G ⋙ F).obj (Y ⊗ Y))

namespace FundamentalStrand

variable {G F} {Y V : B} (S : FundamentalStrand G F Y) (T : FundamentalStrand G F V)

/-- The degree of a fundamental strand. -/
def degree : ℕ := S.form.degree

include S in
/-- Chirality needs a nonzero ring. -/
theorem nontrivial : Nontrivial R := by
  by_contra h
  haveI := not_nontrivial_iff_subsingleton.1 h
  refine S.chirality (ModuleCat.hom_ext (LinearMap.ext fun x => ?_))
  have : Subsingleton ((G ⋙ F).obj (Y ⊗ Y)) := Module.subsingleton R _
  exact Subsingleton.elim _ _

include S in
/-- **A strand of degree two has rank two.** The vacuum axiom gives at most two, chirality at least
two. -/
theorem rank_eq_two [G.Braided] (h2 : S.degree = 2) {n : ℕ}
    (b : Basis (Fin n) R (F.obj (G.obj Y))) : n = 2 := by
  haveI := S.nontrivial
  have h := S.vacuum.rank_le_two b h2
  obtain ⟨⟨i, L, π, hπ, v, c, hs⟩, _, _, _, _, hχ⟩ := S
  obtain rfl : i = 0 := by simpa [degree, VolumeForm.degree] using h2
  have key : F.map (β_ (G.obj Y) (G.obj Y)).hom ≠ F.map (β_ (G.obj Y) (G.obj Y)).inv := by
    intro he
    apply hχ
    have h1 : F.map (β_ (G.obj Y) (G.obj Y)).hom ≫ F.map (β_ (G.obj Y) (G.obj Y)).hom = 𝟙 _ := by
      conv_lhs => rw [he]
      nth_rw 2 [← he]
      rw [← F.map_comp, Iso.inv_hom_id, F.map_id]
    have h2 : G.map (β_ Y Y).hom = Functor.OplaxMonoidal.δ G Y Y ≫ (β_ (G.obj Y) (G.obj Y)).hom ≫
        Functor.LaxMonoidal.μ G Y Y := by
      rw [← Functor.LaxBraided.braided, Functor.Monoidal.δ_μ_assoc]
    rw [Functor.map_comp, Functor.comp_map, h2]
    simp only [Functor.map_comp, Category.assoc]
    rw [← F.map_comp_assoc (Functor.LaxMonoidal.μ G Y Y), Functor.Monoidal.μ_δ, F.map_id,
      Category.id_comp, reassoc_of% h1, ← F.map_comp, Functor.Monoidal.δ_μ, F.map_id]
    rfl
  interval_cases n
  · refine (key ?_).elim
    have h0 : Subsingleton (F.obj (G.obj Y)) := ⟨fun x y => by
      rw [← b.sum_repr x, ← b.sum_repr y]; simp⟩
    have h1 : Subsingleton (F.obj (G.obj Y ⊗ G.obj Y)) := by
      have e : F.obj (G.obj Y ⊗ G.obj Y) ≅ F.obj (G.obj Y) ⊗ F.obj (G.obj Y) :=
        (Functor.Monoidal.μIso F _ _).symm
      have : Subsingleton (F.obj (G.obj Y) ⊗[R] F.obj (G.obj Y)) := ⟨fun x y => by
        have hz : ∀ z : F.obj (G.obj Y) ⊗[R] F.obj (G.obj Y), z = 0 := fun z => by
          induction z using TensorProduct.induction_on with
          | zero => rfl
          | tmul a b => rw [Subsingleton.elim a 0, TensorProduct.zero_tmul]
          | add a b ha hb => rw [ha, hb, add_zero]
        rw [hz x, hz y]⟩
      exact e.toLinearEquiv.toEquiv.subsingleton
    exact ModuleCat.hom_ext (LinearMap.ext fun x => Subsingleton.elim _ _)
  · exact (key (FibreLoopScalar.map_braiding_hom_eq_inv_of_rank_one F c _ hs.1 b)).elim
  · rfl

/-- **Degree and rank of a fundamental strand.** Let the fibre be free of rank `n`.

1. If the strand has a pairing and a coform satisfying the snake identities, then `n ≤ 2`.
2. If `n ≥ 3`, the degree is at least three and there is no such pairing. If the degree is three,
   then `n ≤ 3`.
3. If the degree is two and the transcription preserves crossings, then `n = 2`.
4. For any volume form of degree two on an object of rank at most two, over a Noetherian ring, all
   vacuum rings are Noetherian: in degree two N0 asks for nothing more than rank at most two. -/
theorem degree_and_rank {n : ℕ} (b : Basis (Fin n) R (F.obj (G.obj Y))) :
    (∀ e c, Snakes (Y := G.obj Y) e c → n ≤ 2) ∧
    (3 ≤ n → 3 ≤ S.degree ∧ ∀ e c, ¬ Snakes (Y := G.obj Y) e c) ∧ (S.degree = 3 → n ≤ 3) ∧
    (∀ [G.Braided], S.degree = 2 → n = 2) ∧
    ∀ {Z : C} (P : VolumeForm Z) {m : ℕ} (_ : Basis (Fin m) R (F.obj Z)) [IsNoetherianRing R],
      P.degree = 2 → m ≤ 2 → NoetherianVacuum F P := by
  haveI := S.nontrivial
  exact ⟨fun e c h => S.vacuum.rank_le_two_of_pairing b h,
    fun h => ⟨S.vacuum.three_le_degree b h, S.vacuum.no_pairing b h⟩, S.vacuum.rank_le_three b,
    fun h => S.rank_eq_two h b, fun P _ bZ _ h hm => noetherianVacuum_of_degree_two F h hm bZ⟩

/-- **A strand bigger than a strand of degree two.** Let `V` have degree two and let `Y` have larger
rank. Then `Y` has degree at least three and is not its own antistrand, and in degree three its rank
is three. -/
theorem of_bigger [G.Braided] (h2 : T.degree = 2) {m n : ℕ} (bV : Basis (Fin m) R (F.obj (G.obj V)))
    (bY : Basis (Fin n) R (F.obj (G.obj Y))) (h : m < n) :
    3 ≤ S.degree ∧ (S.degree = 3 → n = 3) ∧ ∀ e c, ¬ Snakes (Y := G.obj Y) e c := by
  haveI := S.nontrivial
  have hm := T.rank_eq_two h2 bV
  exact ⟨S.vacuum.three_le_degree bY (by omega),
    fun h3 => by have := S.vacuum.rank_le_three bY h3; omega, S.vacuum.no_pairing bY (by omega)⟩

end FundamentalStrand

/-- **A fundamental strand of degree three bigger than `V`**: its fibre has larger rank. Degree three
is part of the data. -/
structure BiggerStrand (V : B) where
  /-- The strand `W`. -/
  obj : B
  strand : FundamentalStrand G F obj
  /-- **`W` has degree three**: assumed, not derived. -/
  degree : strand.degree = 3
  /-- The rank of `V`. -/
  lower : ℕ
  lowerBasis : Basis (Fin lower) R (F.obj (G.obj V))
  /-- The rank of `W`. -/
  rank : ℕ
  basis : Basis (Fin rank) R (F.obj (G.obj obj))
  bigger : lower < rank

/-- **Rank three and no pairing**, for a fundamental strand of degree three bigger than a fundamental
strand of degree two. -/
theorem BiggerStrand.degree_three [G.Braided] {V : B} (T : FundamentalStrand G F V)
    (h2 : T.degree = 2) (W : BiggerStrand G F V) :
    W.lower = 2 ∧ W.strand.degree = 3 ∧ W.rank = 3 ∧
      ∀ e c, ¬ Snakes (Y := G.obj W.obj) e c :=
  have h := W.strand.of_bigger T h2 W.lowerBasis W.basis W.bigger
  ⟨T.rank_eq_two h2 W.lowerBasis, W.degree, h.2.1 W.degree, h.2.2⟩

end Strand

end MathlibExt
