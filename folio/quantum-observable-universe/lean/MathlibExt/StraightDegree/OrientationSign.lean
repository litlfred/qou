import MathlibExt.StraightDegree.Orientation
import QOU.Transcendental.MathlibExt.StraightDegree.QuotientChart

/-!
# Two geometries on one manifold give the same orientation up to sign

Let a connected Hausdorff manifold `M` be a quotient of two geometries of the same dimension. Over every commutative ring, the orientation
of `M` by the small positively oriented straight simplices of the first geometry is `1` or `-1` times the one of the second
(`eq_or_eq_neg_of_marks`).

**Why.** At a point `y` both classes come from single simplices, so they are defined over every ring `R`. The local homology over `R` is
isomorphic to `R`, and both classes generate it, so they differ by a unit of `R` (`Geom.Marks.exists_unit_smul`). The relation between the
two simplices is a boundary plus a chain off `y`, and it maps to every ring to which `R` maps. For `R = ℤ` the unit is `1` or `-1`.
A section of the local homology of a connected manifold is determined by its value at one point.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Topology CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains
  MathlibExt.SingularAffine MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality
  MathlibExt.RelativeChains MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology
  MathlibExt.CycleClass MathlibExt.EmbeddingLocalHomology MathlibExt.FundamentalClass
  MathlibExt.LocalSections

section base

variable {R k : Type} [CommRing R] [CommRing k] (φ : R →+* k) {X : Type} [TopologicalSpace X]

/-- The change of coefficients along a ring homomorphism. -/
def coeffChain (n : ℕ) : SC (singular X) R n →+ SC (singular X) k n := Finsupp.mapRange.addMonoidHom φ.toAddMonoidHom

theorem coeffChain_single {n : ℕ} (s : (singular X).S n) (a : R) :
    coeffChain φ n (Finsupp.single s a) = Finsupp.single s (φ a) :=
  Finsupp.mapRange_single (hf := map_zero φ)

theorem coeffChain_smul {n : ℕ} (a : R) (c : SC (singular X) R n) : coeffChain φ n (a • c) = φ a • coeffChain φ n c :=
  Finsupp.ext fun s => map_mul φ a (c s)

theorem sbd_coeffChain (n : ℕ) (c : SC (singular X) R (n + 1)) : sbd n (coeffChain φ (n + 1) c) = coeffChain φ n (sbd n c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add c c' h h' => rw [map_add, map_add, h, h', map_add, map_add]
  | single s a =>
    have h : Finsupp.single s a = a • Finsupp.single s (1 : R) := by rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [h, coeffChain_smul, map_smul, map_smul, coeffChain_smul]
    congr 1
    rw [coeffChain_single, map_one, sbd_single, sbd_single, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [coeffChain_smul, coeffChain_single, map_one, map_pow, map_neg, map_one]

theorem coeffChain_mem {n : ℕ} {A : Sieve (singular X)} {c : SC (singular X) R n} (h : c ∈ (onSetCpx R A).N n) :
    coeffChain φ n c ∈ (onSetCpx k A).N n := fun _ hs => h (Finsupp.support_mapRange (hf := map_zero φ) hs)

end base

variable {m : ℕ} {V V' : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup V'] [NormedSpace ℝ V']
  {Y Y' : Type} [TopologicalSpace Y] [TopologicalSpace Y'] [T2Space Y] [T2Space Y'] {g : Geom (m + 1) V Y} {g' : Geom (m + 1) V' Y'}
  {M : Type} [TopologicalSpace M] {p : C(Y, M)} {p' : C(Y', M)}

/-- **The local classes of two marking simplices differ by a unit that comes from every ring of coefficients** which maps to the
given one. -/
theorem Geom.Marks.exists_unit_smul [T1Space M] {R k : Type} [CommRing R] [CommRing k] (φ : R →+* k) (hg : g.Full) (hg' : g'.Full)
    (hp : IsLocalHomeomorph p) (hp' : IsLocalHomeomorph p') {y : M} {τ : C(Δ (m + 1), Y)} {x : Y} {τ' : C(Δ (m + 1), Y')} {x' : Y'}
    (H : g.Marks p y τ x) (H' : g'.Marks p' y τ' x') : ∃ u : Rˣ, H.cls (k := k) = φ u • H'.cls := by
  have hbij : Function.Bijective fun r : R => r • H'.cls (k := R) := by
    obtain rfl := H'.map_eq
    obtain ⟨U, hU, hi, hτU, hvU⟩ := H'.nbhd
    let z : U := ⟨x', hvU H'.mem_hull⟩
    obtain ⟨e⟩ := hg'.exists_iso (k := R) hU z
    haveI := isIso_pushHS R (patch p' U) (patch_isOpenEmbedding hp' hU hi) z (patch_mapsTo hi z) (m + 1)
    exact bijective_smul_of_span ((asIso (pushHS R (patch p' U) (patch_mapsTo hi z) (m + 1))).symm ≪≫ e)
      (Geom.Marks.span_cls hg' hp' H')
  obtain ⟨a, ha⟩ := hbij.2 (H.cls (k := R))
  obtain ⟨b, hb⟩ := Submodule.mem_span_singleton.1 ((Geom.Marks.span_cls (k := R) hg hp H).ge (Submodule.mem_top (x := H'.cls (k := R))))
  have hab : b * a = 1 := hbij.1 (by
    show (b * a) • H'.cls = (1 : R) • H'.cls
    rw [mul_smul, one_smul]
    exact (congrArg (b • ·) ha).trans hb)
  refine ⟨⟨a, b, by rw [mul_comm]; exact hab, hab⟩, ?_⟩
  have h0 : relCls (onSetCpx R (inS ({y}ᶜ : Set M))) m (⟨_, H.mem_cyc⟩ - a • ⟨_, H'.mem_cyc⟩) = 0 := by
    rw [map_sub, map_smul]
    exact sub_eq_zero.2 ha.symm
  obtain ⟨c, hc⟩ := (relCls_eq_zero_iff _ _ _).1 h0
  refine sub_eq_zero.1 ?_
  have : H.cls (k := k) - φ a • H'.cls =
      relCls (onSetCpx k (inS ({y}ᶜ : Set M))) m (⟨_, H.mem_cyc⟩ - φ a • ⟨_, H'.mem_cyc⟩) := by
    rw [map_sub, map_smul]; rfl
  refine this.trans ((relCls_eq_zero_iff _ _ _).2 ⟨coeffChain φ _ c, ?_⟩)
  have := coeffChain_mem φ hc
  rw [map_sub, ← sbd_coeffChain] at this
  convert this using 2
  show sg k (p.comp τ) - φ a • sg k (p'.comp τ') = coeffChain φ _ (sg R (p.comp τ) - a • sg R (p'.comp τ'))
  rw [map_sub, coeffChain_smul]
  exact congrArg₂ (fun u v => u - φ a • v) (by rw [sg, sg]; erw [coeffChain_single]; rw [map_one])
    (by rw [sg, sg]; erw [coeffChain_single]; rw [map_one])

/-- **The orientations of a connected manifold by two geometries agree up to one sign**, over every commutative ring. -/
theorem eq_or_eq_neg_of_marks [T2Space M] [PreconnectedSpace M] [Nonempty M] {k : Type} [CommRing k] (hg : g.Full) (hg' : g'.Full)
    (h : g.Cover p) (h' : g'.Cover p') {o o' : Orientation k M m}
    (ho : ∀ (y : M) (τ : C(Δ (m + 1), Y)) (x : Y) (H : g.Marks p y τ x), o.μ y = H.cls)
    (ho' : ∀ (y : M) (τ : C(Δ (m + 1), Y')) (x : Y') (H : g'.Marks p' y τ x), o'.μ y = H.cls) : o.μ = o'.μ ∨ o.μ = -o'.μ := by
  obtain ⟨y⟩ := ‹Nonempty M›
  obtain ⟨x, rfl⟩ := h.surj y
  obtain ⟨x', hx'⟩ := h'.surj (p x)
  obtain ⟨τ, H, -⟩ := hg.exists_marks h.cov.isLocalHomeomorph x isOpen_univ (mem_univ _)
  obtain ⟨τ', H', -⟩ := hg'.exists_marks h'.cov.isLocalHomeomorph x' isOpen_univ (mem_univ _)
  rw [hx'] at H'
  obtain ⟨u, hu⟩ := Geom.Marks.exists_unit_smul (Int.castRingHom k) hg hg' h.cov.isLocalHomeomorph h'.cov.isLocalHomeomorph H H'
  have hloc : ∀ x : M, ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ EuclideanSpace ℝ (Fin (m + 1))) :=
    hg.exists_chart_quot h.cov.isLocalHomeomorph h.surj
  rcases Int.units_eq_one_or u with rfl | rfl
  · left
    refine eq_of_eq_at hloc o.locallyConsistent o'.locallyConsistent (x := p x) ?_
    rw [ho _ _ _ H, ho' _ _ _ H', hu]; simp
  · right
    refine eq_of_eq_at hloc o.locallyConsistent (neg_mem o'.locallyConsistent) (x := p x) ?_
    rw [Pi.neg_apply, ho _ _ _ H, ho' _ _ _ H', hu]; simp

end MathlibExt.StraightDegree
