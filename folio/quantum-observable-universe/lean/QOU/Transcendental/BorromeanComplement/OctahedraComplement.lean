import Mathlib.Topology.LocallyFinite
import QOU.Transcendental.BorromeanComplement.CollapseInverse
import QOU.Transcendental.BorromeanComplement.OctantSurjective
import QOU.Transcendental.SimplexGluing.Hausdorff

/-!
# The complement of the Borromean rings is two ideal octahedra

The Borromean rings `rings ℝ` are three rhombi in the coordinate planes of space. Their complement in the 3-sphere, space with a point
at infinity, is homeomorphic to the space glued from the two octahedra of `octGluing`, without the vertices.

**Why.** The eight octants of the 3-sphere are cubes, and two points of the cubes give the same point of the 3-sphere if they are equal
and their signs agree where the sides are not zero. Off the arcs of the rings a cube is a half of an octahedron at the origin and a half of
an octahedron at infinity, and here the same points are glued (`rel_spotAt`, `agree_of_rel`). So there is a bijection. It is
continuous because the cubes are compact, and its inverse is continuous because the inverse of the map from the cube to the
bipyramid is (`exists_inverse`).

Archimedean step: T3 `exists_octahedra`
-/

set_option autoImplicit false

namespace QOU.Core.BorromeanComplement

open Topology QOU.Core.SimplexGluing

/-- The complement of the Borromean rings in the 3-sphere. -/
def ringsCompl : Set (OnePoint (Fin 3 → ℝ)) := {y | ∀ x ∈ rings ℝ, y ≠ (x : OnePoint (Fin 3 → ℝ))}

/-- The space glued from the two octahedra. -/
abbrev Octahedra := Glue.Space (Glue.ofGluing octGluing) ℝ 2

/-- **The complement of the Borromean rings in the 3-sphere is two ideal octahedra**, glued along their faces. -/
theorem exists_octahedra : ∃ e : ringsCompl ≃ Octahedra, Continuous e ∧ Continuous e.symm := by
  -- equal points of the 3-sphere
  have hform := fun ε => (continuous_toSphere ε).2
  have fibre : ∀ {ε ε' : Fin 3 → Bool} {p q : Cube}, toSphere ε p = toSphere ε' q ↔ p = q ∧ Agree p.1 ε ε' := by
    intro ε ε' p q
    rcases hform ε p with ⟨hp, e⟩ | ⟨x, e, hx⟩ <;> rcases hform ε' q with ⟨hq, e'⟩ | ⟨y, e', hy⟩ <;> rw [e, e']
    · have hp' := (eq_of_height p.2).2 hp
      refine ⟨fun _ => ⟨Subtype.ext (hp'.trans ((eq_of_height q.2).2 hq).symm), fun i hi => absurd ?_ hi⟩, fun _ => rfl⟩
      rw [hp', side]; simp
    · exact ⟨fun h => absurd h (OnePoint.infty_ne_coe _), fun h => absurd (h.1 ▸ hp) hy.height_ne⟩
    · exact ⟨fun h => absurd h (OnePoint.coe_ne_infty _), fun h => absurd (h.1 ▸ hq) hx.height_ne⟩
    · refine ⟨fun h => ?_, ?_⟩
      · obtain ⟨h1, h2⟩ := hx.eq (OnePoint.coe_injective h ▸ hy) p.2 q.2
        exact ⟨Subtype.ext h1, h2⟩
      · rintro ⟨rfl, h⟩
        exact congrArg _ (hx.unique hy p.2 h)
  have off : ∀ (ε : Fin 3 → Bool) (p : Cube), toSphere ε p ∈ ringsCompl ↔ ∀ i, arc p.1 i ≠ 1 := by
    intro ε p
    rcases hform ε p with ⟨hp, e⟩ | ⟨y, e, hy⟩
    · refine ⟨fun _ i hi => ?_, fun _ x _ h => ?_⟩
      · have h1 := (arc_eq_one p.2 i).1 hi
        rw [(eq_of_height p.2).2 hp] at h1
        exact one_ne_zero h1.2
      · rw [e] at h
        exact OnePoint.infty_ne_coe _ h
    · refine ⟨fun h i hi => h _ ((hy.mem_rings p.2).2 ⟨i, hi⟩) e, fun h x hx hx' => ?_⟩
      rw [e] at hx'
      obtain ⟨i, hi⟩ := (hy.mem_rings p.2).1 ((OnePoint.coe_injective hx').symm ▸ hx)
      exact h i hi
  obtain ⟨hq, onto⟩ := toSphere_surjective
  -- the cubes over the complement
  let q : (Fin 3 → Bool) × Cube → OnePoint (Fin 3 → ℝ) := fun a => toSphere a.1 a.2
  let A := q ⁻¹' ringsCompl
  let Q : A → ringsCompl := ringsCompl.restrictPreimage q
  have hQ : IsQuotientMap Q := by
    refine (hq.isClosedMap.restrictPreimage ringsCompl).isQuotientMap hq.restrictPreimage ?_
    rintro ⟨y, hy⟩
    obtain ⟨ε, p, rfl⟩ := onto y
    exact ⟨⟨(ε, p), hy⟩, rfl⟩
  have harc : ∀ a : A, ∀ i, arc a.1.2.1 i ≠ 1 := fun a => (off a.1.1 a.1.2).1 a.2
  have hco : ∀ a : A, IsCoord (center a.1.2.1) (axes a.1.2.1) := fun a => isCoord a.1.2.2 (harc a)
  -- the point of the octahedra
  have hgood : ∀ p : Fin 3 → ℝ, ∃ o, Good o p := fun p =>
    (le_total (high p) (low p)).elim (fun h => ⟨false, h⟩) fun h => ⟨true, h⟩
  let P : (o : Bool) → (Fin 3 → Bool) → A → Octahedra := fun o ε a => Glue.pt _ (spot o ε) (spotPoint (second o ε) (hco a))
  let k : A → Octahedra := fun a => if high a.1.2.1 ≤ low a.1.2.1 then P false a.1.1 a else P true a.1.1 a
  have hk : ∀ a o, Good o a.1.2.1 → k a = P o a.1.1 a := by
    intro a o ho
    have h : ∀ o', Good o' a.1.2.1 → P o' a.1.1 a = P o a.1.1 a := fun o' ho' =>
      (Glue.isOpen_nbhdSet.1 _ _ _ _).2 (rel_spotAt a.1.2.2 (hco a) ho' ho fun _ _ => rfl)
    by_cases hl : high a.1.2.1 ≤ low a.1.2.1
    · exact (if_pos hl).trans (h false hl)
    · exact (if_neg hl).trans (h true (not_le.1 hl).le)
  have hpt := (Glue.t2Space (G := Glue.ofGluing octGluing) (R := ℝ) (c := 2)).2
  have hc : ∀ i, Continuous fun a : A => a.1.2.1 i := fun i =>
    (continuous_apply i).comp (continuous_subtype_val.comp (continuous_snd.comp continuous_subtype_val))
  have hl : Continuous fun a : A => low a.1.2.1 :=
    ((continuous_const.sub (hc 0)).mul (continuous_const.sub (hc 1))).mul (continuous_const.sub (hc 2))
  have hh : Continuous fun a : A => high a.1.2.1 := ((hc 0).mul (hc 1)).mul (hc 2)
  have hax : ∀ i, Continuous fun a : A => axes a.1.2.1 i := fun i =>
    ((hc i).mul (continuous_const.sub (hc (i + 2)))).add (continuous_const.mul (continuous_const.mul (hl.min hh)))
  have hce : Continuous fun a : A => center a.1.2.1 := continuous_const.mul (continuous_const.mul (hl.sub hh).abs)
  have hP : ∀ o ε, Continuous (P o ε) := by
    intro o ε
    refine (hpt _).comp (continuous_induced_rng.2 (continuous_pi fun i => ?_))
    show Continuous fun a : A => coords (second o ε) (center a.1.2.1) (axes a.1.2.1) i
    fin_cases i <;> cases second o ε
    exacts [(hax 0).add hce, hce, hce, (hax 0).add hce, hax 1, hax 1, hax 2, hax 2]
  have hkc : Continuous k := by
    refine (locallyFinite_of_finite fun x : Bool × (Fin 3 → Bool) => {a : A | Good x.1 a.1.2.1 ∧ a.1.1 = x.2}).continuous
      (Set.eq_univ_of_forall fun a => ?_) (fun x => ?_) fun x => ?_
    · obtain ⟨o, ho⟩ := hgood a.1.2.1
      exact Set.mem_iUnion.2 ⟨(o, a.1.1), ho, rfl⟩
    · refine IsClosed.inter ?_ ((isClosed_discrete {x.2}).preimage (continuous_fst.comp continuous_subtype_val))
      obtain ⟨o, ε⟩ := x
      cases o
      · exact isClosed_le hh hl
      · exact isClosed_le hl hh
    · exact (hP x.1 x.2).continuousOn.congr fun a ha => by rw [hk a x.1 ha.1, ha.2]
  -- the bijection
  have hkQ : ∀ a b : A, k a = k b ↔ Q a = Q b := by
    intro a b
    obtain ⟨o, ho⟩ := hgood a.1.2.1
    obtain ⟨o', ho'⟩ := hgood b.1.2.1
    rw [hk a o ho, hk b o' ho', (Glue.isOpen_nbhdSet.1 _ _ _ _), Subtype.ext_iff]
    show _ ↔ toSphere a.1.1 a.1.2 = toSphere b.1.1 b.1.2
    rw [fibre]
    constructor
    · intro h
      obtain ⟨h1, h2⟩ := agree_of_rel a.1.2.2 b.1.2.2 (harc a) (hco a) (hco b) ho ho' h
      exact ⟨Subtype.ext h1, h2⟩
    · rintro ⟨h1, h2⟩
      obtain ⟨⟨ε, p⟩, ha⟩ := a
      obtain ⟨⟨ε', p'⟩, hb⟩ := b
      obtain rfl : p = p' := h1
      exact rel_spotAt p.2 _ ho ho' h2
  have hkon : ∀ (t : Fin 8) (s : Bool), ∃ (o : Bool) (ε : Fin 3 → Bool), ∃ g : {x : Point (Fin 4) ℝ 2 // bif s then x.coord 0 ≤ x.coord 1 else x.coord 1 ≤ x.coord 0} → Cube,
      Continuous g ∧ ∀ x, ∃ h : (ε, g x) ∈ A, k ⟨(ε, g x), h⟩ = Glue.pt _ t x.1 := by
    intro t s
    obtain ⟨o, ε, ht, hs⟩ := exists_signs t s
    obtain ⟨g, hg, hg'⟩ := exists_inverse
    let S := {x : Point (Fin 4) ℝ 2 // bif s then x.coord 0 ≤ x.coord 1 else x.coord 1 ≤ x.coord 0}
    let γ : S → ℝ := fun x => bif s then x.1.coord 0 else x.1.coord 1
    let c : S → Fin 3 → ℝ := fun x =>
      ![bif s then x.1.coord 1 - x.1.coord 0 else x.1.coord 0 - x.1.coord 1, x.1.coord 2, x.1.coord 3]
    have hco : ∀ x : S, ∃ h : IsCoord (γ x) (c x), x.1 = spotPoint s h := fun x => exists_coord x.1 s x.2
    let δ : S → ℝ := fun x => bif o then -(2 * γ x) else 2 * γ x
    have hδ : ∀ x : S, |δ x| = 2 * γ x := fun x => by
      obtain ⟨h, -⟩ := hco x
      have := h.g_nonneg
      cases o
      · exact abs_of_nonneg (by show 0 ≤ 2 * γ x; linarith)
      · show |-(2 * γ x)| = _
        rw [abs_neg, abs_of_nonneg (by linarith)]
    let b : S → bipyramid := fun x => ⟨(δ x, c x), (hco x).1.nonneg, (hco x).1.ne_one, by
      show |δ x| + _ = 1
      rw [hδ]; exact (hco x).1.sum⟩
    have hx : ∀ i, Continuous fun x : S => x.1.coord i := fun i =>
      (continuous_apply i).comp (continuous_induced_dom.comp continuous_subtype_val)
    have hb : Continuous b := by
      refine Continuous.subtype_mk (Continuous.prodMk ?_ (continuous_pi fun i => ?_)) _
      · cases o <;> cases s
        exacts [continuous_const.mul (hx 1), continuous_const.mul (hx 0), (continuous_const.mul (hx 1)).neg, (continuous_const.mul (hx 0)).neg]
      · fin_cases i
        · cases s
          exacts [(hx 0).sub (hx 1), (hx 1).sub (hx 0)]
        exacts [hx 2, hx 3]
    refine ⟨o, ε, fun x => g (b x), hg.comp hb, fun x => ?_⟩
    obtain ⟨h1, h2, h3⟩ := hg' (b x)
    have hA : (ε, g (b x)) ∈ A := (off ε (g (b x))).2 h1
    refine ⟨hA, ?_⟩
    obtain ⟨h, hxs⟩ := hco x
    have hgo : Good o (g (b x)).1 := by
      have h4 := h.g_nonneg
      have h2 : low (g (b x)).1 - high (g (b x)).1 = δ x := h2
      cases o
      · have h2 : low (g (b x)).1 - high (g (b x)).1 = 2 * γ x := h2
        show high _ ≤ low _; linarith
      · have h2 : low (g (b x)).1 - high (g (b x)).1 = -(2 * γ x) := h2
        show low _ ≤ high _; linarith
    rw [hk _ o hgo]
    have h5 : center (g (b x)).1 = γ x := by
      have h2 : low (g (b x)).1 - high (g (b x)).1 = δ x := h2
      have h6 := two_mul_center (g (b x)).1
      rw [h2, hδ] at h6
      linarith
    show Glue.pt _ (spot o ε) (spotPoint (second o ε) _) = _
    rw [ht]
    congr 1
    rw [hxs]
    ext i
    show coords (second o ε) (center (g (b x)).1) (axes (g (b x)).1) i = coords s (γ x) (c x) i
    rw [hs, h5, h3]
  -- the homeomorphism
  obtain ⟨F, hF⟩ : ∃ F : ringsCompl → Octahedra, ∀ a, F (Q a) = k a := by
    refine ⟨fun y => k (Function.surjInv hQ.surjective y), fun a => (hkQ _ _).2 (Function.surjInv_eq hQ.surjective _)⟩
  have hFc : Continuous F := hQ.continuous_iff.2 (by rw [show F ∘ Q = k from funext hF]; exact hkc)
  have hFb : Function.Bijective F := by
    constructor
    · intro y y' h
      obtain ⟨a, rfl⟩ := hQ.surjective y
      obtain ⟨b, rfl⟩ := hQ.surjective y'
      rw [hF, hF] at h
      exact (hkQ a b).1 h
    · rintro ⟨t, x⟩
      rcases le_total (x.coord 1) (x.coord 0) with h | h
      · obtain ⟨o, ε, g, -, hg⟩ := hkon t false
        obtain ⟨hA, e⟩ := hg ⟨x, h⟩
        exact ⟨_, (hF ⟨_, hA⟩).trans e⟩
      · obtain ⟨o, ε, g, -, hg⟩ := hkon t true
        obtain ⟨hA, e⟩ := hg ⟨x, h⟩
        exact ⟨_, (hF ⟨_, hA⟩).trans e⟩
  let e := Equiv.ofBijective F hFb
  refine ⟨e, hFc, isQuotientMap_quot_mk.continuous_iff.2 (continuous_sigma fun t => ?_)⟩
  show Continuous fun x : Point (Fin 4) ℝ 2 => e.symm (Glue.pt _ t x)
  have hx : ∀ i, Continuous fun x : Point (Fin 4) ℝ 2 => x.coord i := fun i => (continuous_apply i).comp continuous_induced_dom
  refine (locallyFinite_of_finite fun s : Bool =>
    {x : Point (Fin 4) ℝ 2 | bif s then x.coord 0 ≤ x.coord 1 else x.coord 1 ≤ x.coord 0}).continuous
    (Set.eq_univ_of_forall fun x => ?_) (fun s => ?_) fun s => ?_
  · rcases le_total (x.coord 1) (x.coord 0) with h | h
    · exact Set.mem_iUnion.2 ⟨false, h⟩
    · exact Set.mem_iUnion.2 ⟨true, h⟩
  · cases s
    · exact isClosed_le (hx 1) (hx 0)
    · exact isClosed_le (hx 0) (hx 1)
  · rw [continuousOn_iff_continuous_restrict]
    obtain ⟨o, ε, g, hg, hgk⟩ := hkon t s
    have h1 : Continuous fun x : {x : Point (Fin 4) ℝ 2 // bif s then x.coord 0 ≤ x.coord 1 else x.coord 1 ≤ x.coord 0} =>
        (⟨toSphere ε (g x), (hgk x).1⟩ : ringsCompl) := ((continuous_toSphere ε).1.comp hg).subtype_mk _
    refine h1.congr fun x => (e.symm_apply_eq.2 ?_).symm
    obtain ⟨hA, h2⟩ := hgk x
    exact (h2.symm.trans (hF _).symm)

end QOU.Core.BorromeanComplement
