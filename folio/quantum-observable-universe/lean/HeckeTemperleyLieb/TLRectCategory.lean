import HeckeTemperleyLieb.TLRectDiagrams
import HeckeTemperleyLieb.TemperleyLiebMarkovNondegenerate
import Mathlib.CategoryTheory.Linear.Basic


/-!
# The rectangular Temperley–Lieb category `TLCat K δ` (milestones M4a and M4c)

Over a commutative ring `K` with loop value `δ`, the **Temperley–Lieb category** has objects
the strand counts `n ∈ ℕ` and morphisms `n ⟶ m` the `K`-linear combinations of planar
matchings `n → m` (`RTL.TLDiagram n m`). Composition stacks diagrams and multiplies by `δ` for
every closed loop (`RTL.compLin`).

## Main statements

* `TLCat K δ` with `Category`, `Preadditive` and `Linear K` instances (M4a). Associativity is
  the corpus theorem `RTL.Assoc.compLin_assoc_all`. The unit laws come from the general
  diagram-level identity law `TLRect.id_comp_diag`, `TLRect.comp_id_diag`
  (`TLRectDiagrams.lean`), which holds for all strand counts.
* `dg d` is the basis morphism of a diagram, and `dg_comp` says
  `dg d₁ ≫ dg d₂ = δ^L • dg e` when stacking gives `e` with `L` loops.
* `toEnd δ n : TLFin K δ n →ₐ[K] End (obj (n + 1))`, the algebra map `eᵢ ↦ Uᵢ` (M4c, the map
  only). It exists because the generator diagrams satisfy the Temperley–Lieb relations:
  `Uᵢ ≫ Uᵢ = δ • Uᵢ`, `Uᵢ ≫ Uᵢ₊₁ ≫ Uᵢ = Uᵢ`, `Uᵢ₊₁ ≫ Uᵢ ≫ Uᵢ₊₁ = Uᵢ₊₁`, and
  `Uᵢ ≫ Uⱼ = Uⱼ ≫ Uᵢ` for `|i − j| ≥ 2`, each computed as a stacking of diagrams in
  `TLRectDiagrams.lean`.
* The cup `n ⟶ n + 2` and cap `n + 2 ⟶ n` (`cupH`, `capH`): `cupH ≫ capH = δ • 𝟙`,
  `capH ≫ cupH = toEnd(e_{n})` on `n + 2` strands, and both commute with the image of
  `TL_{n}` acting on the first `n` strands (`toEnd_comp_cupH`, `capH_comp_toEnd`). These are the
  inputs of milestone M5 (`KaroubiTLFusion.lean`).

## Not proved here

The bridge `TLFin K δ n → End (n + 1)` is constructed here as an algebra map; its bijectivity
(`toEndEquiv`) is proved in `TLRectBridge.lean`.
No monoidal structure (M4b).

No `sorry`, no axiom.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRect

open CategoryTheory RTL RTL.Assoc
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

universe u

/-- The objects of the rectangular Temperley–Lieb category: strand counts. A structure, so that
`ℕ`'s order category is not picked up. -/
structure TLCat (K : Type u) [CommRing K] (δ : K) : Type where
  /-- The number of strands. -/
  n : ℕ

variable {K : Type u} [CommRing K] (δ : K)

/-- The object with `n` strands. -/
abbrev obj (n : ℕ) : TLCat K δ := ⟨n⟩

/-- **M4a: the Temperley–Lieb category.** Morphisms `n ⟶ m` are `K`-valued functions on the
diagrams `n → m`; composition is stacking with loop value `δ`. Associativity is the corpus
theorem `compLin_assoc_all`; the unit laws are the general identity law. -/
instance : Category.{u} (TLCat K δ) where
  Hom X Y := RTL.Hom (𝕜 := K) X.n Y.n
  id X := idHom (𝕜 := K) X.n
  comp f g := compLin δ f g
  id_comp f := compLin_id_left δ (fun d => id_comp_diag d) f
  comp_id f := compLin_id_right δ (fun d => comp_id_diag d) f
  assoc f g h := compLin_assoc_all δ f g h

variable {δ}

theorem comp_def {X Y Z : TLCat K δ} (f : X ⟶ Y) (g : Y ⟶ Z) : f ≫ g = compLin δ f g := rfl

theorem id_def (X : TLCat K δ) : 𝟙 X = idHom (𝕜 := K) X.n := rfl

/-- **M4a: preadditive.** Hom sets are the pointwise groups of functions on diagrams;
composition is bilinear because `compLin` is a finite sum of products. -/
instance (X Y : TLCat K δ) : AddCommGroup (X ⟶ Y) :=
  inferInstanceAs (AddCommGroup (TLDiagram X.n Y.n → K))

instance (X Y : TLCat K δ) : Module K (X ⟶ Y) :=
  inferInstanceAs (Module K (TLDiagram X.n Y.n → K))

theorem hom_add_apply {X Y : TLCat K δ} (f g : X ⟶ Y) (d : TLDiagram X.n Y.n) :
    (f + g) d = f d + g d := rfl

theorem hom_smul_apply {X Y : TLCat K δ} (r : K) (f : X ⟶ Y) (d : TLDiagram X.n Y.n) :
    (r • f) d = r * f d := rfl

instance : Preadditive (TLCat K δ) where
  add_comp X Y Z f f' g := by
    show compLin δ (f + f') g = compLin δ f g + compLin δ f' g
    funext e
    simp only [compLin, hom_add_apply, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  comp_add X Y Z f g g' := by
    show compLin δ f (g + g') = compLin δ f g + compLin δ f g'
    funext e
    simp only [compLin, hom_add_apply, Pi.add_apply, mul_add, add_mul, Finset.sum_add_distrib]

/-- **M4a: `K`-linear.** Scalars pull out of either side of a composite. -/
instance : Linear K (TLCat K δ) where
  smul_comp X Y Z r f g := by
    show compLin δ (r • f) g = r • compLin δ f g
    funext e
    simp only [compLin, hom_smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
  comp_smul X Y Z f r g := by
    show compLin δ f (r • g) = r • compLin δ f g
    funext e
    simp only [compLin, hom_smul_apply, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    ring

/-! ## Diagram basis morphisms -/

/-- The basis morphism of a single diagram. -/
def dg {n m : ℕ} (d : TLDiagram n m) : obj δ n ⟶ obj δ m := fun e => if e = d then 1 else 0

theorem id_eq_dg (n : ℕ) : 𝟙 (obj δ n) = dg (TLDiagram.id n) := rfl

/-- **Stacking two diagrams.** If `d₁` then `d₂` stacks to `e` with `L` closed loops, then
`dg d₁ ≫ dg d₂ = δ^L • dg e`: the double sum defining the composite has one nonzero term. -/
theorem dg_comp {n m k : ℕ} {d1 : TLDiagram n m} {d2 : TLDiagram m k} {e : TLDiagram n k} {L : ℕ}
    (h : d1.comp d2 = some (e, L)) : dg (δ := δ) d1 ≫ dg d2 = δ ^ L • dg e := by
  funext x
  show compLin δ (dg d1) (dg d2) x = δ ^ L * (if x = e then 1 else 0)
  simp only [compLin, dg, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, mul_ite, mul_one, mul_zero, coef, h]
  by_cases hx : x = e
  · subst hx; simp
  · simp [hx, Ne.symm hx]

/-! ## The Temperley–Lieb relations for the generator diagrams -/

section Relations

variable {N : ℕ}

/-- `Uᵢ` as a morphism. -/
abbrev Uh (N i : ℕ) (h : i + 1 < N) : obj δ N ⟶ obj δ N := dg (U N i h)

theorem Uh_congr {i j : ℕ} (hij : i = j) (hi : i + 1 < N) (hj : j + 1 < N) :
    Uh (δ := δ) N i hi = Uh N j hj := by subst hij; rfl

theorem Uh_sq {i : ℕ} (h : i + 1 < N) : Uh (δ := δ) N i h ≫ Uh N i h = δ • Uh N i h := by
  rw [dg_comp (U_comp_U h), pow_one]

theorem Uh_adj {i : ℕ} (h : i + 2 < N) :
    Uh (δ := δ) N i (by omega) ≫ Uh N (i + 1) h ≫ Uh N i (by omega) = Uh N i (by omega) := by
  rw [← Category.assoc, dg_comp (U_comp_Usucc h), pow_zero, one_smul, dg_comp (A_comp_U h),
    pow_zero, one_smul]

theorem Uh_adj' {i : ℕ} (h : i + 2 < N) :
    Uh (δ := δ) N (i + 1) h ≫ Uh N i (by omega) ≫ Uh N (i + 1) h = Uh N (i + 1) h := by
  rw [← Category.assoc, dg_comp (Usucc_comp_U h), pow_zero, one_smul, dg_comp (B_comp_Usucc h),
    pow_zero, one_smul]

theorem Uh_far {i j : ℕ} (hij : i + 2 ≤ j) (h : j + 1 < N) :
    Uh (δ := δ) N i (by omega) ≫ Uh N j h = Uh N j h ≫ Uh N i (by omega) := by
  rw [dg_comp (U_comp_U_far hij h), dg_comp (U_comp_U_far' hij h)]

end Relations

/-! ## M4c: the algebra map `TL_{n+1} → End(n + 1)` -/

section Bridge

variable (δ)

/-- The generator family `eᵢ ↦ Uᵢ` on `n + 1` strands. -/
abbrev gen (n : ℕ) (i : Fin n) : End (obj δ (n + 1)) := End.of (Uh (n + 1) i.val (by omega))

theorem gen_sq (n : ℕ) (i : Fin n) :
    gen δ n i * gen δ n i = algebraMap K (End (obj δ (n + 1))) δ * gen δ n i := by
  rw [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
  ext
  exact Uh_sq _

theorem gen_adj (n : ℕ) (i j : Fin n) (hij : adjFin i j) :
    gen δ n i * gen δ n j * gen δ n i = gen δ n i := by
  ext
  change (gen δ n i).asHom ≫ (gen δ n j).asHom ≫ (gen δ n i).asHom = (gen δ n i).asHom
  rcases hij with h | h
  · rw [show (gen δ n j).asHom = Uh (n + 1) (i.val + 1) (by omega) from Uh_congr h.symm _ _]
    exact Uh_adj (by omega)
  · rw [show (gen δ n i).asHom = Uh (n + 1) (j.val + 1) (by omega) from Uh_congr h.symm _ _]
    exact Uh_adj' (by omega)

theorem gen_comm (n : ℕ) (i j : Fin n) (hij : ¬ adjFin i j) :
    gen δ n i * gen δ n j = gen δ n j * gen δ n i := by
  ext
  change (gen δ n j).asHom ≫ (gen δ n i).asHom = (gen δ n i).asHom ≫ (gen δ n j).asHom
  simp only [adjFin, not_or] at hij
  rcases lt_trichotomy i.val j.val with h | h | h
  · exact (Uh_far (by omega) (by omega)).symm
  · rw [Fin.ext h]
  · exact Uh_far (by omega) (by omega)

/-- **M4c (the map).** The `K`-algebra map `TL_{n+1}(δ) → End_{TLCat}(n + 1)`, `eᵢ ↦ Uᵢ`. It
exists because the generator diagrams satisfy the three defining relations (`gen_sq`,
`gen_adj`, `gen_comm`), which are stackings of diagrams computed in `TLRectDiagrams.lean`.
In `End`, multiplication is composition in function order: `f * g = g ≫ f`. -/
noncomputable def toEnd (n : ℕ) : TLFin K δ n →ₐ[K] End (obj δ (n + 1)) :=
  lift K δ adjFin (gen δ n) (gen_sq δ n) (gen_adj δ n) (gen_comm δ n)

@[simp] theorem toEnd_e (n : ℕ) (i : Fin n) : toEnd δ n (e K δ adjFin i) = gen δ n i :=
  lift_e _ _ _ _ _ _ _ i

theorem toEnd_mul (n : ℕ) (x y : TLFin K δ n) :
    (toEnd δ n (x * y)).asHom = (toEnd δ n y).asHom ≫ (toEnd δ n x).asHom := by
  rw [map_mul]; rfl

theorem toEnd_one (n : ℕ) : (toEnd δ n 1).asHom = 𝟙 _ := by rw [map_one]; rfl

/-- Addition in `End` is addition of the underlying morphisms. -/
theorem toEnd_add_asHom {n : ℕ} (a b : End (obj δ n)) : (a + b).asHom = a.asHom + b.asHom := rfl

end Bridge

/-! ## The cup and the cap, and their naturality -/

section CupCap

/-- The cup `n ⟶ n + 2`. -/
abbrev cupH (n : ℕ) : obj δ n ⟶ obj δ (n + 2) := dg (Cup n)

/-- The cap `n + 2 ⟶ n`. -/
abbrev capH (n : ℕ) : obj δ (n + 2) ⟶ obj δ n := dg (Cap n)

/-- **Cup then cap is one loop:** `cupH ≫ capH = δ • 𝟙`. -/
theorem cupH_capH (n : ℕ) : cupH (δ := δ) n ≫ capH n = δ • 𝟙 _ := by
  rw [dg_comp Cup_comp_Cap, pow_one, id_eq_dg]

/-- **Cap then cup is the last generator:** `capH ≫ cupH = toEnd(e_{n})` on `n + 2` strands,
i.e. `Uₙ` joining the strands `n, n + 1`. -/
theorem capH_cupH (n : ℕ) :
    capH (δ := δ) n ≫ cupH n = (toEnd δ (n + 1) (e K δ adjFin (Fin.last n))).asHom := by
  rw [toEnd_e, dg_comp Cap_comp_Cup, pow_zero, one_smul]
  rfl

/-- The two-strand inclusion `TL_{n} → TL_{n+2}` on generators, as a statement about the
generator morphisms: `Uᵢ` on `n` strands then the cup is the cup then `Uᵢ` on `n + 2` strands. -/
theorem Uh_cupH {n i : ℕ} (h : i + 1 < n) :
    Uh (δ := δ) n i h ≫ cupH n = cupH n ≫ Uh (n + 2) i (by omega) := by
  rw [dg_comp (U_comp_Cup h), dg_comp (Cup_comp_U h)]

theorem Uh_capH {n i : ℕ} (h : i + 1 < n) :
    Uh (δ := δ) (n + 2) i (by omega) ≫ capH n = capH n ≫ Uh n i h := by
  rw [dg_comp (U_comp_Cap h), dg_comp (Cap_comp_U h)]

/-- The inclusion `TL_{m+1} → TL_{m+3}` adding two strands on the right. -/
noncomputable abbrev incl2 (m : ℕ) : TLFin K δ m →ₐ[K] TLFin K δ (m + 2) :=
  (incl δ (m + 1)).comp (incl δ m)

theorem incl2_e (m : ℕ) (i : Fin m) :
    incl2 (δ := δ) m (e K δ adjFin i) = e K δ adjFin ⟨i.val, by omega⟩ := by
  simp only [AlgHom.comp_apply, incl_e]; rfl

/-- **Naturality of the cup.** For every `x ∈ TL_{m+1}`, acting by `x` on the first `m + 1`
strands commutes with the cup on two new strands: `toEnd x ≫ cup = cup ≫ toEnd (ι² x)`.
On generators this is `Uh_cupH`; both sides are additive, `K`-linear and multiplicative in `x`
(in the sense `x y ↦ (y ≫ x)`), so the set of `x` where it holds is a subalgebra containing the
generators, hence everything (`mem_adjoin_e`). -/
theorem toEnd_comp_cupH (m : ℕ) (x : TLFin K δ m) :
    (toEnd δ m x).asHom ≫ cupH (m + 1) = cupH (m + 1) ≫ (toEnd δ (m + 2) (incl2 m x)).asHom := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [incl2_e, toEnd_e, toEnd_e]
    exact Uh_cupH (n := m + 1) (i := i.val) (by omega)
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    change (r • 𝟙 (obj δ (m + 1))) ≫ cupH (m + 1) = cupH (m + 1) ≫ (r • 𝟙 (obj δ (m + 3)))
    rw [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id]
  | add y z _ _ hy hz =>
    rw [map_add, map_add, map_add, toEnd_add_asHom, toEnd_add_asHom, Preadditive.add_comp,
      Preadditive.comp_add, hy, hz]
  | mul y z _ _ hy hz =>
    rw [toEnd_mul, map_mul (incl2 m), toEnd_mul, Category.assoc, hy, ← Category.assoc, hz,
      Category.assoc]

/-- **Naturality of the cap.** `toEnd (ι² x) ≫ cap = cap ≫ toEnd x`. -/
theorem toEnd_comp_capH (m : ℕ) (x : TLFin K δ m) :
    (toEnd δ (m + 2) (incl2 m x)).asHom ≫ capH (m + 1) = capH (m + 1) ≫ (toEnd δ m x).asHom := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [incl2_e, toEnd_e, toEnd_e]
    exact Uh_capH (n := m + 1) (i := i.val) (by omega)
  | algebraMap r =>
    rw [AlgHom.commutes, AlgHom.commutes, AlgHom.commutes, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one]
    change (r • 𝟙 (obj δ (m + 3))) ≫ capH (m + 1) = capH (m + 1) ≫ (r • 𝟙 (obj δ (m + 1)))
    rw [Linear.smul_comp, Linear.comp_smul, Category.id_comp, Category.comp_id]
  | add y z _ _ hy hz =>
    rw [map_add, map_add, map_add, toEnd_add_asHom, toEnd_add_asHom, Preadditive.add_comp,
      Preadditive.comp_add, hy, hz]
  | mul y z _ _ hy hz =>
    rw [map_mul (incl2 m), toEnd_mul, toEnd_mul, Category.assoc, hy, ← Category.assoc, hz,
      Category.assoc]

end CupCap

end QOU.HeckeTemperleyLieb.TLRect
