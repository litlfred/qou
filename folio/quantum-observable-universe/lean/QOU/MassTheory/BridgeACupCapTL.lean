import QOU.MassTheory.BridgeAHeckeNStrand
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The cup-caps of a self-dual object satisfy the Temperley–Lieb relations on every `V^{⊗(n+2)}`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §4, §7 (bean `qou-xp08`).

Let `V` be self-dual in a monoidal category: an exact pairing `V ⊣ V` (Mathlib's `ExactPairing V V`)
with coevaluation `η : 𝟙 ⟶ V ⊗ V`, evaluation `ε : V ⊗ V ⟶ 𝟙` and the two zigzag identities.
The cup-cap is `e = ε ≫ η : V ⊗ V ⟶ V ⊗ V`. On `V^{⊗(n+2)}` (`tpow V (n+1)`, bracketed to the
right) put `Eᵢ` = the cup-cap on strands `i, i+1`, built by the same recursion as the crossings
`crossN` of `BridgeAHeckeNStrand` (`localN`, any two-strand endomorphism in place of the braiding).

* `localN_far`: two-strand operators two or more strands apart commute (interchange law), so
  `EᵢEⱼ = EⱼEᵢ` for `|i − j| ≥ 2` (`cupCapN_far`);
* `cupCapN_iji`, `cupCapN_jij`: `EᵢEᵢ₊₁Eᵢ = Eᵢ` and `Eᵢ₊₁EᵢEᵢ₊₁ = Eᵢ₊₁`, from the two zigzag
  identities (coherence by the `monoidal` tactic);
* in a `K`-linear category with loop value `η ≫ ε = d • 𝟙`, `cupCapN_sq`: `Eᵢ² = d Eᵢ`.

So the cup-caps generate a quotient of the Temperley–Lieb algebra `TL_{n+2}(d)` inside
`End(V^{⊗(n+2)})`, for every `n`. With a braiding of Kauffman form `β = a + b e` (`b` a unit),
`crossE_eq_skein` puts every crossing in the same form, and `loopValue_cupCap` applies
`loopValue_of_braid` for every `n`: the braid relation forces `d = q + t` with `q = −a b⁻¹`,
`t = −b a⁻¹`, `q t = 1`, and every crossing is `(−b)(q − Eᵢ)`, the Hecke generator `heckeGen`
of `BridgeAP1FromAether` up to the scalar `−b`. `loopValue_cupCap_of_fusion` derives the
Kauffman form from the fusion rule `End(V ⊗ V) ≃ₐ K × K` (`span_of_algEquiv_prod`), given that
the two Schur scalars of `e`, and those of `β`, differ by units.

No measured value; `K` any commutative ring; no field, no fraction, no square root.

-- Ref: [kauffman1987] State models and the Jones polynomial, §3.
-- Ref: [kassel1995] Ch. XIV (rigidity, zigzag identities).
-- Ref: [turaev1994] Quantum invariants of knots and 3-manifolds, Ch. XII.
-/

namespace QOU.MassTheory.BridgeACupCapTL

open CategoryTheory MonoidalCategory
open QOU.MassTheory.BridgeAHeckeTypeFromFusion QOU.MassTheory.BridgeAHeckeNStrand

section Monoidal

variable {C : Type*} [Category C] [MonoidalCategory C] (X : C)

/-- A two-strand endomorphism `f` acting on strands `i, i+1` of `X^{⊗(n+2)}`: the same recursion
as `crossN`, with `f` in place of the braiding. -/
noncomputable def localN (f : X ⊗ X ⟶ X ⊗ X) : (n : ℕ) → ℕ → (tpow X (n + 1) ⟶ tpow X (n + 1))
  | 0, _ => f
  | m + 1, 0 => (α_ X X (tpow X m)).inv ≫ f ▷ tpow X m ≫ (α_ X X (tpow X m)).hom
  | m + 1, i + 1 => X ◁ localN f m i

variable {X}

theorem localN_succ_zero (f : X ⊗ X ⟶ X ⊗ X) (m : ℕ) :
    localN X f (m + 1) 0 = (α_ X X (tpow X m)).inv ≫ f ▷ tpow X m ≫ (α_ X X _).hom := rfl

theorem localN_succ_succ (f : X ⊗ X ⟶ X ⊗ X) (m i : ℕ) :
    localN X f (m + 1) (i + 1) = X ◁ localN X f m i := rfl

/-- The crossings of `BridgeAHeckeNStrand` are `localN` of the braiding. -/
theorem crossN_eq_localN [BraidedCategory C] : ∀ n i : ℕ, crossN X n i = localN X (β_ X X).hom n i
  | 0, _ => by simp [crossN, crossIsoN, localN]
  | m + 1, 0 => by rw [crossN_succ_zero, localN_succ_zero]
  | m + 1, i + 1 => by rw [crossN_succ_succ, localN_succ_succ, crossN_eq_localN m i]

/-- `f` on the first two strands commutes with anything two strands further on. -/
theorem first_comm_local (f : X ⊗ X ⟶ X ⊗ X) (Y : C) (g : Y ⟶ Y) :
    ((α_ X X Y).inv ≫ f ▷ Y ≫ (α_ X X Y).hom) ≫ (X ◁ X ◁ g) =
      (X ◁ X ◁ g) ≫ ((α_ X X Y).inv ≫ f ▷ Y ≫ (α_ X X Y).hom) := by
  simp only [Category.assoc, ← associator_naturality_right]
  rw [← whisker_exchange_assoc, associator_inv_naturality_right_assoc]

/-- **Far commutation** for any two two-strand operators. -/
theorem localN_far (f g : X ⊗ X ⟶ X ⊗ X) : ∀ (n i j : ℕ), i + 2 ≤ j → j ≤ n →
    localN X f n i ≫ localN X g n j = localN X g n j ≫ localN X f n i
  | 0, _, _, h, h' => absurd h (by omega)
  | m + 1, 0, 0, h, _ => absurd h (by omega)
  | m + 1, 0, 1, h, _ => absurd h (by omega)
  | 0 + 1, 0, j + 2, _, h' => absurd h' (by omega)
  | m + 2, 0, j + 2, _, _ => by
      rw [localN_succ_zero, localN_succ_succ, localN_succ_succ]
      exact first_comm_local f (tpow X (m + 1)) _
  | m + 1, i + 1, 0, h, _ => absurd h (by omega)
  | m + 1, i + 1, j + 1, h, h' => by
      rw [localN_succ_succ, localN_succ_succ, ← whiskerLeft_comp, ← whiskerLeft_comp,
        localN_far f g m i j (by omega) (by omega)]

/-- The word `f₀ g₁ h₀` on `X ⊗ (X ⊗ (X ⊗ Y))` is the three-strand word `f ▷ X ⊗≫ X ◁ g ⊗≫ h ▷ X`
whiskered by `Y`, up to coherence. -/
theorem word010_whiskered (f g h : X ⊗ X ⟶ X ⊗ X) (Y : C) :
    ((α_ X X (X ⊗ Y)).inv ≫ f ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) ≫
        (X ◁ ((α_ X X Y).inv ≫ g ▷ Y ≫ (α_ X X Y).hom)) ≫
        ((α_ X X (X ⊗ Y)).inv ≫ h ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) =
      𝟙 _ ⊗≫ ((f ▷ X ⊗≫ X ◁ g ⊗≫ h ▷ X) ▷ Y) ⊗≫ 𝟙 _ := by
  monoidal

/-- The word `g₁ f₀ h₁` on `X ⊗ (X ⊗ (X ⊗ Y))`, likewise. -/
theorem word101_whiskered (f g h : X ⊗ X ⟶ X ⊗ X) (Y : C) :
    (X ◁ ((α_ X X Y).inv ≫ g ▷ Y ≫ (α_ X X Y).hom)) ≫
        ((α_ X X (X ⊗ Y)).inv ≫ f ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom) ≫
        (X ◁ ((α_ X X Y).inv ≫ h ▷ Y ≫ (α_ X X Y).hom)) =
      𝟙 _ ⊗≫ ((X ◁ g ⊗≫ f ▷ X ⊗≫ X ◁ h) ▷ Y) ⊗≫ 𝟙 _ := by
  monoidal

theorem first_whiskered (f : X ⊗ X ⟶ X ⊗ X) (Y : C) :
    (α_ X X (X ⊗ Y)).inv ≫ f ▷ (X ⊗ Y) ≫ (α_ X X (X ⊗ Y)).hom =
      𝟙 _ ⊗≫ ((f ▷ X) ▷ Y) ⊗≫ 𝟙 _ := by
  monoidal

theorem second_whiskered (f : X ⊗ X ⟶ X ⊗ X) (Y : C) :
    X ◁ ((α_ X X Y).inv ≫ f ▷ Y ≫ (α_ X X Y).hom) = 𝟙 _ ⊗≫ ((X ◁ f) ▷ Y) ⊗≫ 𝟙 _ := by
  monoidal

/-- A three-strand relation `f ▷ X ⊗≫ X ◁ g ⊗≫ h ▷ X = k ▷ X` lifts to every `localN`
position `i, i+1` on `X^{⊗(n+2)}`. -/
theorem localN_word010 (f g h k : X ⊗ X ⟶ X ⊗ X)
    (hrel : f ▷ X ⊗≫ X ◁ g ⊗≫ h ▷ X = k ▷ X) :
    ∀ (n i : ℕ), i + 1 ≤ n →
      localN X f n i ≫ localN X g n (i + 1) ≫ localN X h n i = localN X k n i
  | 0, _, hi => absurd hi (by omega)
  | 1, 0, _ => by
      simp only [localN, tpow]
      calc _ = 𝟙 _ ⊗≫ (f ▷ X ⊗≫ X ◁ g ⊗≫ h ▷ X) ⊗≫ 𝟙 _ := by monoidal
        _ = 𝟙 _ ⊗≫ (k ▷ X) ⊗≫ 𝟙 _ := by rw [hrel]
        _ = _ := by monoidal
  | m + 2, 0, _ => by
      rw [localN_succ_zero, localN_succ_succ, localN_succ_zero, localN_succ_zero]
      have w := word010_whiskered f g h (tpow X m)
      rw [hrel, ← first_whiskered] at w
      exact w
  | m + 1, i + 1, hi => by
      rw [localN_succ_succ, localN_succ_succ, localN_succ_succ, localN_succ_succ,
        ← whiskerLeft_comp, ← whiskerLeft_comp, localN_word010 f g h k hrel m i (by omega)]

/-- A three-strand relation `X ◁ g ⊗≫ f ▷ X ⊗≫ X ◁ h = X ◁ k` lifts to every position. -/
theorem localN_word101 (f g h k : X ⊗ X ⟶ X ⊗ X)
    (hrel : X ◁ g ⊗≫ f ▷ X ⊗≫ X ◁ h = X ◁ k) :
    ∀ (n i : ℕ), i + 1 ≤ n →
      localN X g n (i + 1) ≫ localN X f n i ≫ localN X h n (i + 1) = localN X k n (i + 1)
  | 0, _, hi => absurd hi (by omega)
  | 1, 0, _ => by
      simp only [localN, tpow]
      calc _ = 𝟙 _ ⊗≫ (X ◁ g ⊗≫ f ▷ X ⊗≫ X ◁ h) ⊗≫ 𝟙 _ := by monoidal
        _ = 𝟙 _ ⊗≫ (X ◁ k) ⊗≫ 𝟙 _ := by rw [hrel]
        _ = _ := by monoidal
  | m + 2, 0, _ => by
      have w := word101_whiskered f g h (tpow X m)
      rw [hrel, ← second_whiskered] at w
      exact w
  | m + 1, i + 1, hi => by
      rw [localN_succ_succ, localN_succ_succ, localN_succ_succ, localN_succ_succ,
        ← whiskerLeft_comp, ← whiskerLeft_comp, localN_word101 f g h k hrel m i (by omega)]

/-! ## The cup-cap of a self-dual object -/

variable (V : C) [ExactPairing V V]

/-- The cup-cap `e = ε ≫ η` on `V ⊗ V`. -/
noncomputable def cupCap : V ⊗ V ⟶ V ⊗ V := ε_ V V ≫ η_ V V

/-- The cup-cap on strands `i, i+1` of `V^{⊗(n+2)}`. -/
noncomputable abbrev cupCapN (n i : ℕ) : tpow V (n + 1) ⟶ tpow V (n + 1) :=
  localN V (cupCap V) n i

/-- **Zigzag, first form:** `(e ⊗ 1)(1 ⊗ e)(e ⊗ 1) = e ⊗ 1` on `V^{⊗3}`. -/
theorem cupCap_zigzag₁ :
    cupCap V ▷ V ⊗≫ V ◁ cupCap V ⊗≫ cupCap V ▷ V = cupCap V ▷ V := by
  unfold cupCap
  calc _ = ε_ V V ▷ V ⊗≫ (η_ V V ▷ V ⊗≫ V ◁ ε_ V V) ⊗≫ (V ◁ η_ V V ⊗≫ ε_ V V ▷ V) ⊗≫
        η_ V V ▷ V := by monoidal
    _ = ε_ V V ▷ V ⊗≫ ⊗𝟙.hom ⊗≫ ⊗𝟙.hom ⊗≫ η_ V V ▷ V := by
        rw [ExactPairing.evaluation_coevaluation'', ExactPairing.coevaluation_evaluation'']
    _ = _ := by monoidal

/-- **Zigzag, second form:** `(1 ⊗ e)(e ⊗ 1)(1 ⊗ e) = 1 ⊗ e` on `V^{⊗3}`. -/
theorem cupCap_zigzag₂ :
    V ◁ cupCap V ⊗≫ cupCap V ▷ V ⊗≫ V ◁ cupCap V = V ◁ cupCap V := by
  unfold cupCap
  calc _ = V ◁ ε_ V V ⊗≫ (V ◁ η_ V V ⊗≫ ε_ V V ▷ V) ⊗≫ (η_ V V ▷ V ⊗≫ V ◁ ε_ V V) ⊗≫
        V ◁ η_ V V := by monoidal
    _ = V ◁ ε_ V V ⊗≫ ⊗𝟙.hom ⊗≫ ⊗𝟙.hom ⊗≫ V ◁ η_ V V := by
        rw [ExactPairing.evaluation_coevaluation'', ExactPairing.coevaluation_evaluation'']
    _ = _ := by monoidal

/-- **TL relation `EᵢEᵢ₊₁Eᵢ = Eᵢ`**, every `n`. -/
theorem cupCapN_iji (n i : ℕ) (hi : i + 1 ≤ n) :
    cupCapN V n i ≫ cupCapN V n (i + 1) ≫ cupCapN V n i = cupCapN V n i :=
  localN_word010 _ _ _ _ (cupCap_zigzag₁ V) n i hi

/-- **TL relation `Eᵢ₊₁EᵢEᵢ₊₁ = Eᵢ₊₁`**, every `n`. -/
theorem cupCapN_jij (n i : ℕ) (hi : i + 1 ≤ n) :
    cupCapN V n (i + 1) ≫ cupCapN V n i ≫ cupCapN V n (i + 1) = cupCapN V n (i + 1) :=
  localN_word101 _ _ _ _ (cupCap_zigzag₂ V) n i hi

/-- **TL relation: far commutation**, every `n`. -/
theorem cupCapN_far (n i j : ℕ) (hij : i + 2 ≤ j) (hj : j ≤ n) :
    cupCapN V n i ≫ cupCapN V n j = cupCapN V n j ≫ cupCapN V n i :=
  localN_far _ _ n i j hij hj

end Monoidal

/-! ## The Kauffman form from the fusion rule -/

section Span

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- **In a split two-dimensional algebra, `1` and `x` span** as soon as the two Schur scalars of
`x` differ by a unit: `c = a • 1 + b • x` with `b = (c₁ − c₂) u⁻¹`, `a = c₁ − b x₁`, where
`u = x₁ − x₂`. If also `c₁ − c₂` is a unit, so is `b`. No field, no fraction. -/
theorem span_of_algEquiv_prod (φ : A ≃ₐ[K] K × K) (x c : A) (u : Kˣ)
    (hu : (φ x).1 - (φ x).2 = u) (v : Kˣ) (hv : (φ c).1 - (φ c).2 = v) :
    c = ((φ c).1 - ((v * u⁻¹ : Kˣ) : K) * (φ x).1) • (1 : A) + ((v * u⁻¹ : Kˣ) : K) • x := by
  apply φ.injective
  have hinv : (u : K) * ↑u⁻¹ = 1 := u.mul_inv
  rw [map_add, map_smul, map_smul, map_one]
  ext
  · simp only [Prod.fst_add, Prod.smul_fst, Prod.fst_one, smul_eq_mul, mul_one]; ring
  · simp only [Prod.snd_add, Prod.smul_snd, Prod.snd_one, smul_eq_mul, mul_one, Units.val_mul]
    have h2 : (φ x).2 = (φ x).1 - u := by rw [← hu]; ring
    have h3 : (φ c).2 = (φ c).1 - v := by rw [← hv]; ring
    rw [h2, h3]
    linear_combination (v : K) * hinv

end Span

/-! ## Linear case: the loop value, `Eᵢ² = d Eᵢ`, and the forced loop value -/

section Linear

variable {K : Type*} [CommRing K]
variable {C : Type*} [Category C] [Preadditive C] [Linear K C] [MonoidalCategory C]
  [MonoidalPreadditive C] [MonoidalLinear K C] [BraidedCategory C] (X : C)

/-- `localN` at position `(n, i)` as a `K`-algebra map `End (X ⊗ X) → End (X^{⊗(n+2)})`. -/
noncomputable def localAlg : (n : ℕ) → ℕ → (End (X ⊗ X) →ₐ[K] End (tpow X (n + 1)))
  | 0, _ => AlgHom.id K _
  | m + 1, 0 => conjWhiskerRightAlgY X (tpow X m)
  | m + 1, i + 1 => (whiskerLeftAlg X (tpow X (m + 1))).comp (localAlg m i)

omit [BraidedCategory C] in
theorem localN_eq_localAlg (f : End (X ⊗ X)) :
    ∀ n i : ℕ, localN X f.asHom n i = (localAlg (K := K) X n i f).asHom
  | 0, _ => rfl
  | m + 1, 0 => rfl
  | m + 1, i + 1 => by
      rw [localN_succ_succ, localN_eq_localAlg f m i]; rfl

variable (V : C) [ExactPairing V V]

/-- The cup-cap as an element of `End (V ⊗ V)`. -/
noncomputable abbrev cupCapE : End (V ⊗ V) := End.of (cupCap V)

/-- The cup-cap on strands `i, i+1` as an element of `End (V^{⊗(n+2)})`. -/
noncomputable abbrev cupCapNE (n i : ℕ) : End (tpow V (n + 1)) := End.of (cupCapN V n i)

omit [MonoidalPreadditive C] [MonoidalLinear K C] [BraidedCategory C] in
/-- With loop value `η ≫ ε = d • 𝟙`, the two-strand cup-cap satisfies `e² = d e`. -/
theorem cupCap_sq (d : K) (hloop : η_ V V ≫ ε_ V V = d • 𝟙 (𝟙_ C)) :
    cupCapE V * cupCapE V = d • cupCapE V := by
  apply End.ext
  show (ε_ V V ≫ η_ V V) ≫ (ε_ V V ≫ η_ V V) = d • (ε_ V V ≫ η_ V V)
  rw [Category.assoc, ← Category.assoc (η_ V V), hloop, Linear.smul_comp, Linear.comp_smul,
    Category.id_comp]

omit [BraidedCategory C] in
/-- **TL relation `Eᵢ² = d Eᵢ`**, every `n`. -/
theorem cupCapN_sq (d : K) (hloop : η_ V V ≫ ε_ V V = d • 𝟙 (𝟙_ C)) (n i : ℕ) :
    cupCapNE V n i * cupCapNE V n i = d • cupCapNE V n i := by
  have h : ∀ j, cupCapNE V n j = localAlg (K := K) V n j (cupCapE V) :=
    fun j => End.ext (localN_eq_localAlg (K := K) V (cupCapE V) n j)
  rw [h, ← map_mul, cupCap_sq V d hloop, map_smul]

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
/-- The TL relations in `End (V^{⊗(n+2)})` as an algebra (where `x * y = y ≫ x`). -/
theorem cupCapNE_iji (n i : ℕ) (hi : i + 1 ≤ n) :
    cupCapNE V n i * cupCapNE V n (i + 1) * cupCapNE V n i = cupCapNE V n i := by
  apply End.ext
  simp only [End.mul_asHom, Category.assoc]; exact cupCapN_iji V n i hi

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem cupCapNE_jij (n i : ℕ) (hi : i + 1 ≤ n) :
    cupCapNE V n (i + 1) * cupCapNE V n i * cupCapNE V n (i + 1) = cupCapNE V n (i + 1) := by
  apply End.ext
  simp only [End.mul_asHom, Category.assoc]; exact cupCapN_jij V n i hi

/-- **Every crossing is of Kauffman form**, given the two-strand skein `β = a • 1 + b • e`. -/
theorem crossE_eq_skein (a b : K) (hskein : braidEnd V = a • 1 + b • cupCapE V) (n i : ℕ) :
    crossE V n i = a • 1 + b • cupCapNE V n i := by
  have hc : crossE V n i = localAlg (K := K) V n i (braidEnd V) := by
    apply End.ext
    show crossN V n i = _
    rw [crossN_eq_localN]
    exact localN_eq_localAlg (K := K) V (braidEnd V) n i
  have he : cupCapNE V n i = localAlg (K := K) V n i (cupCapE V) :=
    End.ext (localN_eq_localAlg (K := K) V (cupCapE V) n i)
  rw [hc, he, hskein, map_add, map_smul, map_smul, map_one]

/-- **The loop value is forced, every `n`.** In a `K`-linear braided category with `V` self-dual,
loop value `d` and a Kauffman-form braiding `β_{V,V} = a • 1 + b • e` (`b` a unit), the cup-caps
on any adjacent pair of strands of `V^{⊗(n+2)}` satisfy the TL relations, and the braid relation
of the crossings then forces (if `Eᵢ − Eᵢ₊₁` is faithful on scalars) `a` a unit, `q t = 1`,
`d = q + t` and every crossing `= (−b)(q − Eᵢ)`, with `q = −a b⁻¹`, `t = −b a⁻¹`. -/
theorem loopValue_cupCap (d a : K) (b : Kˣ) (hloop : η_ V V ≫ ε_ V V = d • 𝟙 (𝟙_ C))
    (hskein : braidEnd V = a • 1 + (b : K) • cupCapE V) (n i : ℕ) (hi : i + 1 ≤ n)
    (hfaith : ∀ k : K, k • (cupCapNE V n i - cupCapNE V n (i + 1)) = 0 → k = 0) :
    ∃ ha : IsUnit a, (-a * ↑b⁻¹) * (-(b : K) * ↑ha.unit⁻¹) = 1 ∧
      d = -a * ↑b⁻¹ + -(b : K) * ↑ha.unit⁻¹ ∧
      ∀ E : End (tpow V (n + 1)),
        a • (1 : End (tpow V (n + 1))) + (b : K) • E = (-(b : K)) • ((-a * ↑b⁻¹) • 1 - E) := by
  refine loopValue_of_braid a d b (cupCapN_sq V d hloop n i) (cupCapN_sq V d hloop n (i + 1))
    (cupCapNE_iji V n i hi) (cupCapNE_jij V n i hi) hfaith ?_
  rw [← crossE_eq_skein V a b hskein, ← crossE_eq_skein V a b hskein]
  apply End.ext
  simp only [End.mul_asHom, Category.assoc]
  exact crossN_braid V n i hi

/-- **The loop value is forced by the fusion rule, every `n`.** Given `End(V ⊗ V) ≃ₐ K × K`
(the fusion rule with Schur), with the two Schur scalars of the cup-cap differing by a unit `u`
and those of the braiding by a unit `v`, the braiding is of Kauffman form `a + b e` with `b`
a unit, so `loopValue_cupCap` applies: on `V^{⊗(n+2)}` the loop value is `d = q + t`, `q t = 1`. -/
theorem loopValue_cupCap_of_fusion (d : K) (hloop : η_ V V ≫ ε_ V V = d • 𝟙 (𝟙_ C))
    (φ : End (V ⊗ V) ≃ₐ[K] K × K) (u v : Kˣ)
    (hu : (φ (cupCapE V)).1 - (φ (cupCapE V)).2 = u)
    (hv : (φ (braidEnd V)).1 - (φ (braidEnd V)).2 = v) (n i : ℕ) (hi : i + 1 ≤ n)
    (hfaith : ∀ k : K, k • (cupCapNE V n i - cupCapNE V n (i + 1)) = 0 → k = 0) :
    ∃ (a : K) (b : Kˣ), braidEnd V = a • 1 + (b : K) • cupCapE V ∧
      ∃ ha : IsUnit a, (-a * ↑b⁻¹) * (-(b : K) * ↑ha.unit⁻¹) = 1 ∧
        d = -a * ↑b⁻¹ + -(b : K) * ↑ha.unit⁻¹ ∧
        ∀ E : End (tpow V (n + 1)),
          a • (1 : End (tpow V (n + 1))) + (b : K) • E = (-(b : K)) • ((-a * ↑b⁻¹) • 1 - E) := by
  have hs := span_of_algEquiv_prod φ (cupCapE V) (braidEnd V) u hu v hv
  exact ⟨_, v * u⁻¹, hs, loopValue_cupCap V d _ (v * u⁻¹) hloop hs n i hi hfaith⟩

end Linear

end QOU.MassTheory.BridgeACupCapTL

