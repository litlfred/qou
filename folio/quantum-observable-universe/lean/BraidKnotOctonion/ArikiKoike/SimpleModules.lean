import BraidKnotOctonion.ArikiKoike.TableauCount
import BraidKnotOctonion.EndBlockModules
import Mathlib.RingTheory.OrzechProperty
import Mathlib.RingTheory.FiniteType
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Algebra.Polynomial.BigOperators

/-!
# Halverson–Ram, Theorem 2.4: the simple modules of the Hecke algebra of `G(r,1,n)`

`blockEquiv S`: over every commutative ring in which the parameters satisfy `Sep q u (n + 1)`, the
Ariki–Koike algebra on `n + 1` strands is the product, over the `r`-partitions `s` with `n + 1`
boxes, of the endomorphism algebras of the free modules on the standard tableaux of `s`; the
block of `s` is the seminormal representation (2.3).

Over every such ring the simple modules are the seminormal modules `V s ⊗ N` with coefficients in a
simple `R`-module `N` (`isSimpleModule_tensor`, `exists_iso_tensor`), and `V s ⊗ N` determines `s`
and `N` (`tensor_iso`). Over a field this is Theorem 2.4: the `V s` are simple (`isSimpleModule_V`),
pairwise non-isomorphic (`V_not_iso`), and every simple module is isomorphic to one of them
(`halverson_ram_theorem_2_4`). "Field" is stated as: `R` is simple as an `R`-module.

The map is surjective by `rep_surjective`. It is injective because the algebra is spanned by
`r^{n+1} (n+1)!` words and this is the rank of the product (`sum_sq`): a surjective endomorphism of
a finitely generated module over a commutative ring is injective.
-/

namespace ArikiKoike

open Polynomial Finset

variable {ι : Type*} [DecidableEq ι] [Fintype ι] {R : Type*} [CommRing R] {q : Rˣ} {u : ι → Rˣ}
  {n : ℕ}

/-- A spanning family whose image spans freely, of the same size, is a basis, and the map is
injective. -/
theorem injective_of_card {α J A : Type*} [Finite α] [AddCommGroup A] [Module R A]
    (e : α ≃ J) (w : α → A) (hw : Submodule.span R (Set.range w) = ⊤) (f : A →ₗ[R] (J →₀ R))
    (hf : Function.Surjective f) : LinearIndependent R w ∧ Function.Injective f := by
  have h1 : Function.Surjective (Finsupp.linearCombination R w) := by
    rw [← LinearMap.range_eq_top, Finsupp.range_linearCombination, hw]
  let g : (α →₀ R) →ₗ[R] (α →₀ R) :=
    (Finsupp.domLCongr (M := R) (R := R) e.symm).toLinearMap ∘ₗ f ∘ₗ Finsupp.linearCombination R w
  have hg : Function.Surjective g :=
    (Finsupp.domLCongr (M := R) (R := R) e.symm).surjective.comp (hf.comp h1)
  have hg' := OrzechProperty.injective_of_surjective_endomorphism g hg
  refine ⟨fun x y h => hg' (by simp only [g, LinearMap.comp_apply, h]), fun x y h => ?_⟩
  obtain ⟨x, rfl⟩ := h1 x
  obtain ⟨y, rfl⟩ := h1 y
  rw [hg' (show g x = g y by simp only [g, LinearMap.comp_apply, h])]

/-- The index set of the matrix units. -/
abbrev Units' (ι : Type*) [DecidableEq ι] [Fintype ι] (n : ℕ) : Type _ :=
  Σ s : Shp ι n, Tab s.1 n × Tab s.1 n

theorem card_units : Fintype.card (Units' ι n) = Fintype.card ι ^ (n + 1) * (n + 1).factorial := by
  rw [← sum_sq (ι := ι) (n + 1), Fintype.card_sigma]
  refine sum_bij (fun s _ => s.1) (fun s _ => mem_shapes.2 s.2) (fun s _ t _ h => Subtype.ext h)
    (fun s hs => ⟨⟨s, mem_shapes.1 hs⟩, mem_univ _, rfl⟩) fun s _ => ?_
  rw [Fintype.card_prod, sq]; rfl

/-- The matrix entries of all blocks. -/
noncomputable def entries (R : Type*) [CommRing R] (ι : Type*) [DecidableEq ι] [Fintype ι] (n : ℕ) :
    (∀ s : Shp ι n, Module.End R (Tab s.1 n →₀ R)) →ₗ[R] (Units' ι n →₀ R) where
  toFun F := Finsupp.equivFunOnFinite.symm fun p => F p.1 (Finsupp.single p.2.2 1) p.2.1
  map_add' _ _ := by ext; rfl
  map_smul' _ _ := by ext; rfl

theorem entries_surjective : Function.Surjective (entries R ι n) := fun x => by
  refine ⟨fun s => Finsupp.linearCombination R fun L =>
    Finsupp.equivFunOnFinite.symm fun M => x ⟨s, M, L⟩, ?_⟩
  ext p
  simp [entries]

omit [DecidableEq ι] in
theorem natDegree_prod [Nontrivial R] (v : ι → R) :
    (∏ c, (X - C (v c))).natDegree = Fintype.card ι := by
  rw [Polynomial.natDegree_prod_of_monic _ _ fun c _ => monic_X_sub_C _]; simp

omit [DecidableEq ι] in
theorem monic_prod (v : ι → R) : (∏ c, (X - C (v c))).Monic :=
  monic_prod_of_monic _ _ fun _ _ => monic_X_sub_C _

variable [Nonempty ι]

theorem sep_aux [Nontrivial R] (S : Sep q u (n + 1)) :
    LinearIndependent R ((Alg.gens q (∏ c, (X - C (u c : R))) n).word
      (∏ c, (X - C (u c : R))).natDegree (n + 1)) ∧
      Function.Injective (rep (S.mono (Nat.le_succ n))) := by
  have hd := natDegree_prod fun c => (u c : R)
  let e := Fintype.equivOfCardEq (α := Gens.Index (∏ c, (X - C (u c : R))).natDegree (n + 1))
    (β := Units' ι n) (by rw [Gens.card_index, card_units, hd])
  let f := entries R ι n ∘ₗ (rep (S.mono (Nat.le_succ n))).toLinearMap
  obtain ⟨h1, h2⟩ := injective_of_card e _
    (Alg.span_eq_top (monic_prod _) (by rw [hd]; exact Fintype.card_pos)) f
    (entries_surjective.comp (rep_surjective S))
  exact ⟨h1, fun x y h => h2 (by simp only [f, LinearMap.comp_apply, AlgHom.toLinearMap_apply, h])⟩

/-- **The Ariki–Koike algebra is a product of endomorphism algebras of free modules** over every
commutative ring in which
the parameters satisfy `Sep q u (n + 1)`. The block of the `r`-partition `s` is the seminormal
representation on the standard tableaux of `s`. -/
noncomputable def blockEquiv (S : Sep q u (n + 1)) : Alg q (∏ c, (X - C (u c : R))) n ≃ₐ[R]
    ∀ s : Shp ι n, Module.End R (Tab s.1 n →₀ R) :=
  AlgEquiv.ofBijective (rep (S.mono (Nat.le_succ n))) ⟨by
    rcases subsingleton_or_nontrivial R with h | h
    · haveI := Module.subsingleton R (Alg q (∏ c, (X - C (u c : R))) n)
      exact Function.injective_of_subsingleton _
    · exact (sep_aux S).2, rep_surjective S⟩

/-- The block of `s` is the seminormal representation. -/
theorem blockEquiv_apply (S : Sep q u (n + 1)) (x) (s : Shp ι n) :
    blockEquiv S x s = Alg.lift (seminormalGens (s := s.1) (S.mono (Nat.le_succ n))) x := rfl

omit [Fintype ι] [Nonempty ι] in
/-- Every `r`-partition has a standard tableau. -/
theorem N_pos (m : ℕ) : ∀ s : Finset (Box ι), IsLowerSet (s : Set (Box ι)) → s.card = m →
    0 < N m s := by
  induction m with
  | zero => intro s _ _; rw [N_zero]; exact one_pos
  | succ m ih =>
    intro s hs hc
    rw [N_succ m s hs hc]
    obtain ⟨b, hb⟩ := s.exists_maximal (card_pos.1 (by omega))
    have hr : b ∈ rem s := mem_rem.2 ⟨hb.prop, fun c hc' hle =>
      le_antisymm (hb.le_of_ge hc' hle) hle⟩
    exact sum_pos' (fun _ _ => Nat.zero_le _) ⟨b, hr, ih _ (lower_erase hs hr)
      (by rw [card_erase_of_mem (mem_rem.1 hr).1, hc]; rfl)⟩

omit [Fintype ι] [Nonempty ι] in
theorem nonempty_tab (s : Shp ι n) : Nonempty (Tab s.1 n) :=
  Fintype.card_pos_iff.1 (N_pos (n + 1) s.1 s.2.1 s.2.2)

omit [DecidableEq ι] [Fintype ι] [Nonempty ι] in
/-- The hypothesis on the parameters when every nonzero element is a unit: `q²` has order greater
than `n + 1`, and no `u_c / u_{c'}` with `c ≠ c'` is a power `q^{2d}` with `|d| ≤ n`. -/
theorem sep_of_isUnit (hR : ∀ x : R, x ≠ 0 → IsUnit x)
    (h1 : ∀ d : ℕ, 0 < d → d ≤ n + 1 → q ^ (2 * d) ≠ 1)
    (h2 : ∀ c c', c ≠ c' → ∀ d : ℤ, |d| ≤ n → u c * q ^ (2 * d) ≠ u c') : Sep q u (n + 1) where
  unit_q d h0 hd := by
    refine hR _ (sub_ne_zero.2 ?_)
    rw [← Units.val_pow_eq_pow_val, ← Units.val_one]
    exact fun h => h1 d h0 hd (Units.ext h)
  unit_u c c' hc d hd := by
    refine hR _ (sub_ne_zero.2 ?_)
    rw [← Units.val_mul]
    exact fun h => h2 c c' hc d (by push_cast at hd; omega) (Units.ext h)

/-! ### The simple modules -/

open EndBlockModules

/-- The seminormal module of the `r`-partition `s`: the free module with basis the standard tableaux
of `s`, with the action (2.3). -/
abbrev V (S : Sep q u (n + 1)) (s : Shp ι n) : Type _ := EndBlockModules.Self (blockEquiv S) s

/-- The action on `V S s` is the seminormal representation. -/
theorem smul_V (S : Sep q u (n + 1)) (s : Shp ι n) (x : Alg q (∏ c, (X - C (u c : R))) n)
    (v : V S s) : x • v = (Alg.lift (seminormalGens (s := s.1) (S.mono (Nat.le_succ n))) x
      (v : Tab s.1 n →₀ R) : Tab s.1 n →₀ R) := rfl

omit [Fintype ι] [Nonempty ι] in
theorem nontrivial_block [Nontrivial R] (s : Shp ι n) : Nontrivial (Tab s.1 n →₀ R) :=
  haveI := nonempty_tab s
  inferInstance

/-- **Over every commutative ring**, the seminormal module of `s` with coefficients in a simple
`R`-module `N` is simple. -/
theorem isSimpleModule_tensor (S : Sep q u (n + 1)) (s : Shp ι n) (N : Type*) [AddCommGroup N]
    [Module R N] [IsSimpleModule R N] :
    IsSimpleModule (Alg q (∏ c, (X - C (u c : R))) n) (Block (blockEquiv S) s N) :=
  haveI := IsSimpleModule.nontrivial R N
  haveI := Module.nontrivial R N
  haveI := nontrivial_block (R := R) s
  isSimpleModule_block _ s

/-- **Over every commutative ring**, two such modules are isomorphic only if the `r`-partitions are
equal and the coefficient modules are isomorphic. -/
theorem tensor_iso (S : Sep q u (n + 1)) {s t : Shp ι n} {N N' : Type*} [AddCommGroup N]
    [Module R N] [AddCommGroup N'] [Module R N'] [Nontrivial N]
    (e : Block (blockEquiv S) s N ≃ₗ[Alg q (∏ c, (X - C (u c : R))) n] Block (blockEquiv S) t N') :
    s = t ∧ Nonempty (N ≃ₗ[R] N') := by
  haveI := Module.nontrivial R N
  haveI := nontrivial_block (R := R) s
  obtain rfl := block_eq_of_iso _ e
  exact ⟨rfl, iso_of_block_iso _ e⟩

/-- **Over every commutative ring**, every simple module of the Ariki–Koike algebra is the
seminormal module of an `r`-partition with coefficients in a simple `R`-module. -/
theorem exists_iso_tensor (S : Sep q u (n + 1)) (M : Type*) [AddCommGroup M] [Module R M]
    [Module (Alg q (∏ c, (X - C (u c : R))) n) M]
    [IsScalarTower R (Alg q (∏ c, (X - C (u c : R))) n) M]
    [IsSimpleModule (Alg q (∏ c, (X - C (u c : R))) n) M] :
    ∃ (s : Shp ι n) (N : Submodule R M), IsSimpleModule R N ∧
      Nonempty (M ≃ₗ[Alg q (∏ c, (X - C (u c : R))) n] Block (blockEquiv S) s N) :=
  exists_iso_block _ M

/-- **Halverson–Ram, Theorem 2.4, part 1**: the seminormal modules are simple. The hypothesis on
`R` says that `R` is a field; it is needed, because `I • V` is a submodule for every ideal `I`
of `R`. Cited result: 9511222v1#theorem:2.4 -/
theorem isSimpleModule_V [IsSimpleModule R R] (S : Sep q u (n + 1)) (s : Shp ι n) :
    IsSimpleModule (Alg q (∏ c, (X - C (u c : R))) n) (V S s) :=
  haveI := IsSimpleModule.nontrivial R R
  haveI := nontrivial_block (R := R) s
  isSimpleModule_self _ s

/-- **Halverson–Ram, Theorem 2.4, part 2**: the seminormal modules of different `r`-partitions are
not isomorphic, over every commutative ring `R ≠ 0`. Cited result: 9511222v1#theorem:2.4 -/
theorem V_not_iso [Nontrivial R] (S : Sep q u (n + 1)) {s t : Shp ι n} (h : s ≠ t) :
    IsEmpty (V S s ≃ₗ[Alg q (∏ c, (X - C (u c : R))) n] V S t) :=
  haveI := nontrivial_block (R := R) s
  self_not_iso _ h

/-- **Halverson–Ram, Theorem 2.4, part 3**: over a field every simple module of the Ariki–Koike
algebra is isomorphic to a seminormal module. For every commutative ring see `exists_iso_tensor`.
Cited result: 9511222v1#theorem:2.4 -/
theorem halverson_ram_theorem_2_4 [IsSimpleModule R R] (S : Sep q u (n + 1)) (M : Type*)
    [AddCommGroup M] [Module (Alg q (∏ c, (X - C (u c : R))) n) M]
    [IsSimpleModule (Alg q (∏ c, (X - C (u c : R))) n) M] :
    ∃ s : Shp ι n, Nonempty (M ≃ₗ[Alg q (∏ c, (X - C (u c : R))) n] V S s) :=
  exists_iso_self _ M

end ArikiKoike
