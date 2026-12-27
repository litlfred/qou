import MathlibExt.FibredGerbe.IsomGlue
import Mathlib.Data.Finset.Lattice.Fold

/-!
# Objects of a gerbe with a complete central filtration

`𝒢` is a gerbe on a space `X` with a complete central filtration, whose quotients are in the
presheaves of abelian groups `L n`, over the members of a set `B` of open sets. Every open cover has
a refinement whose finite intersections are in `B` (`EnoughCovers B`).

* `CentralFiltration.nonempty_isom`: two objects over `U` are isomorphic, if the 1-cocycles of the
  covers of `U` with values in each `L n` split.
* `CentralFiltration.nonempty_obj`: there is an object over `U`, if the 2-cocycles split for the
  covers of `U` by members of `B`, and the 1-cocycles for the covers of members of `B`.

The proof of the second statement: choose objects `x k` over the members of a cover, and
isomorphisms `h k l` on the overlaps, which exist by the first statement. The failure of the cocycle
condition is an automorphism of `x k` on the triple overlaps (`Curv`). Its symbol is a 2-cocycle in
`L 0`, so a change of `h` moves it into `F 1`, and so on. The changes converge.

-- Ref: [yekutieli2010] Theorem 6.10, arXiv:0801.0083.
-/

set_option autoImplicit false

universe w₁ w₂ w w' u

namespace MathlibExt.FibredGerbe

open CategoryTheory Opposite TopologicalSpace

variable {X : Type u} [TopologicalSpace X] {𝒢 : FibredGroupoid.{w₁, w₂} (Opens X)}

namespace Isom

variable {S S' S'' : Opens X} {x : 𝒢.Obj S} {y : 𝒢.Obj S'} {z : 𝒢.Obj S''} {T : Opens X}
  {h : T ≤ S} {h' : T ≤ S'} {h'' : T ≤ S''}

theorem symm_trans_cancel (f : Is x y T h h') (g : Is y z T h' h'') :
    f.symm.trans (f.trans g) = g := by
  rw [← trans_assoc, symm_trans, refl_trans]

theorem trans_symm_cancel (f : Is x y T h h') (g : Is x z T h h'') :
    f.trans (f.symm.trans g) = g := by
  rw [← trans_assoc, trans_symm, refl_trans]

theorem symm_of_trans (f : Is x y T h h') (g : Is y z T h' h'') :
    (f.trans g).symm = g.symm.trans f.symm := by
  have e : (f.trans g).trans (g.symm.trans f.symm) = refl _ _ := by
    rw [trans_assoc, trans_symm_cancel, trans_symm]
  rw [← symm_trans_cancel (f.trans g) (g.symm.trans f.symm), e, trans_refl]

end Isom

/-- All finite intersections `V k ⊓ V l₁ ⊓ … ⊓ V lᵣ` of members of the family `V` are in `B`. -/
def FiniteMeetsIn (B : Set (Opens X)) {ι : Type w'} (V : ι → Opens X) : Prop :=
  ∀ (k : ι) (l : List ι), l.foldl (fun T i => T ⊓ V i) (V k) ∈ B

/-- Every open cover has a refinement whose finite intersections are members of `B`. -/
def EnoughCovers (B : Set (Opens X)) : Prop :=
  ∀ (U : Opens X) (P : Opens X → Prop), (∀ p ∈ U, ∃ W ≤ U, p ∈ W ∧ P W) →
    (∀ W W', W' ≤ W → P W → P W') → ∃ (ι : Type u) (V : ι → Opens X), ⨆ k, V k = U ∧
      (∀ k, P (V k)) ∧ FiniteMeetsIn B V

/-- There are enough open sets in `B`: every open cover `W` of an open set has a refinement `V`
whose finite intersections are in `B`. -/
def Enough (B : Set (Opens X)) : Prop :=
  ∀ (U : Opens X) {κ : Type u} (W : κ → Opens X), ⨆ j, W j = U →
    ∃ (ι : Type u) (V : ι → Opens X), ⨆ k, V k = U ∧ (∀ k, ∃ j, V k ≤ W j) ∧ FiniteMeetsIn B V

theorem Enough.enoughCovers {B : Set (Opens X)} (h : Enough B) : EnoughCovers B := by
  intro U P hP hP'
  obtain ⟨ι, V, hU, hV, hB⟩ := h U (fun W : {W : Opens X // W ≤ U ∧ P W} => W.1)
    (le_antisymm (iSup_le fun W => W.2.1) fun p hp => by
      obtain ⟨W, hW, hpW, h⟩ := hP p hp
      exact Opens.mem_iSup.2 ⟨⟨W, hW, h⟩, hpW⟩)
  exact ⟨ι, V, hU, fun k => by obtain ⟨W, hW⟩ := hV k; exact hP' _ _ hW W.2.2, hB⟩

section Inf

variable {B : Set (Opens X)} {ι : Type w'} {V : ι → Opens X}
  (hB : FiniteMeetsIn B V)

include hB

theorem inf_one (k : ι) : V k ∈ B := hB k []

theorem inf_two (k l : ι) : V k ⊓ V l ∈ B := hB k [l]

theorem inf_three (k l m : ι) : V k ⊓ V l ⊓ V m ∈ B := hB k [l, m]

theorem inf_four (k l m p : ι) : V k ⊓ V l ⊓ (V m ⊓ V p) ∈ B :=
  inf_assoc (V k ⊓ V l) (V m) (V p) ▸ hB k [l, m, p]

end Inf

/-- The 2-cocycles of the cover `V` with values in `L` split. -/
def SplitTwo (L : (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}) {ι : Type w'} (V : ι → Opens X) : Prop :=
  ∀ c : ∀ k l m, L.obj (op (V k ⊓ V l ⊓ V m)),
    (∀ k l m p (T : Opens X) (hk : T ≤ V k) (hl : T ≤ V l) (hm : T ≤ V m) (hp : T ≤ V p),
      T = V k ⊓ V l ⊓ (V m ⊓ V p) →
        rsL L (le_inf (le_inf hk hl) hm) (c k l m) + rsL L (le_inf (le_inf hk hm) hp) (c k m p) =
        rsL L (le_inf (le_inf hl hm) hp) (c l m p) + rsL L (le_inf (le_inf hk hl) hp) (c k l p)) →
    ∃ e : ∀ k l, L.obj (op (V k ⊓ V l)), ∀ k l m,
      c k l m = rsL L inf_le_left (e k l) +
        rsL L (le_inf (inf_le_left.trans inf_le_right) inf_le_right) (e l m) -
        rsL L (le_inf (inf_le_left.trans inf_le_left) inf_le_right) (e k m)

namespace CentralFiltration

variable {L : ℕ → (Opens X)ᵒᵖ ⥤ AddCommGrpCat.{w}} {B : Set (Opens X)}
  (Λ : CentralFiltration 𝒢 L B)

section Connected

include Λ in
/-- Two objects that are isomorphic over the members of a cover are isomorphic. -/
theorem nonempty_isom_of_cover (h𝒢 : 𝒢.IsPrestack (Opens.grothendieckTopology X)) {U : Opens X}
    (x y : 𝒢.Obj U) {ι : Type w'} {V : ι → Opens X} (hU : ⨆ k, V k = U)
    (hB : FiniteMeetsIn B V) (hL : ∀ n, SplitOne (L n) V)
    (g : ∀ k, Is x y (V k) ((le_iSup V k).trans hU.le) ((le_iSup V k).trans hU.le)) :
    Nonempty (Is x y U le_rfl le_rfl) := by
  have hV : ∀ k, V k ≤ U := fun k => (le_iSup V k).trans hU.le
  obtain ⟨w, hw⟩ := Λ.exists_split x hV (inf_one hB) (inf_two hB) (inf_three hB) hL
    (fun k l => ((g k).rs inf_le_left).trans ((g l).rs inf_le_right).symm) (by
      intro k l m
      simp only [Isom.mul_def, Isom.rs_trans, Isom.rs_symm, Isom.rs_rs, Isom.trans_assoc,
        Isom.symm_trans_cancel])
  obtain ⟨f, -⟩ := exists_glue h𝒢 le_rfl le_rfl hV hU.ge (fun k => (w k).trans (g k)) (by
    intro k l
    have h := hw k l
    rw [Isom.mul_def, Isom.inv_def] at h
    rw [Isom.rs_trans, Isom.rs_trans]
    calc _ = ((w k).rs inf_le_left).trans ((((g k).rs inf_le_left).trans
          ((g l).rs inf_le_right).symm).trans ((g l).rs inf_le_right)) := by
          rw [Isom.trans_assoc ((g k).rs _), Isom.symm_trans, Isom.trans_refl]
      _ = _ := by rw [h, Isom.trans_assoc, Isom.trans_symm_cancel])
  exact ⟨f⟩

include Λ in
/-- **Connectedness** (Yekutieli, Theorem 6.10). Two objects over `U` are isomorphic. -/
theorem nonempty_isom (h𝒢 : FibredGroupoid.IsGerbe.{u} 𝒢 (Opens.grothendieckTopology X))
    (hE : EnoughCovers B) {U : Opens X}
    (hL : ∀ n {ι : Type u} (V : ι → Opens X), ⨆ k, V k = U → SplitOne (L n) V) (x y : 𝒢.Obj U) :
    Nonempty (Is x y U le_rfl le_rfl) := by
  obtain ⟨ι, V, hU, hP, hB⟩ := hE U (fun W => ∃ h : W ≤ U, Nonempty (Is x y W h h)) (by
    intro p hp
    obtain ⟨R, hR, H⟩ := h𝒢.locallyConnected x y
    obtain ⟨W, i, hi, hpW⟩ := hR p hp
    obtain ⟨z, ⟨a⟩, ⟨b⟩⟩ := H i hi
    exact ⟨W, leOfHom i, hpW, leOfHom i, ⟨(Isom.exists_ofHom a b).choose⟩⟩) (by
    rintro W W' i ⟨h, ⟨f⟩⟩
    exact ⟨i.trans h, ⟨f.rs i⟩⟩)
  exact Λ.nonempty_isom_of_cover h𝒢.isStack.1 x y hU hB (fun n => hL n V hU)
    fun k => (hP k).2.some

end Connected

section Nonempty

variable {ι : Type w'} {V : ι → Opens X} {x : ∀ k, 𝒢.Obj (V k)}

/-- The failure of the cocycle condition of `h` over `T`. -/
noncomputable def Curv (h : ∀ k l, Is (x k) (x l) (V k ⊓ V l) inf_le_left inf_le_right) (k l m : ι)
    (T : Opens X) (hk : T ≤ V k) (hl : T ≤ V l) (hm : T ≤ V m) : Au (x k) T hk :=
  (((h k l).rs (le_inf hk hl)).trans ((h l m).rs (le_inf hl hm))).trans
    ((h k m).rs (le_inf hk hm)).symm

variable (h : ∀ k l, Is (x k) (x l) (V k ⊓ V l) inf_le_left inf_le_right)

theorem Curv_rs (k l m : ι) {T T' : Opens X} (i : T' ≤ T) (hk : T ≤ V k) (hl : T ≤ V l)
    (hm : T ≤ V m) :
    (Curv h k l m T hk hl hm).rs i = Curv h k l m T' (i.trans hk) (i.trans hl) (i.trans hm) := by
  simp only [Curv, Isom.rs_trans, Isom.rs_symm, Isom.rs_rs]

/-- The curvature is a 2-cocycle, twisted by `h`. -/
theorem Curv_cocycle (k l m p : ι) (T : Opens X) (hk : T ≤ V k) (hl : T ≤ V l) (hm : T ≤ V m)
    (hp : T ≤ V p) :
    Curv h k m p T hk hm hp * Curv h k l m T hk hl hm =
      Curv h k l p T hk hl hp *
        ((h k l).rs (le_inf hk hl)).conj.symm (Curv h l m p T hl hm hp) := by
  simp only [Curv, Isom.mul_def, Isom.conj_symm_apply, Isom.trans_assoc, Isom.symm_trans_cancel]

/-- The curvature after a change of `h`. -/
theorem Curv_change (w : ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left) (k l m : ι) (T : Opens X)
    (hk : T ≤ V k) (hl : T ≤ V l) (hm : T ≤ V m) :
    Curv (fun k l => (w k l).trans (h k l)) k l m T hk hl hm =
      ((w k m).rs (le_inf hk hm))⁻¹ * (Curv h k l m T hk hl hm *
        ((h k l).rs (le_inf hk hl)).conj.symm ((w l m).rs (le_inf hl hm)) *
        (w k l).rs (le_inf hk hl)) := by
  simp only [Curv, Isom.symm_of_trans, Isom.mul_def, Isom.inv_def, Isom.conj_symm_apply,
    Isom.rs_trans, Isom.trans_assoc, Isom.symm_trans_cancel]

include Λ in
/-- **The isomorphisms on the overlaps can be corrected** so that the cocycle condition holds. -/
theorem exists_flat (hB : FiniteMeetsIn B V)
    (hL : ∀ n, SplitTwo (L n) V) :
    ∃ w : ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left, ∀ k l m T hk hl hm, T ∈ B →
      Curv (fun k l => (w k l).trans (h k l)) k l m T hk hl hm = 1 := by
  let H (w : ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left) (k l : ι) :
    Is (x k) (x l) (V k ⊓ V l) inf_le_left inf_le_right := (w k l).trans (h k l)
  let Good (n : ℕ) (w : ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left) : Prop :=
    ∀ k l m T hk hl hm, T ∈ B → Curv (H w) k l m T hk hl hm ∈ Λ.F n (x k) T hk
  have step : ∀ n w, Good n w → ∃ u : ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left,
      (∀ k l, u k l ∈ Λ.F n (x k) _ _) ∧ Good (n + 1) fun k l => w k l * u k l := by
    intro n w hw
    let c : ∀ k l m, (L n).obj (op (V k ⊓ V l ⊓ V m)) := fun k l m =>
      Λ.gr n (x k) _ _ (Curv (H w) k l m _ (inf_le_left.trans inf_le_left)
        (inf_le_left.trans inf_le_right) inf_le_right)
    have hc : ∀ k l m (T : Opens X) (hk : T ≤ V k) (hl : T ≤ V l) (hm : T ≤ V m),
        T ∈ B → rsL (L n) (le_inf (le_inf hk hl) hm) (c k l m) =
          Λ.gr n (x k) T hk (Curv (H w) k l m T hk hl hm) := by
      intro k l m T hk hl hm hT
      have hT3 := inf_three hB k l m
      rw [← Λ.gr_rs hT3 hT _ (hw _ _ _ _ _ _ _ hT3), Curv_rs]
    obtain ⟨e, he⟩ := hL n c (by
      intro k l m p T hk hl hm hp hT'
      have hT : T ∈ B := hT' ▸ inf_four hB k l m p
      rw [hc k l m T hk hl hm hT, hc k m p T hk hm hp hT, hc l m p T hl hm hp hT,
        hc k l p T hk hl hp hT, add_comm,
        ← Λ.gr_mul hT (hw _ _ _ _ _ _ _ hT) (hw _ _ _ _ _ _ _ hT), Curv_cocycle,
        Λ.gr_mul hT (hw _ _ _ _ _ _ _ hT) (Λ.conj_symm_mem _ (hw _ _ _ _ _ _ _ hT)),
        Λ.gr_conj_symm hT _ (hw _ _ _ _ _ _ _ hT), add_comm])
    choose u hu hu' using fun k l => Λ.gr_surj n (x k) (inf_le_left : V k ⊓ V l ≤ V k)
      (inf_two hB k l) (-e k l)
    refine ⟨u, hu, fun k l m T hk hl hm hT => ?_⟩
    have e1 : H (fun k l => w k l * u k l) = fun k l => (u k l).trans (H w k l) := rfl
    have m1 := Λ.rs_mem (le_inf hk hm) (hu k m)
    have m2 := Λ.conj_symm_mem ((H w k l).rs (le_inf hk hl)) (Λ.rs_mem (le_inf hl hm) (hu l m))
    have m3 := Λ.rs_mem (le_inf hk hl) (hu k l)
    have m4 := hw k l m T hk hl hm hT
    rw [e1, Curv_change]
    refine (Λ.gr_eq_zero hT (mul_mem (inv_mem m1) (mul_mem (mul_mem m4 m2) m3))).1 ?_
    rw [Λ.gr_mul hT (inv_mem m1) (mul_mem (mul_mem m4 m2) m3), Λ.gr_mul hT (mul_mem m4 m2) m3,
      Λ.gr_mul hT m4 m2, Λ.gr_inv hT m1, Λ.gr_conj_symm hT _ (Λ.rs_mem _ (hu l m)),
      Λ.gr_rs (inf_two hB k m) hT _ (hu k m), Λ.gr_rs (inf_two hB l m) hT _ (hu l m),
      Λ.gr_rs (inf_two hB k l) hT _ (hu k l), hu', hu', hu', ← hc k l m T hk hl hm hT, he k l m]
    simp only [rsL, map_add, map_sub, map_neg]
    have r := fun {T₁ T₂ T₃ : Opens X} (i : T₂ ≤ T₁) (j : T₃ ≤ T₂) (l : (L n).obj (op T₁)) =>
      rsL_rsL (L n) i j l
    simp only [rsL] at r
    rw [r, r, r]
    abel
  choose! u hu hu' using step
  let s : ℕ → ∀ k l, Au (x k) (V k ⊓ V l) inf_le_left := fun n =>
    Nat.rec (fun _ _ => 1) (fun n w k l => w k l * u n w k l) n
  have hs : ∀ n, Good n (s n) := by
    intro n
    induction n with
    | zero => intro k l m T hk hl hm hT; rw [Λ.F_zero _ _ _ hT]; trivial
    | succ n ih => exact hu' n (s n) ih
  choose w hw using fun k l => Λ.complete (x k) (inf_le_left : V k ⊓ V l ≤ V k)
    (inf_two hB k l) (fun n => s n k l) fun n =>
      (Λ.normal n (x k) _ _).conj_mem _ (hu n (s n) (hs n) k l) (s n k l)
  refine ⟨w, fun k l m T hk hl hm hT => Λ.separated _ _ hT _ fun n => ?_⟩
  have h0 := hs n k l m T hk hl hm hT
  have hN := Λ.normal n (x k) T hk
  have q : ∀ k l {T : Opens X} (i : T ≤ V k ⊓ V l),
      (w k l).rs i * ((s n k l).rs i)⁻¹ ∈ Λ.F n (x k) T (i.trans inf_le_left) := by
    intro k l T i
    rw [← Au.rs_inv, ← Au.rs_mul]
    exact Λ.rs_mem _ (hw k l n)
  have q' := Λ.conj_symm_mem ((h k l).rs (le_inf hk hl)) (q l m (le_inf hl hm))
  rw [map_mul, map_inv] at q'
  change Curv (fun k l => (s n k l).trans (h k l)) k l m T hk hl hm ∈ _ at h0
  rw [Curv_change] at h0 ⊢
  have a1 := q k m (le_inf hk hm)
  have a2 := q k l (le_inf hk hl)
  rw [← QuotientGroup.eq_one_iff] at a1 a2 q' h0 ⊢
  simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv, mul_inv_eq_one] at a1 a2 q' h0 ⊢
  rw [a1, a2, q', h0]

include Λ in
/-- **Existence of an object** (Yekutieli, Theorem 6.10). -/
theorem nonempty_obj (h𝒢 : FibredGroupoid.IsGerbe.{u} 𝒢 (Opens.grothendieckTopology X))
    (hE : EnoughCovers B) {U : Opens X}
    (hB : ∀ T ∈ B, ∀ n {ι : Type u} (V : ι → Opens X), ⨆ k, V k = T → SplitOne (L n) V)
    (hL : ∀ n {ι : Type u} (V : ι → Opens X), ⨆ k, V k = U → (∀ k, V k ∈ B) → SplitTwo (L n) V) :
    Nonempty (𝒢.Obj U) := by
  obtain ⟨ι, V, hU, hP, hV⟩ := hE U (fun W => Nonempty (𝒢.Obj W)) (by
    intro p hp
    obtain ⟨R, hR, H⟩ := h𝒢.locallyNonempty U
    obtain ⟨W, i, hi, hpW⟩ := hR p hp
    exact ⟨W, leOfHom i, hpW, H i hi⟩) (by
    rintro W W' i ⟨x⟩
    exact ⟨(𝒢.pull (homOfLE i) x).choose⟩)
  let x : ∀ k, 𝒢.Obj (V k) := fun k => (hP k).some
  have H : ∀ k l, Nonempty (Is (x k) (x l) (V k ⊓ V l) inf_le_left inf_le_right) := by
    intro k l
    obtain ⟨y, ⟨a⟩⟩ := 𝒢.pull (homOfLE (inf_le_left : V k ⊓ V l ≤ V k)) (x k)
    obtain ⟨z, ⟨b⟩⟩ := 𝒢.pull (homOfLE (inf_le_right : V k ⊓ V l ≤ V l)) (x l)
    obtain ⟨f⟩ := Λ.nonempty_isom h𝒢 hE (hB _ (inf_two hV k l)) y z
    obtain ⟨m⟩ := Isom.nonempty_hom f
    exact ⟨(Isom.exists_ofHom a (𝒢.comp (Category.id_comp _) m b)).choose⟩
  obtain ⟨w, hw⟩ := Λ.exists_flat (fun k l => (H k l).some) hV
    fun n => hL n V hU (inf_one hV)
  obtain ⟨y, -⟩ := exists_descent h𝒢.isStack (fun k => (le_iSup V k).trans hU.le) hU.ge x
    (fun k l => (w k l).trans (H k l).some) fun k l m => by
      have h1 := hw k l m (V k ⊓ V l ⊓ V m) (inf_le_left.trans inf_le_left)
        (inf_le_left.trans inf_le_right) inf_le_right (inf_three hV k l m)
      rw [Curv] at h1
      have h2 := congrArg (fun f => f.trans (((w k m).trans (H k m).some).rs
        (le_inf (inf_le_left.trans inf_le_left) inf_le_right))) h1
      beta_reduce at h2
      rw [Isom.trans_assoc, Isom.symm_trans, Isom.trans_refl] at h2
      exact h2
  exact ⟨y⟩

end Nonempty

end CentralFiltration

end MathlibExt.FibredGerbe
