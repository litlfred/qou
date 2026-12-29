import MathlibExt.GroupHomologyOrbit
import MathlibExt.OrderedCliqueComplex
import MathlibExt.RepExactSequence

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A criterion for homological stability

Let `G 0 ≤ G 1 ≤ ⋯` be subgroups of a group `Γ` acting on a set `V` with an invariant relation `r`,
and let `e 0, e 1, …` be elements of `V`.  Think of `G n = GL_n` acting on split unimodular vectors
with their standard ones.  The structure `StableFrames` lists what is needed: `G n` fixes `e m` for
`m ≥ n`, the stabiliser of `e n` in `G (n + 1)` is `G n`, and some element of `G (n + 2)` that
commutes with `G n` exchanges the last two standard elements.

* `StableFrames.homologyMap_bijective`: if the complex of simplices of `Y N` is acyclic, and `G N`
  acts transitively on the simplices of a given length, in a suitable range, then
  `H_q(G n; k) → H_q(G (n + 1); k)` is bijective in a range, for any commutative ring `k`.

The proof is Quillen's argument in the axiomatic form of N. Wahl and O. Randal-Williams,
*Homological stability for automorphism groups*, Adv. Math. 318 (2017).  In place of the spectral
sequence it uses `groupHomology.exact_of_exact` and `groupHomology.surjective_of_exact`.
-/

open CategoryTheory OrderedClique KTheory groupHomology

universe u

/-! ### Homology of nested subgroups -/

section Subgroups

variable (k : Type u) [CommRing k] {Γ : Type u} [Group Γ]

theorem homologyMap_id {G : Type u} [Group G] (n : ℕ) (x : groupHomology (Rep.trivial k G k) n) :
    homologyMap k (MonoidHom.id G) n x = x :=
  congrArg (fun φ => φ.hom x) (groupHomology.map_id (A := Rep.trivial k G k) (n := n))

theorem homologyMap_equiv_bijective {G H : Type u} [Group G] [Group H] (e : G ≃* H) (n : ℕ) :
    Function.Bijective (homologyMap k e.toMonoidHom n) := by
  refine Function.bijective_iff_has_inverse.2 ⟨homologyMap k e.symm.toMonoidHom n, ?_, ?_⟩
  · intro x
    rw [← homologyMap_comp, show e.symm.toMonoidHom.comp e.toMonoidHom = MonoidHom.id G by
      ext x; simp, homologyMap_id]
  · intro x
    rw [← homologyMap_comp, show e.toMonoidHom.comp e.symm.toMonoidHom = MonoidHom.id H by
      ext x; simp, homologyMap_id]

/-- The inclusion of `A` in `B` may be computed inside a larger subgroup `T`. -/
theorem homologyMap_inclusion_subgroupOf {A B T : Subgroup Γ} (hAB : A ≤ B) (hBT : B ≤ T)
    (h : A.subgroupOf T ≤ B.subgroupOf T) (n : ℕ) (x) :
    homologyMap k (Subgroup.subgroupOfEquivOfLe hBT).toMonoidHom n
      (homologyMap k (Subgroup.inclusion h) n x) =
    homologyMap k (Subgroup.inclusion hAB) n
      (homologyMap k (Subgroup.subgroupOfEquivOfLe (hAB.trans hBT)).toMonoidHom n x) := by
  rw [← homologyMap_comp, ← homologyMap_comp]
  rfl

theorem homologyMap_subgroupOf_bijective {A B T : Subgroup Γ} (hAB : A ≤ B) (hBT : B ≤ T)
    (h : A.subgroupOf T ≤ B.subgroupOf T) (n : ℕ)
    (hb : Function.Bijective (homologyMap k (Subgroup.inclusion hAB) n)) :
    Function.Bijective (homologyMap k (Subgroup.inclusion h) n) := by
  have h1 := homologyMap_equiv_bijective k (Subgroup.subgroupOfEquivOfLe hBT) n
  have h2 := homologyMap_equiv_bijective k (Subgroup.subgroupOfEquivOfLe (hAB.trans hBT)) n
  refine (Function.Bijective.of_comp_iff' h1 _).1 ?_
  convert hb.comp h2 using 1
  exact funext fun x => homologyMap_inclusion_subgroupOf k hAB hBT h n x

theorem homologyMap_bijective_of_subgroupOf {A B T : Subgroup Γ} (hAB : A ≤ B) (hBT : B ≤ T)
    (h : A.subgroupOf T ≤ B.subgroupOf T) (n : ℕ)
    (hb : Function.Bijective (homologyMap k (Subgroup.inclusion h) n)) :
    Function.Bijective (homologyMap k (Subgroup.inclusion hAB) n) := by
  have h1 := homologyMap_equiv_bijective k (Subgroup.subgroupOfEquivOfLe hBT) n
  have h2 := homologyMap_equiv_bijective k (Subgroup.subgroupOfEquivOfLe (hAB.trans hBT)) n
  refine (Function.Bijective.of_comp_iff _ h2).1 ?_
  convert h1.comp hb using 1
  exact funext fun x => (homologyMap_inclusion_subgroupOf k hAB hBT h n x).symm

/-- Every group homomorphism is bijective on `H_0` with trivial coefficients. -/
theorem homologyMap_zero_bijective {G H : Type u} [Group G] [Group H] (f : G →* H) :
    Function.Bijective (homologyMap k f 0) := by
  have hb : ∀ (K : Type u) [Group K], Function.Bijective (H0π (Rep.trivial k K k)).hom := by
    intro K _
    rw [← H0IsoOfIsTrivial_inv_eq_π]
    exact (ConcreteCategory.isIso_iff_bijective (H0IsoOfIsTrivial (Rep.trivial k K k)).inv).1
      inferInstance
  refine (Function.Bijective.of_comp_iff _ (hb G)).1 ?_
  convert hb H using 1
  exact funext fun x => congrArg (fun φ => φ.hom x) (H0π_comp_map
    (A := Rep.trivial k G k) (B := Rep.trivial k H k) f (𝟙 (Rep.trivial k G k)))

end Subgroups

/-! ### The boundary as an alternating sum of faces -/

namespace OrderedClique

variable (k : Type*) [CommRing k] {V : Type*}

theorem bdryList_eq_sum (l : List V) :
    bdryList k l = ∑ i ∈ Finset.range l.length, (-1 : k) ^ i • Finsupp.single (l.eraseIdx i) 1 := by
  induction l with
  | nil => simp [bdryList]
  | cons v l ih =>
    rw [bdryList, ih, List.length_cons, Finset.sum_range_succ', map_sum, sub_eq_add_neg, add_comm,
      ← Finset.sum_neg_distrib]
    refine congrArg₂ (· + ·) (Finset.sum_congr rfl fun i _ => ?_) (by simp)
    rw [map_smul, app_single, pow_succ]
    simp

variable {k} {Γ : Type*} [Group Γ] [MulAction Γ V]

/-- The boundary commutes with a group acting on the entries. -/
theorem bdry_mapDomain (g : Γ) (z : List V →₀ k) :
    bdry k V (z.mapDomain (List.map (g • ·))) =
      (bdry k V z).mapDomain (List.map (g • ·)) := by
  suffices h : bdry k V ∘ₗ Finsupp.lmapDomain k k (List.map (g • ·)) =
      Finsupp.lmapDomain k k (List.map (g • ·)) ∘ₗ bdry k V from LinearMap.congr_fun h z
  refine Finsupp.lhom_ext fun l c => ?_
  simp only [LinearMap.comp_apply, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
    bdry_single]
  rw [Finsupp.mapDomain_smul]
  congr 1
  induction l with
  | nil => simp [bdryList]
  | cons v l ih =>
    rw [List.map_cons, bdryList, ih, bdryList]
    rw [← Finsupp.lmapDomain_apply k k, ← Finsupp.lmapDomain_apply k k, map_sub]
    congr 1
    · simp
    · generalize bdryList k l = w
      induction w using Finsupp.induction_linear with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | single l' c => simp

end OrderedClique

/-- Groups `G 0 ≤ G 1 ≤ ⋯` acting on `V`, with standard elements `e n` that behave like the
standard basis vectors under the groups `GL_n`. -/
structure StableFrames (Γ V : Type u) [Group Γ] [MulAction Γ V] where
  /-- the groups -/
  G : ℕ → Subgroup Γ
  mono : Monotone G
  /-- the relation -/
  r : V → V → Prop
  r_smul : ∀ (g : Γ) {x y : V}, r x y → r (g • x) (g • y)
  /-- the vertices at each level -/
  Y : ℕ → Set V
  smul_mem : ∀ N, ∀ g ∈ G N, ∀ x ∈ Y N, g • x ∈ Y N
  /-- the standard elements -/
  e : ℕ → V
  e_mem : ∀ {m N}, m < N → e m ∈ Y N
  e_rel : ∀ {m n}, m < n → r (e n) (e m)
  fix : ∀ {m n}, n ≤ m → ∀ g ∈ G n, g • e m = e m
  stab : ∀ {n}, ∀ g ∈ G (n + 1), g • e n = e n → g ∈ G n
  exists_swap : ∀ n, ∃ t ∈ G (n + 2), t • e (n + 1) = e n ∧ (∀ h ∈ G n, t * h = h * t) ∧
    ∀ m < n, t • e m = e m

namespace StableFrames

variable {Γ V : Type u} [Group Γ] [MulAction Γ V] (F : StableFrames Γ V)

/-- The standard simplex `e (N - 1), …, e (N - l)`. -/
def std : ℕ → ℕ → List V
  | _, 0 => []
  | N, l + 1 => F.e (N - 1) :: std (N - 1) l

theorem mem_std {N l : ℕ} (h : l ≤ N) {x : V} (hx : x ∈ F.std N l) : ∃ m < N, x = F.e m := by
  induction l generalizing N with
  | zero => simp [std] at hx
  | succ l ih =>
    rcases List.mem_cons.1 hx with rfl | hx
    · exact ⟨N - 1, by omega, rfl⟩
    · obtain ⟨m, hm, rfl⟩ := ih (N := N - 1) (by omega) hx
      exact ⟨m, by omega, rfl⟩

theorem std_mem {N l : ℕ} (h : l ≤ N) : F.std N l ∈ simplices F.r (F.Y N) l := by
  refine ⟨fun x hx => ?_, ?_⟩
  · obtain ⟨m, hm, rfl⟩ := F.mem_std h hx
    exact F.e_mem hm
  · induction l generalizing N with
    | zero => simp [std]
    | succ l ih =>
      obtain ⟨h1, h2⟩ := ih (N := N - 1) (by omega)
      refine ⟨List.pairwise_cons.2 ⟨fun x hx => ?_, h1⟩, by simp [std, h2]⟩
      obtain ⟨m, hm, rfl⟩ := F.mem_std (N := N - 1) (by omega) hx
      exact F.e_rel hm

theorem map_std_of_mem {N l : ℕ} (h : l ≤ N) {g : Γ} (hg : g ∈ F.G (N - l)) :
    (F.std N l).map (g • ·) = F.std N l := by
  induction l generalizing N with
  | zero => rfl
  | succ l ih =>
    rw [std, List.map_cons, ih (N := N - 1) (by omega) (by rwa [Nat.sub_sub, add_comm 1 l])]
    rw [F.fix (by omega) g hg]

theorem mem_of_map_std {N l : ℕ} (h : l ≤ N) {g : Γ} (hg : g ∈ F.G N)
    (hs : (F.std N l).map (g • ·) = F.std N l) : g ∈ F.G (N - l) := by
  induction l generalizing N with
  | zero => exact hg
  | succ l ih =>
    obtain ⟨N, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    rw [std, List.map_cons, List.cons_eq_cons] at hs
    have := ih (N := N) (by omega) (F.stab g hg hs.1) hs.2
    rwa [show N + 1 - (l + 1) = N - l by omega]

/-- An element that moves the standard simplex of `G N` to that of `G (N - 1)`. -/
theorem exists_shift {l N : ℕ} (h : l + 1 ≤ N) : ∃ g ∈ F.G N,
    (∀ h ∈ F.G (N - (l + 1)), g * h = h * g) ∧ (F.std N l).map (g • ·) = F.std (N - 1) l := by
  induction l generalizing N with
  | zero => exact ⟨1, one_mem _, by simp, rfl⟩
  | succ l ih =>
    obtain ⟨N, rfl⟩ : ∃ M, N = M + 2 := ⟨N - 2, by omega⟩
    obtain ⟨g, hg, hc, hs⟩ := ih (N := N + 1) (by omega)
    obtain ⟨t, ht, h1, h2, h3⟩ := F.exists_swap N
    refine ⟨t * g, mul_mem ht (F.mono (by omega) hg), fun h hh => ?_, ?_⟩
    · have hh1 : h ∈ F.G (N + 1 - (l + 1)) := by
        rwa [show N + 1 - (l + 1) = N + 2 - (l + 1 + 1) by omega]
      rw [mul_assoc, hc h hh1, ← mul_assoc, h2 h (F.mono (by omega) hh), mul_assoc]
    · have e1 : (F.std (N + 2) (l + 1)).map ((t * g) • ·) =
          ((F.std (N + 2) (l + 1)).map (g • ·)).map (t • ·) := by
        rw [List.map_map]
        exact List.map_congr_left fun x _ => mul_smul t g x
      rw [e1]
      change ((F.e (N + 1) :: F.std (N + 1) l).map (g • ·)).map (t • ·) = F.e N :: F.std N l
      rw [List.map_cons, hs, F.fix le_rfl g hg, List.map_cons, h1]
      congr 1
      refine (List.map_congr_left fun x hx => ?_).trans (List.map_id _)
      obtain ⟨m, hm, rfl⟩ := F.mem_std (N := N) (l := l) (by omega) hx
      exact h3 m hm

/-- Every face of the standard simplex is a translate of the standard simplex by an element that
commutes with the stabiliser. -/
theorem exists_face {l N i : ℕ} (h : l + 1 ≤ N) (hi : i ≤ l) : ∃ g ∈ F.G N,
    (∀ h ∈ F.G (N - (l + 1)), g * h = h * g) ∧
      (F.std N l).map (g • ·) = (F.std N (l + 1)).eraseIdx i := by
  induction l generalizing N i with
  | zero =>
    obtain rfl : i = 0 := by omega
    exact ⟨1, one_mem _, by simp, rfl⟩
  | succ l ih =>
    obtain _ | i := i
    · exact F.exists_shift h
    · obtain ⟨N, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
      obtain ⟨g, hg, hc, hs⟩ := ih (N := N) (i := i) (by omega) (by omega)
      refine ⟨g, F.mono (by omega) hg, fun h hh => hc h ?_, ?_⟩
      · rwa [show N - (l + 1) = N + 1 - (l + 1 + 1) by omega]
      · change (F.e N :: F.std N l).map (g • ·) = F.e N :: (F.std N (l + 1)).eraseIdx i
        rw [List.map_cons, hs, F.fix le_rfl g hg]

/-! ### The complex of representations -/

/-- The simplices of length `l` at level `N`. -/
abbrev Simp (N l : ℕ) : Type u := ↥(simplices F.r (F.Y N) l)

instance (N l : ℕ) : MulAction (F.G N) (F.Simp N l) where
  smul g σ := ⟨σ.1.map ((g : Γ) • ·), by
    refine ⟨fun x hx => ?_, σ.2.2.1.map _ fun _ _ => F.r_smul g, by simpa using σ.2.2.2⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    exact F.smul_mem N g g.2 y (σ.2.1 y hy)⟩
  one_smul σ := Subtype.ext (by
    change σ.1.map ((1 : Γ) • ·) = σ.1
    simp)
  mul_smul g h σ := Subtype.ext (by
    change σ.1.map (((g : Γ) * h) • ·) = (σ.1.map ((h : Γ) • ·)).map ((g : Γ) • ·)
    simp [mul_smul])

theorem coe_smul {N l : ℕ} (g : F.G N) (σ : F.Simp N l) :
    ((g • σ : F.Simp N l) : List V) = (σ : List V).map ((g : Γ) • ·) := rfl

variable (k : Type u) [CommRing k]

noncomputable section

/-- Chains on simplices as chains on lists. -/
def toLists (N l : ℕ) : (F.Simp N l →₀ k) →ₗ[k] (List V →₀ k) :=
  Finsupp.lmapDomain k k Subtype.val

@[simp] theorem toLists_single {N l : ℕ} (σ : F.Simp N l) (c : k) :
    F.toLists k N l (Finsupp.single σ c) = Finsupp.single (σ : List V) c := by simp [toLists]

theorem toLists_injective (N l : ℕ) : Function.Injective (F.toLists k N l) :=
  Finsupp.mapDomain_injective Subtype.val_injective

theorem mem_range_toLists {N l : ℕ} {z : List V →₀ k} :
    z ∈ Finsupp.supported k k (simplices F.r (F.Y N) l) ↔ ∃ y, F.toLists k N l y = z := by
  constructor
  · intro hz
    have : Finsupp.supported k k (simplices F.r (F.Y N) l) ≤
        LinearMap.range (F.toLists k N l) := by
      rw [Finsupp.supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨σ, hσ, rfl⟩
      exact ⟨Finsupp.single ⟨σ, hσ⟩ 1, by simp⟩
    exact this hz
  · rintro ⟨y, rfl⟩
    induction y using Finsupp.induction_linear with
    | zero => rw [map_zero]; exact zero_mem _
    | add a b ha hb => rw [map_add]; exact add_mem ha hb
    | single σ c => rw [toLists_single]; exact Finsupp.single_mem_supported k _ σ.2

theorem bdry_toLists (N l : ℕ) (y : F.Simp N (l + 1) →₀ k) :
    ∃ w, F.toLists k N l w = bdry k V (F.toLists k N (l + 1) y) :=
  (F.mem_range_toLists k).1 (bdry_mem (fun _ hl _ h1 h2 => simplices_sublist hl h1 h2)
    ((F.mem_range_toLists k).2 ⟨y, rfl⟩))

/-- The boundary map on simplices. -/
def bd (N l : ℕ) : (F.Simp N (l + 1) →₀ k) →ₗ[k] (F.Simp N l →₀ k) where
  toFun y := (F.bdry_toLists k N l y).choose
  map_add' x y := F.toLists_injective k N l (by
    rw [(F.bdry_toLists k N l _).choose_spec, map_add, map_add, map_add,
      (F.bdry_toLists k N l x).choose_spec, (F.bdry_toLists k N l y).choose_spec])
  map_smul' c x := F.toLists_injective k N l (by
    rw [(F.bdry_toLists k N l _).choose_spec, map_smul, map_smul, map_smul,
      (F.bdry_toLists k N l x).choose_spec]; rfl)

theorem toLists_bd (N l : ℕ) (y : F.Simp N (l + 1) →₀ k) :
    F.toLists k N l (F.bd k N l y) = bdry k V (F.toLists k N (l + 1) y) :=
  (F.bdry_toLists k N l y).choose_spec

/-- The permutation representation on simplices of length `l`. -/
abbrev C (N l : ℕ) : Rep k (F.G N) := Rep.ofMulActionFinsupp k (F.G N) (F.Simp N l)

theorem toLists_ρ {N l : ℕ} (g : F.G N) (y : F.Simp N l →₀ k) :
    F.toLists k N l (Representation.ofMulActionFinsupp k (F.G N) (F.Simp N l) g y) =
      (F.toLists k N l y).mapDomain (List.map ((g : Γ) • ·)) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, Finsupp.mapDomain_add]
  | single σ c =>
    rw [Representation.ofMulActionFinsupp_single, toLists_single, toLists_single,
      Finsupp.mapDomain_single, coe_smul]

/-- The boundary map as a map of representations. -/
def d (N l : ℕ) : F.C k N (l + 1) ⟶ F.C k N l :=
  Rep.ofHom ⟨(F.bd k N l), fun g => LinearMap.ext fun y => by
    refine F.toLists_injective k N l ?_
    change F.toLists k N l (F.bd k N l (Representation.ofMulActionFinsupp k _ _ g y)) =
      F.toLists k N l (Representation.ofMulActionFinsupp k _ _ g (F.bd k N l y))
    rw [toLists_bd, toLists_ρ, toLists_ρ, toLists_bd, bdry_mapDomain]⟩

theorem d_comp_d (N l : ℕ) : F.d k N (l + 1) ≫ F.d k N l = 0 := by
  refine Rep.hom_ext <| Representation.IntertwiningMap.ext <| LinearMap.ext fun y => F.toLists_injective k N l ?_
  change F.toLists k N l (F.bd k N l (F.bd k N (l + 1) y)) = F.toLists k N l 0
  rw [toLists_bd, toLists_bd, bdry_bdry, map_zero]

theorem exists_bd_eq {N l : ℕ} (h : Acyclic k F.r (F.Y N) l) (y : F.Simp N l →₀ k)
    (hy : bdry k V (F.toLists k N l y) = 0) : ∃ w, F.bd k N l w = y := by
  obtain ⟨w, hw, hwy⟩ := h _ ((F.mem_range_toLists k).2 ⟨y, rfl⟩) hy
  obtain ⟨w, rfl⟩ := (F.mem_range_toLists k).1 hw
  exact ⟨w, F.toLists_injective k N l (by rw [toLists_bd, hwy])⟩

theorem d_zero_surjective {N : ℕ} (h : Acyclic k F.r (F.Y N) 0) :
    Function.Surjective (F.d k N 0).hom := by
  intro y
  refine F.exists_bd_eq k h y ?_
  have : bdry k V (F.toLists k N 0 y) ∈ Finsupp.supported k k (∅ : Set (List V)) :=
    bdry_mem (fun l hl l' _ hn => by have := hl.2.2; omega) ((F.mem_range_toLists k).2 ⟨y, rfl⟩)
  rwa [Finsupp.supported_empty, Submodule.mem_bot] at this

theorem d_exact {N l : ℕ} (h : Acyclic k F.r (F.Y N) (l + 1)) :
    Function.Exact (F.d k N (l + 1)).hom (F.d k N l).hom := by
  intro y
  constructor
  · intro hy
    refine F.exists_bd_eq k h y ?_
    have h1 : F.bd k N l y = 0 := hy
    rw [← toLists_bd, h1, map_zero]
  · rintro ⟨w, rfl⟩
    exact congrArg (fun φ : F.C k N (l + 2) ⟶ F.C k N l => φ.hom w) (F.d_comp_d k N l)

/-! ### The homology of the orbits -/

/-- The stabiliser of the standard simplex of length `l`. -/
abbrev S (N l : ℕ) : Subgroup (F.G N) := (F.G (N - l)).subgroupOf (F.G N)

theorem S_le (N l : ℕ) : F.S N (l + 1) ≤ F.S N l := fun _ h => F.mono (by omega) h

/-- The standard simplex as a vector fixed by its stabiliser. -/
def stdVec {N l : ℕ} (h : l ≤ N) : fixedBy (F.S N l) (F.C k N l) :=
  ⟨Finsupp.single ⟨F.std N l, F.std_mem h⟩ 1, fun g hg => by
    change Representation.ofMulActionFinsupp k (F.G N) (F.Simp N l) g (Finsupp.single _ _) = _
    rw [Representation.ofMulActionFinsupp_single]
    exact congrArg (Finsupp.single · (1 : k)) (Subtype.ext (F.map_std_of_mem h hg))⟩

/-- The map `H_j(G (N - l)) → H_j(G N; C l)` given by the standard simplex. -/
def θ {N l : ℕ} (h : l ≤ N) (j : ℕ) :
    groupHomology (Rep.trivial k (F.S N l) k) j →ₗ[k] groupHomology (F.C k N l) j :=
  fixedMap (F.S N l) (F.C k N l) j (F.stdVec k h)

/-- `G N` acts transitively on the simplices of length `l`. -/
def Transitive (N l : ℕ) : Prop := ∀ σ : F.Simp N l, ∀ h : l ≤ N,
  ∃ g : F.G N, g • (⟨F.std N l, F.std_mem h⟩ : F.Simp N l) = σ

variable [∀ N, DecidableEq (F.G N)]

theorem θ_bijective {N l : ℕ} (h : l ≤ N) (ht : F.Transitive N l) (j : ℕ) :
    Function.Bijective (F.θ k h j) := by
  refine fixedMap_bijective (F.S N l) (x₀ := (⟨F.std N l, F.std_mem h⟩ : F.Simp N l))
    (fun σ => ht σ h) (fun g hg => ?_) (F.stdVec k h) rfl j
  exact F.mem_of_map_std h g.2 (congrArg Subtype.val hg)

/-- The boundary map on the homology of the orbits: the `l + 1` faces cancel in pairs. -/
theorem hmap_d_θ {N l : ℕ} (h : l + 1 ≤ N) (j : ℕ)
    (z : groupHomology (Rep.trivial k (F.S N (l + 1)) k) j) :
    hmap (F.d k N l) j (F.θ k h j z) = if Even l then
      F.θ k (Nat.le_of_succ_le h) j (homologyMap k (Subgroup.inclusion (F.S_le N l)) j z)
      else 0 := by
  have hl : l ≤ N := Nat.le_of_succ_le h
  -- the standard simplex, as a vector fixed by the smaller stabiliser
  let y₀ : fixedBy (F.S N (l + 1)) (F.C k N l) :=
    ⟨F.stdVec k hl, fun s hs => (F.stdVec k hl).2 s (F.S_le N l hs)⟩
  -- the faces
  have hface : ∀ i, i ≤ l → ∃ y : fixedBy (F.S N (l + 1)) (F.C k N l),
      F.toLists k N l (y : F.Simp N l →₀ k) = Finsupp.single ((F.std N (l + 1)).eraseIdx i) 1 ∧
      fixedMap (F.S N (l + 1)) (F.C k N l) j y = fixedMap (F.S N (l + 1)) (F.C k N l) j y₀ := by
    intro i hi
    obtain ⟨g, hg, hc, hs⟩ := F.exists_face h hi
    have hc' : ∀ s ∈ F.S N (l + 1), (⟨g, hg⟩ : F.G N) * s = s * ⟨g, hg⟩ :=
      fun s hs => Subtype.ext (hc s hs)
    obtain ⟨y, hy, hy'⟩ := exists_translate (F.S N (l + 1)) (F.C k N l) j ⟨g, hg⟩ hc' y₀
    refine ⟨y, (congrArg (F.toLists k N l) hy).trans ?_, hy'⟩
    refine (F.toLists_ρ k (⟨g, hg⟩ : F.G N) (Finsupp.single ⟨F.std N l, F.std_mem hl⟩ 1)).trans ?_
    rw [toLists_single, Finsupp.mapDomain_single, hs]
  choose! y hy1 hy2 using hface
  -- the boundary of the standard simplex
  let y' : fixedBy (F.S N (l + 1)) (F.C k N l) := ∑ i ∈ Finset.range (l + 1), (-1 : k) ^ i • y i
  have hy' : (F.d k N l).hom (F.stdVec k h : F.C k N (l + 1)) = (y' : F.C k N l) := by
    refine F.toLists_injective k N l ?_
    change F.toLists k N l (F.bd k N l (Finsupp.single ⟨F.std N (l + 1), F.std_mem h⟩ 1)) = _
    rw [toLists_bd, toLists_single, bdry_single, one_smul, bdryList_eq_sum,
      (F.std_mem h).2.2]
    have e1 : (y' : F.C k N l) =
        ∑ i ∈ Finset.range (l + 1), (-1 : k) ^ i • (y i : F.C k N l) := by
      change (fixedBy (F.S N (l + 1)) (F.C k N l)).subtype y' = _
      rw [map_sum]; rfl
    refine Eq.trans ?_ (congrArg (F.toLists k N l) e1).symm
    refine Eq.trans ?_ (map_sum (F.toLists k N l) _ _).symm
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [← hy1 i (by have := Finset.mem_range.1 hi; omega)]
    exact (map_smul (F.toLists k N l) _ _).symm
  have hsum : fixedMap (F.S N (l + 1)) (F.C k N l) j y' =
      (∑ i ∈ Finset.range (l + 1), (-1 : k) ^ i) •
        fixedMap (F.S N (l + 1)) (F.C k N l) j y₀ := by
    rw [map_sum, Finset.sum_smul]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [map_smul, hy2 i (by have := Finset.mem_range.1 hi; omega)]
  refine (map_fixedMap _ (F.d k N l) j (F.stdVec k h) y' hy' z).trans ?_
  rw [hsum, LinearMap.smul_apply]
  have hθ : fixedMap (F.S N (l + 1)) (F.C k N l) j y₀ z =
      F.θ k hl j (homologyMap k (Subgroup.inclusion (F.S_le N l)) j z) :=
    (fixedMap_homologyMap (F.S_le N l) _ j (F.stdVec k hl) z).symm
  rw [hθ, neg_one_geom_sum]
  by_cases he : Even l
  · rw [if_neg (by rw [Nat.even_add_one]; exact not_not.2 he), if_pos he, one_smul]
  · rw [if_pos (by rw [Nat.even_add_one]; exact he), if_neg he, zero_smul]

/-! ### The induction -/

/-- The stabilisation map in degree `j` is bijective at level `n`. -/
def Stable (n j : ℕ) : Prop :=
  Function.Bijective (homologyMap k (Subgroup.inclusion (F.mono (Nat.le_succ n))) j)

omit [∀ N, DecidableEq (F.G N)] in
theorem stable_subgroupOf {N l j : ℕ} (h : l + 1 ≤ N) (hs : F.Stable k (N - (l + 1)) j) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (F.S_le N l)) j) := by
  refine homologyMap_subgroupOf_bijective k (F.mono (by omega)) (F.mono (by omega)) _ j ?_
  have key : ∀ a b (hab : b = a + 1) (hle : F.G a ≤ F.G b), F.Stable k a j →
      Function.Bijective (homologyMap k (Subgroup.inclusion hle) j) := by
    rintro a _ rfl _ h; exact h
  exact key _ _ (by omega) _ hs

/-- Exactness of the homology of the orbits at `C (l + 1)`. -/
theorem hmap_exact {N l j : ℕ} (h : l + 1 ≤ N) (h' : ¬ Even l → l + 2 ≤ N) (h0 : F.Transitive N l)
    (h1 : F.Transitive N (l + 1)) (hi : Even l → F.Stable k (N - (l + 1)) j)
    (hs : ¬ Even l → F.Stable k (N - (l + 2)) j) (y : groupHomology (F.C k N (l + 1)) j)
    (hy : hmap (F.d k N l) j y = 0) : ∃ w, hmap (F.d k N (l + 1)) j w = y := by
  obtain ⟨z, rfl⟩ := (F.θ_bijective k (by omega : l + 1 ≤ N) h1 j).2 y
  rw [hmap_d_θ] at hy
  by_cases he : Even l
  · rw [if_pos he] at hy
    have h2 := (injective_iff_map_eq_zero _).1 (F.θ_bijective k (by omega) h0 j).1 _ hy
    have h3 := (injective_iff_map_eq_zero _).1 (F.stable_subgroupOf k (by omega) (hi he)).1 _ h2
    exact ⟨0, by rw [h3, map_zero, map_zero]⟩
  · obtain ⟨w, rfl⟩ := (F.stable_subgroupOf k (l := l + 1) (h' he) (hs he)).2 z
    refine ⟨F.θ k (h' he) j w, ?_⟩
    rw [hmap_d_θ, if_pos (by rw [Nat.even_add_one]; exact he)]

/-- **Homological stability.**  Let `f` grow by at least `2` at each step.  Suppose that, whenever
`q ≥ 1` and `f q ≤ n`, the complex of simplices at level `n + 1` is acyclic in lengths up to `q + 1`
and `G (n + 1)` acts transitively on the simplices of length up to `q + 2`.  Then
`H_q(G n; k) → H_q(G (n + 1); k)` is bijective for `n ≥ f q`. -/
theorem homologyMap_bijective (f : ℕ → ℕ) (hf : ∀ q, f q + 2 ≤ f (q + 1))
    (hA : ∀ q n l, 1 ≤ q → f q ≤ n → l ≤ q + 1 → Acyclic k F.r (F.Y (n + 1)) l)
    (hT : ∀ q n l, 1 ≤ q → f q ≤ n → l ≤ q + 2 → F.Transitive (n + 1) l)
    (q n : ℕ) (hn : f q ≤ n) :
    Function.Bijective (homologyMap k (Subgroup.inclusion (F.mono (Nat.le_succ n))) q) := by
  induction q using Nat.strong_induction_on generalizing n with
  | _ q ih =>
  obtain rfl | hq := Nat.eq_zero_or_pos q
  · exact homologyMap_zero_bijective k _
  have hf' : ∀ a j, f j + 2 * a ≤ f (j + a) := by
    intro a j
    induction a with
    | zero => simp
    | succ a iha => have := hf (j + a); rw [← add_assoc]; omega
  have hge : ∀ a j, j + a = q → f j + 2 * a ≤ n := fun a j h => by
    have := hf' a j; rw [h] at this; omega
  have h2q : 2 * q ≤ n := by have := hge q 0 (by omega); omega
  have hA' := fun l hl => hA q n l hq hn hl
  have hT' := fun l hl => hT q n l hq hn hl
  have hb : Function.Bijective (hmap (F.d k (n + 1) 0) q) := by
    constructor
    · refine (injective_iff_map_eq_zero _).2 fun y hy => ?_
      obtain ⟨w, rfl⟩ := exact_of_exact (F.d_comp_d k (n + 1)) (F.d_zero_surjective k (hA' 0
        (by omega))) q (fun i hi => F.d_exact k (hA' _ (by omega))) (fun i hi y hy => by
          refine F.hmap_exact k (by omega) (fun he => ?_) (hT' _ (by omega)) (hT' _ (by omega)) (fun _ => ?_)
            (fun he => ?_) y hy
          · have hi0 : i ≠ 0 := by rintro rfl; exact he (by decide)
            omega
          · exact ih _ (by omega) _ (by have := hge (i + 1) (q - 1 - i) (by omega); omega)
          · have hi0 : i ≠ 0 := by rintro rfl; exact he (by decide)
            exact ih _ (by omega) _ (by have := hge (i + 1) (q - 1 - i) (by omega); omega)) y hy
      obtain ⟨z, rfl⟩ := (F.θ_bijective k (by omega : 2 ≤ n + 1) (hT' 2 (by omega)) q).2 w
      rw [hmap_d_θ, if_neg (by decide)]
    · refine surjective_of_exact (F.d_comp_d k (n + 1)) (F.d_zero_surjective k (hA' 0
        (by omega))) q (fun i hi => F.d_exact k (hA' _ (by omega))) fun i hi y hy => ?_
      refine F.hmap_exact k (by omega) (fun _ => by omega) (hT' _ (by omega)) (hT' _ (by omega)) (fun _ => ?_)
        (fun _ => ?_) y hy
      · exact ih _ (by omega) _ (by have := hge (i + 1) (q - 1 - i) (by omega); omega)
      · exact ih _ (by omega) _ (by have := hge (i + 1) (q - 1 - i) (by omega); omega)
  -- transfer to the subgroups
  have hθ1 := F.θ_bijective k (by omega : 0 + 1 ≤ n + 1) (hT' 1 (by omega)) q
  have hθ0 := F.θ_bijective k (by omega : 0 ≤ n + 1) (hT' 0 (by omega)) q
  refine homologyMap_bijective_of_subgroupOf k _ le_rfl (F.S_le (n + 1) 0) q ?_
  refine (Function.Bijective.of_comp_iff' hθ0 _).1 ?_
  convert hb.comp hθ1 using 1
  exact funext fun z => by
    rw [Function.comp_apply, Function.comp_apply, hmap_d_θ, if_pos (by decide)]; rfl

end

end StableFrames
