import Mathlib.RingTheory.Ideal.Maps
import QOU.StandardModel.StandardModelComplete

/-!
# Coherent strands: one crossing ratio

Let `c` be the factor of the crossing of `Y` with itself on antisymmetric states. The other factor is `-(t c)` for a unit `t`, the
**crossing ratio** (`CrossingRatio t c Y`). For a Hecke strand with the parameter `q` it is `q ^ 2`. Strands `Y i` are
**coherent** when they have the same ratio. No root of `t` and no splitting into two parts is used.

* `CrossingRatio.map`, `Coherent.map`: a braided functor that is linear along a ring map carries ratio to ratio. So coherent
  strands stay coherent under every change of ring.
* `universal_coherent`: a ring map makes given ratios equal exactly when it kills all differences `t i - t j`.
* `CrossingRatio.tensor_line`: a line that crosses itself and goes around `Y` by scalars does not change the ratio.
* `CrossingRatio.mirror`, `mirror_ratio`: the mirror has the inverse ratio; a ratio and its mirror value agree exactly when `t ^ 2 = 1`.
* `oneQ_of_sq`, `OneQ.coherent`: Hecke strands whose `q i ^ 2` agree have one common `q`, and then they are coherent. A crossing
  knows `q` only up to a unit `u` with `u ^ 2 = 1` (`HasTwoEigenvaluesAt.sign`).
* `ratio_unique`, `oneQ_iff_sq`: the crossing determines its ratio if no nonzero scalar kills its symmetric part.
* `coherent_strands`: all of this in one statement, for `prop:coherent-strands`.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.ForceOfAStrand

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C]
variable {R : Type w} [CommRing R] [Linear R C]

theorem qnum_mul (u a b : R) : ∀ i : ℕ, qnum (u * a) (u * b) (i + 1) = u ^ i * qnum a b (i + 1)
  | 0 => by simp [qnum]
  | i + 1 => by
      rw [qnum, qnum_mul u a b i, qnum.eq_2 a b (i + 1)]
      ring

/-- **The sign.** The parameters `(r, q)` and `(u r, u q)` with `u ^ 2 = 1` belong to the same crossing. -/
theorem HasTwoEigenvaluesAt.sign {q u : Rˣ} {c : R} {Y : C} {k : ℕ} (hu : u ^ 2 = 1)
    (h : HasTwoEigenvaluesAt q c Y k) : HasTwoEigenvaluesAt (u * q) c Y k := by
  obtain ⟨r, ht, hi, hc⟩ := h
  have huu : u * u = 1 := by rw [← sq, hu]
  have hinv : u⁻¹ = u := inv_eq_of_mul_eq_one_right huu
  have hR : (u : R) * u = 1 := by rw [← Units.val_mul, huu, Units.val_one]
  have e₁ : ((u * r : Rˣ) : R) * ((u * q : Rˣ) : R) = r * q := by
    rw [Units.val_mul, Units.val_mul]; linear_combination (r : R) * q * hR
  have e₂ : ((u * r : Rˣ) : R) * (((u * q)⁻¹ : Rˣ) : R) = r * ((q⁻¹ : Rˣ) : R) := by
    rw [mul_inv, hinv, Units.val_mul, Units.val_mul]; linear_combination (r : R) * ((q⁻¹ : Rˣ) : R) * hR
  refine ⟨u * r, by rw [e₁, e₂]; exact ht, fun i h2 hk => ?_, by rw [e₂]; exact hc⟩
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  rw [mul_inv, hinv, Units.val_mul, Units.val_mul, qnum_mul]
  exact (u.isUnit.pow j).mul (hi _ h2 hk)

/-- **One `q` for all strands**: one `q` for the crossing of every `Y i` with itself. -/
def OneQ {I : Type*} (c : I → R) (Y : I → C) (k : I → ℕ) : Prop :=
  ∃ q : Rˣ, ∀ i, HasTwoEigenvaluesAt q (c i) (Y i) (k i)

/-- **The same ratio is enough.** If each strand has a `q i`, and the squares agree, then one `q` serves for all. -/
theorem oneQ_of_sq {I : Type*} [Nonempty I] {c : I → R} {Y : I → C} {k : I → ℕ} (q : I → Rˣ)
    (h : ∀ i, HasTwoEigenvaluesAt (q i) (c i) (Y i) (k i)) (hq : ∀ i j, q i ^ 2 = q j ^ 2) : OneQ c Y k := by
  let o := Classical.arbitrary I
  refine ⟨q o, fun i => ?_⟩
  have e : q o = (q o * (q i)⁻¹) * q i := by rw [inv_mul_cancel_right]
  rw [e]
  exact (h i).sign (by rw [mul_pow, hq o i, inv_pow, mul_inv_cancel])

/-- **The crossing determines the ratio**, if no nonzero scalar kills the symmetric part `β - c`. -/
theorem ratio_unique {q q' : Rˣ} {c : R} {Y : C} {k : ℕ} (h : HasTwoEigenvaluesAt q c Y k)
    (h' : HasTwoEigenvaluesAt q' c Y k) (hs : ∀ s : R, s • ((β_ Y Y).hom - c • 𝟙 _) = 0 → s = 0) : q ^ 2 = q' ^ 2 := by
  obtain ⟨r, ht, -, hc⟩ := h
  obtain ⟨r', ht', -, hc'⟩ := h'
  have hb : (r : R) * ((q⁻¹ : Rˣ) : R) = r' * ((q'⁻¹ : Rˣ) : R) := neg_injective (hc ▸ hc')
  have ha : (r : R) * q - r' * q' = 0 := by
    apply hs
    unfold TwoEigenvalues at ht ht'
    rw [← hb] at ht'
    have e := ht.symm.trans ht'
    rw [← sub_eq_zero] at e
    rw [← e, hc]
    module
  have h1 : r * q = r' * q' := Units.ext (by simpa [Units.val_mul] using sub_eq_zero.1 ha)
  have h2 : r * q⁻¹ = r' * q'⁻¹ := Units.ext (by simpa [Units.val_mul] using hb)
  have h3 : (r * q) * (r * q⁻¹)⁻¹ = (r' * q') * (r' * q'⁻¹)⁻¹ := by rw [h1, h2]
  have g : ∀ a b : Rˣ, (a * b) * (a * b⁻¹)⁻¹ = b ^ 2 := fun a b => by
    rw [mul_inv, inv_inv, mul_mul_mul_comm, mul_inv_cancel, one_mul, sq]
  rwa [g, g] at h3

/-- **One `q` means the same ratio.** -/
theorem oneQ_iff_sq {I : Type*} [Nonempty I] {c : I → R} {Y : I → C} {k : I → ℕ} (q : I → Rˣ)
    (h : ∀ i, HasTwoEigenvaluesAt (q i) (c i) (Y i) (k i))
    (hs : ∀ i, ∀ s : R, s • ((β_ (Y i) (Y i)).hom - c i • 𝟙 _) = 0 → s = 0) :
    OneQ c Y k ↔ ∀ i j, q i ^ 2 = q j ^ 2 :=
  ⟨fun ⟨_, hp⟩ i j => (ratio_unique (h i) (hp i) (hs i)).trans (ratio_unique (h j) (hp j) (hs j)).symm,
    oneQ_of_sq q h⟩

/-- **A line does not change `q`.** Let the crossing of `Z` with itself be that of `Y` up to a unit `m`, after an isomorphism
`e` that sets a spectator `M` aside. Then `Z` has the same `q`, and its antisymmetric factor is `m c`. -/
theorem HasTwoEigenvaluesAt.twist {q m : Rˣ} {c : R} {Y Z M : C} {k : ℕ} (e : Z ⊗ Z ≅ (Y ⊗ Y) ⊗ M)
    (he : (β_ Z Z).hom = (m : R) • (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv)) [MonoidalPreadditive C] [MonoidalLinear R C]
    (h : HasTwoEigenvaluesAt q c Y k) : HasTwoEigenvaluesAt q ((m : R) * c) Z k := by
  obtain ⟨r, ht, hi, hc⟩ := h
  refine ⟨m * r, ?_, hi, by rw [hc, Units.val_mul]; ring⟩
  unfold TwoEigenvalues at ht ⊢
  have e₂ : (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv) ≫ (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv) =
      e.hom ≫ ((β_ Y Y).hom ≫ (β_ Y Y).hom) ▷ M ≫ e.inv := by simp
  rw [he, Linear.smul_comp, Linear.comp_smul, e₂, ht]
  simp only [MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
    Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp,
    Iso.hom_inv_id, Units.val_mul]
  module

/-- **S0 in this language**: one `q` serves for `V` and `W`, so they are coherent. -/
theorem Axioms.coherent_one_q [MonoidalPreadditive C] [MonoidalLinear R C] {a b : R} {L L' V V' W W' : C} [ExactPairing L L']
    [ExactPairing V V'] [ExactPairing W W'] {x y : ℤ} {nGen : ℕ} {generations : Fin nGen → StrandGrid.Position → C}
    (h : Axioms a b L L' V V' W W' x y nGen generations) : OneQ ![a, b] ![V, W] ![2, 3] :=
  let ⟨q, hV, hW⟩ := h.one_q
  ⟨q, Fin.forall_fin_two.2 ⟨hV, hW⟩⟩

/-! ### The ratio, without a root -/

/-- The crossing of `Y` with itself has the factors `c` and `-(t c)`. -/
def CrossingRatio (t c : R) (Y : C) : Prop :=
  (β_ Y Y).hom ≫ (β_ Y Y).hom = (c - t * c) • (β_ Y Y).hom + (t * c * c) • 𝟙 _

/-- **Coherent strands**: one crossing ratio. -/
def Coherent {I : Type*} (c : I → R) (Y : I → C) : Prop := ∃ t : Rˣ, ∀ i, CrossingRatio (t : R) (c i) (Y i)

/-- The ratio of a Hecke strand is `q ^ 2`. -/
theorem HasTwoEigenvaluesAt.ratio {q : Rˣ} {c : R} {Y : C} {k : ℕ} (h : HasTwoEigenvaluesAt q c Y k) :
    CrossingRatio ((q : R) ^ 2) c Y := by
  obtain ⟨r, ht, -, rfl⟩ := h
  unfold TwoEigenvalues at ht
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  rw [CrossingRatio, ht]
  congr 2
  · linear_combination (-(r : R) * q) * hq
  · linear_combination (-(r : R) ^ 2 * q * ((q⁻¹ : Rˣ) : R)) * hq

/-- Strands with one `q` are coherent. -/
theorem OneQ.coherent {I : Type*} {c : I → R} {Y : I → C} {k : I → ℕ} (h : OneQ c Y k) : Coherent c Y :=
  let ⟨q, hq⟩ := h
  ⟨q ^ 2, fun i => by rw [Units.val_pow_eq_pow_val]; exact (hq i).ratio⟩

section Line

variable [MonoidalPreadditive C] [MonoidalLinear R C]

/-- A crossing that is a multiple of that of `Y`, up to an isomorphism that sets `M` aside, has the same ratio. -/
theorem CrossingRatio.twist {t c m : R} {Y Z M : C} (e : Z ⊗ Z ≅ (Y ⊗ Y) ⊗ M)
    (he : (β_ Z Z).hom = m • (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv)) (h : CrossingRatio t c Y) :
    CrossingRatio t (m * c) Z := by
  unfold CrossingRatio at h ⊢
  have e₂ : (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv) ≫ (e.hom ≫ (β_ Y Y).hom ▷ M ≫ e.inv) =
      e.hom ≫ ((β_ Y Y).hom ≫ (β_ Y Y).hom) ▷ M ≫ e.inv := by simp
  rw [he, Linear.smul_comp, Linear.comp_smul, e₂, h]
  simp only [MonoidalPreadditive.add_whiskerRight, MonoidalLinear.smul_whiskerRight, id_whiskerRight,
    Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Iso.hom_inv_id]
  module

/-- Set the two copies of `L` aside: `(Y ⊗ L) ⊗ (Y ⊗ L) ≅ (Y ⊗ Y) ⊗ (L ⊗ L)`. -/
def setLineAside (Y L : C) : (Y ⊗ L) ⊗ (Y ⊗ L) ≅ (Y ⊗ Y) ⊗ (L ⊗ L) :=
  α_ Y L (Y ⊗ L) ≪≫ whiskerLeftIso Y ((α_ L Y L).symm ≪≫ whiskerRightIso (β_ L Y) L ≪≫ α_ Y L L) ≪≫ (α_ Y Y (L ⊗ L)).symm

/-- If `L` crosses itself by the scalar `l` and goes once around `Y` by the scalar `m`, the crossing of `Y ⊗ L` with itself is
`l m` times that of `Y`. -/
theorem crossing_with_line {Y L : C} {l m : R} (hl : (β_ L L).hom = l • 𝟙 _)
    (hm : (β_ Y L).hom ≫ (β_ L Y).hom = m • 𝟙 _) :
    (β_ (Y ⊗ L) (Y ⊗ L)).hom =
      (l * m) • ((setLineAside Y L).hom ≫ (β_ Y Y).hom ▷ (L ⊗ L) ≫ (setLineAside Y L).inv) := by
  have hm' : (β_ Y L).hom = m • (β_ L Y).inv := by
    rw [← cancel_mono (β_ L Y).hom, hm, Linear.smul_comp, Iso.inv_hom_id]
  rw [braiding_tensor_left_hom, braiding_tensor_right_hom, braiding_tensor_right_hom, hl, hm']
  simp only [MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul,
    MonoidalCategory.whiskerLeft_id, smul_smul, setLineAside, Iso.trans_hom,
    Iso.trans_inv, whiskerLeftIso_hom, whiskerLeftIso_inv, whiskerRightIso_hom, whiskerRightIso_inv, Iso.symm_hom, Iso.symm_inv]
  rw [mul_comm m l]
  congr 1
  monoidal

/-- **A line does not change the ratio.** -/
theorem CrossingRatio.tensor_line {t c l m : R} {Y L : C} (hl : (β_ L L).hom = l • 𝟙 _)
    (hm : (β_ Y L).hom ≫ (β_ L Y).hom = m • 𝟙 _) (h : CrossingRatio t c Y) : CrossingRatio t (l * m * c) (Y ⊗ L) :=
  h.twist (setLineAside Y L) (crossing_with_line hl hm)

end Line

section BaseChange

variable {D : Type*} [Category D] [MonoidalCategory D] [BraidedCategory D] [Preadditive D]
variable {S : Type*} [CommRing S] [Linear S D]

/-- **Change of ring.** A braided functor that is linear along `φ` carries the ratio `t` to `φ t`. -/
theorem CrossingRatio.map {t c : R} {Y : C} (φ : R →+* S) (F : C ⥤ D) [F.Braided] [F.Additive]
    (hF : ∀ {A B : C} (s : R) (f : A ⟶ B), F.map (s • f) = φ s • F.map f) (h : CrossingRatio t c Y) :
    CrossingRatio (φ t) (φ c) (F.obj Y) := by
  unfold CrossingRatio at h ⊢
  have hb : (β_ (F.obj Y) (F.obj Y)).hom = Functor.LaxMonoidal.μ F Y Y ≫ F.map (β_ Y Y).hom ≫ Functor.OplaxMonoidal.δ F Y Y := by
    rw [Functor.map_braiding]; simp
  have h2 : F.map (β_ Y Y).hom ≫ F.map (β_ Y Y).hom =
      (φ c - φ t * φ c) • F.map (β_ Y Y).hom + (φ t * φ c * φ c) • 𝟙 _ := by
    rw [← F.map_comp, h, F.map_add, hF, hF, F.map_id]
    simp only [map_sub, map_mul]
  have h3 : (β_ (F.obj Y) (F.obj Y)).hom ≫ (β_ (F.obj Y) (F.obj Y)).hom =
      Functor.LaxMonoidal.μ F Y Y ≫ (F.map (β_ Y Y).hom ≫ F.map (β_ Y Y).hom) ≫ Functor.OplaxMonoidal.δ F Y Y := by
    rw [hb]; simp
  rw [h3, h2, hb]
  simp [Preadditive.add_comp, Preadditive.comp_add, Linear.smul_comp, Linear.comp_smul]

/-- **Coherent strands stay coherent under every change of ring.** -/
theorem Coherent.map {I : Type*} {c : I → R} {Y : I → C} (φ : R →+* S) (F : C ⥤ D) [F.Braided] [F.Additive]
    (hF : ∀ {A B : C} (s : R) (f : A ⟶ B), F.map (s • f) = φ s • F.map f) (h : Coherent c Y) :
    Coherent (fun i => φ (c i)) fun i => F.obj (Y i) :=
  let ⟨t, ht⟩ := h
  ⟨Units.map (φ : R →* S) t, fun i => (ht i).map φ F hF⟩

/-- **The universal coherent change of ring**: `φ` makes the ratios `t i` equal exactly when it kills every `t i - t j`, so
exactly when it factors through the quotient by these differences. -/
theorem universal_coherent {I : Type*} (t : I → R) (φ : R →+* S) :
    (∀ i j, φ (t i) = φ (t j)) ↔ Ideal.span {x | ∃ i j, x = t i - t j} ≤ RingHom.ker φ := by
  rw [Ideal.span_le]
  constructor
  · rintro h _ ⟨i, j, rfl⟩
    exact RingHom.mem_ker.2 (by rw [map_sub, h i j, sub_self])
  · intro h i j
    have := RingHom.mem_ker.1 (h ⟨i, j, rfl⟩)
    rwa [map_sub, sub_eq_zero] at this

end BaseChange

/-- **The mirror.** The inverse crossing has the factor `c⁻¹` and the ratio `t⁻¹`. -/
theorem CrossingRatio.mirror {t c : Rˣ} {Y : C} (h : CrossingRatio (t : R) c Y) :
    (β_ Y Y).inv ≫ (β_ Y Y).inv = (((c⁻¹ : Rˣ) : R) - ((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R)) • (β_ Y Y).inv +
      (((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R)) • 𝟙 _ := by
  unfold CrossingRatio at h
  have ht : (t : R) * ((t⁻¹ : Rˣ) : R) = 1 := t.mul_inv
  have hc : (c : R) * ((c⁻¹ : Rˣ) : R) = 1 := c.mul_inv
  rw [← cancel_epi (β_ Y Y).hom, ← cancel_epi (β_ Y Y).hom]
  simp only [Preadditive.comp_add, Linear.comp_smul, Iso.hom_inv_id_assoc, Iso.hom_inv_id, Category.comp_id, h]
  rw [smul_add, smul_smul, smul_smul, ← add_assoc, ← add_smul]
  have e₁ : ((c⁻¹ : Rˣ) : R) - ((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) +
      ((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * ((c : R) - t * c) = 0 := by
    linear_combination (((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) - ((c⁻¹ : Rˣ) : R)) * hc -
      ((c⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * c * ht
  have e₂ : ((t⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * ((c⁻¹ : Rˣ) : R) * ((t : R) * c * c) = 1 := by
    linear_combination (((c⁻¹ : Rˣ) : R) * c) ^ 2 * ht + (((c⁻¹ : Rˣ) : R) * c + 1) * hc
  rw [e₁, e₂, zero_smul, zero_add, one_smul]

/-- A ratio and its mirror value agree exactly when `t ^ 2 = 1`. -/
theorem mirror_ratio (t : Rˣ) : t⁻¹ = t ↔ t ^ 2 = 1 := by
  rw [inv_eq_iff_mul_eq_one, sq]

/-- **Coherent strands and their pullbacks** (`prop:coherent-strands`). Let `Y i` be strands with the ratios `t i`.

1. Along a braided functor that is linear over `φ`, the ratios become `φ (t i)`.
2. `φ` makes them all equal exactly when it kills every `t i - t j`.
3. A line that crosses itself and goes around `Y i` by scalars does not change `t i`.
4. If `q i ^ 2` is the same for all Hecke strands `Y i`, one `q` serves for all. The converse holds if no nonzero scalar kills
   the symmetric parts.
5. The mirror has the ratio `t⁻¹`, and `t⁻¹ = t` exactly when `t ^ 2 = 1`. -/
theorem coherent_strands [MonoidalPreadditive C] [MonoidalLinear R C] {D : Type*} [Category D] [MonoidalCategory D]
    [BraidedCategory D] [Preadditive D] {S : Type*} [CommRing S] [Linear S D] {I : Type*} [Nonempty I] {c t : I → Rˣ}
    {Y : I → C} (h : ∀ i, CrossingRatio (t i : R) (c i) (Y i)) (φ : R →+* S) (F : C ⥤ D) [F.Braided] [F.Additive]
    (hF : ∀ {A B : C} (s : R) (f : A ⟶ B), F.map (s • f) = φ s • F.map f) :
    (∀ i, CrossingRatio (φ (t i)) (φ (c i)) (F.obj (Y i))) ∧
    ((∀ i j, φ (t i) = φ (t j)) ↔ Ideal.span {x | ∃ i j, x = (t i : R) - t j} ≤ RingHom.ker φ) ∧
    (∀ (L : C) (l : R) (m : I → R), (β_ L L).hom = l • 𝟙 _ → (∀ i, (β_ (Y i) L).hom ≫ (β_ L (Y i)).hom = m i • 𝟙 _) →
      ∀ i, CrossingRatio (t i : R) (l * m i * c i) (Y i ⊗ L)) ∧
    (∀ (q : I → Rˣ) (k : I → ℕ), (∀ i, HasTwoEigenvaluesAt (q i) (c i : R) (Y i) (k i)) →
      ((∀ i j, q i ^ 2 = q j ^ 2) → OneQ (fun i => (c i : R)) Y k) ∧
      ((∀ i, ∀ s : R, s • ((β_ (Y i) (Y i)).hom - (c i : R) • 𝟙 _) = 0 → s = 0) →
        OneQ (fun i => (c i : R)) Y k → ∀ i j, q i ^ 2 = q j ^ 2)) ∧
    (∀ i, (β_ (Y i) (Y i)).inv ≫ (β_ (Y i) (Y i)).inv =
      ((((c i)⁻¹ : Rˣ) : R) - (((t i)⁻¹ : Rˣ) : R) * (((c i)⁻¹ : Rˣ) : R)) • (β_ (Y i) (Y i)).inv +
        ((((t i)⁻¹ : Rˣ) : R) * (((c i)⁻¹ : Rˣ) : R) * (((c i)⁻¹ : Rˣ) : R)) • 𝟙 _) ∧
    ∀ i, (t i)⁻¹ = t i ↔ t i ^ 2 = 1 :=
  ⟨fun i => (h i).map φ F hF, universal_coherent (fun i => (t i : R)) φ,
    fun _ _ _ hl hm i => (h i).tensor_line hl (hm i),
    fun q _ hq => ⟨oneQ_of_sq q hq, fun hs => (oneQ_iff_sq q hq hs).1⟩,
    fun i => (h i).mirror, fun i => mirror_ratio (t i)⟩

end QOU.StandardModel
