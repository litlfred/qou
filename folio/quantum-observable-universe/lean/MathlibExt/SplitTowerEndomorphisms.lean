import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Module.Submodule.Range
import Mathlib.Algebra.Algebra.NonUnitalSubalgebra
import Mathlib.Algebra.Algebra.Bilinear

/-!
# Endomorphisms of a tower with retractions

`A₀ → A₁ → A₂ → ⋯` is a sequence of modules over a commutative ring, with linear maps `lₙ : Aₙ → Aₙ₊₁` and `rₙ : Aₙ₊₁ → Aₙ` such that
`rₙ lₙ = 1`.

* `limit_every_item`: the direct limit `M` of the `Aₙ` has projections `pₙ : M → Aₙ` which restrict to the `rₙ`. The map
  `φ ↦ iₙ φ pₙ` embeds `End(Aₙ)` in `End(M)` as a ring without unit, compatibly with the transition maps `φ ↦ lₙ φ rₙ`. The union of the
  images is the direct limit of the `End(Aₙ)`. If infinitely many `lₙ` are not onto, it has neither a left nor a right unit.

*Proof.* `M` is realised as the module of the sequences `(xₙ)` with `rₙ xₙ₊₁ = xₙ` for all `n` and `lₙ xₙ = xₙ₊₁` for all large `n`, and
`pₙ`
is the `n`-th component. A left unit `u` satisfies `u iₙ pₙ = iₙ pₙ` for all `n`, so it fixes every `iₙ(Aₙ)` and is the identity. The
identity does not factor through a level. For a right unit `u = iₙ φ pₙ` and `m ≥ n`, `iₘ₊₁ pₘ₊₁ u = iₘ₊₁ pₘ₊₁` gives that `u` is
injective on
`iₘ₊₁(Aₘ₊₁)`, while `u` vanishes on the kernel of `pₙ`. ∎
-/

set_option autoImplicit false

namespace MathlibExt.SplitTower

universe u v

/-- A sequence of modules with split transition maps. -/
structure Tower (R : Type u) [CommRing R] where
  /-- The levels. -/
  A : ℕ → Type v
  /-- They are abelian groups. -/
  [grp : ∀ n, AddCommGroup (A n)]
  /-- They are modules. -/
  [mod : ∀ n, Module R (A n)]
  /-- The transition maps. -/
  l : ∀ n, A n →ₗ[R] A (n + 1)
  /-- Their retractions. -/
  r : ∀ n, A (n + 1) →ₗ[R] A n
  rl : ∀ n x, r n (l n x) = x

attribute [instance] Tower.grp Tower.mod

variable {R : Type u} [CommRing R]

/-- The tower without its first level. -/
def Tower.shift (T : Tower.{u, v} R) : Tower.{u, v} R where
  A n := T.A (n + 1)
  l n := T.l (n + 1)
  r n := T.r (n + 1)
  rl n := T.rl (n + 1)

/-- The map from level `n` to level `k`: a composite of transition maps if `n ≤ k`, and of retractions if `k ≤ n`. -/
def Tower.to (T : Tower.{u, v} R) : ∀ n k : ℕ, T.A n →ₗ[R] T.A k
  | 0, 0 => LinearMap.id
  | n + 1, 0 => T.to n 0 ∘ₗ T.r n
  | 0, k + 1 => T.l k ∘ₗ T.to 0 k
  | n + 1, k + 1 => T.shift.to n k

theorem to_self (n : ℕ) : ∀ (T : Tower.{u, v} R) (x : T.A n), T.to n n x = x := by
  induction n with
  | zero => intro T x; rw [Tower.to]; rfl
  | succ n ih => intro T x; rw [Tower.to]; exact ih T.shift x

/-- Above level `n` the components are given by the transition maps. -/
theorem l_to (n : ℕ) : ∀ (T : Tower.{u, v} R) (k : ℕ), n ≤ k → ∀ x, T.l k (T.to n k x) = T.to n (k + 1) x := by
  induction n with
  | zero => intro T k _ x; rw [Tower.to]; rfl
  | succ n ih =>
    intro T k h x
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
    rw [Tower.to, Tower.to]; exact ih T.shift k (by omega) x

theorem r_to (n : ℕ) : ∀ (T : Tower.{u, v} R) (k : ℕ) (x), T.r k (T.to n (k + 1) x) = T.to n k x := by
  induction n with
  | zero => intro T k x; rw [Tower.to]; exact T.rl k _
  | succ n ih =>
    intro T k x
    rcases k with _ | k
    · rw [Tower.to, Tower.to]
      clear ih
      revert T
      induction n with
      | zero => intro T x; rw [Tower.to, Tower.to]; rfl
      | succ n ih => intro T x; rw [Tower.to, Tower.to, LinearMap.comp_apply, LinearMap.comp_apply]; exact ih T _
    · rw [Tower.to, Tower.to]; exact ih T.shift k x

theorem to_l (n : ℕ) : ∀ (T : Tower.{u, v} R) (k : ℕ) (x), T.to (n + 1) k (T.l n x) = T.to n k x := by
  induction n with
  | zero =>
    intro T k
    induction k with
    | zero => intro x; simp only [Tower.to]; exact T.rl 0 x
    | succ k ih =>
      intro x
      rw [← l_to 0 T k (Nat.zero_le _), ← ih]
      rcases k with _ | k
      · simp only [Tower.to]
        exact (congrArg (T.l 0) (T.rl 0 x)).symm
      · rw [l_to 1 T (k + 1) (by omega)]
  | succ n ih =>
    intro T k x
    rcases k with _ | k
    · rw [Tower.to]; exact congrArg _ (T.rl _ x)
    · rw [Tower.to, Tower.to]; exact ih T.shift k x

/-- The direct limit, as sequences. -/
def Tower.M (T : Tower.{u, v} R) : Submodule R (∀ n, T.A n) where
  carrier := {x | (∀ n, T.r n (x (n + 1)) = x n) ∧ ∃ N, ∀ n, N ≤ n → T.l n (x n) = x (n + 1)}
  add_mem' := by
    rintro x y ⟨h1, N, h2⟩ ⟨k1, K, k2⟩
    exact ⟨fun n => by rw [Pi.add_apply, map_add, h1, k1]; rfl, max N K, fun n hn => by
      rw [Pi.add_apply, map_add, h2 n (by omega), k2 n (by omega)]; rfl⟩
  zero_mem' := ⟨fun n => map_zero _, 0, fun n _ => map_zero _⟩
  smul_mem' := by
    rintro c x ⟨h1, N, h2⟩
    exact ⟨fun n => by rw [Pi.smul_apply, map_smul, h1]; rfl, N, fun n hn => by rw [Pi.smul_apply, map_smul, h2 n hn]; rfl⟩

/-- The map from a level to the limit. -/
def Tower.i (T : Tower.{u, v} R) (n : ℕ) : T.A n →ₗ[R] T.M where
  toFun a := ⟨fun k => T.to n k a, fun k => r_to n T k a, n, fun k h => l_to n T k h a⟩
  map_add' _ _ := Subtype.ext (funext fun _ => map_add _ _ _)
  map_smul' _ _ := Subtype.ext (funext fun _ => map_smul _ _ _)

/-- The projection of the limit to a level. -/
def Tower.p (T : Tower.{u, v} R) (n : ℕ) : T.M →ₗ[R] T.A n := LinearMap.proj n ∘ₗ T.M.subtype

variable (T : Tower.{u, v} R)

theorem p_i (n : ℕ) (a : T.A n) : T.p n (T.i n a) = a := to_self n T a

theorem i_l (n : ℕ) (a : T.A n) : T.i (n + 1) (T.l n a) = T.i n a := Subtype.ext (funext fun k => to_l n T k a)

theorem r_p (n : ℕ) (x : T.M) : T.r n (T.p (n + 1) x) = T.p n x := x.2.1 n

theorem i_mono {m n : ℕ} (h : m ≤ n) : LinearMap.range (T.i m) ≤ LinearMap.range (T.i n) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (by rintro _ ⟨a, rfl⟩; exact ⟨T.l _ a, i_l T _ a⟩)

theorem exists_level (x : T.M) : ∃ n, ∀ m, n ≤ m → T.i m (T.p m x) = x := by
  obtain ⟨h1, N, h2⟩ := x.2
  have up : ∀ m k, N ≤ m → T.to m (m + k) (x.1 m) = x.1 (m + k) := fun m k hm => by
    induction k with
    | zero => exact to_self m T _
    | succ k ih => rw [← add_assoc, ← l_to m T _ (Nat.le_add_right _ _), ih, h2 _ (by omega)]
  have dn : ∀ k m, T.to (k + m) k (x.1 (k + m)) = x.1 k := fun k m => by
    induction m with
    | zero => exact to_self k T _
    | succ m ih =>
      have down : ∀ (n : ℕ) (T : Tower.{u, v} R) (k : ℕ), k ≤ n → ∀ y, T.to (n + 1) k y = T.to n k (T.r n y) := fun n => by
        induction n with
        | zero => intro T k hk y; obtain rfl : k = 0 := by omega
                  simp only [Tower.to]; rfl
        | succ n ih =>
          intro T k hk y
          rcases k with _ | k
          · rw [Tower.to]; rfl
          · rw [Tower.to, Tower.to]; exact ih T.shift k (by omega) y
      rw [← add_assoc, down _ T k (Nat.le_add_right _ _), h1, ih]
  refine ⟨N, fun m hm => Subtype.ext (funext fun k => ?_)⟩
  change T.to m k (x.1 m) = x.1 k
  rcases le_total m k with h | h
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h; exact up m j hm
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h; exact dn k j

/-- `φ ↦ iₙ φ pₙ`. -/
def Tower.E (n : ℕ) : Module.End R (T.A n) →ₗ[R] Module.End R T.M where
  toFun φ := T.i n ∘ₗ φ ∘ₗ T.p n
  map_add' φ ψ := by rw [LinearMap.add_comp, LinearMap.comp_add]
  map_smul' c φ := by rw [LinearMap.smul_comp, LinearMap.comp_smul]; rfl

theorem E_injective (n : ℕ) : Function.Injective (T.E n) := fun φ ψ h => LinearMap.ext fun a => by
  have h1 : T.i n (φ (T.p n (T.i n a))) = T.i n (ψ (T.p n (T.i n a))) := LinearMap.congr_fun h (T.i n a)
  have h2 := congrArg (T.p n) h1
  rwa [p_i, p_i, p_i] at h2

theorem E_mul (n : ℕ) (φ ψ : Module.End R (T.A n)) : T.E n (φ * ψ) = T.E n φ * T.E n ψ := LinearMap.ext fun x => by
  change T.i n (φ (ψ (T.p n x))) = T.i n (φ (T.p n (T.i n (ψ (T.p n x)))))
  rw [p_i]

theorem E_succ (n : ℕ) (φ : Module.End R (T.A n)) : T.E (n + 1) (T.l n ∘ₗ φ ∘ₗ T.r n) = T.E n φ := LinearMap.ext fun x => by
  change T.i (n + 1) (T.l n (φ (T.r n (T.p (n + 1) x)))) = T.i n (φ (T.p n x))
  rw [i_l, r_p]

theorem E_mono {m n : ℕ} (h : m ≤ n) : LinearMap.range (T.E m) ≤ LinearMap.range (T.E n) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (by rintro _ ⟨φ, rfl⟩; exact ⟨_, E_succ T _ φ⟩)

/-- **The direct limit of the endomorphism algebras.** -/
def Tower.limit : NonUnitalSubalgebra R (Module.End R T.M) where
  carrier := {P | ∃ n, P ∈ LinearMap.range (T.E n)}
  add_mem' := by
    rintro P Q ⟨m, hP⟩ ⟨n, hQ⟩
    exact ⟨max m n, add_mem (E_mono T (le_max_left _ _) hP) (E_mono T (le_max_right _ _) hQ)⟩
  zero_mem' := ⟨0, zero_mem _⟩
  mul_mem' := by
    rintro P Q ⟨m, hP⟩ ⟨n, hQ⟩
    obtain ⟨φ, rfl⟩ := E_mono T (le_max_left m n) hP
    obtain ⟨ψ, rfl⟩ := E_mono T (le_max_right m n) hQ
    exact ⟨max m n, φ * ψ, E_mul T _ φ ψ⟩
  smul_mem' := by
    rintro c P ⟨n, hP⟩
    exact ⟨n, Submodule.smul_mem _ c hP⟩

/-- **The endomorphisms of a tower with retractions**, every item. -/
theorem limit_every_item (T : Tower.{u, v} R) :
    -- the transition maps of the endomorphism algebras are injective and multiplicative, and send `1` to the idempotent `l r`
    (∀ n, Function.Injective (fun φ : Module.End R (T.A n) => T.l n ∘ₗ φ ∘ₗ T.r n) ∧
      (∀ φ ψ : Module.End R (T.A n), T.l n ∘ₗ (φ * ψ) ∘ₗ T.r n = (T.l n ∘ₗ φ ∘ₗ T.r n) * (T.l n ∘ₗ ψ ∘ₗ T.r n)) ∧
      (T.l n ∘ₗ (1 : Module.End R (T.A n)) ∘ₗ T.r n = T.l n ∘ₗ T.r n) ∧
      (T.l n ∘ₗ T.r n = LinearMap.id ↔ Function.Surjective (T.l n))) ∧
    -- `M` is the direct limit of the levels: the maps `iₙ` are injective and compatible, and `M` is the union of the images
    (∀ n, Function.Injective (T.i n)) ∧ (∀ n a, T.i (n + 1) (T.l n a) = T.i n a) ∧ (∀ x, ∃ n a, T.i n a = x) ∧
    -- the projections
    (∀ n a, T.p n (T.i n a) = a) ∧ (∀ n x, T.r n (T.p (n + 1) x) = T.p n x) ∧
    -- `End(Aₙ)` acts on `M` by `iₙ φ pₙ`, faithfully, multiplicatively and compatibly with the transition maps
    (∀ n φ x, T.E n φ x = T.i n (φ (T.p n x))) ∧ (∀ n, Function.Injective (T.E n)) ∧
    (∀ n φ ψ, T.E n (φ * ψ) = T.E n φ * T.E n ψ) ∧ (∀ n φ, T.E (n + 1) (T.l n ∘ₗ φ ∘ₗ T.r n) = T.E n φ) ∧
    -- the limit is the union of the images, and has the universal property of the direct limit
    (∀ P, P ∈ T.limit ↔ ∃ n φ, T.E n φ = P) ∧
    (∀ (X : Type (max u v)) [AddCommGroup X] [Module R X] (f : ∀ n, Module.End R (T.A n) →ₗ[R] X),
      (∀ n φ, f (n + 1) (T.l n ∘ₗ φ ∘ₗ T.r n) = f n φ) →
      ∃! F : T.limit →ₗ[R] X, ∀ n φ, F ⟨T.E n φ, n, φ, rfl⟩ = f n φ) ∧
    -- if infinitely many transition maps are not onto, the identity is not in the limit, and there is no unit on either side
    ((∀ n, ∃ m, n ≤ m ∧ ¬Function.Surjective (T.l m)) → (1 : Module.End R T.M) ∉ T.limit ∧
      (¬∃ u ∈ T.limit, ∀ P ∈ T.limit, u * P = P) ∧ ¬∃ u ∈ T.limit, ∀ P ∈ T.limit, P * u = P) := by
  have hi : ∀ n, Function.Injective (T.i n) := fun n => Function.LeftInverse.injective (p_i T n)
  refine ⟨fun n => ⟨fun φ ψ h => LinearMap.ext fun a => ?_, fun φ ψ => LinearMap.ext fun x => ?_, rfl, fun h y => ⟨T.r n y, ?_⟩,
    fun h => LinearMap.ext fun y => ?_⟩, hi, i_l T, fun x => ?_, p_i T, r_p T, fun _ _ _ => rfl, E_injective T, E_mul T, E_succ T,
    fun P => Iff.rfl, fun X _ _ f hf => ?_, fun hs => ?_⟩
  · have h1 : T.l n (φ (T.r n (T.l n a))) = T.l n (ψ (T.r n (T.l n a))) := LinearMap.congr_fun h (T.l n a)
    have h2 := congrArg (T.r n) h1
    rwa [T.rl, T.rl, T.rl] at h2
  · change T.l n (φ (ψ (T.r n x))) = T.l n (φ (T.r n (T.l n (ψ (T.r n x)))))
    rw [T.rl]
  · exact LinearMap.congr_fun h y
  · obtain ⟨a, rfl⟩ := h y
    exact congrArg (T.l n) (T.rl n a)
  · obtain ⟨n, h⟩ := exists_level T x
    exact ⟨n, _, h n le_rfl⟩
  · -- the universal property
    have hup : ∀ m k, ∀ φ : Module.End R (T.A m), ∃ ψ : Module.End R (T.A (m + k)), T.E (m + k) ψ = T.E m φ ∧ f (m + k) ψ = f m φ := by
      intro m k φ
      induction k with
      | zero => exact ⟨φ, rfl, rfl⟩
      | succ k ih =>
        obtain ⟨ψ, h1, h2⟩ := ih
        exact ⟨T.l _ ∘ₗ ψ ∘ₗ T.r _, (E_succ T _ ψ).trans h1, (hf _ ψ).trans h2⟩
    have wd : ∀ m n (φ : Module.End R (T.A m)) (ψ : Module.End R (T.A n)), T.E m φ = T.E n ψ → f m φ = f n ψ := fun m n φ ψ h => by
      obtain ⟨φ', h1, h2⟩ := hup m n φ
      obtain ⟨ψ', h3, h4⟩ := hup n m ψ
      rw [← h2, ← h4]
      have key : ∀ a b (e : a = b) (α : Module.End R (T.A a)) (β : Module.End R (T.A b)), T.E a α = T.E b β → f a α = f b β := by
        rintro a _ rfl α β h; rw [E_injective T a h]
      exact key _ _ (Nat.add_comm m n) φ' ψ' (by rw [h1, h3, h])
    choose N Φ hΦ using fun P : T.limit => P.2
    have val : ∀ (P : T.limit) n φ, T.E n φ = P.1 → f (N P) (Φ P) = f n φ := fun P n φ h => wd _ _ _ _ ((hΦ P).trans h.symm)
    refine ⟨{ toFun := fun P => f (N P) (Φ P), map_add' := fun P Q => ?_, map_smul' := fun c P => ?_ }, fun n φ => val _ n φ rfl,
      fun F hF => LinearMap.ext fun P => ?_⟩
    · obtain ⟨φ', h1, h2⟩ := hup (N P) (N Q) (Φ P)
      obtain ⟨ψ', h3, h4⟩ := hup (N Q) (N P) (Φ Q)
      have cast : ∃ ψ'' : Module.End R (T.A (N P + N Q)), T.E _ ψ'' = T.E _ ψ' ∧ f _ ψ'' = f _ ψ' := by
        have key : ∀ a b (_ : a = b) (β : Module.End R (T.A b)), ∃ γ : Module.End R (T.A a), T.E a γ = T.E b β ∧ f a γ = f b β := by
          rintro a _ rfl β; exact ⟨β, rfl, rfl⟩
        exact key _ _ (Nat.add_comm _ _) ψ'
      obtain ⟨ψ'', h5, h6⟩ := cast
      rw [val (P + Q) _ (φ' + ψ'') (by rw [map_add, h1, h5, h3, hΦ, hΦ]; rfl), map_add, h2, h6, h4]
    · rw [val (c • P) _ (c • Φ P) (by rw [map_smul, hΦ]; rfl), map_smul]; rfl
    · have h : (⟨T.E (N P) (Φ P), N P, Φ P, rfl⟩ : T.limit) = P := Subtype.ext (hΦ P)
      have := hF (N P) (Φ P)
      rw [h] at this
      exact this
  · have hE1 : ∀ n, T.E n 1 ∈ T.limit := fun n => ⟨n, 1, rfl⟩
    have h1 : (1 : Module.End R T.M) ∉ T.limit := by
      rintro ⟨n, φ, hφ⟩
      obtain ⟨m, hm, hns⟩ := hs n
      refine hns fun y => ?_
      obtain ⟨a, ha⟩ := i_mono T hm ⟨φ (T.p n (T.i (m + 1) y)), LinearMap.congr_fun hφ (T.i (m + 1) y)⟩
      exact ⟨a, hi (m + 1) ((i_l T m a).trans ha)⟩
    refine ⟨h1, ?_, ?_⟩
    · rintro ⟨u, hu, h⟩
      have : u = 1 := LinearMap.ext fun x => by
        obtain ⟨n, hn⟩ := exists_level T x
        have := LinearMap.congr_fun (h _ (hE1 n)) x
        have e : T.E n 1 x = x := hn n le_rfl
        rw [Module.End.mul_apply, e] at this
        exact this
      exact h1 (this ▸ hu)
    · rintro ⟨u, hu, h⟩
      have : u = 1 := LinearMap.ext fun x => by
        obtain ⟨n, hn⟩ := exists_level T x
        obtain ⟨k, hk⟩ := exists_level T (u x)
        have := LinearMap.congr_fun (h _ (hE1 (max n k))) x
        have e : T.E (max n k) 1 (u x) = u x := hk _ (le_max_right _ _)
        have e' : T.E (max n k) 1 x = x := hn _ (le_max_left _ _)
        rw [Module.End.mul_apply, e, e'] at this
        exact this
      exact h1 (this ▸ hu)

end MathlibExt.SplitTower
