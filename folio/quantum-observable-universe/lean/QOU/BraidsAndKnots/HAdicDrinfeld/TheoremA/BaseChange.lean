import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.TheoremA

/-!
# The construction of the twist is compatible with a change of base ring

Bean `qou-0klr`. Let `ρ : k → k'` be a homomorphism of commutative `ℚ`-algebras and `φ : L → L'` a map of Lie algebras
over it (`SemiLieHom`). It induces ring maps `U(L)^{⊗n} → U(L')^{⊗n}` (`envMap`, `envMap2`, `envMap3`).

* they intertwine the coproducts, the Eulerian projections, the inverse weights, the cofaces and the homotopy;
* `envMap2_twistSeq`: hence they carry the twist constructed in `UniquenessStep.lean` for `Φ, Φ'` to the one constructed
  for the images of `Φ, Φ'`.

Base ring (§7c): arbitrary commutative `ℚ`-algebras. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

/-! ## Ring maps over a map of base rings -/

section Semi

variable {k k' : Type*} [CommRing k] [CommRing k'] (ρ : k →+* k')

/-- A ring map between algebras that covers `ρ`. -/
structure SemiAlgHom (B B' : Type*) [Ring B] [Algebra k B] [Ring B'] [Algebra k' B'] extends B →+* B' where
  map_algebraMap' : ∀ r, toFun (algebraMap k B r) = algebraMap k' B' (ρ r)

variable {ρ} {B B' C C' : Type*} [Ring B] [Algebra k B] [Ring B'] [Algebra k' B'] [Ring C] [Algebra k C]
  [Ring C'] [Algebra k' C']

instance : FunLike (SemiAlgHom ρ B B') B B' where
  coe f := f.toFun
  coe_injective' f g h := by
    cases f; cases g; congr; exact RingHom.ext (congrFun h)

instance : RingHomClass (SemiAlgHom ρ B B') B B' where
  map_mul f := f.map_mul'
  map_one f := f.map_one'
  map_add f := f.map_add'
  map_zero f := f.map_zero'

theorem SemiAlgHom.map_algebraMap (f : SemiAlgHom ρ B B') (r : k) :
    f (algebraMap k B r) = algebraMap k' B' (ρ r) := f.map_algebraMap' r

theorem semi_add (f : SemiAlgHom ρ B B') (x y : B) : f (x + y) = f x + f y := map_add f x y
theorem semi_zero (f : SemiAlgHom ρ B B') : f 0 = 0 := map_zero f
theorem semi_one (f : SemiAlgHom ρ B B') : f 1 = 1 := map_one f

theorem semi_sub (f : SemiAlgHom ρ B B') (x y : B) : f (x - y) = f x - f y := map_sub f x y

theorem SemiAlgHom.map_smul (f : SemiAlgHom ρ B B') (r : k) (b : B) : f (r • b) = ρ r • f b := by
  rw [Algebra.smul_def, map_mul, f.map_algebraMap, ← Algebra.smul_def]

/-- The tensor product of two maps over `ρ`. -/
noncomputable def SemiAlgHom.tensor (f : SemiAlgHom ρ B B') (g : SemiAlgHom ρ C C') :
    SemiAlgHom ρ (B ⊗[k] C) (B' ⊗[k'] C') :=
  letI : Algebra k k' := ρ.toAlgebra
  letI : Algebra k B' := Algebra.compHom B' ρ
  haveI : IsScalarTower k k' B' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  let F : B →ₐ[k] B' ⊗[k'] C' :=
    { (Algebra.TensorProduct.includeLeftRingHom : B' →+* B' ⊗[k'] C').comp f.toRingHom with
      commutes' := fun r => by
        change f (algebraMap k B r) ⊗ₜ[k'] (1 : C') = _
        rw [f.map_algebraMap]; rfl }
  let G : C →ₐ[k] B' ⊗[k'] C' :=
    { ((Algebra.TensorProduct.includeRight : C' →ₐ[k'] B' ⊗[k'] C') : C' →+* B' ⊗[k'] C').comp
        g.toRingHom with
      commutes' := fun r => by
        change (1 : B') ⊗ₜ[k'] g (algebraMap k C r) = _
        rw [g.map_algebraMap]; exact (Algebra.TensorProduct.algebraMap_apply' (ρ r)).symm }
  { (Algebra.TensorProduct.lift F G fun b c =>
      show Commute (f b ⊗ₜ[k'] (1 : C')) ((1 : B') ⊗ₜ[k'] g c) from
        (Commute.one_right _).tmul (Commute.one_left _)).toRingHom with
    map_algebraMap' := fun r => by
      change Algebra.TensorProduct.lift F G _ (algebraMap k B r ⊗ₜ[k] (1 : C)) = _
      rw [Algebra.TensorProduct.lift_tmul, map_one, mul_one]
      change f (algebraMap k B r) ⊗ₜ[k'] (1 : C') = _
      rw [f.map_algebraMap]; rfl }

@[simp] theorem SemiAlgHom.tensor_tmul (f : SemiAlgHom ρ B B') (g : SemiAlgHom ρ C C') (b : B) (c : C) :
    f.tensor g (b ⊗ₜ[k] c) = f b ⊗ₜ[k'] g c := by
  letI : Algebra k k' := ρ.toAlgebra
  letI : Algebra k B' := Algebra.compHom B' ρ
  haveI : IsScalarTower k k' B' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  have h : f.tensor g (b ⊗ₜ[k] c) = (f b ⊗ₜ[k'] (1 : C')) * ((1 : B') ⊗ₜ[k'] g c) :=
    Algebra.TensorProduct.lift_tmul _ _ (fun b c =>
      show Commute (f b ⊗ₜ[k'] (1 : C')) ((1 : B') ⊗ₜ[k'] g c) from
        (Commute.one_right _).tmul (Commute.one_left _)) b c
  rw [h]
  rw [Algebra.TensorProduct.tmul_mul_tmul, mul_one, one_mul]

/-- Two additive maps out of `B ⊗ C` that agree on pure tensors are equal. -/
theorem tensor_add_ext {M : Type*} [AddCommMonoid M] {F G : B ⊗[k] C →+ M}
    (h : ∀ b c, F (b ⊗ₜ[k] c) = G (b ⊗ₜ[k] c)) (x : B ⊗[k] C) : F x = G x := by
  induction x using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | tmul b c => exact h b c
  | add x y hx hy => rw [map_add, map_add, hx, hy]

theorem tensor3_add_ext {A M : Type*} [Ring A] [Algebra k A] [AddCommMonoid M] {F G : T3 k A →+ M}
    (h : ∀ x y z, F ((x ⊗ₜ[k] y) ⊗ₜ[k] z) = G ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) (x : T3 k A) : F x = G x := by
  induction x using TensorProduct.induction_on with
  | zero => rw [map_zero, map_zero]
  | tmul p z =>
    induction p using TensorProduct.induction_on with
    | zero => rw [TensorProduct.zero_tmul, map_zero, map_zero]
    | tmul x y => exact h x y z
    | add p q hp hq => rw [TensorProduct.add_tmul, map_add, map_add, hp, hq]
  | add x y hx hy => rw [map_add, map_add, hx, hy]

/-- A map over `ρ` carries `c^n B` to `ρ(c)^n B'`. -/
theorem SemiAlgHom.map_Lev (f : SemiAlgHom ρ B B') {c : k} {n : ℕ} {x : B} (h : x ∈ Lev c n B) :
    f x ∈ Lev (ρ c) n B' := by
  obtain ⟨y, rfl⟩ := mem_Lev.1 h
  exact mem_Lev.2 ⟨f y, by rw [f.map_smul, map_pow]⟩

/-- A map over `ρ`, on units. -/
abbrev SemiAlgHom.units (f : SemiAlgHom ρ B B') : Bˣ →* B'ˣ := Units.map (f : B →* B')

end Semi

/-! ## Maps of enveloping algebras -/

section Envelope

variable {k k' : Type*} [CommRing k] [CommRing k'] (ρ : k →+* k')
  (L L' : Type*) [LieRing L] [LieAlgebra k L] [LieRing L'] [LieAlgebra k' L']

/-- A map of Lie algebras over a map of base rings. -/
structure SemiLieHom extends L →+ L' where
  map_smul' : ∀ (r : k) (x : L), toFun (r • x) = ρ r • toFun x
  map_lie' : ∀ x y : L, toFun ⁅x, y⁆ = ⁅toFun x, toFun y⁆

variable {ρ L L'} (φ : SemiLieHom ρ L L')

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "U'" => UniversalEnvelopingAlgebra k' L'
local notation "ιU" => UniversalEnvelopingAlgebra.ι k
local notation "ιU'" => UniversalEnvelopingAlgebra.ι k'

/-- `U(L) → U(L')`. -/
noncomputable def envMap : SemiAlgHom ρ U U' :=
  letI : Algebra k U' := Algebra.compHom U' ρ
  { (UniversalEnvelopingAlgebra.lift k
      ({ toFun := fun x => ιU' (φ.toFun x)
         map_add' := fun x y => by rw [φ.map_add', LieHom.map_add]
         map_smul' := fun r x => by
          rw [φ.map_smul', LieHom.map_smul]; rfl
         map_lie' := fun {x y} => by rw [φ.map_lie', LieHom.map_lie] } : L →ₗ⁅k⁆ U')).toRingHom with
    map_algebraMap' := fun r => AlgHom.commutes _ r }

theorem envMap_ι (x : L) : envMap φ (ιU x) = ιU' (φ.toFun x) := by
  letI : Algebra k U' := Algebra.compHom U' ρ
  exact UniversalEnvelopingAlgebra.lift_ι_apply k _ x

theorem envMap_pow (x : L) (n : ℕ) : envMap φ ((ιU x : U) ^ n) = (ιU' (φ.toFun x)) ^ n := by
  rw [map_pow, envMap_ι]

/-- `U(L)^{⊗2} → U(L')^{⊗2}`. -/
noncomputable def envMap2 : SemiAlgHom ρ (U ⊗[k] U) (U' ⊗[k'] U') := (envMap φ).tensor (envMap φ)

/-- `U(L)^{⊗3} → U(L')^{⊗3}`. -/
noncomputable def envMap3 : SemiAlgHom ρ (T3 k U) (T3 k' U') := (envMap2 φ).tensor (envMap φ)

@[simp] theorem envMap2_tmul (x y : U) :
    envMap2 φ (x ⊗ₜ[k] y) = envMap φ x ⊗ₜ[k'] envMap φ y := SemiAlgHom.tensor_tmul _ _ _ _

@[simp] theorem envMap3_tmul' (p : U ⊗[k] U) (z : U) :
    envMap3 φ (p ⊗ₜ[k] z) = envMap2 φ p ⊗ₜ[k'] envMap φ z := SemiAlgHom.tensor_tmul _ _ _ _

theorem envMap2_add (x y : U ⊗[k] U) : envMap2 φ (x + y) = envMap2 φ x + envMap2 φ y := semi_add _ _ _
theorem envMap2_zero : envMap2 φ 0 = 0 := semi_zero _
theorem envMap3_add (x y : T3 k U) : envMap3 φ (x + y) = envMap3 φ x + envMap3 φ y := semi_add _ _ _
theorem envMap3_sub (x y : T3 k U) : envMap3 φ (x - y) = envMap3 φ x - envMap3 φ y := semi_sub _ _ _
theorem envMap3_zero : envMap3 φ 0 = 0 := semi_zero _

variable [Algebra ℚ k]

/-- Additive maps out of `U(L)` that agree on multiples of powers are equal. -/
theorem envelope_add_ext {M : Type*} [AddCommMonoid M] {F G : U →+ M}
    (h : ∀ (r : k) (x : L) (n : ℕ), F (r • (ιU x : U) ^ n) = G (r • (ιU x : U) ^ n)) (a : U) :
    F a = G a := by
  have key : ∀ r : k, F (r • a) = G (r • a) := by
    have ha := mem_powerSpan a
    induction ha using Submodule.span_induction with
    | mem b hb => obtain ⟨⟨x, n⟩, rfl⟩ := hb; exact fun r => h r x n
    | zero => intro r; rw [smul_zero, map_zero, map_zero]
    | add b c _ _ hb hc => intro r; rw [smul_add, map_add, map_add, hb, hc]
    | smul s b _ hb => intro r; rw [smul_smul, hb]
  simpa using key 1

theorem envMap_comul (a : U) : envMap2 φ (comul k L a) = comul k' L' (envMap φ a) := by
  refine envelope_add_ext
    (F := (envMap2 φ).toRingHom.toAddMonoidHom.comp (comul k L : U →+ U ⊗[k] U))
    (G := (comul k' L' : U' →+ U' ⊗[k'] U').comp ((envMap φ : SemiAlgHom ρ _ _) : U →+ U'))
    (fun r x n => ?_) a
  have h : envMap2 φ (comul k L (ιU x)) = comul k' L' (envMap φ (ιU x)) := by
    rw [comul_ι, map_add, envMap2_tmul, envMap2_tmul, map_one, envMap_ι, comul_ι]
  change envMap2 φ (comul k L (r • (ιU x : U) ^ n)) = comul k' L' (envMap φ (r • (ιU x : U) ^ n))
  rw [map_smul, map_pow, (envMap2 φ).map_smul, (envMap φ).map_smul, map_pow, map_pow, h, map_smul,
    map_pow]

variable [Algebra ℚ k']

theorem envMap_eul (a : U) : envMap φ (eul k L a) = eul k' L' (envMap φ a) := by
  refine envelope_add_ext
    (F := ((envMap φ : SemiAlgHom ρ _ _) : U →+ U').comp (eul k L : U →+ U))
    (G := (eul k' L' : U' →+ U').comp ((envMap φ : SemiAlgHom ρ _ _) : U →+ U')) (fun r x n => ?_) a
  change envMap φ (eul k L (r • (ιU x : U) ^ n)) = eul k' L' (envMap φ (r • (ιU x : U) ^ n))
  rw [map_smul, (envMap φ).map_smul, (envMap φ).map_smul, envMap_pow, map_smul, eul_pow, eul_pow]
  split_ifs with h
  · rw [envMap_ι]
  · rw [map_zero]

theorem envMap3_winv (f : T3 k U) : envMap3 φ (winv k L f) = winv k' L' (envMap3 φ f) := by
  let S : Submodule k (T3 k U) :=
    { carrier := {f | envMap3 φ (winv k L f) = winv k' L' (envMap3 φ f)}
      zero_mem' := by simp only [Set.mem_setOf_eq, LinearMap.map_zero, envMap3_zero]
      add_mem' := fun {f g} hf hg => by
        simp only [Set.mem_setOf_eq] at hf hg ⊢
        rw [LinearMap.map_add, envMap3_add, envMap3_add, LinearMap.map_add, hf, hg]
      smul_mem' := fun r f hf => by
        simp only [Set.mem_setOf_eq] at hf ⊢
        rw [map_smul, (envMap3 φ).map_smul, (envMap3 φ).map_smul, map_smul, hf] }
  refine mem_of_powers S (fun x y z a b c => ?_) f
  change envMap3 φ (winv k L _) = winv k' L' (envMap3 φ _)
  have hq : ∀ q : ℚ, ρ (algebraMap ℚ k q) = algebraMap ℚ k' q := fun q =>
    RingHom.congr_fun (Subsingleton.elim (ρ.comp (algebraMap ℚ k)) (algebraMap ℚ k')) q
  rw [winv_powers, (envMap3 φ).map_smul, envMap3_tmul', envMap2_tmul, envMap_pow, envMap_pow,
    envMap_pow, winv_powers, hq]

/-! ## Cofaces, the homotopy and the twist -/

omit [Algebra ℚ k] [Algebra ℚ k'] in
theorem envMap3_leg23 (X : U ⊗[k] U) : envMap3 φ (leg23 X) = leg23 (envMap2 φ X) := by
  induction X using TensorProduct.induction_on with
  | zero => rw [map_zero leg23, envMap3_zero, envMap2_zero, map_zero leg23]
  | tmul a b => rw [leg23_tmul, envMap3_tmul', envMap2_tmul, semi_one, envMap2_tmul, leg23_tmul]
  | add x y hx hy =>
    rw [map_add leg23, envMap3_add, hx, hy, envMap2_add, map_add leg23]

omit [Algebra ℚ k] [Algebra ℚ k'] in
theorem envMap3_cof3 (X : U ⊗[k] U) : envMap3 φ (cof3 X) = cof3 (envMap2 φ X) := by
  change envMap3 φ (X ⊗ₜ[k] 1) = envMap2 φ X ⊗ₜ[k'] 1
  rw [envMap3_tmul', semi_one]

omit [Algebra ℚ k'] in
theorem envMap3_cof1 (X : U ⊗[k] U) :
    envMap3 φ (cof1 (comul k L) X) = cof1 (comul k' L') (envMap2 φ X) := by
  induction X using TensorProduct.induction_on with
  | zero => rw [map_zero (cof1 (comul k L)), envMap3_zero, envMap2_zero, map_zero (cof1 (comul k' L'))]
  | tmul a b =>
    change envMap3 φ (comul k L a ⊗ₜ[k] b) = cof1 (comul k' L') (envMap2 φ (a ⊗ₜ[k] b))
    rw [envMap3_tmul', envMap_comul, envMap2_tmul]; rfl
  | add x y hx hy =>
    rw [map_add (cof1 (comul k L)), envMap3_add, hx, hy, envMap2_add, map_add (cof1 (comul k' L'))]

omit [Algebra ℚ k'] in
theorem envMap3_cof2 (X : U ⊗[k] U) :
    envMap3 φ (cof2 (comul k L) X) = cof2 (comul k' L') (envMap2 φ X) := by
  induction X using TensorProduct.induction_on with
  | zero => rw [map_zero (cof2 (comul k L)), envMap3_zero, envMap2_zero, map_zero (cof2 (comul k' L'))]
  | tmul a b =>
    have h : ∀ T : U ⊗[k] U, envMap3 φ ((Algebra.TensorProduct.assoc k k U U U).symm (a ⊗ₜ[k] T)) =
        (Algebra.TensorProduct.assoc k' k' U' U' U').symm (envMap φ a ⊗ₜ[k'] envMap2 φ T) := by
      intro T
      induction T using TensorProduct.induction_on with
      | zero => rw [TensorProduct.tmul_zero, map_zero, envMap3_zero, envMap2_zero,
          TensorProduct.tmul_zero, map_zero]
      | tmul u v => rw [Algebra.TensorProduct.assoc_symm_tmul, envMap3_tmul', envMap2_tmul,
          envMap2_tmul, Algebra.TensorProduct.assoc_symm_tmul]
      | add u v hu hv => rw [TensorProduct.tmul_add,
          map_add (Algebra.TensorProduct.assoc k k U U U).symm, envMap3_add, hu, hv, envMap2_add,
          TensorProduct.tmul_add, map_add (Algebra.TensorProduct.assoc k' k' U' U' U').symm]
    change envMap3 φ ((Algebra.TensorProduct.assoc k k U U U).symm (a ⊗ₜ[k] comul k L b)) =
      cof2 (comul k' L') (envMap2 φ (a ⊗ₜ[k] b))
    rw [h, envMap_comul, envMap2_tmul]; rfl
  | add x y hx hy =>
    rw [map_add (cof2 (comul k L)), envMap3_add, hx, hy, envMap2_add, map_add (cof2 (comul k' L'))]

omit [Algebra ℚ k'] in
theorem envMap3_twist (G : (U ⊗[k] U)ˣ) (Φ : (T3 k U)ˣ) :
    (envMap3 φ).units (twist (comul k L) G Φ) =
      twist (comul k' L') ((envMap2 φ).units G) ((envMap3 φ).units Φ) := by
  have h1 : (envMap3 φ).units (um leg23 G) = um leg23 ((envMap2 φ).units G) :=
    Units.ext (envMap3_leg23 φ (G : U ⊗[k] U))
  have h2 : (envMap3 φ).units (um (cof2 (comul k L)) G) =
      um (cof2 (comul k' L')) ((envMap2 φ).units G) := Units.ext (envMap3_cof2 φ (G : U ⊗[k] U))
  have h3 : (envMap3 φ).units (um (cof1 (comul k L)) G) =
      um (cof1 (comul k' L')) ((envMap2 φ).units G) := Units.ext (envMap3_cof1 φ (G : U ⊗[k] U))
  have h4 : (envMap3 φ).units (um cof3 G) = um cof3 ((envMap2 φ).units G) :=
    Units.ext (envMap3_cof3 φ (G : U ⊗[k] U))
  rw [twist, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv, h1, h2, h3, h4, twist]

/-- The units `≡ 1` modulo `c`. -/
def nearOne (c : k) (B : Type*) [Ring B] [Algebra k B] : Subgroup Bˣ where
  carrier := {u | (u : B) - 1 ∈ Lev c 1 B}
  one_mem' := by
    change ((1 : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [Units.val_one, sub_self]; exact Submodule.zero_mem _
  mul_mem' := fun {u v} hu hv => by
    have h : ((u * v : Bˣ) : B) - 1 = ((u : B) - 1) * v + ((v : B) - 1) := by
      rw [Units.val_mul]; noncomm_ring
    change ((u * v : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [h]; exact Submodule.add_mem _ (Lev.mul_right _ hu) hv
  inv_mem' := fun {u} hu => by
    have h : ((u⁻¹ : Bˣ) : B) - 1 = -(((u : B) - 1) * (u⁻¹ : Bˣ)) := by
      rw [sub_mul, Units.mul_inv, one_mul, neg_sub]
    change ((u⁻¹ : Bˣ) : B) - 1 ∈ Lev c 1 B
    rw [h]; exact Submodule.neg_mem _ (Lev.mul_right _ hu)

omit [Algebra ℚ k] in
theorem mem_nearOne {c : k} {B : Type*} [Ring B] [Algebra k B] {u : Bˣ} :
    u ∈ nearOne c B ↔ (u : B) - 1 ∈ Lev c 1 B := Iff.rfl

omit [Algebra ℚ k] in
theorem um_mem_nearOne {c : k} {B C : Type*} [Ring B] [Algebra k B] [Ring C] [Algebra k C]
    (f : B →ₐ[k] C) {u : Bˣ} (h : u ∈ nearOne c B) : um f u ∈ nearOne c C := by
  have := Lev.map f.toLinearMap h
  rw [AlgHom.toLinearMap_apply] at this
  rw [map_sub, map_one] at this
  exact this

section Casimir

variable (t : L ⊗[k] L) (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0)
  (t' : L' ⊗[k'] L') (hs' : TensorProduct.comm k' L' L' t' = t') (ht' : ∀ x : L', ⁅x, t'⁆ = 0)

theorem envMap2_s (f : T3 k U) : envMap2 φ ((envelopeData t hs ht).s f) =
    (envelopeData t' hs' ht').s (envMap3 φ f) := by
  refine tensor3_add_ext
    (F := (envMap2 φ).toRingHom.toAddMonoidHom.comp
      ((envelopeData t hs ht).s : T3 k U →+ U ⊗[k] U))
    (G := ((envelopeData t' hs' ht').s : T3 k' U' →+ U' ⊗[k'] U').comp
      (envMap3 φ).toRingHom.toAddMonoidHom) (fun x y z => ?_) f
  change envMap2 φ ((envelopeData t hs ht).s ((x ⊗ₜ[k] y) ⊗ₜ[k] z)) =
    (envelopeData t' hs' ht').s (envMap3 φ ((x ⊗ₜ[k] y) ⊗ₜ[k] z))
  have he : (envelopeData t hs ht).e = eul k L := rfl
  have he' : (envelopeData t' hs' ht').e = eul k' L' := rfl
  rw [envMap3_tmul', envMap2_tmul, EulerData.s_tmul, EulerData.s_tmul, map_add, envMap2_tmul,
    envMap2_tmul, map_mul, he, he', envMap_eul]

variable {c : k}

omit [Algebra ℚ k] in
theorem twist_mem_nearOne {F : (U ⊗[k] U)ˣ} {Φ : (T3 k U)ˣ} (hF : F ∈ nearOne c (U ⊗[k] U))
    (hΦ : Φ ∈ nearOne c (T3 k U)) : twist (comul k L) F Φ ∈ nearOne c (T3 k U) := by
  have h1 := um_mem_nearOne (k := k) (B := U ⊗[k] U) (C := T3 k U) leg23 hF
  have h2 := um_mem_nearOne (k := k) (B := U ⊗[k] U) (C := T3 k U) (cof2 (comul k L)) hF
  have h3 := um_mem_nearOne (k := k) (B := U ⊗[k] U) (C := T3 k U) (cof1 (comul k L)) hF
  have h4 := um_mem_nearOne (k := k) (B := U ⊗[k] U) (C := T3 k U) cof3 hF
  exact mul_mem (mul_mem (mul_mem (mul_mem h1 h2) hΦ) (inv_mem h3)) (inv_mem h4)

/-- The defining formula of the step twist, for solutions `≡ 1` modulo a nilpotent `c`. -/
theorem stepTwist_val {N : ℕ} (hc : c ^ N = 0) {Φ Φ' : (T3 k U)ˣ} (h1 : Φ ∈ nearOne c (T3 k U))
    (h1' : Φ' ∈ nearOne c (T3 k U)) :
    ((stepTwist (envelopeData t hs ht) Φ Φ' : (U ⊗[k] U)ˣ) : U ⊗[k] U) =
        1 - (envelopeData t hs ht).s (winv k L ((Φ' : T3 k U) - Φ)) ∧
      stepTwist (envelopeData t hs ht) Φ Φ' ∈ nearOne c (U ⊗[k] U) := by
  have hd : (Φ' : T3 k U) - Φ ∈ Lev c 1 (T3 k U) := by
    rw [← sub_sub_sub_cancel_right _ _ (1 : T3 k U)]; exact Submodule.sub_mem _ h1' h1
  have hs1 : (envelopeData t hs ht).s (winv k L ((Φ' : T3 k U) - Φ)) ∈ Lev c 1 (U ⊗[k] U) :=
    Lev.map (envelopeData t hs ht).s (Lev.map (winv k L) hd)
  have hu : (1 - (envelopeData t hs ht).s (winv k L ((Φ' : T3 k U) - Φ))) - 1 ∈
      Lev c 1 (U ⊗[k] U) := by
    rw [sub_sub_cancel_left]; exact Submodule.neg_mem _ hs1
  have e := stepTwist_eq (envelopeData t hs ht) (Φ := Φ) (Φ' := Φ')
    (F := (isUnit_of_sub_one_mem hc hu).unit) (IsUnit.unit_spec _)
  rw [e]
  exact ⟨IsUnit.unit_spec _, hu⟩

/-- The partial twists are `≡ 1` modulo `c`. -/
theorem twistSeq_mem_nearOne {N : ℕ} (hc : c ^ N = 0) {Φ Φ' : (T3 k U)ˣ}
    (h1 : Φ ∈ nearOne c (T3 k U)) (h1' : Φ' ∈ nearOne c (T3 k U)) (n : ℕ) :
    twistSeq (envelopeData t hs ht) Φ Φ' n ∈ nearOne c (U ⊗[k] U) := by
  induction n with
  | zero => exact one_mem _
  | succ n ih => exact mul_mem (stepTwist_val t hs ht hc (twist_mem_nearOne ih h1) h1').2 ih

omit [Algebra ℚ k] [Algebra ℚ k'] in
theorem SemiAlgHom.units_mem_nearOne {B : Type*} {B' : Type*} [Ring B] [Algebra k B] [Ring B']
    [Algebra k' B'] (f : SemiAlgHom ρ B B') {u : Bˣ} (h : u ∈ nearOne c B) :
    f.units u ∈ nearOne (ρ c) B' := by
  have := f.map_Lev h
  rw [semi_sub, semi_one] at this
  exact this

/-- **The constructed twist is natural.** -/
theorem envMap2_twistSeq {N : ℕ} (hc : c ^ N = 0) {Φ Φ' : (T3 k U)ˣ}
    (h1 : Φ ∈ nearOne c (T3 k U)) (h1' : Φ' ∈ nearOne c (T3 k U)) (n : ℕ) :
    (envMap2 φ).units (twistSeq (envelopeData t hs ht) Φ Φ' n) =
      twistSeq (envelopeData t' hs' ht') ((envMap3 φ).units Φ) ((envMap3 φ).units Φ') n := by
  induction n with
  | zero => exact map_one _
  | succ n ih =>
    have hc' : ρ c ^ N = 0 := by rw [← map_pow, hc, map_zero]
    have hT := twist_mem_nearOne (twistSeq_mem_nearOne t hs ht hc h1 h1' n) h1
    have hv := (stepTwist_val t hs ht hc hT h1').1
    have hv' := (stepTwist_val t' hs' ht' hc' ((envMap3 φ).units_mem_nearOne hT)
      ((envMap3 φ).units_mem_nearOne h1')).1
    have hstep : (envMap2 φ).units (stepTwist (envelopeData t hs ht)
          (twist (comul k L) (twistSeq (envelopeData t hs ht) Φ Φ' n) Φ) Φ') =
        stepTwist (envelopeData t' hs' ht') ((envMap3 φ).units
          (twist (comul k L) (twistSeq (envelopeData t hs ht) Φ Φ' n) Φ))
          ((envMap3 φ).units Φ') := by
      refine Units.ext (Eq.trans ?_ hv'.symm)
      change envMap2 φ (stepTwist (envelopeData t hs ht) _ Φ' : (U ⊗[k] U)ˣ) = 1 -
        (envelopeData t' hs' ht').s (winv k' L' (envMap3 φ (Φ' : T3 k U) - envMap3 φ (twist (comul k L)
          (twistSeq (envelopeData t hs ht) Φ Φ' n) Φ : (T3 k U)ˣ)))
      rw [hv, ← envMap3_sub, ← envMap3_winv, ← envMap2_s φ t hs ht t' hs' ht', ← semi_one (envMap2 φ)]
      exact semi_sub _ _ _
    rw [envMap3_twist, ih] at hstep
    rw [twistSeq, twistSeq, map_mul, ih]
    exact congrArg (· * _) hstep

end Casimir

end Envelope

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
