import MathlibExt.DGBimodule.Homogeneous
import MathlibExt.DGBimodule.Rigid

/-!
# Maps out of a complex of projective bimodules

* `Bilin`, `Bideg`: a map between complexes of bimodules is linear for both actions, and has a given bidegree.
* `exists_homotopy`: a homogeneous cocycle of `Hom (P, Y)` is a coboundary, if `P` is a complex of projective bimodules
  that is zero in large degrees and `Y` is exact.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

section Bilin

variable {X Y Z : BiCpx 𝒮 𝒯}

/-- Linear for both actions. -/
structure Bilin (φ : X.X →ₗ[R] Y.X) : Prop where
  left : ∀ (a : S) x, φ (a • x) = a • φ x
  right : ∀ (a : T) x, φ (a • x) = a • φ x

/-- Of cohomological degree `m` and internal degree `g`. -/
def Bideg (φ : X.X →ₗ[R] Y.X) (m : ℤ) (g : G) : Prop := ∀ (p : ℤ) (h : G), ∀ x ∈ X.gr (p, h), φ x ∈ Y.gr (p + m, h + g)

theorem Bilin.add {φ ψ : X.X →ₗ[R] Y.X} (h : Bilin φ) (h' : Bilin ψ) : Bilin (φ + ψ) :=
  ⟨fun a x => by rw [LinearMap.add_apply, LinearMap.add_apply, h.left, h'.left, smul_add],
    fun a x => by rw [LinearMap.add_apply, LinearMap.add_apply, h.right, h'.right, smul_add]⟩
theorem Bilin.sub {φ ψ : X.X →ₗ[R] Y.X} (h : Bilin φ) (h' : Bilin ψ) : Bilin (φ - ψ) :=
  ⟨fun a x => by rw [LinearMap.sub_apply, LinearMap.sub_apply, h.left, h'.left, smul_sub],
    fun a x => by rw [LinearMap.sub_apply, LinearMap.sub_apply, h.right, h'.right, smul_sub]⟩
theorem Bilin.zero : Bilin (0 : X.X →ₗ[R] Y.X) := ⟨fun a _ => (smul_zero a).symm, fun a _ => (smul_zero a).symm⟩
theorem Bilin.smul (r : R) {φ : X.X →ₗ[R] Y.X} (h : Bilin φ) : Bilin (r • φ) :=
  ⟨fun a x => by rw [LinearMap.smul_apply, LinearMap.smul_apply, h.left, smul_comm],
    fun a x => by rw [LinearMap.smul_apply, LinearMap.smul_apply, h.right, smul_comm]⟩
theorem Bilin.comp {ψ : Y.X →ₗ[R] Z.X} {φ : X.X →ₗ[R] Y.X} (h : Bilin ψ) (h' : Bilin φ) : Bilin (ψ ∘ₗ φ) :=
  ⟨fun a x => by rw [LinearMap.comp_apply, LinearMap.comp_apply, h'.left, h.left],
    fun a x => by rw [LinearMap.comp_apply, LinearMap.comp_apply, h'.right, h.right]⟩
theorem bilin_d (X : BiCpx 𝒮 𝒯) : Bilin (X := X) (Y := X) X.d := ⟨X.d_left, X.d_right⟩
theorem bilin_hom (φ : BiCpx.Hom X Y) : Bilin φ.f := ⟨φ.left, φ.right⟩

theorem Bideg.add {φ ψ : X.X →ₗ[R] Y.X} {m : ℤ} {g : G} (h : Bideg φ m g) (h' : Bideg ψ m g) : Bideg (φ + ψ) m g :=
  fun p k x hx => add_mem (h p k x hx) (h' p k x hx)
theorem Bideg.sub {φ ψ : X.X →ₗ[R] Y.X} {m : ℤ} {g : G} (h : Bideg φ m g) (h' : Bideg ψ m g) : Bideg (φ - ψ) m g :=
  fun p k x hx => sub_mem (h p k x hx) (h' p k x hx)
theorem Bideg.zero (m : ℤ) (g : G) : Bideg (0 : X.X →ₗ[R] Y.X) m g := fun _ _ _ _ => zero_mem _
theorem Bideg.smul (r : R) {φ : X.X →ₗ[R] Y.X} {m : ℤ} {g : G} (h : Bideg φ m g) : Bideg (r • φ) m g :=
  fun p k x hx => Submodule.smul_mem _ r (h p k x hx)
theorem Bideg.comp {ψ : Y.X →ₗ[R] Z.X} {φ : X.X →ₗ[R] Y.X} {m m' n : ℤ} {g g' k : G} (h : Bideg ψ m g) (h' : Bideg φ m' g')
    (hn : m' + m = n) (hk : g' + g = k) : Bideg (ψ ∘ₗ φ) n k := fun p l x hx => by
  have := h _ _ _ (h' p l x hx)
  rwa [add_assoc, add_assoc, hn, hk] at this
theorem bideg_d (X : BiCpx 𝒮 𝒯) : Bideg (X := X) (Y := X) X.d 1 0 := fun p h x hx => by rw [add_zero]; exact X.d_mem hx

/-- The projection to one cohomological degree. -/
def cohProj (X : BiCpx 𝒮 𝒯) (p : ℤ) : X.X →ₗ[R] X.X := diag X.internal fun i => if i.1 = p then 1 else 0

theorem cohProj_same {p : ℤ} {g : G} {x : X.X} (hx : x ∈ X.gr (p, g)) : cohProj X p x = x := by
  rw [cohProj, diag_apply _ _ hx, if_pos rfl, one_smul]

theorem cohProj_ne {p q : ℤ} (hq : q ≠ p) {g : G} {x : X.X} (hx : x ∈ X.gr (q, g)) : cohProj X p x = 0 := by
  rw [cohProj, diag_apply _ _ hx, if_neg hq, zero_smul]

theorem cohProj_mem {p q : ℤ} {g : G} {x : X.X} (hx : x ∈ X.gr (q, g)) : cohProj X p x ∈ X.gr (q, g) := by
  rw [cohProj, diag_apply _ _ hx]; exact Submodule.smul_mem _ _ hx

theorem cohProj_left (hS : IsInternal 𝒮) (p : ℤ) (a : S) (x : X.X) : cohProj X p (a • x) = a • cohProj X p x := by
  refine LinearMap.congr_fun (hom_ext X.internal (f := cohProj X p ∘ₗ Algebra.lsmul R R X.X a)
    (g := Algebra.lsmul R R X.X a ∘ₗ cohProj X p) fun i x hx => ?_) x
  refine induction hS (p := fun a => cohProj X p (a • x) = a • cohProj X p x) (by simp only [zero_smul, map_zero])
    (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun g a ha => ?_) a
  change cohProj X p (a • x) = a • cohProj X p x
  by_cases hi : i.1 = p
  · subst hi; rw [cohProj_same (X.left_mem ha hx), cohProj_same (g := i.2) hx]
  · rw [cohProj_ne hi (X.left_mem ha hx), cohProj_ne hi (g := i.2) hx, smul_zero]

theorem bilin_cohProj (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (X : BiCpx 𝒮 𝒯) (p : ℤ) :
    Bilin (X := X) (Y := X) (cohProj X p) :=
  ⟨cohProj_left hS p, cohProj_left (X := X.swap) hT p⟩

end Bilin

namespace BiCpx

/-- The bimodule underlying `Y`, with degrees moved by `(m, g)` and the zero differential. -/
def translate (Y : BiCpx 𝒮 𝒯) (m : ℤ) (g : G) : BiCpx 𝒮 𝒯 where
  X := Y.X
  gr i := Y.gr (i.1 + m, i.2 + g)
  internal := by
    refine isInternal_of_proj ?_ (fun i => proj Y.internal (i.1 + m, i.2 + g)) (fun i x hx => proj_same _ hx)
      fun i j hij x hx => proj_ne _ (fun e => hij ?_) hx
    · rw [← Y.internal.submodule_iSup_eq_top]
      refine le_antisymm (iSup_le fun i => le_iSup Y.gr (i.1 + m, i.2 + g)) (iSup_le fun i => ?_)
      refine le_trans (le_of_eq ?_) (le_iSup (fun i : ℤ × G => Y.gr (i.1 + m, i.2 + g)) (i.1 - m, i.2 - g))
      rw [sub_add_cancel, sub_add_cancel]
    · rw [Prod.mk.injEq] at e
      exact Prod.ext (add_right_cancel e.1) (add_right_cancel e.2)
  left_mem ha hx := by rw [add_assoc]; exact Y.left_mem ha hx
  right_mem ha hx := by rw [add_assoc]; exact Y.right_mem ha hx
  d := 0
  d_left _ _ := (smul_zero _).symm
  d_right _ _ := (smul_zero _).symm
  d_mem _ := zero_mem _
  d_d _ := rfl

/-- The cocycles of `Y`, with the zero differential. -/
def cocycles (Y : BiCpx 𝒮 𝒯) : BiCpx 𝒮 𝒯 :=
  letI : Module S (LinearMap.ker Y.d) := subModule _ fun a x hx => by
    rw [LinearMap.mem_ker] at hx ⊢; rw [Y.d_left, hx, smul_zero]
  letI : Module T (LinearMap.ker Y.d) := subModule _ fun a x hx => by
    rw [LinearMap.mem_ker] at hx ⊢; rw [Y.d_right, hx, smul_zero]
  haveI : IsScalarTower R S (LinearMap.ker Y.d) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : IsScalarTower R T (LinearMap.ker Y.d) := ⟨fun r a x => Subtype.ext (smul_assoc r a x.1)⟩
  haveI : SMulCommClass S T (LinearMap.ker Y.d) := ⟨fun a b x => Subtype.ext (smul_comm a b x.1)⟩
  { X := LinearMap.ker Y.d
    gr := fun i => (Y.gr i).comap (LinearMap.ker Y.d).subtype
    internal := by
      refine isInternal_of_proj ?_ (fun i => (proj Y.internal i).restrict fun x hx => proj_cocycle hx i)
        (fun i x hx => Subtype.ext (proj_same _ hx)) fun i j hij x hx => Subtype.ext (proj_ne _ hij hx)
      rw [eq_top_iff]
      rintro x -
      obtain ⟨s, hs⟩ := exists_sum Y.internal x.1
      have : x = ∑ i ∈ s, (⟨proj Y.internal i x.1, proj_cocycle x.2 i⟩ : LinearMap.ker Y.d) := Subtype.ext (by
        rw [AddSubmonoidClass.coe_finset_sum]; exact hs)
      rw [this]
      exact Submodule.sum_mem _ fun i _ => Submodule.mem_iSup_of_mem i (proj_mem Y.internal i x.1)
    left_mem := fun ha hx => Y.left_mem ha hx
    right_mem := fun ha hx => Y.right_mem ha hx
    d := 0
    d_left := fun _ _ => (smul_zero _).symm
    d_right := fun _ _ => (smul_zero _).symm
    d_mem := fun _ => zero_mem _
    d_d := fun _ => rfl }

/-- Exact: every homogeneous cocycle is a coboundary. -/
def Exact (Y : BiCpx 𝒮 𝒯) : Prop := ∀ i, ∀ y ∈ Y.gr i, Y.d y = 0 → ∃ z, y = Y.d z

theorem Exact.of_cocycle {Y : BiCpx 𝒮 𝒯} (h : Y.Exact) {y : Y.X} (hy : Y.d y = 0) : ∃ z, y = Y.d z := by
  choose z hz using fun i => h i _ (proj_mem Y.internal i y) (proj_cocycle hy i)
  obtain ⟨s, hs⟩ := exists_sum Y.internal y
  exact ⟨∑ i ∈ s, z i, by rw [map_sum]; exact hs.trans (Finset.sum_congr rfl fun i _ => hz i)⟩

/-- Zero in large cohomological degrees. -/
def BoundedAbove (X : BiCpx 𝒮 𝒯) : Prop := ∃ N : ℤ, ∀ (p : ℤ) (g : G), N < p → X.gr (p, g) = ⊥

end BiCpx

/-- Every term is projective in the category of graded modules with two actions. -/
def Projective (P : BiCpx 𝒮 𝒯) : Prop := ∀ (M N : BiCpx 𝒮 𝒯) (π : M.X →ₗ[R] N.X), Function.Surjective π → Bilin π →
  (∀ i, ∀ x ∈ M.gr i, π x ∈ N.gr i) → ∀ φ : P.X →ₗ[R] N.X, Bilin φ → (∀ i, ∀ x ∈ P.gr i, φ x ∈ N.gr i) →
    ∃ ψ : P.X →ₗ[R] M.X, Bilin ψ ∧ (∀ i, ∀ x ∈ P.gr i, ψ x ∈ M.gr i) ∧ ∀ x, π (ψ x) = φ x

theorem IsProjective.projective {L : Type u} [Ring L] [Algebra R L] {𝓛 : G → Submodule R L} {P : Bi 𝓛} (h : IsProjective P) :
    Projective P := fun M N π h1 h2 h3 φ h4 h5 => by
  obtain ⟨ψ, a, b, c, d⟩ := h M N π h1 h2.left h2.right h3 φ h4.left h4.right h5
  exact ⟨ψ, ⟨a, b⟩, c, d⟩

variable {P Y : BiCpx 𝒮 𝒯}

/-- A map of degree `(m, g)` whose values are cocycles lifts along the differential of an exact complex. -/
theorem exists_lift (hP : Projective P) (hY : Y.Exact) {m : ℤ} {g : G} {φ : P.X →ₗ[R] Y.X} (h1 : Bilin φ) (h2 : Bideg φ m g)
    (hd : ∀ x, Y.d (φ x) = 0) : ∃ ψ : P.X →ₗ[R] Y.X, Bilin ψ ∧ Bideg ψ (m - 1) g ∧ ∀ x, Y.d (ψ x) = φ x := by
  let M := Y.translate (m - 1) g
  let N := Y.cocycles.translate m g
  let π : M.X →ₗ[R] N.X := Y.d.codRestrict (LinearMap.ker Y.d) fun x => Y.d_d x
  obtain ⟨ψ, h3, h4, h5⟩ := hP M N π (fun y => by
      obtain ⟨z, hz⟩ := hY.of_cocycle y.2
      exact ⟨z, Subtype.ext hz.symm⟩)
    ⟨fun a x => Subtype.ext (Y.d_left a x), fun a x => Subtype.ext (Y.d_right a x)⟩
    (fun i x hx => Y.d_mem' (by ring) hx) (φ.codRestrict (LinearMap.ker Y.d) hd)
    ⟨fun a x => Subtype.ext (h1.left a x), fun a x => Subtype.ext (h1.right a x)⟩ fun i x hx => h2 i.1 i.2 x hx
  exact ⟨ψ, ⟨h3.left, h3.right⟩, fun p k x hx => h4 (p, k) x hx, fun x => congrArg Subtype.val (h5 x)⟩

theorem eps_sq (m : ℤ) {M : Type*} [AddCommGroup M] [Module R M] (x : M) : (eps m : R) • (eps m : R) • x = x := by
  rw [smul_smul, eps_mul_self, one_smul]

/-- **Cocycles of `Hom (P, Y)` are coboundaries**, for `P` a complex of projectives that is zero in large degrees and `Y`
exact. -/
theorem exists_homotopy (hS : IsInternal 𝒮) (hT : IsInternal 𝒯) (hP : Projective P) (hb : P.BoundedAbove) (hY : Y.Exact)
    {m : ℤ} {g : G} {φ : P.X →ₗ[R] Y.X} (h1 : Bilin φ) (h2 : Bideg φ m g)
    (hd : ∀ x, Y.d (φ x) = (eps m : R) • φ (P.d x)) :
    ∃ ψ : P.X →ₗ[R] Y.X, Bilin ψ ∧ Bideg ψ (m - 1) g ∧ ∀ x, φ x = Y.d (ψ x) + (eps m : R) • ψ (P.d x) := by
  obtain ⟨N, hN⟩ := hb
  let Good (k : ℕ) (ψ : P.X →ₗ[R] Y.X) : Prop := Bilin ψ ∧ Bideg ψ (m - 1) g ∧
    ∀ (p : ℤ) (h : G), N - k < p → ∀ x ∈ P.gr (p, h), φ x = Y.d (ψ x) + (eps m : R) • ψ (P.d x)
  have step : ∀ (k : ℕ) (ψ : P.X →ₗ[R] Y.X), Good k ψ → ∃ ψ', Good (k + 1) ψ' ∧
      ∀ (p : ℤ) (h : G), N - k < p → ∀ x ∈ P.gr (p, h), ψ' x = ψ x := by
    rintro k ψ ⟨g1, g2, g3⟩
    let e : P.X →ₗ[R] Y.X := φ - (Y.d ∘ₗ ψ + (eps m : R) • ψ ∘ₗ P.d)
    have he : ∀ x, e x = φ x - (Y.d (ψ x) + (eps m : R) • ψ (P.d x)) := fun _ => rfl
    have he0 : ∀ (p : ℤ) (h : G), N - k < p → ∀ x ∈ P.gr (p, h), e x = 0 := fun p h hp x hx => by
      rw [he, ← g3 p h hp x hx, sub_self]
    have hed : ∀ x, Y.d (e x) = (eps m : R) • e (P.d x) := fun x => by
      rw [he, he, map_sub, map_add, Y.d_d, map_smul, hd, P.d_d, map_zero, smul_zero, zero_add, add_zero, smul_sub]
    have hebi : Bilin e := h1.sub (((bilin_d Y).comp g1).add ((g1.comp (bilin_d P)).smul _))
    have hedeg : Bideg e m g := h2.sub (((bideg_d Y).comp g2 (by ring) (by rw [add_zero])).add
      ((g2.comp (bideg_d P) (by ring) (by rw [zero_add])).smul _))
    have hc := bilin_cohProj hS hT P (N - k)
    obtain ⟨χ, c1, c2, c3⟩ := exists_lift hP hY (φ := e ∘ₗ cohProj P (N - k)) (m := m) (g := g) (hebi.comp hc)
      (fun p h x hx => hedeg p h _ (cohProj_mem hx)) fun x => by
        refine LinearMap.congr_fun (hom_ext P.internal (f := Y.d ∘ₗ e ∘ₗ cohProj P (N - k)) (g := 0) fun i x hx => ?_) x
        rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.zero_apply]
        by_cases hi : i.1 = N - k
        · rw [cohProj_same (g := i.2) (by rw [← hi]; exact hx), hed,
            he0 (i.1 + 1) i.2 (by omega) _ (P.d_mem hx), smul_zero]
        · rw [cohProj_ne hi (g := i.2) hx, map_zero, map_zero]
    refine ⟨ψ + χ ∘ₗ cohProj P (N - k), ⟨g1.add (c1.comp hc), g2.add fun p h x hx => c2 p h _ (cohProj_mem hx),
      fun p h hp x hx => ?_⟩, fun p h hp x hx => ?_⟩
    · rw [LinearMap.add_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply,
        cohProj_ne (p := N - k) (q := p + 1) (by push_cast at hp; omega) (P.d_mem hx), map_zero, add_zero, map_add, c3,
        LinearMap.comp_apply]
      by_cases hpk : p = N - k
      · subst hpk
        rw [cohProj_same hx, cohProj_same hx, he]; abel
      · rw [cohProj_ne hpk hx, map_zero, map_zero, add_zero]
        exact g3 p h (by push_cast at hp; omega) x hx
    · rw [LinearMap.add_apply, LinearMap.comp_apply, cohProj_ne (by omega) hx, map_zero, add_zero]
  have good0 : Good 0 0 := ⟨Bilin.zero, Bideg.zero _ _, fun p h hp x hx => by
    rw [hN p h (by simpa using hp), Submodule.mem_bot] at hx
    rw [hx]; simp⟩
  choose! next hnext hagree using step
  let seq : ℕ → P.X →ₗ[R] Y.X := fun k => Nat.rec 0 (fun k ψ => next k ψ) k
  have hseq : ∀ k, Good k (seq k) := fun k => by
    induction k with
    | zero => exact good0
    | succ k ih => exact hnext k _ ih
  have hag : ∀ (k j : ℕ) (p : ℤ) (h : G), N - k < p → ∀ x ∈ P.gr (p, h), seq (k + j) x = seq k x := by
    intro k j p h hp x hx
    induction j with
    | zero => rfl
    | succ j ih => exact (hagree (k + j) _ (hseq _) p h (by push_cast; omega) x hx).trans ih
  let ψ : P.X →ₗ[R] Y.X := glue P.internal fun i => seq (N - i.1 + 1).toNat ∘ₗ (P.gr i).subtype
  have hψ : ∀ (p : ℤ) (h : G) (k : ℕ), N - k < p → ∀ x ∈ P.gr (p, h), ψ x = seq k x := fun p h k hk x hx => by
    refine (glue_apply P.internal _ hx).trans ?_
    change seq (N - p + 1).toNat x = _
    have := hag (N - p + 1).toNat (k - (N - p + 1).toNat) p h (by omega) x hx
    rwa [Nat.add_sub_cancel' (by omega), eq_comm] at this
  have big : ∀ p : ℤ, ∃ k : ℕ, N - k < p := fun p => ⟨(N - p + 1).toNat, by omega⟩
  refine ⟨ψ, ⟨fun a x => ?_, fun a x => ?_⟩, fun p h x hx => ?_, fun x => ?_⟩
  · refine LinearMap.congr_fun (hom_ext P.internal (f := ψ ∘ₗ Algebra.lsmul R R P.X a)
      (g := Algebra.lsmul R R Y.X a ∘ₗ ψ) fun i x hx => ?_) x
    refine induction hS (p := fun a => ψ (a • x) = a • ψ x) (by simp only [zero_smul, map_zero])
      (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun k a ha => ?_) a
    obtain ⟨n, hn⟩ := big i.1
    rw [hψ i.1 _ n hn _ (P.left_mem ha hx), hψ i.1 i.2 n hn x hx, (hseq n).1.left]
  · refine LinearMap.congr_fun (hom_ext P.internal (f := ψ ∘ₗ Algebra.lsmul R R P.X a)
      (g := Algebra.lsmul R R Y.X a ∘ₗ ψ) fun i x hx => ?_) x
    refine induction hT (p := fun a => ψ (a • x) = a • ψ x) (by simp only [zero_smul, map_zero])
      (fun a b ha hb => by simp only [add_smul, map_add, ha, hb]) (fun k a ha => ?_) a
    obtain ⟨n, hn⟩ := big i.1
    rw [hψ i.1 _ n hn _ (P.right_mem ha hx), hψ i.1 i.2 n hn x hx, (hseq n).1.right]
  · obtain ⟨n, hn⟩ := big p
    rw [hψ p h n hn x hx]; exact (hseq n).2.1 p h x hx
  · refine LinearMap.congr_fun (hom_ext P.internal (f := φ) (g := Y.d ∘ₗ ψ + (eps m : R) • ψ ∘ₗ P.d) fun i x hx => ?_) x
    obtain ⟨n, hn⟩ := big i.1
    change φ x = Y.d (ψ x) + (eps m : R) • ψ (P.d x)
    rw [hψ i.1 i.2 n hn x hx, hψ (i.1 + 1) i.2 n (by omega) _ (P.d_mem hx)]
    exact (hseq n).2.2 i.1 i.2 hn x hx

end MathlibExt.DGBimodule
