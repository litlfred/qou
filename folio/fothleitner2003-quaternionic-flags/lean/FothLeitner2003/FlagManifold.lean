import FothLeitner2003.SpLieGroup
import FothLeitner2003.UnitarySlice

/-!
# The quaternionic flag manifold `Σ\Sp(n)`, and Propositions 4.1 and 5.4 without hypotheses

`Flag n` is the space of cosets `Σ g` of the diagonal matrices `Σ` in `Sp(n)`. It is a manifold with
a smooth transitive right action of `Sp(n)` (`UnitarySlice`, `QuotientManifold`), of dimension `4` for
`n = 2` (`finrank_offDiag`), where it is `ℍP¹`.

* `prop_4_1`: Proposition 4.1 of [fothleitner2003], that `κ` is a quatrisson structure on `Sp(2)` which
  descends to a `Σ`-invariant quatrisson structure on `Σ\Sp(2) = ℍP¹`.
* `prop_5_4`: Proposition 5.4, that the action of `Sp(n)` on `Σ\Sp(n)` is multiplicative, for every
  `n`.

They are `QuatrissonAction.prop_4_1_sp2` and `QuatrissonAction.prop_5_4_sp` for these manifolds.

-- Ref: [fothleitner2003] P. Foth, F. C. Leitner, quaternionic flag manifolds, §4, Proposition 4.1
-- and §5, Proposition 5.4.
-/

set_option autoImplicit false

namespace FothLeitner2003.FlagManifold

open BruhatQuatrisson QuatrissonAction Quaternion UnitaryLie QuotientManifold SpLieGroup
open ExteriorAlgebra
open Matrix (diagonal)
open scoped Manifold ContDiff

attribute [local instance] Matrix.normedAddCommGroup Matrix.normedSpace

/-- The projection of the matrices onto the diagonal matrices. -/
noncomputable def diagE (n : ℕ) : Expectation (Mat ℝ n) where
  E :=
    { toFun := fun a => diagonal a.diag
      map_add' := fun a b => by
        ext1 i j; by_cases h : i = j
        · subst h; simp
        · simp [h]
      map_smul' := fun r a => by
        ext1 i j; by_cases h : i = j
        · subst h; simp
        · simp [h] }
  one := by
    ext1 i j; by_cases h : i = j
    · subst h; simp
    · simp [h]
  E_star := fun a => by
    change diagonal (star a).diag = star (diagonal a.diag)
    ext1 i j; by_cases h : i = j
    · subst h; simp [Matrix.star_apply]
    · simp [h, Matrix.star_apply, Ne.symm h]
  idem := fun a => by
    change diagonal (diagonal a.diag).diag = diagonal a.diag
    rw [Matrix.diag_diagonal]
  mul := fun a b h => by
    have h : diagonal a.diag = a := h
    change diagonal (a * b).diag = a * diagonal b.diag
    rw [← h]
    ext1 i j; by_cases hij : i = j
    · subst hij; simp [Matrix.diagonal_mul]
    · simp [hij]

lemma diagE_eq {n : ℕ} {a : Mat ℝ n} : (diagE n).E a = a ↔ ∃ d : Fin n → ℍ[ℝ], a = diagonal d := by
  constructor
  · exact fun h => ⟨a.diag, h.symm⟩
  · rintro ⟨d, rfl⟩
    change diagonal (diagonal d).diag = _
    rw [Matrix.diag_diagonal]

/-- The skew-Hermitian matrices with zero diagonal: the tangent space of the flag manifold. -/
noncomputable abbrev OffDiag (n : ℕ) : Submodule ℝ (skew (Mat ℝ n)) := (diagE n).skewC

/-- The group `Σ` of diagonal matrices in `Sp(n)`. -/
noncomputable abbrev Sig (n : ℕ) : Subgroup (SpG n) := (diagE n).subgroup

/-- A slice of `Σ` in `Sp(n)`. -/
noncomputable def flagSlice (n : ℕ) : Slice 𝓘(ℝ, skew (Mat ℝ n)) (Sig n) (OffDiag n) :=
  (diagE n).exists_slice.some

/-- **The flag manifold `Σ\Sp(n)`.** -/
abbrev Flag (n : ℕ) : Type := Cosets (flagSlice n)

/-- The base point `Σ`. -/
noncomputable def base (n : ℕ) : Flag n := mk (flagSlice n) 1

lemma mem_Sig {n : ℕ} {σ : SpG n} :
    σ ∈ Sig n ↔ ∃ d : Fin n → ℍ[ℝ], val (Mat ℝ n) σ = diagonal d := diagE_eq

lemma stabiliser {n : ℕ} (σ : SpG n) : act (flagSlice n) (base n) σ = base n ↔
    ∃ d : Fin n → ℍ[ℝ], val (Mat ℝ n) σ = diagonal d :=
  (act_stabiliser σ).trans mem_Sig

lemma mem_OffDiag {n : ℕ} {x : skew (Mat ℝ n)} :
    x ∈ OffDiag n ↔ ∀ i, (x : Mat ℝ n) i i = 0 := by
  rw [Expectation.mem_skewC, ← Subtype.coe_inj]
  change diagonal (x : Mat ℝ n).diag = 0 ↔ _
  constructor
  · intro h i
    have := congrFun (congrFun h i) i
    rwa [Matrix.diagonal_apply_eq] at this
  · intro h
    ext1 i j; by_cases hij : i = j
    · subst hij; rw [Matrix.diagonal_apply_eq]; exact h i
    · rw [Matrix.diagonal_apply_ne _ hij]; rfl

/-- `ℍP¹ = Σ\Sp(2)` has dimension `4`: a skew-Hermitian `2 × 2` matrix with zero diagonal is given by
its entry in `ℍ`. -/
lemma finrank_offDiag : Module.finrank ℝ (OffDiag 2) = 4 := by
  let f : OffDiag 2 →ₗ[ℝ] ℍ[ℝ] :=
    { toFun := fun x => ((x : skew (Mat ℝ 2)) : Mat ℝ 2) 0 1
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hsk : ∀ (x : skew (Mat ℝ 2)) (i j : Fin 2), star ((x : Mat ℝ 2) j i) = -(x : Mat ℝ 2) i j :=
    fun x i j => congrFun (congrFun (mem_skew (A := Mat ℝ 2).1 x.2) i) j
  have hf : Function.Bijective f := by
    constructor
    · refine (injective_iff_map_eq_zero f).2 fun x hx => ?_
      have h01 : ((x : skew (Mat ℝ 2)) : Mat ℝ 2) 0 1 = 0 := hx
      have h10 : ((x : skew (Mat ℝ 2)) : Mat ℝ 2) 1 0 = 0 := by
        have := hsk x 1 0; rw [h01, star_zero] at this; exact neg_eq_zero.1 this.symm
      have hd := mem_OffDiag.1 x.2
      refine Subtype.ext (Subtype.ext (Matrix.ext fun i j => ?_))
      fin_cases i <;> fin_cases j
      · exact hd 0
      · exact h01
      · exact h10
      · exact hd 1
    · intro u
      have h1 : BruhatQuatrisson.E 0 1 u ∈ skew (Mat ℝ 2) := by
        rw [mem_skew]; simp [BruhatQuatrisson.E, Matrix.star_eq_conjTranspose,
          Matrix.conjTranspose_single]
      refine ⟨⟨⟨_, h1⟩, mem_OffDiag.2 fun i => ?_⟩, ?_⟩
      · fin_cases i <;> simp [BruhatQuatrisson.E]
      · change BruhatQuatrisson.E 0 1 u 0 1 = u
        simp [BruhatQuatrisson.E]
  rw [(LinearEquiv.ofBijective f hf).finrank_eq, Quaternion.finrank_eq_four]

/-! ### The statements for a group that acts on a manifold -/

section Generic

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {HG : Type*} [TopologicalSpace HG]
  (J : ModelWithCorners ℝ E HG) {G : Type*} [TopologicalSpace G] [ChartedSpace HG G] [Group G]
  {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {HP : Type*} [TopologicalSpace HP]
  (I : ModelWithCorners ℝ V HP) {P : Type*} [TopologicalSpace P] [ChartedSpace HP P]

/-- `κ` on `G` **descends** to `ℵ` on `P` along the orbit map `p(h) = o·h`: `ℵ(p(h)) = p_* κ(h)`. -/
def Descends (act : P → G → P) (o : P) (κ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h))
    (ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)) : Prop :=
  ∀ h, ℵ (act o h) = map (mfderiv J I (act o) h).toLinearMap (κ h)

/-- The right action of `(G, κ)` on `(P, ℵ)` is **multiplicative** (Definition 5.2 of
[fothleitner2003], for a right action): `ℵ(y·g) = (β_g)_* ℵ(y) + (β_y)_* κ(g)`, where `β_g(y) = y·g` and
`β_y(g) = y·g`. -/
def Multiplicative (act : P → G → P) (κ : ∀ h : G, ExteriorAlgebra ℝ (TangentSpace J h))
    (ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)) : Prop :=
  ∀ y g, ℵ (act y g) = map (mfderiv I I (act · g) y).toLinearMap (ℵ y) +
    map (mfderiv J I (act y) g).toLinearMap (κ g)

/-- `ℵ` is **invariant** under `σ`: `ℵ(p·σ) = (β_σ)_* ℵ(p)`. -/
def Invariant (act : P → G → P) (σ : G) (ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p)) : Prop :=
  ∀ p, ℵ (act p σ) = map (mfderiv I I (act · σ) p).toLinearMap (ℵ p)

/-- `Λ ∈ ⋀ 𝔤` corresponds to `Σ_{p<q} ω_{pq} ∈ ⋀ 𝔰𝔭_n` under the representation `ρ`. -/
def IsLam {n : ℕ} (ρ : G →* Mat ℝ n) (Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G)) : Prop :=
  map (dρ J ρ 1).toLinearMap (Λ : ExteriorAlgebra ℝ E) = Lam ℝ n

variable {J I} [LieGroup J ∞ G] [IsManifold I ∞ P] [FiniteDimensional ℝ E] [FiniteDimensional ℝ V]

/-- `prop_4_1_sp2` in these terms. -/
lemma prop_4_1_aux [CompleteSpace E] [CompleteSpace V] [J.Boundaryless] [I.Boundaryless]
    {ρ : G →* Mat ℝ 2} (hρ : IsSp J 2 ρ) (hV : Module.finrank ℝ V = 4) {act : P → G → P} {o : P}
    (hone : ∀ p, act p 1 = p) (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) (htr : ∀ p, ∃ h, act o h = p)
    (hq : ∀ f : P → ℝ, ContMDiff J 𝓘(ℝ, ℝ) ∞ (fun h => f (act o h)) → ContMDiff I 𝓘(ℝ, ℝ) ∞ f)
    (hstab : ∀ σ : G, act o σ = o ↔ ∃ d : Fin 2 → ℍ[ℝ], ρ σ = diagonal d) :
    ∃ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G),
      IsLam J ρ Λ ∧ IsQuatrisson (I := J) (kappaField J Λ) ∧
      ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
        Descends J I act o (kappaField J Λ) ℵ ∧
        (∀ ℵ', Descends J I act o (kappaField J Λ) ℵ' → ℵ' = ℵ) ∧ IsQuatrisson ℵ ∧
        ∀ σ, act o σ = o → Invariant I act σ ℵ := by
  obtain ⟨Λ, h1, h2, ℵ, h3, h4, h5, h6⟩ := prop_4_1_sp2 hρ hV hone hmul hs htr hq hstab
  refine ⟨Λ, h1, h2, ℵ, h3, h4, h5, fun σ hσ => ?_⟩
  obtain ⟨d, hd⟩ := (hstab σ).1 hσ
  exact h6 σ d hd

omit [IsManifold I ∞ P] [FiniteDimensional ℝ E] [FiniteDimensional ℝ V] in
/-- `prop_5_4_sp` in these terms. -/
lemma prop_5_4_aux {n : ℕ} {ρ : G →* Mat ℝ n} (hρ : IsSp J n ρ) {act : P → G → P} {o : P}
    (hone : ∀ p, act p 1 = p) (hmul : ∀ p g h, act p (g * h) = act (act p g) h)
    (hs : ContMDiff (I.prod J) I ∞ fun x : P × G => act x.1 x.2) (htr : ∀ p, ∃ h, act o h = p)
    (hstab : ∀ σ : G, act o σ = o ↔ ∃ d : Fin n → ℍ[ℝ], ρ σ = diagonal d) :
    (∃! Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G), IsLam J ρ Λ) ∧
    ∀ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra J G), IsLam J ρ Λ →
      ∃ ℵ : ∀ p : P, ExteriorAlgebra ℝ (TangentSpace I p),
        Descends J I act o (kappaField J Λ) ℵ ∧
        (∀ ℵ', Descends J I act o (kappaField J Λ) ℵ' → ℵ' = ℵ) ∧
        Multiplicative J I act (kappaField J Λ) ℵ :=
  ⟨existsUnique_Lam hρ, fun _ hΛ => prop_5_4_sp hρ (smoothAction_of hone hmul hs) htr hstab hΛ⟩

end Generic

/-- The model of `Sp(n)`: the skew-Hermitian matrices. -/
noncomputable abbrev JSp (n : ℕ) := 𝓘(ℝ, skew (Mat ℝ n))

/-- The model of `Σ\Sp(n)`: the skew-Hermitian matrices with zero diagonal. -/
noncomputable abbrev IFl (n : ℕ) := 𝓘(ℝ, OffDiag n)

/-- **Proposition 4.1** of [fothleitner2003]. Let `Λ` be the volume element of `V₁₂` in `⋀⁴ 𝔰𝔭₂`. Then
`κ = Λ^ℓ - Λ^r` is a quatrisson structure on the Lie group `Sp(2)`, it descends to exactly one field
`ℵ` on `Σ\Sp(2) = ℍP¹`, and `ℵ` is a quatrisson structure, invariant under `Σ`, the stabiliser of the base point (`stabiliser`). -/
theorem prop_4_1 : ∃ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra (JSp 2) (SpG 2)),
    IsLam (JSp 2) (val (Mat ℝ 2)) Λ ∧ IsQuatrisson (I := JSp 2) (kappaField (JSp 2) Λ) ∧
    ∃ ℵ : ∀ p : Flag 2, ExteriorAlgebra ℝ (TangentSpace (IFl 2) p),
      Descends (JSp 2) (IFl 2) (act (flagSlice 2)) (base 2) (kappaField (JSp 2) Λ) ℵ ∧
      (∀ ℵ', Descends (JSp 2) (IFl 2) (act (flagSlice 2)) (base 2) (kappaField (JSp 2) Λ) ℵ' →
        ℵ' = ℵ) ∧
      IsQuatrisson ℵ ∧ ∀ σ, act (flagSlice 2) (base 2) σ = base 2 →
        Invariant (IFl 2) (act (flagSlice 2)) σ ℵ :=
  prop_4_1_aux isSp_val finrank_offDiag (act_one (S := flagSlice 2)) act_mul contMDiff_act
    (act_transitive (S := flagSlice 2))
    (fun _ hf => contMDiff_of_mk (hf.congr fun g => by rw [base, act_mk, one_mul])) stabiliser

/-- **Proposition 5.4** of [fothleitner2003], for every `n`. There is exactly one `Λ ∈ ⋀ 𝔤`, `𝔤` the
Lie algebra of `Sp(n)`, that corresponds to the sum of the volume elements of the `V_{pq}`, `p < q`. The
field `κ = Λ^ℓ - Λ^r` descends to exactly one field `ℵ` on `Σ\Sp(n)`, and the right action of `Sp(n)`
on `Σ\Sp(n)` is multiplicative. -/
theorem prop_5_4 (n : ℕ) :
    (∃! Λ : ExteriorAlgebra ℝ (GroupLieAlgebra (JSp n) (SpG n)), IsLam (JSp n) (val (Mat ℝ n)) Λ) ∧
    ∀ Λ : ExteriorAlgebra ℝ (GroupLieAlgebra (JSp n) (SpG n)), IsLam (JSp n) (val (Mat ℝ n)) Λ →
      ∃ ℵ : ∀ p : Flag n, ExteriorAlgebra ℝ (TangentSpace (IFl n) p),
        Descends (JSp n) (IFl n) (act (flagSlice n)) (base n) (kappaField (JSp n) Λ) ℵ ∧
        (∀ ℵ', Descends (JSp n) (IFl n) (act (flagSlice n)) (base n) (kappaField (JSp n) Λ) ℵ' →
          ℵ' = ℵ) ∧
        Multiplicative (JSp n) (IFl n) (act (flagSlice n)) (kappaField (JSp n) Λ) ℵ :=
  prop_5_4_aux isSp_val (act_one (S := flagSlice n)) act_mul contMDiff_act
    (act_transitive (S := flagSlice n)) stabiliser

end FothLeitner2003.FlagManifold
