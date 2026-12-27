import MathlibExt.DGBimodule.FamilySum
import MathlibExt.DGBimodule.FlatOne
import MathlibExt.DGBimodule.Tensor

/-!
# The family attached to a map into a tensor product

`X` has commuting actions of `S` and `T'`, and `Y` of `S'` and `T`. The complexes `X₁` and `Y₁` are `X` and `Y` with the
degree one elements set equal to `1`. A map `ψ : P → X ⊗ Y` over `S` and `T`, of internal degree `2 n`, gives a family of maps
`P → X₁ ⊗ Y₁`: normalise the degree with the actions of `T'` on `X` and of `S'` on `Y`, and take the part that has degree
`k + n` in `Y`. The definition allows a weight `χ` on the degree in `Y`, so that partial sums of the family have the same
form.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u

section Weight

variable {R S T : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] {𝒮 : ℤ → Submodule R S}
  {𝒯 : ℤ → Submodule R T}

/-- Multiplication by `χ (i - g)` on internal degree `i`. -/
def wt (Y : BiCpx 𝒮 𝒯) (χ : ℤ → R) (g : ℤ) : Y.X →ₗ[R] Y.X := diag Y.internal fun i => χ (i.2 - g)

variable {Y : BiCpx 𝒮 𝒯} (χ : ℤ → R)

theorem wt_apply {g : ℤ} {i : ℤ × ℤ} {y : Y.X} (hy : y ∈ Y.gr i) : wt Y χ g y = (χ (i.2 - g) : R) • y := diag_apply _ _ hy

theorem wt_right {q : ℤ} {v : T} (hv : v ∈ 𝒯 q) (g : ℤ) (y : Y.X) : wt Y χ g (v • y) = v • wt Y χ (g - q) y :=
  LinearMap.congr_fun (hom_ext Y.internal (f := wt Y χ g ∘ₗ Algebra.lsmul R R Y.X v)
    (g := Algebra.lsmul R R Y.X v ∘ₗ wt Y χ (g - q)) fun i y hy => by
      change wt Y χ g (v • y) = v • wt Y χ (g - q) y
      have h1 : wt Y χ g (v • y) = χ (q + i.2 - g) • v • y := wt_apply χ (Y.right_mem hv hy)
      rw [h1, wt_apply χ hy, smul_comm v, show q + i.2 - g = i.2 - (g - q) by ring]) y

theorem wt_left {q : ℤ} {v : S} (hv : v ∈ 𝒮 q) (g : ℤ) (y : Y.X) : wt Y χ g (v • y) = v • wt Y χ (g - q) y :=
  wt_right (Y := Y.swap) χ hv g y

theorem wt_d (g : ℤ) (y : Y.X) : wt Y χ g (Y.d y) = Y.d (wt Y χ g y) :=
  LinearMap.congr_fun (hom_ext Y.internal (f := wt Y χ g ∘ₗ Y.d) (g := Y.d ∘ₗ wt Y χ g) fun i y hy => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, wt_apply χ (i := (i.1 + 1, i.2)) (Y.d_mem hy), wt_apply χ hy, map_smul]) y

theorem wt_mem {g : ℤ} {i : ℤ × ℤ} {y : Y.X} (hy : y ∈ Y.gr i) : wt Y χ g y ∈ Y.gr i := by
  rw [wt_apply χ hy]; exact Submodule.smul_mem _ _ hy

theorem wt_low (hχ : ∀ j > 0, χ j = 0) (y : Y.X) : ∃ K : ℤ, ∀ g < K, wt Y χ g y = 0 := by
  refine induction Y.internal (p := fun y => ∃ K : ℤ, ∀ g < K, wt Y χ g y = 0) ⟨0, fun _ _ => map_zero _⟩ ?_
    (fun i y hy => ⟨i.2, fun g hg => by rw [wt_apply χ hy, hχ _ (by omega), zero_smul]⟩) y
  rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
  exact ⟨min K K', fun k hk => by
    rw [map_add, hK k (lt_of_lt_of_le hk (min_le_left _ _)), hK' k (lt_of_lt_of_le hk (min_le_right _ _)), add_zero]⟩

theorem wt_high (hχ : ∀ j < 0, χ j = 0) (y : Y.X) : ∃ K : ℤ, ∀ g > K, wt Y χ g y = 0 := by
  refine induction Y.internal (p := fun y => ∃ K : ℤ, ∀ g > K, wt Y χ g y = 0) ⟨0, fun _ _ => map_zero _⟩ ?_
    (fun i y hy => ⟨i.2, fun g hg => by rw [wt_apply χ hy, hχ _ (by omega), zero_smul]⟩) y
  rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
  exact ⟨max K K', fun k hk => by
    rw [map_add, hK k (lt_of_le_of_lt (le_max_left _ _) hk), hK' k (lt_of_le_of_lt (le_max_right _ _) hk), add_zero]⟩

theorem wt_sub (χ χ' : ℤ → R) (g : ℤ) : wt Y χ g - wt Y χ' g = wt Y (χ - χ') g :=
  hom_ext Y.internal fun i y hy => by
    rw [LinearMap.sub_apply, wt_apply _ hy, wt_apply _ hy, wt_apply _ hy, ← sub_smul]; rfl

theorem wt_shift (χ : ℤ → R) (g : ℤ) : wt Y χ (g - 1) = wt Y (fun j => χ (j + 1)) g :=
  hom_ext Y.internal fun i y hy => by
    rw [wt_apply _ hy, wt_apply _ hy, show i.2 - (g - 1) = i.2 - g + 1 by ring]

theorem wt_one (g : ℤ) : wt Y (fun _ => (1 : R)) g = LinearMap.id :=
  hom_ext Y.internal fun i y hy => by rw [wt_apply _ hy, one_smul]; rfl

end Weight

section Normal

variable {R S T A B : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A}
  {ℬ : Unit → Submodule R B} {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B}

variable (πS πT s t) in
/-- The properties of the maps `κ n : x ↦ s^(-(g - n)) t^(-n) x`, for `x` of degree `g`, from `X` to `X` at `s = 1`, `t = 1`. -/
structure IsNormal (X : BiCpx 𝒮 𝒯) (X₁ : BiCpx 𝒜 ℬ) (κ : ℤ → X.X →ₗ[R] X₁.X) : Prop where
  left : ∀ n (u : S) x, κ n (u • x) = πS u • κ n x
  right : ∀ n (q : ℕ), ∀ v ∈ 𝒯 q, ∀ x, κ n (v • x) = πT v • κ (n - q) x
  d : ∀ n x, κ n (X.d x) = X₁.d (κ n x)
  mem : ∀ n p g, ∀ x ∈ X.gr (p, g), κ n x ∈ X₁.gr (p, ())
  zero : ∀ n g, ∀ x ∈ X.intGr g, κ n x = 0 → ∃ k : ℕ, (Dehom.st X s t ^ k) x = 0
  surj : ∀ p, ∀ y ∈ X₁.gr (p, ()), ∃ N₀ : ℤ, ∀ n g, N₀ ≤ n → N₀ ≤ g - n → ∃ x ∈ X.gr (p, g), κ n x = y
  one : πS s = 1
  one' : πT t = 1

theorem IsPointOne.map_one {hS : IsPointOne 𝒮 s πS} : πS s = 1 := by
  have := (hS.ker (s - 1)).2 ⟨1, by rw [mul_one]⟩
  rwa [map_sub, _root_.map_one, sub_eq_zero] at this

theorem IsDehom.isNormal {hS : IsPointOne 𝒮 s πS} {hT : IsPointOne 𝒯 t πT} {X : BiCpx 𝒮 𝒯} {X₁ : BiCpx 𝒜 ℬ}
    {δ : X.X →ₗ[R] X₁.X} (h : IsDehom hS hT X X₁ δ) : IsNormal s t πS πT X X₁ fun n => IsDehom.kap s t δ (2 * n) where
  left n u x := h.kap_left _ u x
  right n q v hv x := by rw [h.kap_right _ hv, mul_sub]
  d n x := h.kap_d _ x
  mem n p g x hx := h.kap_mem hx
  zero n g x hx h0 := h.kap_zero_int hx h0
  surj p y hy := by
    obtain ⟨N₀, hN⟩ := h.kap_surj hy
    refine ⟨N₀, fun n g h1 h2 => ?_⟩
    have := hN n (g - 2 * n) h1 (by omega)
    rwa [sub_add_cancel] at this
  one := hS.map_one
  one' := hT.map_one

variable {X : BiCpx 𝒮 𝒯} {X₁ : BiCpx 𝒜 ℬ} {κ : ℤ → X.X →ₗ[R] X₁.X}

theorem IsNormal.sgn (h : IsNormal s t πS πT X X₁ κ) (n : ℤ) (x : X.X) : κ n (X.sgn x) = X₁.sgn (κ n x) :=
  LinearMap.congr_fun (hom_ext X.internal (f := κ n ∘ₗ X.sgn) (g := X₁.sgn ∘ₗ κ n) fun i x hx => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, X.sgn_apply hx, map_smul, X₁.sgn_apply (h.mem n i.1 i.2 x hx)]) x

end Normal

section Fam

variable {R S T A B S' T' A' B' : Type u} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [Ring A] [Algebra R A]
  [Ring B] [Algebra R B] [Ring S'] [Algebra R S'] [Ring T'] [Algebra R T'] [Ring A'] [Algebra R A'] [Ring B'] [Algebra R B']
  {𝒮 : ℤ → Submodule R S} {𝒯 : ℤ → Submodule R T} {𝒜 : Unit → Submodule R A} {ℬ : Unit → Submodule R B}
  {𝒮' : ℤ → Submodule R S'} {𝒯' : ℤ → Submodule R T'} {𝒜' : Unit → Submodule R A'} {ℬ' : Unit → Submodule R B'}
  {s : S} {t : T} {πS : S →ₐ[R] A} {πT : T →ₐ[R] B} {s' : S'} {t' : T'} {πS' : S' →ₐ[R] A'} {πT' : T' →ₐ[R] B'}
  {X : BiCpx 𝒮 𝒯'} {Y : BiCpx 𝒮' 𝒯} {X₁ : BiCpx 𝒜 ℬ'} {Y₁ : BiCpx 𝒜' ℬ} {κ : ℤ → X.X →ₗ[R] X₁.X} {κ' : ℤ → Y.X →ₗ[R] Y₁.X}
  {P : BiCpx 𝒮 𝒯}

variable (κ κ') in
/-- The map `X ⊗ Y → X₁ ⊗ Y₁` that normalises an element of degree `2 n`, with a weight on the degree in `Y`. -/
def normT (χ : ℤ → R) (n g : ℤ) : TenX X Y →ₗ[R] TenX X₁ Y₁ :=
  TensorProduct.map (κ n) (κ' n ∘ₗ wt Y χ g)

theorem normT_tn (χ : ℤ → R) (n g : ℤ) (x : X.X) (y : Y.X) :
    normT κ κ' χ n g (tn x y) = tn (κ n x) (κ' n (wt Y χ g y)) := rfl

variable (κ κ') in
/-- The family attached to `ψ`. -/
def famT (χ : ℤ → R) (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) : ℤ → P.X →ₗ[R] TenX X₁ Y₁ := fun k => normT κ κ' χ n (k + n) ∘ₗ ψ

theorem famT_apply (χ : ℤ → R) (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) (k : ℤ) (x : P.X) :
    famT κ κ' χ n ψ k x = normT κ κ' χ n (k + n) (ψ x) := rfl

theorem famT_add (χ : ℤ → R) (n : ℤ) (ψ ψ' : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ n (ψ + ψ') = famT κ κ' χ n ψ + famT κ κ' χ n ψ' := by
  funext k; exact LinearMap.comp_add _ _ _
theorem famT_smul (χ : ℤ → R) (n : ℤ) (r : R) (ψ : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ n (r • ψ) = r • famT κ κ' χ n ψ := by
  funext k; exact LinearMap.comp_smul _ _ _
theorem famT_sub (χ : ℤ → R) (n : ℤ) (ψ ψ' : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ n (ψ - ψ') = famT κ κ' χ n ψ - famT κ κ' χ n ψ' := by
  funext k; exact LinearMap.comp_sub _ _ _

/-- The differential of a map of degree `m` from `P` to `X ⊗ Y`. -/
def mapD (m : ℤ) (ψ : P.X →ₗ[R] TenX X Y) : P.X →ₗ[R] TenX X Y := tenD X Y ∘ₗ ψ - (eps m : R) • ψ ∘ₗ P.d

variable (hκ : IsNormal s t' πS πT' X X₁ κ) (hκ' : IsNormal t s' πT πS' Y.swap Y₁.swap κ')

include hκ hκ' in
theorem normT_tenD (χ : ℤ → R) (n g : ℤ) (z : TenX X Y) :
    normT κ κ' χ n g (tenD X Y z) = tenD X₁ Y₁ (normT κ κ' χ n g z) :=
  LinearMap.congr_fun (ten_ext (f := normT κ κ' χ n g ∘ₗ tenD X Y) (g := tenD X₁ Y₁ ∘ₗ normT κ κ' χ n g) fun x y => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, tenD_tn, map_add, normT_tn, normT_tn, normT_tn, tenD_tn, hκ.d, hκ.sgn,
      wt_d]
    exact congrArg (fun z => _ + tn (X₁.sgn (κ n x)) z) (hκ'.d n _)) z

include hκ hκ' in
theorem famT_mapD (hS₁ : IsInternal 𝒜) (χ : ℤ → R) (n m : ℤ) (ψ : P.X →ₗ[R] TenX X Y) :
    famT κ κ' χ n (mapD m ψ) = famD (M := ten X₁ Y₁ hS₁) m (famT κ κ' χ n ψ) := by
  funext k; refine LinearMap.ext fun x => ?_
  change normT κ κ' χ n (k + n) (tenD X Y (ψ x) - (eps m : R) • ψ (P.d x)) = tenD X₁ Y₁ _ - (eps m : R) • _
  rw [map_sub, map_smul, normT_tenD hκ hκ']; rfl

include hκ in
theorem normT_left (χ : ℤ → R) (n g : ℤ) (u : S) (z : TenX X Y) :
    normT κ κ' χ n g (u • z) = πS u • normT κ κ' χ n g z :=
  LinearMap.congr_fun (ten_ext (f := normT κ κ' χ n g ∘ₗ Algebra.lsmul R R (TenX X Y) u)
    (g := Algebra.lsmul R R (TenX X₁ Y₁) (πS u) ∘ₗ normT κ κ' χ n g) fun x y => by
      change normT κ κ' χ n g (u • tn x y) = πS u • normT κ κ' χ n g (tn x y)
      rw [left_tn, normT_tn, normT_tn, hκ.left, left_tn]) z

include hκ' in
theorem normT_right (χ : ℤ → R) (n g q : ℤ) {v : T} (hv : v ∈ 𝒯 q) (z : TenX X Y) :
    normT κ κ' χ n g (v • z) = πT v • normT κ κ' χ n (g - q) z :=
  LinearMap.congr_fun (ten_ext (f := normT κ κ' χ n g ∘ₗ Algebra.lsmul R R (TenX X Y) v)
    (g := Algebra.lsmul R R (TenX X₁ Y₁) (πT v) ∘ₗ normT κ κ' χ n (g - q)) fun x y => by
      change normT κ κ' χ n g (v • tn x y) = πT v • normT κ κ' χ n (g - q) (tn x y)
      rw [right_tn, normT_tn, normT_tn, wt_right χ hv, right_tn]
      exact congrArg (tn (κ n x)) (hκ'.left n v _)) z

include hκ hκ' in
theorem famT_isFam (hS₁ : IsInternal 𝒜) (h𝒮 : IsInternal 𝒮) (χ : ℤ → R) (n : ℤ) {ψ : P.X →ₗ[R] TenX X Y}
    (hψ : Bilin (X := P) (Y := ten X Y h𝒮) ψ) : IsFam (M := ten X₁ Y₁ hS₁) πS πT (famT κ κ' χ n ψ) where
  left k u x := by
    exact (congrArg (normT κ κ' χ n (k + n)) (hψ.left u x)).trans (normT_left hκ χ n _ u _)
  right k q v hv x := by
    have h := (congrArg (normT κ κ' χ n (k + n)) (hψ.right v x)).trans (normT_right hκ' χ n _ q hv _)
    rw [show k + n - q = k - q + n by ring] at h; exact h

include hκ hκ' in
theorem normT_mem (χ : ℤ → R) (n g : ℤ) {p i : ℤ} {z : TenX X Y} (hz : z ∈ tenGr X Y (p, i)) :
    normT κ κ' χ n g z ∈ tenGr X₁ Y₁ (p, ()) :=
  tenGr_induction (f := normT κ κ' χ n g) (fun a b hab x hx _ hy =>
    tn_mem (i := (a.1, ())) (j := (b.1, ())) (k := (p, ())) (Prod.ext (show a.1 + b.1 = p from (Prod.ext_iff.1 hab).1) rfl) (hκ.mem n a.1 a.2 x hx)
      (hκ'.mem n b.1 b.2 _ (wt_mem χ hy))) hz

include hκ hκ' in
theorem famT_deg (hS₁ : IsInternal 𝒜) (h𝒮 : IsInternal 𝒮) (χ : ℤ → R) (n : ℤ) {ψ : P.X →ₗ[R] TenX X Y} {m g : ℤ}
    (hψ : Bideg (X := P) (Y := ten X Y h𝒮) ψ m g) : FamDeg (M := ten X₁ Y₁ hS₁) (famT κ κ' χ n ψ) m :=
  fun _ p i x hx => normT_mem hκ hκ' χ n _ (hψ p i x hx)

theorem famT_low (hS₁ : IsInternal 𝒜) {χ : ℤ → R} (hχ : ∀ j > 0, χ j = 0) (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) :
    FamLow (M := ten X₁ Y₁ hS₁) (famT κ κ' χ n ψ) := fun x => by
  suffices h : ∀ z : TenX X Y, ∃ K : ℤ, ∀ g < K, normT κ κ' χ n g z = 0 by
    obtain ⟨K, hK⟩ := h (ψ x); exact ⟨K - n, fun k hk => hK _ (by omega)⟩
  intro z
  refine ten_induction (p := fun z => ∃ K : ℤ, ∀ g < K, normT κ κ' χ n g z = 0) ⟨0, fun g _ => map_zero _⟩ (fun x y => ?_) ?_ z
  · obtain ⟨K, hK⟩ := wt_low χ hχ y
    exact ⟨K, fun g hg => by rw [normT_tn, hK g hg, map_zero, tn_zero]⟩
  · rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
    exact ⟨min K K', fun k hk => by
      rw [map_add, hK k (lt_of_lt_of_le hk (min_le_left _ _)), hK' k (lt_of_lt_of_le hk (min_le_right _ _)), add_zero]⟩

theorem famT_high (hS₁ : IsInternal 𝒜) {χ : ℤ → R} (hχ : ∀ j < 0, χ j = 0) (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) :
    FamHigh (M := ten X₁ Y₁ hS₁) (famT κ κ' χ n ψ) := fun x => by
  suffices h : ∀ z : TenX X Y, ∃ K : ℤ, ∀ g > K, normT κ κ' χ n g z = 0 by
    obtain ⟨K, hK⟩ := h (ψ x); exact ⟨K - n, fun k hk => hK _ (by omega)⟩
  intro z
  refine ten_induction (p := fun z => ∃ K : ℤ, ∀ g > K, normT κ κ' χ n g z = 0) ⟨0, fun g _ => map_zero _⟩ (fun x y => ?_) ?_ z
  · obtain ⟨K, hK⟩ := wt_high χ hχ y
    exact ⟨K, fun g hg => by rw [normT_tn, hK g hg, map_zero, tn_zero]⟩
  · rintro x y ⟨K, hK⟩ ⟨K', hK'⟩
    exact ⟨max K K', fun k hk => by
      rw [map_add, hK k (lt_of_le_of_lt (le_max_left _ _) hk), hK' k (lt_of_le_of_lt (le_max_right _ _) hk), add_zero]⟩

theorem normT_sub (χ χ' : ℤ → R) (n g : ℤ) : normT (X := X) (X₁ := X₁) κ κ' χ n g - normT κ κ' χ' n g = normT κ κ' (χ - χ') n g :=
  ten_ext fun x y => by
    rw [LinearMap.sub_apply, normT_tn, normT_tn, normT_tn, ← wt_sub, LinearMap.sub_apply, map_sub]
    exact (TensorProduct.tmul_sub _ _ _).symm

/-- The weights of the partial sums. -/
theorem famDiff_famT (hS₁ : IsInternal 𝒜) (χ : ℤ → R) (n : ℤ) (ψ : P.X →ₗ[R] TenX X Y) :
    famDiff (M := ten X₁ Y₁ hS₁) (famT κ κ' χ n ψ) = famT κ κ' (fun j => χ j - χ (j + 1)) n ψ := by
  funext k
  change normT κ κ' χ n (k + n) ∘ₗ ψ - normT κ κ' χ n (k - 1 + n) ∘ₗ ψ = normT κ κ' _ n (k + n) ∘ₗ ψ
  have : normT (X := X) (X₁ := X₁) κ κ' χ n (k - 1 + n) = normT κ κ' (fun j => χ (j + 1)) n (k + n) := by
    rw [show k - 1 + n = k + n - 1 by ring]
    exact ten_ext fun x y => by rw [normT_tn, normT_tn, wt_shift]
  rw [this, ← LinearMap.sub_comp, normT_sub]; rfl

end Fam

end MathlibExt.DGBimodule
