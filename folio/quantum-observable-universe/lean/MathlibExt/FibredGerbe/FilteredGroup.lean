import MathlibExt.FibredGerbe.Isom
import Mathlib.Algebra.Category.Grp.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Topology.Sets.Opens
import Mathlib.CategoryTheory.Category.Preorder
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Group

/-!
# Complete central filtrations of a gerbe

`𝒢` is a category fibred in groupoids over the open sets of a space `X`. For `x` an object over `S`
and `T ≤ S`, `Au x T` is the group of automorphisms of the restriction of `x` to `T`.

`CentralFiltration 𝒢 L B` is a decreasing filtration `F 0 = Au x T ⊇ F 1 ⊇ …` whose quotients are
in the presheaves of abelian groups `L n`. The isomorphisms of `𝒢` act trivially on the quotients,
so the filtration is central. The conditions are asked only over the open sets `T` in a set `B`; in
the application `B` is the set of the acyclic open sets, over which `F n → L n (T)` is onto.

`CentralFiltration.exists_split`: if the 1-cocycles of a cover by members of `B` with values in
each `L n` split, so do those with values in `Au x`.

-- Ref: [yekutieli2010] §6, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ w w' u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace

variable {X : Type u} [TopologicalSpace X] {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)}

/-- Isomorphisms from `x` to `y` over the open set `T`. -/
abbrev Is {S S' : Opens X} (x : 𝒢.Obj S) (y : 𝒢.Obj S') (T : Opens X) (h : T ≤ S) (h' : T ≤ S') :=
  Isom x y (homOfLE h) (homOfLE h')

/-- Automorphisms of `x` over the open set `T`. -/
abbrev Au {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) := Is x x T h h

section

variable {S S' S'' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {z : 𝒢.Obj S''} {T T' T'' : Opens X}

/-- The restriction of an isomorphism to a smaller open set. -/
noncomputable def Isom.rs {h : T ≤ S} {h' : T ≤ S'} (f : Is x y T h h') (i : T' ≤ T) :
    Is x y T' (i.trans h) (i.trans h') :=
  f.res (φ := homOfLE i) rfl rfl

variable {h : T ≤ S} {h' : T ≤ S'} {h'' : T ≤ S''}

theorem Isom.rs_trans (f : Is x y T h h') (g : Is y z T h' h'') (i : T' ≤ T) :
    (f.trans g).rs i = (f.rs i).trans (g.rs i) := Isom.res_trans f g _ _ _

theorem Isom.rs_symm (f : Is x y T h h') (i : T' ≤ T) : f.symm.rs i = (f.rs i).symm :=
  Isom.res_symm f _ _

theorem Isom.rs_rs (f : Is x y T h h') (i : T' ≤ T) (j : T'' ≤ T') :
    (f.rs i).rs j = f.rs (j.trans i) :=
  Isom.res_res f _ _ _ _ rfl _ _

theorem Isom.rs_refl (i : T' ≤ T) : (Isom.refl x (homOfLE h)).rs i = Isom.refl x _ :=
  Isom.res_refl _

theorem Isom.rs_self (f : Is x y T h h') (i : T ≤ T) : f.rs i = f := Isom.res_id f

theorem Au.rs_mul (f g : Au x T h) (i : T' ≤ T) : (f * g).rs i = f.rs i * g.rs i :=
  Isom.rs_trans g f i

theorem Au.rs_inv (f : Au x T h) (i : T' ≤ T) : (f⁻¹).rs i = (f.rs i)⁻¹ := Isom.rs_symm f i

theorem Au.rs_one (i : T' ≤ T) : (1 : Au x T h).rs i = 1 := Isom.rs_refl i

/-- The transport of automorphisms along an isomorphism. -/
noncomputable def Isom.conj (f : Is x y T h h') : Au x T h ≃* Au y T h' where
  toFun u := f.symm.trans (u.trans f)
  invFun v := f.trans (v.trans f.symm)
  left_inv u := by
    simp only [← Isom.trans_assoc, Isom.trans_symm, Isom.refl_trans]
    rw [Isom.trans_assoc, Isom.trans_symm, Isom.trans_refl]
  right_inv u := by
    simp only [← Isom.trans_assoc, Isom.symm_trans, Isom.refl_trans]
    rw [Isom.trans_assoc, Isom.symm_trans, Isom.trans_refl]
  map_mul' u v := by
    simp only [Isom.mul_def, Isom.trans_assoc]
    rw [← Isom.trans_assoc f f.symm, Isom.trans_symm, Isom.refl_trans]

theorem Isom.conj_apply (f : Is x y T h h') (u : Au x T h) :
    f.conj u = f.symm.trans (u.trans f) := rfl

theorem Isom.conj_symm_apply (f : Is x y T h h') (v : Au y T h') :
    f.conj.symm v = f.trans (v.trans f.symm) := rfl

theorem Isom.rs_conj_symm (f : Is x y T h h') (v : Au y T h') (i : T' ≤ T) :
    (f.conj.symm v).rs i = (f.rs i).conj.symm (v.rs i) := by
  rw [Isom.conj_symm_apply, Isom.rs_trans, Isom.rs_trans, Isom.rs_symm]; rfl

end

/-- The restriction maps of a presheaf of abelian groups on open sets. -/
abbrev rsL (L : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) {T T' : Opens X} (i : T' ≤ T)
    (l : L.obj (op T)) : L.obj (op T') := (L.map (homOfLE i).op).hom l

theorem rsL_rsL (L : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) {T T' T'' : Opens X} (i : T' ≤ T)
    (j : T'' ≤ T') (l : L.obj (op T)) : rsL L j (rsL L i l) = rsL L (j.trans i) l := by
  rw [rsL, rsL, ← AddCommGrpCat.comp_apply, ← Functor.map_comp]; rfl

theorem rsL_self (L : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) {T : Opens X} (i : T ≤ T)
    (l : L.obj (op T)) : rsL L i l = l := by
  have : (homOfLE i).op = 𝟙 (op T) := rfl
  rw [rsL, this, L.map_id]; rfl

/-- **A complete central filtration** of the automorphism groups of `𝒢` with quotients in the
presheaves `L n`. -/
structure CentralFiltration (𝒢 : FibredGroupoid.{w₁, w₂} (Opens X))
    (L : ℕ → (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) (B : Set (Opens X)) where
  /-- The filtration. -/
  F (n : ℕ) {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) : Subgroup (Au x T h)
  /-- The symbol. -/
  gr (n : ℕ) {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) : Au x T h → (L n).obj (op T)
  F_zero {S : Opens X} (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) (hT : T ∈ B) : F 0 x T h = ⊤
  rs_mem {n : ℕ} {S : Opens X} {x : 𝒢.Obj S} {T T' : Opens X} {h : T ≤ S} (i : T' ≤ T)
    {u : Au x T h} (hu : u ∈ F n x T h) : u.rs i ∈ F n x T' (i.trans h)
  gr_rs {n : ℕ} {S : Opens X} {x : 𝒢.Obj S} {T T' : Opens X} {h : T ≤ S} (hT : T ∈ B)
    (hT' : T' ∈ B) (i : T' ≤ T) {u : Au x T h} (hu : u ∈ F n x T h) :
    gr n x T' (i.trans h) (u.rs i) = rsL (L n) i (gr n x T h u)
  gr_mul {n : ℕ} {S : Opens X} {x : 𝒢.Obj S} {T : Opens X} {h : T ≤ S} (hT : T ∈ B)
    {u v : Au x T h} (hu : u ∈ F n x T h) (hv : v ∈ F n x T h) :
    gr n x T h (u * v) = gr n x T h u + gr n x T h v
  gr_eq_zero {n : ℕ} {S : Opens X} {x : 𝒢.Obj S} {T : Opens X} {h : T ≤ S} (hT : T ∈ B)
    {u : Au x T h} (hu : u ∈ F n x T h) : gr n x T h u = 0 ↔ u ∈ F (n + 1) x T h
  gr_surj (n : ℕ) {S : Opens X} (x : 𝒢.Obj S) {T : Opens X} (h : T ≤ S) (hT : T ∈ B)
    (l : (L n).obj (op T)) : ∃ u ∈ F n x T h, gr n x T h u = l
  conj_mem {n : ℕ} {S S' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {T : Opens X} {h : T ≤ S}
    {h' : T ≤ S'} (f : Is x y T h h') {u : Au x T h} (hu : u ∈ F n x T h) : f.conj u ∈ F n y T h'
  gr_conj {n : ℕ} {S S' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {T : Opens X} {h : T ≤ S}
    {h' : T ≤ S'} (hT : T ∈ B) (f : Is x y T h h') {u : Au x T h} (hu : u ∈ F n x T h) :
    gr n y T h' (f.conj u) = gr n x T h u
  complete {S : Opens X} (x : 𝒢.Obj S) {T : Opens X} (h : T ≤ S) (hT : T ∈ B) (s : ℕ → Au x T h)
    (hs : ∀ n, s (n + 1) * (s n)⁻¹ ∈ F n x T h) : ∃ t, ∀ n, t * (s n)⁻¹ ∈ F n x T h
  separated {S : Opens X} (x : 𝒢.Obj S) {T : Opens X} (h : T ≤ S) (hT : T ∈ B) (u : Au x T h)
    (hu : ∀ n, u ∈ F n x T h) : u = 1

namespace CentralFiltration

variable {L : ℕ → (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}} {B : Set (Opens X)}
  (Λ : CentralFiltration 𝒢 L B) {n : ℕ}

section

variable {S S' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {T : Opens X} {h : T ≤ S} {h' : T ≤ S'}

theorem conj_symm_mem (f : Is x y T h h') {v : Au y T h'} (hv : v ∈ Λ.F n y T h') :
    f.conj.symm v ∈ Λ.F n x T h := by
  have := Λ.conj_mem f.symm hv
  have e : f.symm.symm = f := by
    calc f.symm.symm = (f.trans f.symm).trans f.symm.symm := by rw [Isom.trans_symm]; rfl
      _ = f := by rw [Isom.trans_assoc, Isom.trans_symm]; rfl
  rwa [Isom.conj_apply, e] at this

theorem gr_conj_symm (hT : T ∈ B) (f : Is x y T h h') {v : Au y T h'} (hv : v ∈ Λ.F n y T h') :
    Λ.gr n x T h (f.conj.symm v) = Λ.gr n y T h' v := by
  rw [← Λ.gr_conj hT f (Λ.conj_symm_mem f hv), MulEquiv.apply_symm_apply]

theorem normal (n : ℕ) (x : 𝒢.Obj S) (T : Opens X) (h : T ≤ S) : (Λ.F n x T h).Normal :=
  ⟨fun _ hu g => Λ.conj_mem (f := g) hu⟩

theorem gr_one (hT : T ∈ B) : Λ.gr n x T h 1 = 0 := (Λ.gr_eq_zero hT (one_mem _)).2 (one_mem _)

theorem gr_inv (hT : T ∈ B) {u : Au x T h} (hu : u ∈ Λ.F n x T h) :
    Λ.gr n x T h u⁻¹ = -Λ.gr n x T h u := by
  rw [eq_neg_iff_add_eq_zero, ← Λ.gr_mul hT (inv_mem hu) hu, inv_mul_cancel, Λ.gr_one hT]

end

/-- Congruent factors can be exchanged in a product that is tested for membership in a normal
subgroup. -/
theorem _root_.Subgroup.Normal.inv_mul_mul_mem {G : Type*} [Group G] {N : Subgroup G}
    (hN : N.Normal) {a a' b b' D : G} (ha : a * a'⁻¹ ∈ N) (hb : b * b'⁻¹ ∈ N)
    (h : a'⁻¹ * D * b' ∈ N) : a⁻¹ * D * b ∈ N := by
  rw [← QuotientGroup.eq_one_iff] at ha hb h ⊢
  simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv, mul_inv_eq_one] at ha hb h ⊢
  rw [ha, hb, h]

/-- The 1-cocycles of the cover `V` with values in `L` split. -/
def SplitOne (L : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) {ι : Type w'} (V : ι → Opens X) : Prop :=
  ∀ c : ∀ k l, L.obj (op (V k ⊓ V l)),
    (∀ k l m, rsL L (inf_le_left : V k ⊓ V l ⊓ V m ≤ V k ⊓ V l) (c k l) +
        rsL L (le_inf (inf_le_left.trans inf_le_right) inf_le_right) (c l m) =
      rsL L (le_inf (inf_le_left.trans inf_le_left) inf_le_right) (c k m)) →
    ∃ e : ∀ k, L.obj (op (V k)), ∀ k l,
      c k l = rsL L inf_le_right (e l) - rsL L inf_le_left (e k)

variable {S : Opens X} (x : 𝒢.Obj S) {ι : Type w'} {V : ι → Opens X} (hV : ∀ k, V k ≤ S)

include Λ in
/-- **Cocycles split.** A 1-cocycle of a cover by members of `B`, with values in the automorphisms
of `x`, splits if the cocycles with values in the quotients of the filtration do. -/
theorem exists_split (hB : ∀ k, V k ∈ B) (hB2 : ∀ k l, V k ⊓ V l ∈ B)
    (hB3 : ∀ k l m, V k ⊓ V l ⊓ V m ∈ B) (hL : ∀ n, SplitOne (L n) V)
    (D : ∀ k l, Au x (V k ⊓ V l) (inf_le_left.trans (hV k)))
    (hD : ∀ k l m, (D l m).rs (le_inf (inf_le_left.trans inf_le_right) inf_le_right) *
        (D k l).rs (inf_le_left : V k ⊓ V l ⊓ V m ≤ V k ⊓ V l) =
      (D k m).rs (le_inf (inf_le_left.trans inf_le_left) inf_le_right)) :
    ∃ w : ∀ k, Au x (V k) (hV k), ∀ k l,
      D k l = (w l).rs inf_le_right * ((w k).rs inf_le_left)⁻¹ := by
  -- the defect of `w`
  let d (w : ∀ k, Au x (V k) (hV k)) (k l : ι) : Au x (V k ⊓ V l) (inf_le_left.trans (hV k)) :=
    ((w l).rs inf_le_right)⁻¹ * D k l * (w k).rs inf_le_left
  let Good (n : ℕ) (w : ∀ k, Au x (V k) (hV k)) : Prop := ∀ k l, d w k l ∈ Λ.F n x _ _
  have step : ∀ n w, Good n w →
      ∃ u : ∀ k, Au x (V k) (hV k), (∀ k, u k ∈ Λ.F n x _ _) ∧ Good (n + 1) fun k => w k * u k := by
    intro n w hw
    have hc : ∀ k l m, rsL (L n) (inf_le_left : V k ⊓ V l ⊓ V m ≤ V k ⊓ V l)
          (Λ.gr n x _ _ (d w k l)) +
        rsL (L n) (le_inf (inf_le_left.trans inf_le_right) inf_le_right) (Λ.gr n x _ _ (d w l m)) =
        rsL (L n) (le_inf (inf_le_left.trans inf_le_left) inf_le_right)
          (Λ.gr n x _ _ (d w k m)) := by
      intro k l m
      rw [← Λ.gr_rs (hB2 k l) (hB3 k l m) _ (hw k l), ← Λ.gr_rs (hB2 l m) (hB3 k l m) _ (hw l m),
        ← Λ.gr_rs (hB2 k m) (hB3 k l m) _ (hw k m), add_comm,
        ← Λ.gr_mul (hB3 k l m) (Λ.rs_mem _ (hw l m)) (Λ.rs_mem _ (hw k l))]
      congr 1
      simp only [d, Au.rs_mul, Au.rs_inv, Isom.rs_rs]
      rw [← hD k l m]
      group
    obtain ⟨e, he⟩ := hL n _ hc
    choose u hu hu' using fun k => Λ.gr_surj n x (hV k) (hB k) (e k)
    refine ⟨u, hu, fun k l => ?_⟩
    have h1 := Λ.rs_mem (inf_le_right : V k ⊓ V l ≤ V l) (hu l)
    have h2 := Λ.rs_mem (inf_le_left : V k ⊓ V l ≤ V k) (hu k)
    have e1 : d (fun k => w k * u k) k l =
        ((u l).rs inf_le_right)⁻¹ * d w k l * (u k).rs inf_le_left := by
      simp only [d, Au.rs_mul]
      group
    rw [e1]
    refine (Λ.gr_eq_zero (hB2 k l) (mul_mem (mul_mem (inv_mem h1) (hw k l)) h2)).1 ?_
    rw [Λ.gr_mul (hB2 k l) (mul_mem (inv_mem h1) (hw k l)) h2,
      Λ.gr_mul (hB2 k l) (inv_mem h1) (hw k l), Λ.gr_inv (hB2 k l) h1,
      Λ.gr_rs (hB l) (hB2 k l) _ (hu l), Λ.gr_rs (hB k) (hB2 k l) _ (hu k), hu', hu', he k l]
    abel
  choose! u hu hu' using step
  let s : ℕ → ∀ k, Au x (V k) (hV k) := fun n => Nat.rec (fun _ => 1) (fun n w k => w k * u n w k) n
  have hs : ∀ n, Good n (s n) := by
    intro n
    induction n with
    | zero => intro k l; rw [Λ.F_zero _ _ _ (hB2 k l)]; trivial
    | succ n ih => exact hu' n (s n) ih
  choose w hw using fun k => Λ.complete x (hV k) (hB k) (fun n => s n k) fun n => by
    exact (Λ.normal n x _ _).conj_mem _ (hu n (s n) (hs n) k) (s n k)
  refine ⟨w, fun k l => ?_⟩
  have h1 : d w k l = 1 := Λ.separated x _ (hB2 k l) _ fun n => by
    refine (Λ.normal n x _ _).inv_mul_mul_mem (a' := (s n l).rs inf_le_right)
      (b' := (s n k).rs inf_le_left) ?_ ?_ (hs n k l)
    · rw [← Au.rs_inv, ← Au.rs_mul]
      exact Λ.rs_mem _ (hw l n)
    · rw [← Au.rs_inv, ← Au.rs_mul]
      exact Λ.rs_mem _ (hw k n)
  rw [eq_mul_inv_iff_mul_eq]
  have h2 : ((w l).rs inf_le_right)⁻¹ * (D k l * (w k).rs inf_le_left) = 1 := by
    rw [← mul_assoc]; exact h1
  exact (inv_mul_eq_one.1 h2).symm

end CentralFiltration

end MathlibExt.FibredGerbe
