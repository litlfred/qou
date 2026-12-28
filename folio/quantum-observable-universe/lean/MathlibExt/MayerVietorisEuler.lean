import MathlibExt.MayerVietorisChains
import MathlibExt.EulerCharExactSequence

/-!
# The Mayer–Vietoris formula for Euler characteristics

For an affine simplicial set `Y` (`MathlibExt.SingularSubdivision.AffineSimplicial`; singular
simplices of a space are the example) and two sieves `A`, `B` such that every simplex satisfies
the Lebesgue condition for `A ∪ B` (for singular simplices: the interiors of two subsets cover
the space), with coefficients in any ring `k` and Euler characteristics by module length,

  `χ(Y) = χ(A) + χ(B) − χ(A ∩ B)`   (`eulerChar_mayerVietoris`)

when the homology of `A`, `B`, `A ∩ B` and `Y` has finite length and that of `B` and `Y`
vanishes above degree `N`. Over a field the length is the dimension.

**Why.** The Euler characteristic is additive in short exact sequences
(`MathlibExt.EulerCharExactSequence.eulerChar_add`). The split sequence
`0 → C^A → C^A × C^B → C^B → 0` gives `χ(C^A × C^B) = χ(A) + χ(B)`; the Mayer–Vietoris sequence
`0 → C^{A ∩ B} → C^A × C^B → C^{A ∪ B} → 0` (`MathlibExt.MayerVietorisChains.mv_shortExact`)
gives `χ(C^A × C^B) = χ(A ∩ B) + χ(C^{A ∪ B})`; and `C^{A ∪ B} → C(Y)` is a homotopy equivalence
(`MathlibExt.MayerVietorisChains.smallHomotopyEquiv`), so it does not change homology. Finite
length of the homology of `C^A × C^B` follows from the long exact sequence.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.MayerVietorisEuler

open CategoryTheory MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.MayerVietorisChains MathlibExt.EulerCharExactSequence

universe u

variable {k : Type u} [CommRing k]

section homotopy

variable {K L : ChainComplex (ModuleCat.{u} k) ℕ}

/-- A homotopy equivalence induces linear equivalences on homology. -/
def homologyEquiv (e : HomotopyEquiv K L) (n : ℕ) : K.homology n ≃ₗ[k] L.homology n :=
  CategoryTheory.Iso.toLinearEquiv (e.toHomologyIso n)

theorem eulerChar_eq_of_homotopyEquiv (e : HomotopyEquiv K L) (N : ℕ) :
    EulerCharExactSequence.eulerChar K N = EulerCharExactSequence.eulerChar L N := by
  simp only [EulerCharExactSequence.eulerChar, len, (homologyEquiv e _).length_eq]

end homotopy

variable {Y : AffineSimplicial.{u}}

/-- `a ↦ (a, 0)`. -/
def inlHom (A B : Sieve Y) : (onSetCpx k A).cpx ⟶ prodCpx k A B :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (LinearMap.inl k (onSet (k := k) A n) (onSet (k := k) B n))) (fun n => by
    rw [prodCpx_d, SubCpx.cpx_d]
    refine ModuleCat.hom_ext (LinearMap.ext fun x => ?_)
    refine Prod.ext (Subtype.ext rfl) (Subtype.ext ?_)
    exact (map_zero (sbd (k := k) (A := Y) n)).symm)

/-- `(a, b) ↦ b`. -/
def sndHom (A B : Sieve Y) : prodCpx k A B ⟶ (onSetCpx k B).cpx :=
  ChainComplex.ofHom (fun n => ModuleCat.ofHom (LinearMap.snd k (onSet (k := k) A n) (onSet (k := k) B n))) (fun n => by
    rw [prodCpx_d, SubCpx.cpx_d]
    refine ModuleCat.hom_ext (LinearMap.ext fun x => Subtype.ext rfl))

variable (k) in
/-- The split short complex `C^A → C^A × C^B → C^B`. -/
def prodSC (A B : Sieve Y) : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ) :=
  ShortComplex.mk (inlHom A B) (sndHom A B) (by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun x => rfl))

theorem prodSC_shortExact (A B : Sieve Y) : (prodSC k A B).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  refine ShortComplex.ShortExact.mk' ?_ ?_ ?_
  · rw [ShortComplex.moduleCat_exact_iff]
    intro y hy
    refine ⟨y.1, Prod.ext rfl ?_⟩
    exact hy.symm
  · exact (ModuleCat.mono_iff_injective _).2 (LinearMap.inl_injective (R := k) (M := onSet (k := k) A n) (M₂ := onSet (k := k) B n))
  · exact (ModuleCat.epi_iff_surjective _).2
      (LinearMap.snd_surjective (R := k) (M := onSet (k := k) A n) (M₂ := onSet (k := k) B n))

local notation "χ" => EulerCharExactSequence.eulerChar

/-- The Lebesgue condition for a smaller sieve gives it for a larger one. -/
theorem Leb.of_le {V W : Sieve Y} (h : ∀ {n : ℕ} (σ : Y.S n), V.P σ → W.P σ) {n r : ℕ}
    {σ : Y.S n} (hσ : Leb V σ r) : Leb W σ r :=
  fun a v hv => h _ (hσ a v hv)

theorem homology_isNoetherian (A B : Sieve Y)
    [∀ n, IsNoetherian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k B).cpx.homology n)] (n : ℕ) :
    IsNoetherian k ((prodCpx k A B).homology n) :=
  haveI : ∀ n, IsNoetherian k ((prodSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((onSetCpx k A).cpx.homology n))
  haveI : ∀ n, IsNoetherian k ((prodSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((onSetCpx k B).cpx.homology n))
  isNoetherian_of_range_eq_ker (HomologicalComplex.homologyMap (prodSC k A B).f n).hom
    (HomologicalComplex.homologyMap (prodSC k A B).g n).hom
    ((ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      ((prodSC_shortExact A B).homology_exact₂ n))

theorem homology_isArtinian (A B : Sieve Y)
    [∀ n, IsArtinian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k B).cpx.homology n)] (n : ℕ) :
    IsArtinian k ((prodCpx k A B).homology n) :=
  haveI : ∀ n, IsArtinian k ((prodSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsArtinian k ((onSetCpx k A).cpx.homology n))
  haveI : ∀ n, IsArtinian k ((prodSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsArtinian k ((onSetCpx k B).cpx.homology n))
  isArtinian_of_range_eq_ker (HomologicalComplex.homologyMap (prodSC k A B).f n).hom
    (HomologicalComplex.homologyMap (prodSC k A B).g n).hom
    ((ShortComplex.moduleCat_exact_iff_range_eq_ker _).1
      ((prodSC_shortExact A B).homology_exact₂ n))

/-- `χ(C^A × C^B) = χ(A) + χ(B)`. -/
theorem eulerChar_prod (A B : Sieve Y)
    [∀ n, IsNoetherian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k B).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k B).cpx.homology n)] (N : ℕ)
    (hB : ∀ n, N < n → len (k := k) ((onSetCpx k B).cpx.homology n) = 0) :
    χ (prodCpx k A B) N = χ (onSetCpx k A).cpx N + χ (onSetCpx k B).cpx N := by
  haveI := homology_isNoetherian (k := k) A B
  haveI := homology_isArtinian (k := k) A B
  haveI : ∀ n, IsNoetherian k ((prodSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((onSetCpx k A).cpx.homology n))
  haveI : ∀ n, IsArtinian k ((prodSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsArtinian k ((onSetCpx k A).cpx.homology n))
  haveI : ∀ n, IsNoetherian k ((prodSC k A B).X₂.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((prodCpx k A B).homology n))
  haveI : ∀ n, IsArtinian k ((prodSC k A B).X₂.homology n) := fun n =>
    (inferInstance : IsArtinian k ((prodCpx k A B).homology n))
  haveI : ∀ n, IsNoetherian k ((prodSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((onSetCpx k B).cpx.homology n))
  haveI : ∀ n, IsArtinian k ((prodSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsArtinian k ((onSetCpx k B).cpx.homology n))
  haveI : Epi ((prodSC k A B).g.f 0) :=
    (ModuleCat.epi_iff_surjective _).2
      (LinearMap.snd_surjective (R := k) (M := onSet (k := k) A 0) (M₂ := onSet (k := k) B 0))
  exact eulerChar_add (prodSC k A B) (prodSC_shortExact A B) N hB

/-- **The Mayer–Vietoris formula** `χ(Y) = χ(A) + χ(B) − χ(A ∩ B)`. -/
theorem eulerChar_mayerVietoris (A B : Sieve Y)
    (hL : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb (A.sup B) σ r)
    [∀ n, IsNoetherian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k A).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k B).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k B).cpx.homology n)]
    [∀ n, IsNoetherian k ((onSetCpx k (A.inf B)).cpx.homology n)]
    [∀ n, IsArtinian k ((onSetCpx k (A.inf B)).cpx.homology n)]
    [∀ n, IsNoetherian k ((fullCpx k Y).homology n)]
    [∀ n, IsArtinian k ((fullCpx k Y).homology n)] (N : ℕ)
    (hB : ∀ n, N < n → len (k := k) ((onSetCpx k B).cpx.homology n) = 0)
    (hY : ∀ n, N < n → len (k := k) ((fullCpx k Y).homology n) = 0) :
    χ (fullCpx k Y) N =
      χ (onSetCpx k A).cpx N + χ (onSetCpx k B).cpx N - χ (onSetCpx k (A.inf B)).cpx N := by
  let e : HomotopyEquiv (smallCpx k A B).cpx (fullCpx k Y) := smallHomotopyEquiv hL
  haveI : ∀ n, IsNoetherian k ((smallCpx k A B).cpx.homology n) :=
    fun n => isNoetherian_of_linearEquiv (homologyEquiv e n).symm
  haveI : ∀ n, IsArtinian k ((smallCpx k A B).cpx.homology n) :=
    fun n => isArtinian_of_linearEquiv (homologyEquiv e n).symm
  haveI := homology_isNoetherian (k := k) A B
  haveI := homology_isArtinian (k := k) A B
  haveI : ∀ n, IsNoetherian k ((mvSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((onSetCpx k (A.inf B)).cpx.homology n))
  haveI : ∀ n, IsArtinian k ((mvSC k A B).X₁.homology n) := fun n =>
    (inferInstance : IsArtinian k ((onSetCpx k (A.inf B)).cpx.homology n))
  haveI : ∀ n, IsNoetherian k ((mvSC k A B).X₂.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((prodCpx k A B).homology n))
  haveI : ∀ n, IsArtinian k ((mvSC k A B).X₂.homology n) := fun n =>
    (inferInstance : IsArtinian k ((prodCpx k A B).homology n))
  haveI : ∀ n, IsNoetherian k ((mvSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsNoetherian k ((smallCpx k A B).cpx.homology n))
  haveI : ∀ n, IsArtinian k ((mvSC k A B).X₃.homology n) := fun n =>
    (inferInstance : IsArtinian k ((smallCpx k A B).cpx.homology n))
  haveI : Epi ((mvSC k A B).g.f 0) := (ModuleCat.epi_iff_surjective _).2 (mvG_surjective A B 0)
  have hS : ∀ n, N < n → len (k := k) ((smallCpx k A B).cpx.homology n) = 0 := fun n hn => by
    rw [← hY n hn, len, len, (homologyEquiv e n).length_eq]
  have h1 := eulerChar_add (mvSC k A B) (mv_shortExact A B) N hS
  have h2 := eulerChar_prod (k := k) A B N hB
  have h3 := eulerChar_eq_of_homotopyEquiv e N
  change χ (prodCpx k A B) N = χ (onSetCpx k (A.inf B)).cpx N + χ (smallCpx k A B).cpx N at h1
  linarith

end MathlibExt.MayerVietorisEuler

end
