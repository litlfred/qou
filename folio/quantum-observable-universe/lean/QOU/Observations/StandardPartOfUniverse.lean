import QOU.Core.QFaithfulObservableUniverseWitness
import QOU.Observations.Conjectures

/-!
# The standard part of a surreal universe need not be a universe

The finite model `qFaithfulQOU` of a quantum observable universe is given by one formula in the
parameter `q`. Over a non-archimedean field `K ⊇ ℝ` take `q` finite, with standard part `r`.
The structure constants are powers of `q`, and their standard parts are the same powers of `r`,
so the standard part of the model at `q` is the model at `r`.

* `braiding_symm_iff`: the braiding of the fundamental object is its own inverse exactly when
  `q² = 1`; then the braiding of any two objects is symmetric.
* `standardPart_units_zpow`: the standard part of `q^n` is `r^n`.
* `surreal_universe_near_one`: for every infinitesimal `δ ≠ 0` there is a universe over `K` at
  `q = 1 + δ` whose braiding is not symmetric, and the braiding of its standard part, the model at
  `1`, is symmetric. So the chirality axiom is lost.
* `standardPart_universe_iff`: the standard part of the model is chiral exactly when `r² ≠ 1`, and
  then the model at `r` is a universe over `ℝ`.
* `standard_part_of_universe`: these statements together;
* `real_universe_lifts`: a real `r` with `r² ≠ 1` is the standard part of `r + δ` for every
  infinitesimal `δ`, and the model at `r + δ` is a universe over `K`.

-- Ref: [robinson1966] §3.2.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.QFaithfulWitness QOU.QFaithfulWitness.CartanCat

universe u w

namespace QOU.StandardPartOfUniverse

section Symmetry

variable {R : Type w} [CommRing R]

/-- If `q² = 1`, then `q^(-n) = q^n`. -/
theorem zpow_neg_of_sq (q : Rˣ) (h : q ^ 2 = 1) (n : ℤ) : q ^ (-n) = q ^ n := by
  have h' : q⁻¹ = q := inv_eq_of_mul_eq_one_left (by rw [← sq, h])
  rw [zpow_neg, ← inv_zpow, h']

/-- **At `q² = 1` the braiding of any two objects is symmetric.** -/
theorem braiding_symm_of_sq (q : Rˣ) (h : q ^ 2 = 1) (X Y : CartanCat R q) :
    (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) := by
  have key : (β_ X Y).hom = (β_ Y X).inv := by
    apply CartanCat.Hom.ext
    change braidRaw q X Y = braidInvRaw q Y X
    unfold braidRaw braidInvRaw
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    rw [zpow_neg_of_sq q h, show lorentzForm b a = lorentzForm a b by
      dsimp only [lorentzForm]; ring]
  rw [key, Iso.inv_hom_id]

/-- **The braiding of the fundamental object is its own inverse exactly when `q² = 1`.** -/
theorem braiding_symm_iff (q : Rˣ) :
    (β_ (objVf (R := R) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom =
      𝟙 (objVf q ⊗ objVf q) ↔ q ^ 2 = 1 := by
  refine ⟨fun h => ?_, fun h => braiding_symm_of_sq q h _ _⟩
  by_contra hne
  exact braiding_not_symmetric_on_Vf q (fun e => hne (Units.ext (by simpa using e))) h

end Symmetry

section StandardPart

open QOU.AppendixSurreals SurrealBase

variable {K : Type u} [SurrealField K]

/-- In an ordered field `q² ≠ 1` implies `q^k ≠ 1` for `k ≥ 1`. -/
theorem pow_ne_one_of_sq {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] {q : F}
    (h : q ^ 2 ≠ 1) {k : ℕ} (hk : k ≠ 0) : q ^ k ≠ 1 := fun e => h (by
  have h1 : |q| ^ k = 1 := by rw [← abs_pow, e, abs_one]
  rw [← sq_abs, (pow_eq_one_iff_of_nonneg (abs_nonneg q) hk).1 h1, _root_.one_pow])

/-- A finite number whose standard part is not `0` has a finite inverse. -/
theorem inv_isFinite {x : K} (hx : SurrealField.IsFinite x) (h : standardPart x ≠ 0) :
    SurrealField.IsFinite x⁻¹ := by
  have hr : (0 : ℝ) < |standardPart x| / 2 := by positivity
  have h1 := standardPart_spec hx _ hr
  have h2 : SurrealBase.ofReal (K := K) |standardPart x| =
      2 * SurrealBase.ofReal (K := K) (|standardPart x| / 2) := by
    rw [← map_ofNat (SurrealBase.ofReal (K := K)) 2, ← map_mul]
    congr 1; ring
  have h3 : SurrealBase.ofReal (K := K) (|standardPart x| / 2) < |x| := by
    have h4 := abs_sub_abs_le_abs_sub (SurrealBase.ofReal (K := K) (standardPart x)) x
    rw [abs_sub_comm, SurrealField.ofReal_abs, h2] at h4
    linarith
  have hpos : (0 : K) < SurrealBase.ofReal (K := K) (|standardPart x| / 2) := by
    simpa using SurrealBase.ofReal_strictMono (K := K) hr
  obtain ⟨n, hn⟩ := exists_nat_ge (|standardPart x| / 2)⁻¹
  refine ⟨n, ?_⟩
  rw [abs_inv]
  refine (inv_anti₀ hpos h3.le).trans ?_
  rw [← map_inv₀, ← map_natCast (SurrealBase.ofReal (K := K))]
  exact (SurrealBase.ofReal_strictMono (K := K)).monotone hn

/-- **The standard part of `q^n` is the `n`-th power of the standard part**, for every integer `n`
and every finite unit `q` whose standard part is the unit `r`. -/
theorem standardPart_units_zpow (q : Kˣ) (r : ℝˣ) (hq : SurrealField.IsFinite (q : K))
    (hr : standardPart (q : K) = r) (n : ℤ) :
    SurrealField.IsFinite ((q ^ n : Kˣ) : K) ∧ standardPart ((q ^ n : Kˣ) : K) = (r ^ n : ℝˣ) := by
  have hi : SurrealField.IsFinite ((q⁻¹ : Kˣ) : K) := by
    rw [Units.val_inv_eq_inv_val]
    exact inv_isFinite hq (by rw [hr]; exact r.ne_zero)
  let Q : (SurrealField.finiteSubring (K := K))ˣ :=
    ⟨⟨q, mem_finiteSubring.2 hq⟩, ⟨((q⁻¹ : Kˣ) : K), mem_finiteSubring.2 hi⟩,
      Subtype.ext (q.mul_inv), Subtype.ext (q.inv_mul)⟩
  have h1 : Units.map (SurrealField.finiteSubring (K := K)).subtype.toMonoidHom Q = q :=
    Units.ext rfl
  have h2 : Units.map (standardPartRingHom (K := K)).toMonoidHom Q = r := Units.ext hr
  have h3 : ((q ^ n : Kˣ) : K) = ((Q ^ n : (SurrealField.finiteSubring (K := K))ˣ) :
      SurrealField.finiteSubring (K := K)) := by
    rw [← h1, ← map_zpow]; rfl
  refine ⟨h3 ▸ mem_finiteSubring.1 (Subtype.property _), ?_⟩
  rw [h3, ← h2, ← map_zpow]
  rfl

/-- **The model at a unit `q` with `q² ≠ 1` is a universe** over every ordered commutative ring in
which the nonzero elements are units, and its braiding is not symmetric. -/
theorem exists_chiral_universe {F : Type u} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    [IsNoetherianRing F] (hF : ∀ x : F, x ≠ 0 → IsUnit x) (q : Fˣ) (h : q ^ 2 ≠ 1) :
    Nonempty (QOU.QuantumObservableUniverse.{u + 1, u, u} F) ∧
      (β_ (objVf (R := F) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
        𝟙 (objVf q ⊗ objVf q) := by
  have h' : (q : F) ^ 2 ≠ 1 := fun e => h (Units.ext (by simpa using e))
  refine ⟨nonempty_qFaithfulQOU F q ((q⁻¹ : Fˣ) : F) q.mul_inv (hF _ fun e => ?_)
    (hF 6 (by norm_num)) fun k hk => pow_ne_one_of_sq h' (by omega),
    fun e => h ((braiding_symm_iff q).1 e)⟩
  have e' : (q : F) = ((q⁻¹ : Fˣ) : F) := sub_eq_zero.1 e
  apply h'
  rw [sq]
  nth_rw 2 [e']
  exact q.mul_inv

/-- **The standard part of the model is chiral exactly when `r² ≠ 1`**, where `r` is the standard
part of `q`; then the model at `r` is a universe over `ℝ`. -/
theorem standardPart_universe_iff (r : ℝˣ) :
    (β_ (objVf (R := ℝ) r) (objVf r)).hom ≫ (β_ (objVf r) (objVf r)).hom ≠
        𝟙 (objVf r ⊗ objVf r) ↔
      r ^ 2 ≠ 1 ∧ Nonempty (QOU.QuantumObservableUniverse.{1, 0, 0} ℝ) :=
  ⟨fun h => ⟨fun e => h ((braiding_symm_iff r).2 e),
      (exists_chiral_universe (fun _ => Ne.isUnit) r fun e => h ((braiding_symm_iff r).2 e)).1⟩,
    fun h => (exists_chiral_universe (fun _ => Ne.isUnit) r h.1).2⟩

/-- **A surreal universe whose standard part is not a universe.** Let `δ ≠ 0` be infinitesimal.
The model at `q = 1 + δ` is a universe over `K` with a braiding which is not symmetric. The
standard part of `q` is `1`, and at `1` the braiding of any two objects is symmetric. -/
theorem surreal_universe_near_one (δ : K) (hδ : SurrealField.IsInfinitesimal δ) (h0 : δ ≠ 0) :
    ∃ q : Kˣ, (q : K) = 1 + δ ∧ Nonempty (QOU.QuantumObservableUniverse.{u + 1, u, u} K) ∧
      (β_ (objVf (R := K) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
        𝟙 (objVf q ⊗ objVf q) ∧
      standardPart (q : K) = ((1 : ℝˣ) : ℝ) ∧
      ∀ X Y : CartanCat ℝ 1, (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y) := by
  have h1 := hδ 1 one_pos
  rw [map_one, abs_lt] at h1
  have hne : 1 + δ ≠ 0 := by linarith [h1.1]
  have hsq : (Units.mk0 (1 + δ) hne) ^ 2 ≠ 1 := fun e => by
    have e' : (1 + δ) ^ 2 = 1 := by simpa using congrArg Units.val e
    have : δ * (2 + δ) = 0 := by linear_combination e'
    rcases mul_eq_zero.1 this with h | h
    · exact h0 h
    · linarith [h1.1]
  obtain ⟨hU, hβ⟩ := exists_chiral_universe (fun _ => Ne.isUnit) (Units.mk0 (1 + δ) hne) hsq
  refine ⟨Units.mk0 (1 + δ) hne, rfl, hU, hβ, ?_, fun X Y => braiding_symm_of_sq 1 (by simp) X Y⟩
  rw [Units.val_mk0, standardPart_add SurrealField.one_isFinite hδ.isFinite, standardPart_one,
    standardPart_of_infinitesimal hδ, add_zero, Units.val_one]

/-- **Every real universe of the family is the standard part of surreal ones.** Let `r² ≠ 1`. For
every infinitesimal `δ` the number `r + δ` is a unit with standard part `r`, and the model at
`r + δ` is a universe over `K`. -/
theorem real_universe_lifts (r : ℝˣ) (hr : r ^ 2 ≠ 1) (δ : K)
    (hδ : SurrealField.IsInfinitesimal δ) :
    ∃ q : Kˣ, (q : K) = SurrealBase.ofReal (K := K) (r : ℝ) + δ ∧ standardPart (q : K) = r ∧
      Nonempty (QOU.QuantumObservableUniverse.{u + 1, u, u} K) ∧
      (β_ (objVf (R := K) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
        𝟙 (objVf q ⊗ objVf q) := by
  have hst : standardPart (SurrealBase.ofReal (K := K) (r : ℝ) + δ) = r := by
    rw [standardPart_add (ofReal_isFinite _) hδ.isFinite, standardPart_ofReal,
      standardPart_of_infinitesimal hδ, add_zero]
  have hfin : SurrealField.IsFinite (SurrealBase.ofReal (K := K) (r : ℝ) + δ) :=
    (ofReal_isFinite _).add hδ.isFinite
  have hne : SurrealBase.ofReal (K := K) (r : ℝ) + δ ≠ 0 := fun e => r.ne_zero (by
    rw [← hst, e, standardPart_zero])
  obtain ⟨hU, hβ⟩ := exists_chiral_universe (fun _ => Ne.isUnit) (Units.mk0 _ hne) fun e => hr (Units.ext (by
    have h2 := (standardPart_units_zpow (Units.mk0 _ hne) r hfin hst 2).2
    rw [show ((Units.mk0 _ hne) ^ (2 : ℤ) : Kˣ) = 1 from by exact_mod_cast e, Units.val_one,
      standardPart_one] at h2
    rw [Units.val_one, h2]; norm_cast))
  exact ⟨Units.mk0 _ hne, rfl, hst, hU, hβ⟩

/-- **`prop:standard-part-of-universe`.** For a unit `q` of a commutative ring let `M(q)` be the
finite model `qFaithfulQOU`, with fundamental object `V`.

1. Let `q` be a finite unit of `K` whose standard part is a unit `r`. The scalars `q^n` of the
   braiding and the twist of `M(q)` are finite, with standard parts `r^n`.
2. Over every commutative ring the braiding of `V` with itself is its own inverse exactly when
   `q² = 1`, and then the braiding of any two objects is symmetric.
3. For every infinitesimal `δ ≠ 0` there is a universe over `K`, the model at `1 + δ`, whose
   braiding is not symmetric. The standard part of `1 + δ` is `1`.
4. If `r` is real with `r² ≠ 1`, then there is a universe over `ℝ`, the model at `r`, whose
   braiding is not symmetric. For every infinitesimal `δ` the number `r + δ` has standard part
   `r`, and the model at `r + δ` is a universe over `K` whose braiding is not symmetric. -/
theorem standard_part_of_universe :
    (∀ (q : Kˣ) (r : ℝˣ), SurrealField.IsFinite (q : K) → standardPart (q : K) = r → ∀ n : ℤ,
      SurrealField.IsFinite ((q ^ n : Kˣ) : K) ∧
        standardPart ((q ^ n : Kˣ) : K) = (r ^ n : ℝˣ)) ∧
    (∀ (R : Type w) [CommRing R] (q : Rˣ),
      ((β_ (objVf (R := R) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom =
        𝟙 (objVf q ⊗ objVf q) ↔ q ^ 2 = 1) ∧
      (q ^ 2 = 1 → ∀ X Y : CartanCat R q, (β_ X Y).hom ≫ (β_ Y X).hom = 𝟙 (X ⊗ Y))) ∧
    (∀ δ : K, SurrealField.IsInfinitesimal δ → δ ≠ 0 → ∃ q : Kˣ, (q : K) = 1 + δ ∧
      standardPart (q : K) = 1 ∧ Nonempty (QOU.QuantumObservableUniverse.{u + 1, u, u} K) ∧
      (β_ (objVf (R := K) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
        𝟙 (objVf q ⊗ objVf q)) ∧
    (∀ r : ℝˣ, r ^ 2 ≠ 1 → Nonempty (QOU.QuantumObservableUniverse.{1, 0, 0} ℝ) ∧
      (β_ (objVf (R := ℝ) r) (objVf r)).hom ≫ (β_ (objVf r) (objVf r)).hom ≠
        𝟙 (objVf r ⊗ objVf r) ∧
      ∀ δ : K, SurrealField.IsInfinitesimal δ →
        ∃ q : Kˣ, (q : K) = SurrealBase.ofReal (K := K) (r : ℝ) + δ ∧ standardPart (q : K) = r ∧
          Nonempty (QOU.QuantumObservableUniverse.{u + 1, u, u} K) ∧
          (β_ (objVf (R := K) q) (objVf q)).hom ≫ (β_ (objVf q) (objVf q)).hom ≠
            𝟙 (objVf q ⊗ objVf q)) := by
  refine ⟨standardPart_units_zpow, fun R _ q => ⟨braiding_symm_iff q, braiding_symm_of_sq q⟩,
    fun δ hδ h0 => ?_, fun r hr => ⟨(exists_chiral_universe (fun _ => Ne.isUnit) r hr).1,
      (exists_chiral_universe (fun _ => Ne.isUnit) r hr).2, real_universe_lifts r hr⟩⟩
  obtain ⟨q, h1, h2, h3, h4, -⟩ := surreal_universe_near_one δ hδ h0
  exact ⟨q, h1, h4, h2, h3⟩

end StandardPart

end QOU.StandardPartOfUniverse
