import MathlibExt.ConfigurationValue

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Alternating chains on families of configurations

Let a group `G` act on sets `V` and `W`. For each `v` in `V` let a family of configurations of points of `W` be given,
such that `g ∈ G` takes the configurations over `v` to the configurations over `g v`. The chains are the finite sums
of alternating chains on the configurations over the points of `V`.

* `AlternatingChains.Fibred`: such a family.
* `AlternatingChains.Fibred.sequence_shortExact`: the sequence `0 → Z_{n+1} → C_{n+1} → Z_n → 0`, if the
  configurations over each point are in general position.
* `AlternatingChains.Fibred.value`: an invariant family of alternating cocycles gives a map `H_0(G; Z_n) → M`.
-/

open CategoryTheory groupHomology Finsupp

universe u

namespace AlternatingChains

/-- A family of configurations over the points of a set. -/
structure Fibred (G V W : Type u) [Group G] [MulAction G V] [MulAction G W] where
  /-- The configurations of `n` points over `v`. -/
  S (v : V) (n : ℕ) : Set (Fin n → W)
  smul_mem {v : V} {n : ℕ} (g : G) {x : Fin n → W} : x ∈ S v n → g • x ∈ S (g • v) n
  perm_mem {v : V} {n : ℕ} (σ : Equiv.Perm (Fin n)) {x : Fin n → W} : x ∈ S v n → x ∘ σ ∈ S v n
  face_mem {v : V} {n : ℕ} (i : Fin (n + 1)) {x : Fin (n + 1) → W} : x ∈ S v (n + 1) → x ∘ i.succAbove ∈ S v n

variable (k : Type u) {G V W : Type u} [CommRing k] [Group G] [MulAction G V] [MulAction G W]

noncomputable section

namespace Fibred

variable (X : Fibred G V W)

/-- The configurations over a point. -/
def fib (v : V) : Config (⊥ : Subgroup G) W where
  S n := X.S v n
  smul_mem g x hx := by rwa [Subsingleton.elim g 1, one_smul]
  perm_mem σ _ hx := X.perm_mem σ hx
  face_mem i _ hx := X.face_mem i hx

variable (G V W) in
/-- The action of `G`. -/
def rep : Representation k G (V →₀ Chains k W) where
  toFun g := lmapDomain (Chains k W) k (g • ·) ∘ₗ mapRange.linearMap (AlternatingChains.rep k G W g)
  map_one' := lhom_ext fun v z => by
    rw [LinearMap.comp_apply, mapRange.linearMap_apply, mapRange_single, lmapDomain_apply, mapDomain_single, one_smul,
      map_one]
    rfl
  map_mul' g h := lhom_ext fun v z => by
    rw [Module.End.mul_apply]
    simp only [LinearMap.comp_apply, mapRange.linearMap_apply, mapRange_single, lmapDomain_apply, mapDomain_single]
    rw [mul_smul, map_mul]
    rfl

theorem rep_single (g : G) (v : V) (z : Chains k W) :
    rep k G V W g (single v z) = single (g • v) (AlternatingChains.rep k G W g z) := by
  change lmapDomain (Chains k W) k (g • ·) (mapRange.linearMap (AlternatingChains.rep k G W g) (single v z)) = _
  rw [mapRange.linearMap_apply, mapRange_single, lmapDomain_apply, mapDomain_single]

theorem rep_apply (g : G) (z : V →₀ Chains k W) (v : V) :
    rep k G V W g z (g • v) = AlternatingChains.rep k G W g (z v) := by
  change mapDomain (g • ·) (mapRange.linearMap (AlternatingChains.rep k G W g) z) (g • v) = _
  rw [mapDomain_apply_of_injective (MulAction.injective g), mapRange.linearMap_apply, mapRange_apply]

/-- The boundary map. -/
def bdF : (V →₀ Chains k W) →ₗ[k] (V →₀ Chains k W) := mapRange.linearMap (bd k)

theorem bdF_apply (z : V →₀ Chains k W) (v : V) : bdF k z v = bd k (z v) := rfl

theorem bdF_single (v : V) (z : Chains k W) : bdF k (single v z) = single v (bd k z) :=
  mapRange_single (hf := map_zero (bd k))

theorem bdF_rep (g : G) (z : V →₀ Chains k W) : bdF k (rep k G V W g z) = rep k G V W g (bdF k z) := by
  refine Finsupp.ext fun v => ?_
  obtain ⟨v, rfl⟩ := MulAction.surjective g v
  beta_reduce
  rw [bdF_apply, rep_apply, rep_apply, bdF_apply, bd_rep]

/-- The chains. -/
def chains (n : ℕ) : Submodule k (V →₀ Chains k W) where
  carrier := {z | ∀ v, z v ∈ (X.fib v).chains k n}
  zero_mem' _ := zero_mem _
  add_mem' ha hb v := add_mem (ha v) (hb v)
  smul_mem' c _ ha v := Submodule.smul_mem _ c (ha v)

/-- The cycles. -/
def cycles (n : ℕ) : Submodule k (V →₀ Chains k W) where
  carrier := {z | ∀ v, z v ∈ (X.fib v).cycles k n}
  zero_mem' _ := zero_mem _
  add_mem' ha hb v := add_mem (ha v) (hb v)
  smul_mem' c _ ha v := Submodule.smul_mem _ c (ha v)

variable {X k} in
theorem single_mem {n : ℕ} {v : V} {z : Chains k W} (hz : z ∈ (X.fib v).chains k n) : single v z ∈ X.chains k n := by
  intro v'
  by_cases h : v' = v
  · subst h; rwa [single_eq_same]
  · rw [single_eq_of_ne h]; exact zero_mem _

variable {X k} in
theorem single_mem_cycles {n : ℕ} {v : V} {z : Chains k W} (hz : z ∈ (X.fib v).cycles k n) :
    single v z ∈ X.cycles k n := by
  intro v'
  by_cases h : v' = v
  · subst h; rwa [single_eq_same]
  · rw [single_eq_of_ne h]; exact zero_mem _

variable {X} in
theorem wedge_mem {n : ℕ} {v : V} {x : Fin n → W} (hx : x ∈ X.S v n) : wedge k x ∈ (X.fib v).chains k n :=
  Config.wedge_mem k (X := X.fib v) hx

theorem rep_mem_fib (n : ℕ) (g : G) (v : V) : ∀ z ∈ (X.fib v).chains k n,
    AlternatingChains.rep k G W g z ∈ (X.fib (g • v)).chains k n := by
  change (X.fib v).chains k n ≤ ((X.fib (g • v)).chains k n).comap (AlternatingChains.rep k G W g)
  refine Submodule.span_le.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  change AlternatingChains.rep k G W g (wedge k x) ∈ (X.fib (g • v)).chains k n
  rw [rep_wedge]
  exact wedge_mem k (X.smul_mem g hx)

theorem rep_mem (n : ℕ) (g : G) : ∀ z ∈ X.chains k n, rep k G V W g z ∈ X.chains k n := fun z hz v => by
  obtain ⟨v, rfl⟩ := MulAction.surjective g v
  beta_reduce
  rw [rep_apply]
  exact X.rep_mem_fib k n g v _ (hz v)

theorem rep_mem_cycles (n : ℕ) (g : G) : ∀ z ∈ X.cycles k n, rep k G V W g z ∈ X.cycles k n := fun z hz v => by
  obtain ⟨v, rfl⟩ := MulAction.surjective g v
  beta_reduce
  rw [rep_apply]
  refine ⟨X.rep_mem_fib k n g v _ (hz v).1, ?_⟩
  change bd k _ = 0
  rw [bd_rep, LinearMap.mem_ker.1 (hz v).2, map_zero]

theorem bd_mem (n : ℕ) : ∀ z ∈ X.chains k (n + 1), bdF k z ∈ X.cycles k n := fun z hz v =>
  ⟨(X.fib v).bd_mem k n _ (hz v), bd_bd k (z v)⟩

/-- The representation on the chains. -/
abbrev C (n : ℕ) : Rep k G := subRep (rep k G V W) (X.chains k n) (X.rep_mem k n)

/-- The representation on the cycles. -/
abbrev Z (n : ℕ) : Rep k G := subRep (rep k G V W) (X.cycles k n) (X.rep_mem_cycles k n)

/-- The inclusion of the cycles. -/
def incl (n : ℕ) : X.Z k n ⟶ X.C k n :=
  Rep.ofHom ⟨(Submodule.inclusion fun _ hz v => (hz v).1), fun _ => rfl⟩

/-- The boundary map to the cycles. -/
def toZ (n : ℕ) : X.C k (n + 1) ⟶ X.Z k n :=
  Rep.ofHom ⟨(bdF k).restrict (X.bd_mem k n),
    fun g => LinearMap.ext fun z => Subtype.ext (bdF_rep k g z.1)⟩

/-- `0 → Z_{n+1} → C_{n+1} → Z_n → 0`. -/
abbrev sequence (n : ℕ) : ShortComplex (Rep k G) :=
  ShortComplex.mk (X.incl k (n + 1)) (X.toZ k n)
    (Rep.hom_ext (Representation.IntertwiningMap.ext
      (LinearMap.ext fun z => Subtype.ext (Finsupp.ext fun v => (z.2 v).2))))

variable {X} (h : ∀ v, (X.fib v).GeneralPosition)

include h in
theorem exists_bd_eq {n : ℕ} {z : V →₀ Chains k W} (hz : z ∈ X.cycles k n) : ∃ w ∈ X.chains k (n + 1), bdF k w = z := by
  change z ∈ (X.chains k (n + 1)).map (bdF k)
  rw [← z.sum_single]
  refine Submodule.sum_mem _ fun v _ => ?_
  obtain ⟨w, hw, e⟩ := Config.exists_bd_eq k (h v) (hz v)
  exact ⟨single v w, single_mem hw, (bdF_single k v w).trans (congrArg _ e)⟩

include h in
/-- **The complex is exact.** -/
theorem sequence_shortExact (n : ℕ) : (X.sequence k n).ShortExact where
  exact := (Rep.exact_iff _).2 fun x hx =>
    ⟨⟨x.1, fun v => ⟨x.2 v, DFunLike.congr_fun (congrArg Subtype.val hx) v⟩⟩, rfl⟩
  mono_f := (Rep.mono_iff_injective _).2 fun x y hxy =>
    Subtype.ext (congrArg (fun z : X.C k (n + 1) => z.1) hxy)
  epi_g := (Rep.epi_iff_surjective _).2 fun x => by
    obtain ⟨w, hw, h⟩ := exists_bd_eq k h x.2
    exact ⟨⟨w, hw⟩, Subtype.ext h⟩

/-- The connecting map `H_{q+1}(G; Z_n) → H_q(G; Z_{n+1})`. -/
def con (n q : ℕ) : groupHomology (X.Z k n) (q + 1) →ₗ[k] groupHomology (X.Z k (n + 1)) q :=
  (δ (sequence_shortExact k h n) (q + 1) q rfl).hom

section Value

variable {M : Type u} [AddCommGroup M] [Module k M] {n : ℕ} {ψ : V → (Fin (n + 1) → W) → M}

theorem exists_total [Algebra ℚ k] {Y : Config G V} {ψ : (Fin (n + 1) → V) → M}
    (hp : ∀ (σ : Equiv.Perm (Fin (n + 1))) (x), x ∈ Y.S (n + 1) → ψ (x ∘ σ) = Equiv.Perm.sign σ • ψ x) :
    ∃ χ : Chains k V →ₗ[k] M, ∀ x ∈ Y.S (n + 1), χ (wedge k x) = ψ x := by
  have hu := (IsUnit.mk0 ((n + 1).factorial : ℚ) (Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _))).map (algebraMap ℚ k)
  rw [map_natCast] at hu
  obtain ⟨c, hc⟩ := hu.exists_left_inv
  refine ⟨c • linearCombination k ψ ∘ₗ unwedge k (n + 1), fun x hx => ?_⟩
  rw [LinearMap.smul_apply, LinearMap.comp_apply, unwedge_wedge, map_sum]
  have e (σ : Equiv.Perm (Fin (n + 1))) : linearCombination k ψ (Equiv.Perm.sign σ • single (x ∘ σ) 1) = ψ x := by
    rw [LinearMap.map_smul_of_tower, linearCombination_single, one_smul, hp σ x hx, smul_smul,
      Int.units_mul_self, one_smul]
  rw [Finset.sum_congr rfl fun σ _ => e σ, Finset.sum_const, Finset.card_univ, Fintype.card_perm, Fintype.card_fin,
    ← Nat.cast_smul_eq_nsmul k, smul_smul, hc, one_smul]

include h in
/-- **An invariant family of alternating cocycles** gives a map on the cycles. -/
theorem exists_value [Algebra ℚ k] (hψ : ∀ v, (X.fib v).IsCocycle k n (ψ v))
    (hg : ∀ (g : G) (v x), x ∈ X.S v (n + 1) → ψ (g • v) (g • x) = ψ v x) :
    ∃ φ : X.Z k n ⟶ Rep.trivial k G M, ∀ (v x) (hx : x ∈ X.S v (n + 1)),
      φ.hom ((X.toZ k n).hom ⟨single v (wedge k x), single_mem (wedge_mem k hx)⟩) = ψ v x := by
  choose χ hχ using fun v => exists_total k (Y := X.fib v) (ψ := ψ v) (hψ v).perm
  let T : (V →₀ Chains k W) →ₗ[k] M := lsum k χ
  have hT (v z) : T (single v z) = χ v z := by
    change lsum k χ (single v z) = _
    rw [lsum_single]
  have hχg (g : G) (v : V) : ∀ z ∈ (X.fib v).chains k (n + 1), χ (g • v) (AlternatingChains.rep k G W g z) = χ v z := by
    change (X.fib v).chains k (n + 1) ≤ LinearMap.eqLocus (χ (g • v) ∘ₗ AlternatingChains.rep k G W g) (χ v)
    refine Submodule.span_le.2 ?_
    rintro _ ⟨x, hx, rfl⟩
    change χ (g • v) (AlternatingChains.rep k G W g (wedge k x)) = χ v (wedge k x)
    rw [rep_wedge, hχ (g • v) _ (X.smul_mem g hx), hχ v _ hx, hg g v x hx]
  have hTg (g : G) (z) (hz : z ∈ X.chains k (n + 1)) : T (rep k G V W g z) = T z := by
    rw [← z.sum_single, Finsupp.sum, map_sum, map_sum, map_sum]
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [rep_single, hT, hT]
    exact hχg g v _ (hz v)
  have hz (z) (hz : z ∈ X.cycles k (n + 1)) : T z = 0 := by
    rw [← z.sum_single, Finsupp.sum, map_sum]
    refine Finset.sum_eq_zero fun v _ => ?_
    rw [hT]
    obtain ⟨w, hw, e⟩ := Config.exists_bd_eq k (h v) (hz v)
    rw [← e]
    have hle : (X.fib v).chains k (n + 2) ≤ LinearMap.ker (χ v ∘ₗ bd k) := by
      refine Submodule.span_le.2 ?_
      rintro _ ⟨x, hx, rfl⟩
      change χ v (bd k (wedge k x)) = 0
      rw [bd_wedge, map_sum, ← (hψ v).bdry x hx]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, hχ v _ (X.face_mem i hx)]
    exact hle hw
  let T' : X.C k (n + 1) ⟶ Rep.trivial k G M :=
    Rep.ofHom ⟨T ∘ₗ Submodule.subtype _, fun g => LinearMap.ext fun z => hTg g z.1 z.2⟩
  have hS := sequence_shortExact k h n
  have := hS.mono_f
  have := hS.epi_g
  have hw : X.incl k (n + 1) ≫ T' = 0 :=
    Rep.hom_ext (Representation.IntertwiningMap.ext (LinearMap.ext fun z => hz z.1 z.2))
  refine ⟨hS.exact.desc T' hw, fun v x hx => ?_⟩
  have e := hS.exact.g_desc T' hw
  exact (congrArg (fun F => F.hom ⟨single v (wedge k x), single_mem (wedge_mem k hx)⟩) e).trans
    ((hT v _).trans (hχ v x hx))

end Value

end Fibred

end

end AlternatingChains
