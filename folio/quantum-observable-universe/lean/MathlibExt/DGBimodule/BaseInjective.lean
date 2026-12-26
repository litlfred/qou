import MathlibExt.DGBimodule.Homogeneous
import MathlibExt.DGBimodule.SyzygyFlat

/-!
# A base ring that is isomorphic to a bounded complex of injective modules

`RepBase E`: the part of `E` of internal degree zero is isomorphic to `R` in the derived category of `R`-modules, by elements. This
is invariant under quasi-isomorphisms. If moreover the terms are injective and zero in large degrees, then maps to `R` from an
`i`-th syzygy of sufficiently high order extend to the free module that contains it (`extend_of_repBase`), so injective modules have finite flat
dimension (`good_of_injective`).
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- In internal degree zero the cohomology of `E` is `R`, in cohomological degree zero. -/
def RepBase (E : BiCpx 𝒮 𝒯) : Prop :=
  (∃ j ∈ E.gr (0, 0), E.d j = 0 ∧ (∀ r : R, (∃ w, r • j = E.d w) → r = 0) ∧
    ∀ z ∈ E.gr (0, 0), E.d z = 0 → ∃ (r : R) (w : E.X), z = r • j + E.d w) ∧
  ∀ c : ℤ, c ≠ 0 → ∀ z ∈ E.gr (c, 0), E.d z = 0 → ∃ w, z = E.d w

variable {E E' : BiCpx 𝒮 𝒯}

theorem RepBase.map (h : RepBase E) {φ : BiCpx.Hom E E'} (hφ : φ.IsQuasiIso) : RepBase E' := by
  obtain ⟨⟨j, h1, h2, h3, h4⟩, h5⟩ := h
  refine ⟨⟨φ.f j, φ.mem h1, by rw [← φ.comm, h2, map_zero], fun r ⟨w, hw⟩ => h3 r (hφ.inj _ (by rw [map_smul, h2, smul_zero])
    ⟨w, by rw [map_smul]; exact hw⟩), fun z hz hdz => ?_⟩, fun c hc z hz hdz => ?_⟩
  · obtain ⟨x, hx, hdx, w, -, hw⟩ := hφ.surj_homogeneous hz hdz
    obtain ⟨r, w', hw'⟩ := h4 x hx hdx
    exact ⟨r, φ.f w' + w, by rw [hw, hw', map_add, map_smul, φ.comm, map_add, add_assoc]⟩
  · obtain ⟨x, hx, hdx, w, -, hw⟩ := hφ.surj_homogeneous hz hdz
    obtain ⟨w', hw'⟩ := h5 c hc x hx hdx
    exact ⟨φ.f w' + w, by rw [hw, hw', φ.comm, map_add]⟩

theorem RepBase.comap (h : RepBase E') {φ : BiCpx.Hom E E'} (hφ : φ.IsQuasiIso) : RepBase E := by
  obtain ⟨⟨j, h1, h2, h3, h4⟩, h5⟩ := h
  obtain ⟨x, hx, hdx, w, -, hw⟩ := hφ.surj_homogeneous h1 h2
  refine ⟨⟨x, hx, hdx, fun r ⟨w', hw'⟩ => h3 r ⟨φ.f w' + r • w, ?_⟩, fun z hz hdz => ?_⟩, fun c hc z hz hdz => ?_⟩
  · rw [hw, smul_add, ← map_smul, hw', map_add, φ.comm, map_smul]
  · obtain ⟨r, w', hw'⟩ := h4 (φ.f z) (φ.mem hz) (by rw [← φ.comm, hdz, map_zero])
    obtain ⟨v, hv⟩ := hφ.inj (z - r • x) (by rw [map_sub, map_smul, hdz, hdx, smul_zero, sub_zero])
      ⟨r • w + w', by rw [map_sub, map_smul, hw', hw, map_add, map_smul, smul_add]; abel⟩
    exact ⟨r, v, by rw [← hv]; abel⟩
  · obtain ⟨w', hw'⟩ := h5 c hc (φ.f z) (φ.mem hz) (by rw [← φ.comm, hdz, map_zero])
    exact hφ.inj z hdz ⟨w', hw'⟩

theorem RepBase.of_qiso (h : BiCpx.QIso E E') : RepBase E ↔ RepBase E' := by
  induction h with
  | rel X Y h => obtain ⟨φ, hφ⟩ := h; exact ⟨fun h => h.map hφ, fun h => h.comap hφ⟩
  | refl X => exact Iff.rfl
  | symm X Y _ ih => exact ih.symm
  | trans X Y Z _ _ ih ih' => exact ih.trans ih'

/-- Maps from submodules of finite free modules to the parts of internal degree zero extend. -/
def ExtendsBase (E : BiCpx 𝒮 𝒯) : Prop :=
  ∀ (c : ℤ) (n : ℕ) (K : Submodule R (Fin n → R)) (h : K →ₗ[R] E.X), (∀ k, h k ∈ E.gr (c, 0)) →
    ∃ h' : (Fin n → R) →ₗ[R] E.X, (∀ x, h' x ∈ E.gr (c, 0)) ∧ ∀ k : K, h' k = h k

/-- A linear map on a finite free module, from its values on the basis. -/
theorem exists_linear_pi {n : ℕ} {M : Type*} [AddCommGroup M] [Module R M] (y : Fin n → M) :
    ∃ f : (Fin n → R) →ₗ[R] M, (∀ j, f (Pi.single j 1) = y j) ∧ ∀ N : Submodule R M, (∀ j, y j ∈ N) → ∀ x, f x ∈ N :=
  ⟨Fintype.linearCombination R y, fun j => by rw [Fintype.linearCombination_apply_single, one_smul], fun N hN x => by
    rw [Fintype.linearCombination_apply]; exact Submodule.sum_mem _ fun j _ => N.smul_mem _ (hN j)⟩

section

variable (hE : RepBase E) (hI : ExtendsBase E) {m : ℤ} (hm : ∀ c, m < c → E.gr (c, 0) = ⊥)

include hI in
/-- The common step: a cocycle on a syzygy is the restriction of a cocycle on the free module, if the next one is a coboundary. -/
theorem exists_cocycle_extension {V : Type u} [AddCommGroup V] [Module R V] {n : ℕ} {p : (Fin n → R) →ₗ[R] V}
    (hp : Function.Surjective p) {c : ℤ} {h : LinearMap.ker p →ₗ[R] E.X} (h1 : ∀ k, h k ∈ E.gr (c, 0)) (h2 : ∀ k, E.d (h k) = 0)
    (next : ∀ h'' : V →ₗ[R] E.X, (∀ v, h'' v ∈ E.gr (c + 1, 0)) → (∀ v, E.d (h'' v) = 0) →
      ∃ w : V →ₗ[R] E.X, (∀ v, w v ∈ E.gr (c, 0)) ∧ ∀ v, h'' v = E.d (w v)) :
    ∃ f : (Fin n → R) →ₗ[R] E.X, (∀ x, f x ∈ E.gr (c, 0)) ∧ (∀ x, E.d (f x) = 0) ∧ ∀ k : LinearMap.ker p, f k = h k := by
  obtain ⟨h', a1, a2⟩ := hI c n _ h h1
  have hle : LinearMap.ker p ≤ LinearMap.ker (E.d ∘ₗ h') := fun x hx => by
    rw [LinearMap.mem_ker, LinearMap.comp_apply, a2 ⟨x, hx⟩, h2]
  let h'' : V →ₗ[R] E.X := (LinearMap.ker p).liftQ (E.d ∘ₗ h') hle ∘ₗ (p.quotKerEquivOfSurjective hp).symm.toLinearMap
  have b1 : ∀ x, h'' (p x) = E.d (h' x) := fun x => by
    have e : (p.quotKerEquivOfSurjective hp).symm (p x) = Submodule.Quotient.mk x := by
      rw [LinearEquiv.symm_apply_eq]; rfl
    exact congrArg ((LinearMap.ker p).liftQ (E.d ∘ₗ h') hle) e
  obtain ⟨w, c1, c2⟩ := next h'' (fun v => by obtain ⟨x, rfl⟩ := hp v; rw [b1]; exact E.d_mem (a1 x))
    (fun v => by obtain ⟨x, rfl⟩ := hp v; rw [b1, E.d_d])
  refine ⟨h' - w ∘ₗ p, fun x => sub_mem (a1 x) (c1 _), fun x => ?_, fun k => ?_⟩
  · rw [LinearMap.sub_apply, LinearMap.comp_apply, map_sub, ← c2, b1, sub_self]
  · rw [LinearMap.sub_apply, LinearMap.comp_apply, a2, show p k = 0 from k.2, map_zero, sub_zero]

/-- A statement about kernels of maps from free modules holds for a syzygy. -/
theorem syz_transport {V V' : Type u} [AddCommGroup V] [Module R V] [AddCommGroup V'] [Module R V'] {n : ℕ}
    {p : (Fin n → R) →ₗ[R] V'} {j : V →ₗ[R] (Fin n → R)} (hj : Function.Injective j) (hjp : Function.Exact j p) {c : ℤ}
    (H : ∀ h : LinearMap.ker p →ₗ[R] E.X, (∀ k, h k ∈ E.gr (c + 1, 0)) → (∀ k, E.d (h k) = 0) →
      ∃ w : LinearMap.ker p →ₗ[R] E.X, (∀ k, w k ∈ E.gr (c + 1 - 1, 0)) ∧ ∀ k, h k = E.d (w k))
    (h : V →ₗ[R] E.X) (h1 : ∀ v, h v ∈ E.gr (c + 1, 0)) (h2 : ∀ v, E.d (h v) = 0) :
    ∃ w : V →ₗ[R] E.X, (∀ v, w v ∈ E.gr (c, 0)) ∧ ∀ v, h v = E.d (w v) := by
  let e : V ≃ₗ[R] LinearMap.ker p := (LinearEquiv.ofInjective j hj).trans (LinearEquiv.ofEq _ _ hjp.linearMap_ker_eq.symm)
  obtain ⟨w, c1, c2⟩ := H (h ∘ₗ e.symm.toLinearMap) (fun k => h1 _) (fun k => h2 _)
  refine ⟨w ∘ₗ e.toLinearMap, fun v => by have := c1 (e v); rwa [add_sub_cancel_right] at this, fun v => ?_⟩
  exact (congrArg h (e.symm_apply_apply v)).symm.trans (c2 (e v))

include hE hI hm in
/-- In positive degrees, cocycles on a syzygy of sufficiently high order are coboundaries. -/
theorem syz_coboundary : ∀ (i : ℕ) (c : ℤ), 0 < c → m < c + i → ∀ (V : Type u) [AddCommGroup V] [Module R V], IsSyz R i V →
    ∀ (n : ℕ) (p : (Fin n → R) →ₗ[R] V), Function.Surjective p → ∀ h : LinearMap.ker p →ₗ[R] E.X, (∀ k, h k ∈ E.gr (c, 0)) →
      (∀ k, E.d (h k) = 0) → ∃ w : LinearMap.ker p →ₗ[R] E.X, (∀ k, w k ∈ E.gr (c - 1, 0)) ∧ ∀ k, h k = E.d (w k)
  | 0, c, _, hci, _, _, _, _, _, _, _, h, h1, _ => ⟨0, fun k => zero_mem _, fun k => by
      have := h1 k
      rw [hm c (by simpa using hci), Submodule.mem_bot] at this
      rw [this]; exact (map_zero _).symm⟩
  | i + 1, c, hc, hci, V, _, _, ⟨V', _, _, hV', n', p', j, hp', hj, hjp⟩, n, p, hp, h, h1, h2 => by
      obtain ⟨f, a1, a2, a3⟩ := exists_cocycle_extension hI hp h1 h2 fun h'' b1 b2 =>
        syz_transport hj hjp (syz_coboundary i (c + 1) (by omega) (by push_cast at hci; omega) V' hV' n' p' hp') h'' b1 b2
      have key : ∀ x, ∃ w ∈ E.gr (c - 1, 0), f x = E.d w := fun x =>
        BiCpx.exists_homogeneous (a1 x) (hE.2 c hc.ne' _ (a1 x) (a2 x))
      choose y y1 y2 using key
      obtain ⟨u, u1, u2⟩ := exists_linear_pi (R := R) fun j => y (Pi.single j 1)
      have hu : E.d ∘ₗ u = f := LinearMap.pi_ext' fun j => LinearMap.ext_ring (by
        change E.d (u (Pi.single j 1)) = f (Pi.single j 1)
        rw [u1, ← y2])
      exact ⟨u ∘ₗ Submodule.subtype _, fun k => u2 _ (fun j => y1 _) _, fun k => (a3 k).symm.trans (LinearMap.congr_fun hu k).symm⟩

include hE hI hm in
/-- **Maps to `R` from a syzygy of sufficiently high order extend to the free module.** -/
theorem extend_of_repBase {i : ℕ} (hi : m < i + 1) (V : Type u) [AddCommGroup V] [Module R V] (hV : IsSyz R (i + 1) V) (n : ℕ)
    (p : (Fin n → R) →ₗ[R] V) (hp : Function.Surjective p) (f : LinearMap.ker p →ₗ[R] R) :
    ∃ f' : (Fin n → R) →ₗ[R] R, ∀ x : LinearMap.ker p, f' x = f x := by
  obtain ⟨⟨j, h1, h2, h3, h4⟩, -⟩ := id hE
  obtain ⟨V', _, _, hV', n', p', j', hp', hj, hjp⟩ := hV
  obtain ⟨φ, a1, a2, a3⟩ := exists_cocycle_extension hI hp (c := 0) (h := f.smulRight j) (fun k => Submodule.smul_mem _ _ h1)
    (fun k => by rw [LinearMap.smulRight_apply, map_smul, h2, smul_zero]) fun h'' b1 b2 =>
      syz_transport hj hjp (syz_coboundary hE hI hm i (0 + 1) (by omega) (by omega) V' hV' n' p' hp') h'' b1 b2
  choose r w hw using fun x => h4 _ (a1 x) (a2 x)
  obtain ⟨ρ, r1, -⟩ := exists_linear_pi (R := R) fun j => r (Pi.single j 1)
  obtain ⟨u, u1, -⟩ := exists_linear_pi (R := R) fun j => w (Pi.single j 1)
  have hφ : φ = ρ.smulRight j + E.d ∘ₗ u := LinearMap.pi_ext' fun t => LinearMap.ext_ring (by
    change φ (Pi.single t 1) = ρ (Pi.single t 1) • j + E.d (u (Pi.single t 1))
    rw [r1, u1, ← hw])
  refine ⟨ρ, fun x => (sub_eq_zero.1 (h3 _ ⟨u x, ?_⟩)).symm⟩
  have := a3 x
  rw [hφ] at this
  change ρ x • j + E.d (u x) = f x • j at this
  rw [sub_smul, ← this, add_sub_cancel_left]

end

end MathlibExt.DGBimodule
