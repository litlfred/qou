import QOU.Core.MilnorK.SymbolTorsion

/-!
# FunctionRealisation

Realising elements of the function field `K = Frac(F[l, m]/P)` of a component as nowhere zero
functions on a set, and carrying a relation in `K₂(K)` to the Steinberg relations among such functions.

An element `x = p/q` of `K` is *represented* on `V` by a nowhere zero function `u` when `q(l, m)` has
no zero on `V` and `u · q(l, m) = p(l, m)` there. Representatives are unique, multiply, and two
representatives of `x` and `1 − x` add up to `1`. If, for every `x`, a representative exists on the
members of a directed family of sets from some point on, then every relation `N {l, m} = 0` in `K₂(K)`
holds among the representatives on some member, as a sum of Steinberg symbols.
-/

set_option autoImplicit false

namespace QOU.Core.MilnorK
open MvPolynomial

variable {F : Type*} [CommRing F] [IsDomain F] (P : Ideal (MvPolynomial (Fin 2) F)) [P.IsPrime]

/-- the class of a polynomial in the function field of the component -/
noncomputable abbrev mkK (p : MvPolynomial (Fin 2) F) : FractionRing (MvPolynomial (Fin 2) F ⧸ P) :=
  algebraMap _ _ (Ideal.Quotient.mk P p)

/-- `u` represents `x` on `V`: `x = p / q` with `e q` nowhere zero and `u · e q = e p` -/
def RepF {V : Type*} (e : MvPolynomial (Fin 2) F →+* (V → F)) (x : (FractionRing (MvPolynomial (Fin 2) F ⧸ P))ˣ)
    (u : V → Fˣ) : Prop :=
  ∃ p q : MvPolynomial (Fin 2) F, q ∉ P ∧ (x : FractionRing (MvPolynomial (Fin 2) F ⧸ P)) = mkK P p / mkK P q ∧
    ∀ y, e q y ≠ 0 ∧ (u y : F) * e q y = e p y

/-- the relations of `K₂` among a group of nowhere zero functions: bimultiplicativity, and the Steinberg
symbols `{f, g}` with `f + g = 1` everywhere; `N {f, g}` lies in it exactly when `N {f, g} = 0` in the
`K₂` of the group presented this way -/
def steinbergOf {V : Type*} (H : Subgroup (V → Fˣ)) : AddSubgroup (FreeAbelianGroup (H × H)) :=
  AddSubgroup.closure {t | (∃ a a' b : H, t = .of (a * a', b) - .of (a, b) - .of (a', b)) ∨
    (∃ a b b' : H, t = .of (a, b * b') - .of (a, b) - .of (a, b')) ∨
    ∃ f g : H, (∀ y, (f.1 y : F) + g.1 y = 1) ∧ t = .of (f, g)}

variable {P}

theorem mkK_ne_zero {q : MvPolynomial (Fin 2) F} (hq : q ∉ P) : mkK P q ≠ 0 := by
  intro h
  rw [mkK, (IsFractionRing.injective _ _).eq_iff' (map_zero _), Ideal.Quotient.eq_zero_iff_mem] at h
  exact hq h

theorem mkK_eq_iff (p p' : MvPolynomial (Fin 2) F) : mkK P p = mkK P p' ↔ p - p' ∈ P := by
  rw [mkK, mkK, (IsFractionRing.injective _ _).eq_iff, Ideal.Quotient.eq]

variable {V : Type*} {e : MvPolynomial (Fin 2) F →+* (V → F)}

theorem RepF.unique (hon : ∀ p ∈ P, e p = 0) {x} {u u' : V → Fˣ} (h : RepF P e x u) (h' : RepF P e x u') :
    u = u' := by
  obtain ⟨p, q, hq, hx, hu⟩ := h
  obtain ⟨p', q', hq', hx', hu'⟩ := h'
  have e1 : mkK P (p * q') = mkK P (p' * q) := by
    have := hx.symm.trans hx'
    rw [div_eq_div_iff (mkK_ne_zero hq) (mkK_ne_zero hq')] at this
    simpa only [mkK, map_mul] using this
  have e2 := hon _ ((mkK_eq_iff _ _).1 e1)
  funext y; apply Units.ext
  have a := hu y; have b := hu' y
  have c := congrFun e2 y
  simp only [map_sub, map_mul, Pi.sub_apply, Pi.mul_apply, Pi.zero_apply, sub_eq_zero] at c
  have : (u y : F) * (e q y * e q' y) = (u' y : F) * (e q y * e q' y) := by
    linear_combination e q' y * a.2 - e q y * b.2 + c
  exact mul_right_cancel₀ (mul_ne_zero a.1 b.1) this

theorem RepF.mul {x x'} {u u' : V → Fˣ} (h : RepF P e x u) (h' : RepF P e x' u') :
    RepF P e (x * x') (u * u') := by
  obtain ⟨p, q, hq, hx, hu⟩ := h
  obtain ⟨p', q', hq', hx', hu'⟩ := h'
  refine ⟨p * p', q * q', fun hm => (Ideal.IsPrime.mem_or_mem inferInstance hm).elim hq hq', ?_, fun y => ?_⟩
  · rw [Units.val_mul, hx, hx', div_mul_div_comm]; simp only [mkK, map_mul]
  · have a := hu y; have b := hu' y
    simp only [map_mul, Pi.mul_apply, Units.val_mul]
    exact ⟨mul_ne_zero a.1 b.1, by linear_combination e q' y * (u' y : F) * a.2 + e p y * b.2⟩

theorem RepF.add_eq_one (hon : ∀ p ∈ P, e p = 0) {x x'} {u u' : V → Fˣ} (h : RepF P e x u)
    (h' : RepF P e x' u') (hs : (x : FractionRing (MvPolynomial (Fin 2) F ⧸ P)) + x' = 1) (y : V) :
    (u y : F) + u' y = 1 := by
  obtain ⟨p, q, hq, hx, hu⟩ := h
  obtain ⟨p', q', hq', hx', hu'⟩ := h'
  rw [hx, hx', div_add_div _ _ (mkK_ne_zero hq) (mkK_ne_zero hq'),
    div_eq_one_iff_eq (mul_ne_zero (mkK_ne_zero hq) (mkK_ne_zero hq'))] at hs
  have e1 : mkK P (p * q' + q * p') = mkK P (q * q') := by simpa only [mkK, map_mul, map_add] using hs
  have c := congrFun (hon _ ((mkK_eq_iff _ _).1 e1)) y
  simp only [map_sub, map_mul, map_add, Pi.sub_apply, Pi.mul_apply, Pi.add_apply, Pi.zero_apply,
    sub_eq_zero] at c
  have a := hu y; have b := hu' y
  have : ((u y : F) + u' y) * (e q y * e q' y) = 1 * (e q y * e q' y) := by
    linear_combination e q' y * a.2 + e q y * b.2 + c
  exact mul_right_cancel₀ (mul_ne_zero a.1 b.1) this

/-- **a relation in `K₂` of the function field holds among representatives**: if every unit of `K` is
represented on the members of a directed family from some member on, then `N {l, m} = 0` in `K₂(K)`
makes `N {f, g}` a sum of Steinberg symbols for the representatives `f, g` of `l, m` on some member. -/
theorem symbol_realise {ι : Type*} [SemilatticeSup ι] [OrderBot ι] {V : ι → Type*}
    (H : ∀ i, Subgroup (V i → Fˣ)) (e : ∀ i, MvPolynomial (Fin 2) F →+* (V i → F))
    (hon : ∀ i, ∀ p ∈ P, e i p = 0)
    (hex : ∀ x : (FractionRing (MvPolynomial (Fin 2) F ⧸ P))ˣ, ∃ i0, ∀ i, i0 ≤ i → ∃ u ∈ H i, RepF P (e i) x u)
    (l0 m0 : (FractionRing (MvPolynomial (Fin 2) F ⧸ P))ˣ) (N : ℕ) (hN : N • sym2 l0 m0 = 0) :
    ∃ i, ∃ f g : H i, RepF P (e i) l0 f ∧ RepF P (e i) m0 g ∧
      N • FreeAbelianGroup.of (f, g) ∈ steinbergOf (H i) := by
  set K := FractionRing (MvPolynomial (Fin 2) F ⧸ P)
  -- a representative for every member and every unit
  have hsel : ∀ (i : ι) (x : Kˣ), Nonempty {u : H i // (∃ u ∈ H i, RepF P (e i) x u) → RepF P (e i) x u} :=
    fun i x => (em (∃ u ∈ H i, RepF P (e i) x u)).elim (fun ⟨u, hu, hr⟩ => ⟨⟨⟨u, hu⟩, fun _ => hr⟩⟩)
      (fun h => ⟨⟨1, fun h' => absurd h' h⟩⟩)
  obtain ⟨sel⟩ : Nonempty (∀ (i : ι) (x : Kˣ),
      {u : H i // (∃ u ∈ H i, RepF P (e i) x u) → RepF P (e i) x u}) := inferInstance
  let ψ := fun i x => (sel i x).1
  have hψ : ∀ i x, (∃ u ∈ H i, RepF P (e i) x u) → RepF P (e i) x (ψ i x) := fun i x => (sel i x).2
  let Φ := fun i : ι => FreeAbelianGroup.lift fun xy : Kˣ × Kˣ => FreeAbelianGroup.of (ψ i xy.1, ψ i xy.2)
  have hΦ : ∀ i xy, Φ i (FreeAbelianGroup.of xy) = FreeAbelianGroup.of (ψ i xy.1, ψ i xy.2) :=
    fun i xy => FreeAbelianGroup.lift_apply_of _ _
  have two : ∀ a b : Kˣ, ∃ i0, ∀ i, i0 ≤ i → RepF P (e i) a (ψ i a) ∧ RepF P (e i) b (ψ i b) := by
    intro a b
    obtain ⟨A, hA⟩ := hex a; obtain ⟨B, hB⟩ := hex b
    exact ⟨A ⊔ B, fun i hi => ⟨hψ i a (hA i (le_sup_left.trans hi)), hψ i b (hB i (le_sup_right.trans hi))⟩⟩
  have mulψ : ∀ i (a b : Kˣ), RepF P (e i) a (ψ i a) → RepF P (e i) b (ψ i b) → ψ i (a * b) = ψ i a * ψ i b :=
    fun i a b ha hb => Subtype.ext (RepF.unique (hon i) (hψ i _ ⟨_, (ψ i a * ψ i b).2, ha.mul hb⟩) (ha.mul hb))
  have key : ∀ t ∈ AddSubgroup.closure (relations K), ∃ i0, ∀ i, i0 ≤ i → Φ i t ∈ steinbergOf (H i) := by
    intro t ht
    induction ht using AddSubgroup.closure_induction with
    | mem t hr =>
      rcases hr with ⟨a, a', b, rfl⟩ | ⟨a, b, b', rfl⟩ | ⟨u, v, huv, rfl⟩
      · obtain ⟨i0, h1⟩ := two a a'
        refine ⟨i0, fun i hi => ?_⟩
        obtain ⟨ha, ha'⟩ := h1 i hi
        rw [map_sub, map_sub, hΦ, hΦ, hΦ, mulψ i a a' ha ha']
        exact AddSubgroup.subset_closure (Or.inl ⟨_, _, _, rfl⟩)
      · obtain ⟨i0, h1⟩ := two b b'
        refine ⟨i0, fun i hi => ?_⟩
        obtain ⟨hb, hb'⟩ := h1 i hi
        rw [map_sub, map_sub, hΦ, hΦ, hΦ, mulψ i b b' hb hb']
        exact AddSubgroup.subset_closure (Or.inr (Or.inl ⟨_, _, _, rfl⟩))
      · obtain ⟨i0, h1⟩ := two u v
        refine ⟨i0, fun i hi => ?_⟩
        obtain ⟨hu, hv⟩ := h1 i hi
        rw [hΦ]
        exact AddSubgroup.subset_closure (Or.inr (Or.inr ⟨ψ i u, ψ i v, RepF.add_eq_one (hon i) hu hv huv, rfl⟩))
    | zero => exact ⟨⊥, fun i _ => by rw [map_zero]; exact zero_mem _⟩
    | add x y _ _ hx hy =>
      obtain ⟨A, hA⟩ := hx; obtain ⟨B, hB⟩ := hy
      exact ⟨A ⊔ B, fun i hi => by
        rw [map_add]; exact add_mem (hA i (le_sup_left.trans hi)) (hB i (le_sup_right.trans hi))⟩
    | neg x _ hx =>
      obtain ⟨A, hA⟩ := hx
      exact ⟨A, fun i hi => by rw [map_neg]; exact neg_mem (hA i hi)⟩
  have hmem : N • FreeAbelianGroup.of (l0, m0) ∈ AddSubgroup.closure (relations K) := by
    rw [← QuotientAddGroup.eq_zero_iff, QuotientAddGroup.mk_nsmul]; exact hN
  obtain ⟨i0, hi0⟩ := key _ hmem
  obtain ⟨i1, h1⟩ := two l0 m0
  obtain ⟨hl, hm⟩ := h1 (i0 ⊔ i1) le_sup_right
  refine ⟨i0 ⊔ i1, ψ _ l0, ψ _ m0, hl, hm, ?_⟩
  have := hi0 (i0 ⊔ i1) le_sup_left
  rwa [map_nsmul, hΦ] at this

end QOU.Core.MilnorK
