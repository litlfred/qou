import MathlibExt.DedekindLocalData
import MathlibExt.LatticeOrbitArgument
import MathlibExt.HomologicalStability
import MathlibExt.DedekindApprox
import MathlibExt.TransvectionDet

/-!
# Groups of lattice stabilisers over a Dedekind domain

Let `R` be a Dedekind domain with fraction ring `K`, and `V = K^N`.  For a set `S` of primes and,
for every prime `v`, a set `D v` of `O_v`-lattices in `V`, `LatticeFamily.Γ₀ S D` is the group of
the automorphisms `g` of `V` with `det g ∈ Rˣ` that fix every lattice of `D v` for every `v ∉ S`.

These groups are closed under the operation the orbit argument for lattices needs: the
stabilisers in `Γ₀ (insert p S) D` of chains of standard lattices at `p` are the groups
`Γ₀ S (D updated at p)` (`stdStab_eq`).
-/

open IsDedekindDomain LatticeFlags LocalLattice

namespace LatticeFamily

variable {R : Type} [CommRing R] [IsDomain R] [IsDedekindDomain R] {N : ℕ}

local notation "K" => FractionRing R
local notation "V" => Fin N → FractionRing R

variable (R N) in
/-- Lattice data: for every prime `v`, a set of `O_v`-lattices of `K^N`. -/
abbrev Data := ∀ v : HeightOneSpectrum R, Set (Submodule (DedekindLocal.O v) (Fin N → K))

variable (R) in
/-- The group of automorphisms with determinant a unit of `R` fixing the lattices of `D v` for
every `v ∉ S`. -/
def Γ₀ (S : Set (HeightOneSpectrum R)) (D : Data R N) : Subgroup (V ≃ₗ[K] V) where
  carrier := {g | (∃ c : Rˣ, algebraMap R K c = LinearMap.det (g : V →ₗ[K] V)) ∧
    ∀ v ∉ S, ∀ L ∈ D v, act (DedekindLocal.O v) g L = L}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, fun v hv L hL => ?_⟩
    · obtain ⟨c, hc⟩ := hg.1
      obtain ⟨d, hd⟩ := hh.1
      refine ⟨c * d, ?_⟩
      rw [Units.val_mul, map_mul, hc, hd, ← LinearMap.det_comp]
      rfl
    · rw [act_mul, hh.2 v hv L hL, hg.2 v hv L hL]
  one_mem' := ⟨⟨1, by simp⟩, fun _ _ L _ => act_one L⟩
  inv_mem' {g} hg := by
    refine ⟨?_, fun v hv L hL => ?_⟩
    · obtain ⟨c, hc⟩ := hg.1
      refine ⟨c⁻¹, ?_⟩
      have h1 : LinearMap.det (g : V →ₗ[K] V) * LinearMap.det ((g⁻¹ : V ≃ₗ[K] V) : V →ₗ[K] V) =
          1 := by
        rw [← LinearMap.det_comp]
        convert LinearMap.det_id (M := V)
        ext x i
        change (g * g⁻¹) _ i = _
        rw [mul_inv_cancel]; rfl
      have h2 : algebraMap R K (c : R) * algebraMap R K ((c⁻¹ : Rˣ) : R) = 1 := by
        rw [← map_mul, Units.mul_inv, map_one]
      rw [← hc] at h1
      calc algebraMap R K ((c⁻¹ : Rˣ) : R)
          = algebraMap R K ((c⁻¹ : Rˣ) : R) * (algebraMap R K (c : R) *
              LinearMap.det ((g⁻¹ : V ≃ₗ[K] V) : V →ₗ[K] V)) := by rw [h1, mul_one]
        _ = LinearMap.det ((g⁻¹ : V ≃ₗ[K] V) : V →ₗ[K] V) := by
          rw [← mul_assoc, mul_comm _ (algebraMap R K (c : R)), h2, one_mul]
    · change act _ g⁻¹ L = L
      conv_lhs => rw [← hg.2 v hv L hL]
      exact act_inv_act _ _

variable (N) in
/-- The automorphisms fixing every lattice of `X` at `p`. -/
def Fix (p : HeightOneSpectrum R) (X : Set (Submodule (DedekindLocal.O p) V)) :
    Subgroup (V ≃ₗ[K] V) where
  carrier := {g | ∀ L ∈ X, act (DedekindLocal.O p) g L = L}
  mul_mem' {g h} hg hh L hL := by rw [act_mul, hh L hL, hg L hL]
  one_mem' L _ := act_one L
  inv_mem' {g} hg L hL := by
    conv_lhs => rw [← hg L hL]
    exact act_inv_act _ _

/-- The data `D` with the lattices at `p` replaced by `X`. -/
def upd (D : Data R N) (p : HeightOneSpectrum R) (X : Set (Submodule (DedekindLocal.O p) V)) :
    Data R N := fun v => {L | (∃ h : v = p, (h ▸ L) ∈ X) ∨ (v ≠ p ∧ L ∈ D v)}

omit [IsDedekindDomain R] in
theorem Γ₀_upd {S : Set (HeightOneSpectrum R)} {p : HeightOneSpectrum R} (hp : p ∉ S)
    (D : Data R N) (X : Set (Submodule (DedekindLocal.O p) V)) :
    Γ₀ R S (upd D p X) = Γ₀ R (insert p S) D ⊓ Fix N p X := by
  ext g
  constructor
  · rintro ⟨hd, hg⟩
    refine ⟨⟨hd, fun v hv L hL => hg v (fun h => hv (Set.mem_insert_of_mem _ h)) L
      (Or.inr ⟨fun h => hv (h ▸ Set.mem_insert _ _), hL⟩)⟩, fun L hL => hg p hp L ?_⟩
    exact Or.inl ⟨rfl, hL⟩
  · rintro ⟨⟨hd, hg⟩, hX⟩
    refine ⟨hd, fun v hv L hL => ?_⟩
    rcases hL with ⟨rfl, hL⟩ | ⟨hvp, hL⟩
    · exact hX L hL
    · exact hg v (by rintro (h | h) <;> [exact hvp h; exact hv h]) L hL

/-! ## Homology of subgroups of a subgroup -/

section SubgroupOf

variable {X : Type} [Group X] (k : Type) [CommRing k]

/-- `A ∩ G` as a subgroup of `G` is isomorphic to `G ⊓ A`. -/
def infEquiv (G A : Subgroup X) : A.subgroupOf G ≃* (G ⊓ A : Subgroup X) where
  toFun x := ⟨x.1.1, x.1.2, Subgroup.mem_subgroupOf.1 x.2⟩
  invFun x := ⟨⟨x.1, x.2.1⟩, Subgroup.mem_subgroupOf.2 x.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_mul' _ _ := rfl

theorem bijective_inclusion_subgroupOf (G A B : Subgroup X) (h : A.subgroupOf G ≤ B.subgroupOf G)
    (h' : G ⊓ A ≤ G ⊓ B) (t : ℕ) :
    Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion h) t) ↔
      Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion h') t) := by
  have hc : (Subgroup.inclusion h').comp (infEquiv G A).toMonoidHom =
      (infEquiv G B).toMonoidHom.comp (Subgroup.inclusion h) := rfl
  have e1 := _root_.homologyMap_equiv_bijective k (infEquiv G A) t
  have e2 := _root_.homologyMap_equiv_bijective k (infEquiv G B) t
  have hc' : (KTheory.homologyMap k (Subgroup.inclusion h') t) ∘
      KTheory.homologyMap k (infEquiv G A).toMonoidHom t =
      KTheory.homologyMap k (infEquiv G B).toMonoidHom t ∘
        KTheory.homologyMap k (Subgroup.inclusion h) t := by
    funext x
    simp only [Function.comp_apply]
    rw [← KTheory.homologyMap_comp, ← KTheory.homologyMap_comp, hc]
  constructor
  · intro hb
    have := e2.comp hb
    rw [← hc'] at this
    exact (Function.Bijective.of_comp_iff _ e1).1 this
  · intro hb
    have := hb.comp e1
    rw [hc'] at this
    exact (Function.Bijective.of_comp_iff' e2 _).1 this

theorem bijective_subtype_subgroupOf (G A : Subgroup X) (t : ℕ) :
    Function.Bijective (KTheory.homologyMap k (A.subgroupOf G).subtype t) ↔
      Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion
        (inf_le_left : G ⊓ A ≤ G)) t) := by
  have e1 := _root_.homologyMap_equiv_bijective k (infEquiv G A) t
  have hc' : KTheory.homologyMap k (Subgroup.inclusion (inf_le_left : G ⊓ A ≤ G)) t ∘
      KTheory.homologyMap k (infEquiv G A).toMonoidHom t =
      KTheory.homologyMap k (A.subgroupOf G).subtype t := by
    funext x
    simp only [Function.comp_apply]
    rw [← KTheory.homologyMap_comp]
    rfl
  rw [← hc']
  exact Function.Bijective.of_comp_iff _ e1

theorem bijective_inclusion_congr₂ {G : Type} [Group G] {A A' B B' : Subgroup G} (eA : A = A')
    (eB : B = B') (h : A ≤ B) (h' : A' ≤ B') (t : ℕ) :
    Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion h) t) ↔
      Function.Bijective (KTheory.homologyMap k (Subgroup.inclusion h') t) := by
  subst eA; subst eB; rfl

theorem bijective_subtype_congr {G : Type} [Group G] {H H' : Subgroup G} (e : H = H') (t : ℕ) :
    Function.Bijective (KTheory.homologyMap k H.subtype t) ↔
      Function.Bijective (KTheory.homologyMap k H'.subtype t) := by
  subst e; rfl

end SubgroupOf

/-! ## The orbit argument at one prime -/

section Step

variable (p : HeightOneSpectrum R)

local notation "ϖp" => DedekindLocal.ϖ p

variable (N) in
/-- The standard lattices at `p` with indices in `l`. -/
def stdSet (l : List ℤ) : Set (Submodule (DedekindLocal.O p) V) :=
  {L | ∃ a ∈ l, L = std K N ϖp a}

variable (N) in
/-- All standard lattices at `p`. -/
def stdAll : Set (Submodule (DedekindLocal.O p) V) := Set.range (std K N ϖp)

theorem stdStab_eq (G : Subgroup (V ≃ₗ[K] V)) (l : List ℤ) :
    LatticeOrbitArgument.stdStab K N ϖp G l = (Fix N p (stdSet N p l)).subgroupOf G := by
  ext g
  rw [Subgroup.mem_subgroupOf]
  constructor
  · rintro hg L ⟨a, ha, rfl⟩
    exact hg a ha
  · exact fun hg a ha => hg _ ⟨a, ha, rfl⟩

theorem fixStd_eq (G : Subgroup (V ≃ₗ[K] V)) :
    LatticeOrbitArgument.fixStd K N ϖp G = (Fix N p (stdAll N p)).subgroupOf G := by
  ext g
  rw [Subgroup.mem_subgroupOf]
  constructor
  · rintro hg L ⟨a, rfl⟩
    exact hg a
  · exact fun hg a => hg _ ⟨a, rfl⟩

variable {p}

omit [IsDedekindDomain R] in
theorem upd_le {S : Set (HeightOneSpectrum R)} (hp : p ∉ S) (D : Data R N)
    (X : Set (Submodule (DedekindLocal.O p) V)) : Γ₀ R S (upd D p X) ≤ Γ₀ R (insert p S) D := by
  rw [Γ₀_upd hp]; exact inf_le_left

omit [IsDedekindDomain R] in
theorem upd_mono {S : Set (HeightOneSpectrum R)} (hp : p ∉ S) (D : Data R N)
    {X Y : Set (Submodule (DedekindLocal.O p) V)} (hXY : Y ⊆ X) :
    Γ₀ R S (upd D p X) ≤ Γ₀ R S (upd D p Y) := by
  rw [Γ₀_upd hp, Γ₀_upd hp]
  exact inf_le_inf_left _ fun g hg L hL => hg L (hXY hL)

theorem stdSet_subset (l : List ℤ) : stdSet N p l ⊆ stdAll N p := by
  rintro L ⟨a, -, rfl⟩; exact ⟨a, rfl⟩

/-- **The orbit argument at one prime.**  Let `p ∉ S`, `G = Γ₀ (insert p S) D`, and suppose `G`
contains transvections `p`-adically close to any given one.  Let `B = Γ₀ S D'`, `D'` the data `D`
with all standard lattices at `p`.  If `H_t(B; k) → H_t(Γ₀ S D_l; k)` is bijective for `t ≤ n`,
where `D_l` is `D` with the standard lattices of a nonempty chain `l` at `p`, then
`H_q(B; k) → H_q(G; k)` is bijective for `q ≤ n`.  Any commutative ring `k` over which all modules
are flat. -/
theorem step_bijective {S : Set (HeightOneSpectrum R)} (hp : p ∉ S) (D : Data R N) (hN : 0 < N)
    (k : Type) [CommRing k] [DecidableEq (Γ₀ R (insert p S) D)]
    (hflat : ∀ (M : Type) [AddCommGroup M] [Module k M], Module.Flat k M)
    (hG : ∀ (j : Fin N) (v : V), v j = 0 → ∃ (v' : V) (hv' : v' j = 0),
      CoordTransvection.τ j v' hv' ∈ Γ₀ R (insert p S) D ∧
        ∀ i, ∃ c : DedekindLocal.O p, v' i - v i = algebraMap _ K (ϖp ^ 2 * c))
    {n : ℕ} (hH : ∀ l : List ℤ, l ≠ [] → ∀ t ≤ n, Function.Bijective (KTheory.homologyMap k
      (Subgroup.inclusion (upd_mono hp D (stdSet_subset (p := p) (N := N) l))) t))
    {q : ℕ} (hq : q ≤ n) :
    Function.Bijective
      (KTheory.homologyMap k (Subgroup.inclusion (upd_le hp D (stdAll N p))) q) := by
  set G := Γ₀ R (insert p S) D
  have hdet : ∀ g ∈ G, ∃ c : (DedekindLocal.O p)ˣ,
      algebraMap _ K (c : DedekindLocal.O p) = LinearMap.det (g : V →ₗ[K] V) := by
    rintro g ⟨⟨c, hc⟩, -⟩
    refine ⟨Units.map (algebraMap R (DedekindLocal.O p)).toMonoidHom c, ?_⟩
    rw [← hc]
    exact (IsScalarTower.algebraMap_apply R (DedekindLocal.O p) K _).symm
  have key := LatticeOrbitArgument.homologyMap_bijective (ϖp) (DedekindLocal.not_isUnit_ϖ p)
    (DedekindLocal.algebraMap_injective p) (DedekindLocal.maximalIdeal_eq p) hN G hdet hG k
    (fun t => hflat _) (n := n) (fun l hl t ht => ?_) hq
  · rw [bijective_subtype_congr k (fixStd_eq p G), bijective_subtype_subgroupOf] at key
    exact (bijective_inclusion_congr₂ k (Γ₀_upd hp D _).symm rfl _ _ q).1 key
  · have hle : (Fix N p (stdAll N p)).subgroupOf G ≤ (Fix N p (stdSet N p l)).subgroupOf G :=
      fun g hg L hL => hg L (stdSet_subset l hL)
    rw [bijective_inclusion_congr₂ k (fixStd_eq p G) (stdStab_eq p G l) _ hle,
      bijective_inclusion_subgroupOf k G _ _ hle (inf_le_inf_left _ fun g hg L hL =>
        hg L (stdSet_subset l hL))]
    exact (bijective_inclusion_congr₂ k (Γ₀_upd hp D _) (Γ₀_upd hp D _) _ _ t).1 (hH l hl t ht)

end Step

/-! ## Transvections are dense at a new prime -/

section Density

variable (S : Set (HeightOneSpectrum R)) (D : Data R N)

/-- **Admissible data**: away from `S`, the lattices of `D v` are fixed by every transvection whose
entries lie in `O_v`, and in `ϖ_v ^ M · O_v` when `v ∈ T`. -/
def Admissible (T : Set (HeightOneSpectrum R)) (M : ℕ) : Prop :=
  ∀ v ∉ S, ∀ L ∈ D v, ∀ (j : Fin N) (w : V) (hw : w j = 0),
    (∀ i, ∃ o : DedekindLocal.O v, w i = algebraMap _ K o) →
    (v ∈ T → ∀ i, ∃ o : DedekindLocal.O v, w i = algebraMap _ K (DedekindLocal.ϖ v ^ M * o)) →
      act (DedekindLocal.O v) (CoordTransvection.τ j w hw) L = L

/-- **Transvections are `p`-adically dense** in `Γ₀ (insert p S) D` for admissible data with
finite `T`: every transvection is `ϖ_p²`-close to one in the group. -/
theorem exists_τ_mem {p : HeightOneSpectrum R} {T : Set (HeightOneSpectrum R)} (hT : T.Finite)
    {M : ℕ} (hD : Admissible (insert p S) D T M) (j : Fin N) (v : V)
    (hv : v j = 0) : ∃ (v' : V) (hv' : v' j = 0),
      CoordTransvection.τ j v' hv' ∈ Γ₀ R (insert p S) D ∧
        ∀ i, ∃ c : DedekindLocal.O p, v' i - v i =
          algebraMap _ K (DedekindLocal.ϖ p ^ 2 * c) := by
  have hc := fun i => DedekindLocal.exists_approx p hT.toFinset M (v i)
  let v' : V := Function.update (fun i => (hc i).choose) j 0
  have hv' : v' j = 0 := Function.update_self _ _ _
  refine ⟨v', hv', ⟨⟨1, ?_⟩, fun w hw L hL => hD w hw L hL j v' hv' (fun i => ?_)
    (fun hwT i => ?_)⟩, fun i => ?_⟩
  · rw [Units.val_one, map_one, CoordTransvection.det_τ]
  · by_cases hi : i = j
    · subst hi; exact ⟨0, by rw [hv', map_zero]⟩
    · rw [show v' i = (hc i).choose from Function.update_of_ne hi _ _]
      exact ((hc i).choose_spec.2 w fun h => hw (h ▸ Set.mem_insert _ _)).1
  · by_cases hi : i = j
    · subst hi; exact ⟨0, by rw [hv', mul_zero, map_zero]⟩
    · rw [show v' i = (hc i).choose from Function.update_of_ne hi _ _]
      exact ((hc i).choose_spec.2 w fun h => hw (h ▸ Set.mem_insert _ _)).2
        (hT.mem_toFinset.2 hwT)
  · by_cases hi : i = j
    · subst hi; exact ⟨0, by rw [hv', hv, sub_zero, mul_zero, map_zero]⟩
    · rw [show v' i = (hc i).choose from Function.update_of_ne hi _ _]
      exact (hc i).choose_spec.1

end Density

end LatticeFamily
