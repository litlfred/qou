import HeckeTemperleyLieb.TLRectAddStrand
import HeckeTemperleyLieb.KaroubiTLSemisimple
import HeckeTemperleyLieb.BallotNumbers

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Every object `n` of `Karoubi (TLCat)` is a biproduct of Jones–Wenzl projectors (M6)

At generic `q` (every quantum integer `[k]`, `k ≥ 1`, a unit in the commutative ring `K`), the
object with `N` strands of the Karoubi envelope of the Temperley–Lieb category is a finite
biproduct of the **simple objects** `S s`: `S 0` is the empty object (zero strands) and
`S (s + 1)` is the Jones–Wenzl projector `p_s` on `s + 1` strands. The simple object with
`N − 2j` strands occurs `C(N, j) − C(N, j − 1)` times, the ballot number.

## How

Induction on `N`, through the strand-adding functor `addStrandK` (`TLRectAddStrand.lean`):
`N + 1` strands is `(N strands) ⊔ |`; the functor is additive, so it carries a decomposition
`⨁ S sⱼ` to `⨁ (S sⱼ ⊔ |)` (`Decomp.bind`); and each `S s ⊔ |` is decomposed by the fusion rule
(`fus`):

* `S 0 ⊔ | = S 1` (one strand, `p₀ = 1`);
* `S 1 ⊔ | = ι(p₀) ≅ p₁ ⊕ s₀` inside `TL₂` (M3, `fusionBiconeCap`), with the cap summand
  `s₀ = δ⁻¹ e₁ ≅ S 0` through the cup and the cap (`capIso0`);
* `S (m + 2) ⊔ | = ι(p_{m+1}) ≅ p_{m+2} ⊕ p_m` (M5, `fusionIsoRect`), using
  `p_s ⊔ | = ι(p_s)` (`addStrand_toEnd`).

So the multiplicities obey `m_{N+1}(t) = m_N(t − 1) + m_N(t + 1)`, the recursion of the path
counts `tlMult` on `ℕ`, which are the ballot numbers (`tlMult_ballot`).

## Main statements

Hypothesis `hg : ∀ k, IsUnit (qint δ (k + 1))`. Ring-first: `K` a commutative ring, `δ⁻¹` is
`Ring.inverse δ`, no field, no division.

* `Decomp hg X`: a decomposition of `X` into simple objects (inclusions, projections,
  `ιⱼ πⱼ = 𝟙`, `ιᵢ πⱼ = 0`, `∑ πⱼ ιⱼ = 𝟙`); `Decomp.isBilimit`: it is a biproduct.
* `decompT hg N : Decomp hg (T δ N)`, with `decompT_mult : mult t = tlMult N t`, and
  `decompT_s`: every summand has `s ≤ N`, `s ≡ N (mod 2)`.
* `isoBiproduct hg N : T δ N ≅ ⨁ (fun j => S hg ((decompT hg N).s j))`.
* `tlMult_ballot : (tlMult N (N − 2j) : ℤ) = ballot N j` for `2j ≤ N`.
* `hom_S_eq_zero`: `Hom(S s, S t) = 0` for `s ≠ t` (with `End (S (s+1)) ≃+* K`,
  `KaroubiTLSemisimple.endJWRectEquiv`, the multiplicities are intrinsic over a nontrivial `K`).
* `retractT`: every object `(n, e)` is a retract of `n` strands.
* Non-vacuity over `ℚ` at `δ = 5/2`: the multiplicities `1, 3, 2` for `N = 4`, the isomorphism
  for `N = 5`, `Hom(S 0, S 3) = 0`.

## Not proved here

That an arbitrary object `(n, e)` is itself a biproduct of simple objects. It is a summand of
`⨁ S sⱼ` (`retractT`, `isoBiproduct`), so `e` is an idempotent of
`End(⨁ S sⱼ) ≅ ∏ₜ Mat_{m(t)}(K)` (orthogonality and `End = K`); it splits as a sum of simple
objects iff each block idempotent is conjugate to a diagonal `0/1` matrix, which holds over a
field or a local ring but fails over a general commutative ring (an idempotent scalar `c ∉ {0, 1}`
gives the summand `c · p_s`). The ring-first statement is therefore the one above.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.KaroubiTLDecomp

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open QOU.HeckeTemperleyLieb.KaroubiTLFusion

universe u

variable {K : Type u} [CommRing K] {δ : K}

/-! ## Objects -/

variable (δ) in
/-- The object `n` of `TLCat` with the identity idempotent: `n` strands, no projector. -/
abbrev T (N : ℕ) : Karoubi (TLCat K δ) := (toKaroubi _).obj (obj δ N)

section Simple

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

include hg in
theorem hgB (n : ℕ) : ∀ k ≤ n, IsUnit (qint δ (k + 1)) := fun k _ => hg k

/-- The simple objects, indexed by strand count: `S 0` is the empty object (zero strands), and
`S (s + 1)` is the Jones–Wenzl projector `p_s` on `s + 1` strands. -/
noncomputable def S : ℕ → Karoubi (TLCat K δ)
  | 0 => T δ 0
  | s + 1 => jwR δ s (hgB hg s)

/-- A decomposition of an object of `Karoubi (TLCat)` into simple objects `S sⱼ`: inclusions and
projections with `ιⱼ πⱼ = 𝟙`, `ιᵢ πⱼ = 0` for `i ≠ j`, and `∑ πⱼ ιⱼ = 𝟙`. These are the data of
a biproduct (`Decomp.isBilimit`). -/
structure Decomp (X : Karoubi (TLCat K δ)) where
  /-- The index set of the summands. -/
  J : Type
  [fin : Fintype J]
  [dec : DecidableEq J]
  /-- The strand count of each summand. -/
  s : J → ℕ
  /-- The inclusions. -/
  ι : ∀ j, S hg (s j) ⟶ X
  /-- The projections. -/
  π : ∀ j, X ⟶ S hg (s j)
  ι_π : ∀ j, ι j ≫ π j = 𝟙 _
  ι_π_ne : ∀ i j, i ≠ j → ι i ≫ π j = 0
  total : ∑ j, π j ≫ ι j = 𝟙 X

attribute [instance] Decomp.fin Decomp.dec

variable {hg}

omit hg in
theorem sum_sandwich {C : Type*} [Category C] [Preadditive C] {J : Type*} [Fintype J]
    {W X Y Z : C} {A : J → C} (a : W ⟶ X) (π : ∀ j, X ⟶ A j) (ι : ∀ j, A j ⟶ Y) (c : Y ⟶ Z) :
    ∑ j, (a ≫ π j) ≫ ι j ≫ c = a ≫ (∑ j, π j ≫ ι j) ≫ c := by
  simp [Preadditive.comp_sum, Preadditive.sum_comp]

/-- The number of summands with `t` strands. -/
def Decomp.mult {X : Karoubi (TLCat K δ)} (D : Decomp hg X) (t : ℕ) : ℕ :=
  ∑ j, if D.s j = t then 1 else 0

/-- Transport of a decomposition along an isomorphism. -/
noncomputable def Decomp.ofIso {X Y : Karoubi (TLCat K δ)} (D : Decomp hg X) (e : X ≅ Y) :
    Decomp hg Y where
  J := D.J
  s := D.s
  ι j := D.ι j ≫ e.hom
  π j := e.inv ≫ D.π j
  ι_π j := by simp [D.ι_π]
  ι_π_ne i j h := by simp [D.ι_π_ne i j h]
  total := by
    rw [sum_sandwich e.inv D.π D.ι e.hom, D.total, Category.id_comp, e.inv_hom_id]

theorem Decomp.ofIso_mult {X Y : Karoubi (TLCat K δ)} (D : Decomp hg X) (e : X ≅ Y) (t : ℕ) :
    (D.ofIso e).mult t = D.mult t := rfl

variable (hg) in
/-- A simple object is its own decomposition. -/
noncomputable def Decomp.single (s : ℕ) : Decomp hg (S hg s) where
  J := Unit
  s _ := s
  ι _ := 𝟙 _
  π _ := 𝟙 _
  ι_π _ := Category.comp_id _
  ι_π_ne i j h := absurd (Subsingleton.elim i j) h
  total := by simp

theorem Decomp.single_mult (s t : ℕ) : (Decomp.single hg s).mult t = if s = t then 1 else 0 := by
  simp only [Decomp.mult, Decomp.single, Finset.univ_unique, Finset.sum_singleton]

/-- A decomposition of a binary biproduct from decompositions of its two summands. -/
noncomputable def Decomp.ofBinary {X A B : Karoubi (TLCat K δ)} (DA : Decomp hg A)
    (DB : Decomp hg B) {b : BinaryBicone A B} (hb : b.IsBilimit) (e : X ≅ b.pt) : Decomp hg X where
  J := DA.J ⊕ DB.J
  s := Sum.elim DA.s DB.s
  ι := fun
    | .inl j => DA.ι j ≫ b.inl ≫ e.inv
    | .inr j => DB.ι j ≫ b.inr ≫ e.inv
  π := fun
    | .inl j => e.hom ≫ b.fst ≫ DA.π j
    | .inr j => e.hom ≫ b.snd ≫ DB.π j
  ι_π := fun
    | .inl j => by simp [DA.ι_π]
    | .inr j => by simp [DB.ι_π]
  ι_π_ne := fun
    | .inl i, .inl j, h => by simp [DA.ι_π_ne i j (fun e => h (e ▸ rfl))]
    | .inl i, .inr j, _ => by simp
    | .inr i, .inl j, _ => by simp
    | .inr i, .inr j, h => by simp [DB.ι_π_ne i j (fun e => h (e ▸ rfl))]
  total := by
    rw [Fintype.sum_sum_type]
    have hA := sum_sandwich (e.hom ≫ b.fst) DA.π DA.ι (b.inl ≫ e.inv)
    have hB := sum_sandwich (e.hom ≫ b.snd) DB.π DB.ι (b.inr ≫ e.inv)
    simp only [Category.assoc] at hA hB ⊢
    rw [hA, hB, DA.total, DB.total, Category.id_comp, Category.id_comp, ← Preadditive.comp_add,
      ← Category.assoc b.fst, ← Category.assoc b.snd, ← Preadditive.add_comp,
      IsBilimit.binary_total hb, Category.id_comp, e.hom_inv_id]

theorem Decomp.ofBinary_mult {X A B : Karoubi (TLCat K δ)} (DA : Decomp hg A)
    (DB : Decomp hg B) {b : BinaryBicone A B} (hb : b.IsBilimit) (e : X ≅ b.pt) (t : ℕ) :
    (Decomp.ofBinary DA DB hb e).mult t = DA.mult t + DB.mult t := by
  simp only [Decomp.mult, Decomp.ofBinary, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]

/-- **Refining a decomposition through an additive functor.** If `X = ⨁ S sⱼ` and every
`F (S s)` has a decomposition, then so does `F X`: compose the inclusions and projections. -/
noncomputable def Decomp.bind (F : Karoubi (TLCat K δ) ⥤ Karoubi (TLCat K δ)) [F.Additive]
    {X : Karoubi (TLCat K δ)} (D : Decomp hg X) (E : ∀ s, Decomp hg (F.obj (S hg s))) :
    Decomp hg (F.obj X) where
  J := Σ j : D.J, (E (D.s j)).J
  s x := (E (D.s x.1)).s x.2
  ι x := (E (D.s x.1)).ι x.2 ≫ F.map (D.ι x.1)
  π x := F.map (D.π x.1) ≫ (E (D.s x.1)).π x.2
  ι_π x := by
    rw [Category.assoc, ← Category.assoc (F.map _), ← F.map_comp, D.ι_π, F.map_id,
      Category.id_comp, (E _).ι_π]
  ι_π_ne x y hxy := by
    obtain ⟨j, i⟩ := x
    obtain ⟨j', i'⟩ := y
    by_cases hj : j = j'
    · subst hj
      have hi : i ≠ i' := fun h => hxy (by rw [h])
      dsimp only
      rw [Category.assoc, ← Category.assoc (F.map _), ← F.map_comp, D.ι_π, F.map_id,
        Category.id_comp, (E _).ι_π_ne _ _ hi]
    · dsimp only
      rw [Category.assoc, ← Category.assoc (F.map _), ← F.map_comp, D.ι_π_ne _ _ hj,
        F.map_zero, zero_comp, comp_zero]
  total := by
    rw [Fintype.sum_sigma]
    have h : ∀ j : D.J, ∑ i, (F.map (D.π j) ≫ (E (D.s j)).π i) ≫ (E (D.s j)).ι i ≫ F.map (D.ι j)
        = F.map (D.π j ≫ D.ι j) := by
      intro j
      rw [sum_sandwich, (E _).total, Category.id_comp, F.map_comp]
    simp only [h]
    rw [← F.map_sum, D.total, F.map_id]

theorem Decomp.bind_mult (F : Karoubi (TLCat K δ) ⥤ Karoubi (TLCat K δ)) [F.Additive]
    {X : Karoubi (TLCat K δ)} (D : Decomp hg X) (E : ∀ s, Decomp hg (F.obj (S hg s))) (t : ℕ) :
    (D.bind F E).mult t = ∑ j, (E (D.s j)).mult t := by
  simp only [Decomp.mult, Decomp.bind, Fintype.sum_sigma]

end Simple


/-! ## The fusion step: adding a strand to a simple object -/

section Fusion

/-- An idempotent equal to another gives the same Karoubi object. -/
def isoOfEqP {X : TLCat K δ} {p q : X ⟶ X} (hp : p ≫ p = p) (hq : q ≫ q = q) (h : p = q) :
    (⟨X, p, hp⟩ : Karoubi (TLCat K δ)) ≅ ⟨X, q, hq⟩ := by
  subst h; exact Iso.refl _

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

include hg in
theorem inv_delta' : Ring.inverse δ * δ = 1 := by
  have h := hg 1
  rw [show (1 + 1 : ℕ) = 2 from rfl, qint_two] at h
  exact Ring.inverse_mul_cancel _ h

include hg in
/-- The cap summand of `ι(p₀)` on two strands is `δ⁻¹ (cap ≫ cup)`. -/
theorem capObj0_p : ((kar δ 1).obj (capObj δ 0 (hgB hg 1))).p =
    Ring.inverse δ • (capH (δ := δ) 0 ≫ cupH 0) := by
  show (toEnd δ 1 (capI 0)).asHom = _
  rw [cap_eq_zero (hgB hg 1), map_smul, End.smul_asHom, capH_cupH]

/-- **The cap summand `s₀ = δ⁻¹ e₁` on two strands is the empty object `S 0`.** The maps are the
cap `2 ⟶ 0` and `δ⁻¹` times the cup: cap then cup is `δ s₀`, and cup then cap is a closed loop,
`δ`. -/
noncomputable def capIso0 : (kar δ 1).obj (capObj δ 0 (hgB hg 1)) ≅ S hg 0 where
  hom := ⟨capH 0, by
    show ((kar δ 1).obj (capObj δ 0 (hgB hg 1))).p ≫ capH 0 ≫ 𝟙 _ = capH 0
    rw [capObj0_p hg, Category.comp_id, Linear.smul_comp, Category.assoc, cupH_capH,
      Linear.comp_smul, Category.comp_id, smul_smul, inv_delta' hg, one_smul]⟩
  inv := ⟨Ring.inverse δ • cupH 0, by
    show 𝟙 _ ≫ (Ring.inverse δ • cupH (δ := δ) 0) ≫ ((kar δ 1).obj (capObj δ 0 (hgB hg 1))).p =
      Ring.inverse δ • cupH 0
    rw [capObj0_p hg, Category.id_comp, Linear.smul_comp, Linear.comp_smul, ← Category.assoc,
      cupH_capH, Linear.smul_comp, Category.id_comp, smul_smul, smul_smul, mul_assoc,
      inv_delta' hg, mul_one]⟩
  hom_inv_id := Karoubi.hom_ext _ _ (by
    show capH (δ := δ) 0 ≫ (Ring.inverse δ • cupH 0) = ((kar δ 1).obj (capObj δ 0 (hgB hg 1))).p
    rw [capObj0_p hg, Linear.comp_smul])
  inv_hom_id := Karoubi.hom_ext _ _ (by
    show (Ring.inverse δ • cupH (δ := δ) 0) ≫ capH 0 = 𝟙 _
    rw [Linear.smul_comp, cupH_capH, smul_smul, inv_delta' hg, one_smul])

/-- Adding a strand to the empty object gives one strand, which is `p₀ = 1`. -/
noncomputable def addIso0 : S hg 1 ≅ (addStrandK K δ).obj (S hg 0) :=
  isoOfEqP (X := obj δ 1) _ _ (by
    show (toEnd δ 0 (jw δ 0)).asHom = (addStrand K δ).map (𝟙 (obj δ 0))
    rw [CategoryTheory.Functor.map_id]
    exact toEnd_one δ 0)

/-- **`p_s ⊔ | = ι(p_s)`.** Adding a strand to the Jones–Wenzl projector on `s + 1` strands
gives the projector `ι(p_s)` of `TL_{s+2}` (`addStrand_toEnd`). -/
noncomputable def addIsoSucc (s : ℕ) (h : ∀ k ≤ s + 1, IsUnit (qint δ (k + 1))) :
    (addStrandK K δ).obj (S hg (s + 1)) ≅ (kar δ (s + 1)).obj (iPObj δ s h) :=
  isoOfEqP (X := obj δ (s + 2)) _ _ (addStrand_toEnd s (jw δ s))

/-- Adding a strand to `n` bare strands gives `n + 1` bare strands. -/
noncomputable def addIsoT (N : ℕ) : (addStrandK K δ).obj (T δ N) ≅ T δ (N + 1) :=
  isoOfEqP (X := obj δ (N + 1)) _ _ (CategoryTheory.Functor.map_id _ _)

/-- **The fusion rule as a decomposition.** `S s ⊔ |` decomposes as `S (s + 1) ⊕ S (s − 1)`
(only `S 1` for `s = 0`): for `s = 0` this is `p₀ = 1`; for `s = 1` it is the one-algebra fusion
rule `ι(p₀) ≅ p₁ ⊕ s₀` (M3) with `s₀ ≅ S 0` (`capIso0`); for `s ≥ 2` it is `fusionIsoRect` (M5). -/
noncomputable def fus : ∀ s, Decomp hg ((addStrandK K δ).obj (S hg s))
  | 0 => (Decomp.single hg 1).ofIso (addIso0 hg)
  | 1 => Decomp.ofBinary (X := (addStrandK K δ).obj (S hg 1)) (Decomp.single hg 2)
      ((Decomp.single hg 0).ofIso (capIso0 hg).symm)
      (karBicone_isBilimit 1 (fusionBiconeCap_isBilimit 0 (hgB hg 1)))
      (addIsoSucc hg 0 (hgB hg 1))
  | m + 2 => Decomp.ofBinary (X := (addStrandK K δ).obj (S hg (m + 2)))
      (Decomp.single hg (m + 3)) (Decomp.single hg (m + 1))
      (fusionBiconeRect_isBilimit m (hgB hg (m + 2)))
      (addIsoSucc hg (m + 1) (hgB hg (m + 2)))

theorem fus_mult (s t : ℕ) :
    (fus hg s).mult t = (if s + 1 = t then 1 else 0) + (if s = t + 1 then 1 else 0) := by
  match s with
  | 0 => rw [fus, Decomp.ofIso_mult, Decomp.single_mult]; split_ifs <;> simp_all
  | 1 =>
    rw [fus, Decomp.ofBinary_mult, Decomp.ofIso_mult, Decomp.single_mult, Decomp.single_mult]
    split_ifs <;> omega
  | m + 2 =>
    rw [fus, Decomp.ofBinary_mult, Decomp.single_mult, Decomp.single_mult]
    split_ifs <;> omega

end Fusion


/-! ## The multiplicities -/

/-- The number of paths of length `N` on `ℕ` from `0` to `t` with steps `±1`: the multiplicity
of the simple object with `t` strands in `N` strands. -/
def tlMult : ℕ → ℕ → ℕ
  | 0, t => if t = 0 then 1 else 0
  | N + 1, 0 => tlMult N 1
  | N + 1, t + 1 => tlMult N t + tlMult N (t + 2)

theorem tlMult_succ (N t : ℕ) :
    tlMult (N + 1) t = (if t = 0 then 0 else tlMult N (t - 1)) + tlMult N (t + 1) := by
  cases t with
  | zero => simp [tlMult]
  | succ t => simp [tlMult]

/-- No summand has more strands than the object. -/
theorem tlMult_eq_zero_of_lt : ∀ {N t : ℕ}, N < t → tlMult N t = 0
  | 0, t, h => by simp [tlMult]; omega
  | N + 1, 0, h => absurd h (by omega)
  | N + 1, t + 1, h => by
    rw [tlMult, tlMult_eq_zero_of_lt (by omega), tlMult_eq_zero_of_lt (by omega)]

/-- Every summand has the parity of the object. -/
theorem tlMult_eq_zero_of_odd : ∀ {N t : ℕ}, (N + t) % 2 = 1 → tlMult N t = 0
  | 0, t, h => by simp [tlMult]; omega
  | N + 1, 0, h => by rw [tlMult, tlMult_eq_zero_of_odd (by omega)]
  | N + 1, t + 1, h => by
    rw [tlMult, tlMult_eq_zero_of_odd (by omega), tlMult_eq_zero_of_odd (by omega)]

/-- **The multiplicities are the ballot numbers.** The simple object with `N − 2j` strands
occurs `C(N, j) − C(N, j − 1)` times in `N` strands (`QOU.Mathlib.ballot`): both satisfy the
Pascal-type recursion `m_{N+1} = m_N(· − 1) + m_N(· + 1)`, and at the boundary `N − 2j = 0` the
missing term is `ballot (2i+1) (i+1) = 0` (`ballot_boundary_zero`). -/
theorem tlMult_ballot : ∀ (N j : ℕ), 2 * j ≤ N → (tlMult N (N - 2 * j) : ℤ) = QOU.Mathlib.ballot N j
  | 0, 0, _ => by simp [tlMult]
  | 0, j + 1, h => absurd h (by omega)
  | N + 1, 0, _ => by
    rw [show N + 1 - 2 * 0 = N + 1 by omega, tlMult, tlMult_eq_zero_of_lt (N := N) (t := N + 2)
      (by omega)]
    have := tlMult_ballot N 0 (by omega)
    rw [show N - 2 * 0 = N by omega] at this
    push_cast; rw [this]; simp
  | N + 1, i + 1, h => by
    rw [QOU.Mathlib.ballot_succ_succ]
    by_cases hN : N = 2 * i + 1
    · subst hN
      rw [show 2 * i + 1 + 1 - 2 * (i + 1) = 0 by omega, tlMult, QOU.Mathlib.ballot_boundary_zero,
        ← tlMult_ballot (2 * i + 1) i (by omega), show 2 * i + 1 - 2 * i = 1 by omega]
      simp
    · obtain ⟨t, ht⟩ : ∃ t, N + 1 - 2 * (i + 1) = t + 1 := ⟨N - 2 * (i + 1), by omega⟩
      rw [ht, tlMult, ← tlMult_ballot N (i + 1) (by omega), ← tlMult_ballot N i (by omega),
        show N - 2 * (i + 1) = t by omega, show N - 2 * i = t + 2 by omega]
      push_cast; ring

/-! ## Every `n` strands is a biproduct of simple objects -/

section Main

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- **M6: the decomposition of `N` strands**, by induction on `N`: `0` strands is `S 0`; and if
`N` strands is `⨁ S sⱼ`, then `N + 1` strands is `(N strands) ⊔ |  = ⨁ (S sⱼ ⊔ |)`, and each
`S sⱼ ⊔ |` is `S (sⱼ + 1) ⊕ S (sⱼ − 1)` by the fusion rule (`fus`). -/
noncomputable def decompT : ∀ N, Decomp hg (T δ N)
  | 0 => Decomp.single hg 0
  | N + 1 => ((decompT N).bind (addStrandK K δ) (fus hg)).ofIso (addIsoT N)

/-- **The multiplicities of the decomposition of `N` strands are `tlMult N`**, the path counts
(equivalently the ballot numbers, `tlMult_ballot`). -/
theorem decompT_mult : ∀ N t, (decompT hg N).mult t = tlMult N t
  | 0, t => by rw [decompT, Decomp.single_mult, tlMult]; split_ifs <;> simp_all
  | N + 1, t => by
    rw [decompT, Decomp.ofIso_mult, Decomp.bind_mult, tlMult_succ]
    simp only [fus_mult, Finset.sum_add_distrib]
    have h1 : (∑ j, if (decompT hg N).s j + 1 = t then 1 else 0) =
        if t = 0 then 0 else (decompT hg N).mult (t - 1) := by
      split_ifs with ht
      · simp [ht]
      · rw [Decomp.mult]
        refine Finset.sum_congr rfl fun j _ => ?_
        by_cases h : (decompT hg N).s j = t - 1
        · rw [if_pos (by omega), if_pos h]
        · rw [if_neg (by omega), if_neg h]
    rw [h1, ← decompT_mult N (t + 1), ← decompT_mult N (t - 1)]
    rfl

/-- The summands of `N` strands have at most `N` strands, of the parity of `N`. -/
theorem decompT_s (N : ℕ) (j : (decompT hg N).J) :
    (decompT hg N).s j ≤ N ∧ ((decompT hg N).s j + N) % 2 = 0 := by
  have hpos : 0 < (decompT hg N).mult ((decompT hg N).s j) := by
    rw [Decomp.mult]
    exact Finset.sum_pos' (fun _ _ => by positivity) ⟨j, Finset.mem_univ _, by simp⟩
  rw [decompT_mult] at hpos
  refine ⟨?_, ?_⟩
  · by_contra h; rw [tlMult_eq_zero_of_lt (by omega)] at hpos; omega
  · by_contra h; rw [tlMult_eq_zero_of_odd (by omega)] at hpos; omega

/-- The bicone of a decomposition. -/
noncomputable def Decomp.bicone {X : Karoubi (TLCat K δ)} (D : Decomp hg X) :
    Bicone (fun j => S hg (D.s j)) where
  pt := X
  π := D.π
  ι := D.ι
  ι_π j j' := by
    split_ifs with h
    · subst h; rw [D.ι_π, eqToHom_refl]
    · exact D.ι_π_ne j j' h

/-- A decomposition is a biproduct. -/
noncomputable def Decomp.isBilimit {X : Karoubi (TLCat K δ)} (D : Decomp hg X) :
    (D.bicone).IsBilimit :=
  isBilimitOfTotal _ D.total

theorem Decomp.hasBiproduct {X : Karoubi (TLCat K δ)} (D : Decomp hg X) :
    HasBiproduct (fun j => S hg (D.s j)) :=
  HasBiproduct.mk ⟨_, D.isBilimit⟩

/-- **M6, the decomposition theorem for `Karoubi (TLCat)` at generic `q`.** Over a commutative
ring in which every quantum integer `[k]`, `k ≥ 1`, is a unit, the object `N` (with the identity
idempotent) of the Karoubi envelope of the Temperley–Lieb category is a finite biproduct of the
simple objects `S s` (`S 0` the empty object, `S (s + 1)` the Jones–Wenzl projector `p_s`),
with `s ≤ N`, `s ≡ N (mod 2)` (`decompT_s`), and the simple object with `t` strands occurring
`tlMult N t` times (`decompT_mult`); for `t = N − 2j` that is the ballot number
`C(N, j) − C(N, j − 1)` (`tlMult_ballot`). -/
noncomputable def isoBiproduct (N : ℕ) :
    letI := (decompT hg N).hasBiproduct
    T δ N ≅ ⨁ (fun j => S hg ((decompT hg N).s j)) :=
  letI := (decompT hg N).hasBiproduct
  biproduct.uniqueUpToIso _ (decompT hg N).isBilimit

/-- Every object `(n, e)` of the Karoubi envelope is a retract of `n` strands, hence a retract of
a finite biproduct of simple objects (`isoBiproduct`). -/
noncomputable def retractT (P : Karoubi (TLCat K δ)) :
    { ie : (P ⟶ T δ P.X.n) × (T δ P.X.n ⟶ P) // ie.1 ≫ ie.2 = 𝟙 P } :=
  ⟨(⟨P.p, by simp [P.idem]⟩, ⟨P.p, by simp [P.idem]⟩), Karoubi.hom_ext _ _ (by simp [P.idem])⟩

/-- **The simple objects are pairwise orthogonal:** `Hom(S s, S t) = 0` for `s ≠ t`. For two
projectors this is `hom_jwR_eq_zero`. Between the empty object and `p_b` (`b + 1` strands), every
diagram has a cup on two neighbouring top points (resp. a cap on two neighbouring bottom points),
which `p_b` kills when `b ≥ 1`; for `b = 0` there is no diagram between `0` and `1` strands. -/
theorem hom_S_eq_zero {s t : ℕ} (hst : s ≠ t) (g : S hg s ⟶ S hg t) : g = 0 := by
  match s, t, hst, g with
  | 0, 0, h, _ => exact absurd rfl h
  | a + 1, b + 1, h, g =>
    exact KaroubiTLSemisimple.hom_jwR_eq_zero δ (by omega) (hgB hg a) (hgB hg b) g
  | 0, b + 1, _, g =>
    apply Karoubi.hom_ext
    have hc : 𝟙 (obj δ 0) ≫ g.f ≫ (toEnd δ b (jw δ b)).asHom = g.f := g.comm
    rw [Category.id_comp] at hc
    rw [← hc, eq_sum_dg δ g.f, Preadditive.sum_comp]
    refine (Finset.sum_eq_zero fun (d : RTL.TLDiagram 0 (b + 1)) _ => ?_).trans rfl
    obtain ⟨i, hi, hcup⟩ := rect_exists_top_cup d (by omega)
    rcases Nat.eq_zero_or_pos b with hb | hb
    · omega
    rw [Linear.smul_comp, KaroubiTLSemisimple.cup_comp_jw δ hb (hgB hg b) d hi hcup,
      smul_zero]
  | a + 1, 0, _, g =>
    apply Karoubi.hom_ext
    let f : obj δ (a + 1) ⟶ obj δ 0 := g.f
    have hc : (toEnd δ a (jw δ a)).asHom ≫ f ≫ 𝟙 (obj δ 0) = f := g.comm
    rw [Category.comp_id] at hc
    show f = 0
    rw [← hc, eq_sum_dg δ f, Preadditive.comp_sum]
    refine (Finset.sum_eq_zero fun (d : RTL.TLDiagram (a + 1) 0) _ => ?_).trans rfl
    obtain ⟨c, hc', hcap⟩ := rect_exists_bot_cap d (by omega)
    rcases Nat.eq_zero_or_pos a with ha | ha
    · omega
    rw [Linear.comp_smul, KaroubiTLSemisimple.jw_comp_cap δ ha (hgB hg a) d hc' hcap,
      smul_zero]

end Main

/-! ## Non-vacuity -/

section NonVacuity

/-- At `δ = 5/2` (`q = 2`) every `[k]`, `k ≥ 1`, is a unit. -/
theorem hg52 : ∀ k, IsUnit (qint (5 / 2 : ℚ) (k + 1)) :=
  fun k => isUnit_qint_succ _ (by norm_num) k

/-- Over `ℚ` at `δ = 5/2`, four strands decompose with multiplicities `1, 3, 2` of
`p₃` (4 strands), `p₁` (2 strands) and the empty object: the ballot numbers of `N = 4`. -/
example : (decompT hg52 4).mult 4 = 1 ∧ (decompT hg52 4).mult 2 = 3 ∧
    (decompT hg52 4).mult 0 = 2 := by
  simp only [decompT_mult]; decide

/-- The isomorphism of five strands with a biproduct of simple objects exists at `δ = 5/2`. -/
noncomputable example :
    letI := (decompT hg52 5).hasBiproduct
    T (5 / 2 : ℚ) 5 ≅ ⨁ (fun j => S hg52 ((decompT hg52 5).s j)) :=
  isoBiproduct hg52 5

/-- `Hom(S 0, S 3) = 0` at `δ = 5/2`: the empty object is orthogonal to `p₂`. -/
example (g : S hg52 0 ⟶ S hg52 3) : g = 0 := hom_S_eq_zero hg52 (by norm_num) g

end NonVacuity

end QOU.HeckeTemperleyLieb.KaroubiTLDecomp
