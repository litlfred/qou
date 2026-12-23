import MathlibExt.QuantumSL2.FusionRule
import MathlibExt.QuantumSL2.KauffmanCrossing
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.RingTheory.Localization.Away.Basic

/-!
# The endomorphisms of two strands for a crossing in the span of the identity and the cup-cap

Let `F` be a monoidal functor from a braided category to the modules over a commutative ring `R`, let `F X` have a basis with
two elements, and let `X` have a coform and a form that satisfy one snake identity, with loop value `δ`. Let the image of the
braiding of `X` be `a + s (cup-cap)`. If `δ (δ² - 4)` is not a zero divisor, the image of every endomorphism of `X ⊗ X` is a
combination of the identity and the cup-cap, in exactly one way (`existsUnique_fibreEnd_eq`).

The proof has two steps. Where `a² - s²`, `a² + s²` and one of two elements `x`, `y` are units, the module has a basis in which
the crossing is `s • braiding a²` (`exists_basis_kauffman`), and `slides_iff_exists` applies. The square of `x + y` is a unit
multiple of `δ² - 4`, so the general case follows by localisation (`exists_eq_kauffman_of_slidesFor`).
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory

namespace MathlibExt.QuantumSL2

universe v₁ u₁ u

section Modules

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- `Φ` slides past a third strand for the crossing with matrix `C`. -/
def SlidesFor {R : Type*} [CommRing R] (C Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R) : Prop :=
  ∀ x y z i j k, ∑ m, ∑ n, (∑ s, C (x, y) (m, s) * C (s, z) (n, k)) * Φ (m, n) (i, j) =
    ∑ m, ∑ n, Φ (y, z) (m, n) * ∑ s, C (x, m) (i, s) * C (s, n) (j, k)

/-- In a basis, sliding past a third strand is a condition on the matrices. -/
theorem natural_iff_slidesFor {c g : Y ⊗ Y ⟶ Y ⊗ Y} :
    g ▷ Y ≫ passThird Y c = passThird Y c ≫ Y ◁ g ↔ SlidesFor (pairCoeff b c) (pairCoeff b g) := by
  obtain ⟨P, hP⟩ : ∃ P : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), P = (passThird Y c).hom := ⟨_, rfl⟩
  obtain ⟨G, hG⟩ : ∃ G : Y ⊗[R] (Y ⊗[R] Y) →ₗ[R] Y ⊗[R] (Y ⊗[R] Y), G = (Y ◁ g).hom := ⟨_, rfl⟩
  obtain ⟨H, hH⟩ : ∃ H : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] (Y ⊗[R] Y) ⊗[R] Y, H = (g ▷ Y).hom := ⟨_, rfl⟩
  have p1 : ∀ i j k, P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) = ∑ x, ∑ y, ∑ z,
      (∑ m, pairCoeff b c (x, y) (i, m) * pairCoeff b c (m, z) (j, k)) • (b x ⊗ₜ[R] (b y ⊗ₜ[R] b z)) := fun i j k => by
    rw [hP]; exact passThird_tmul b c i j k
  have g1 : ∀ x i j, G (b x ⊗ₜ[R] (b i ⊗ₜ[R] b j)) =
      ∑ k, ∑ l, pairCoeff b g (k, l) (i, j) • (b x ⊗ₜ[R] (b k ⊗ₜ[R] b l)) := fun x i j => by
    rw [hG]; exact tmul_hom_tmul b g x i j
  have h1 : ∀ i j k, H ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k) =
      ∑ m, ∑ n, pairCoeff b g (m, n) (i, j) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k) := fun i j k => by
    rw [hH]; exact hom_tmul_tmul b g i j k
  have e1 : g ▷ Y ≫ passThird Y c = passThird Y c ≫ Y ◁ g ↔ P ∘ₗ H = G ∘ₗ P := by
    rw [hP, hG, hH]
    exact ⟨fun h => congrArg ModuleCat.Hom.hom h, fun h => ModuleCat.hom_ext h⟩
  have key : ∀ i j k x y z, ((b.tensorProduct (b.tensorProduct b)).repr (P (H ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))) (x, (y, z)) =
      ∑ m, ∑ n, (∑ s, pairCoeff b c (x, y) (m, s) * pairCoeff b c (s, z) (n, k)) * pairCoeff b g (m, n) (i, j)) ∧
      ((b.tensorProduct (b.tensorProduct b)).repr (G (P ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))) (x, (y, z)) =
      ∑ m, ∑ n, pairCoeff b g (y, z) (m, n) * ∑ s, pairCoeff b c (x, m) (i, s) * pairCoeff b c (s, n) (j, k)) := by
    intro i j k x y z
    rw [h1, p1]
    simp only [map_sum, map_smul, p1, g1, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
      Module.Basis.tensorProduct_repr_tmul_apply, Module.Basis.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite,
      mul_one, mul_zero]
    simp only [Fin.sum_univ_two]
    constructor <;> fin_cases x <;> fin_cases y <;> fin_cases z <;>
      simp only [Fin.zero_eta, Fin.mk_one, Fin.isValue, Fin.reduceEq, ↓reduceIte, add_zero, zero_add] <;> ring
  rw [e1]
  constructor
  · intro h x y z i j k
    rw [← (key i j k x y z).1, ← (key i j k x y z).2]
    exact congrArg (fun t => (b.tensorProduct (b.tensorProduct b)).repr t (x, (y, z)))
      (LinearMap.congr_fun h ((b i ⊗ₜ[R] b j) ⊗ₜ[R] b k))
  · intro h
    refine ((b.tensorProduct b).tensorProduct b).ext fun ⟨⟨i, j⟩, k⟩ => (b.tensorProduct (b.tensorProduct b)).repr.injective
      (Finsupp.ext fun ⟨x, y, z⟩ => ?_)
    rw [Module.Basis.tensorProduct_apply, Module.Basis.tensorProduct_apply]
    exact ((key i j k x y z).1.trans (h x y z i j k)).trans (key i j k x y z).2.symm

/-- Every matrix is the matrix of an endomorphism. -/
theorem pairCoeff_surjective : Function.Surjective (pairCoeff b) := fun C => by
  let bb := b.tensorProduct b
  refine ⟨ModuleCat.ofHom (bb.constr R fun y => ∑ x, C x y • bb x), ?_⟩
  funext x y
  have h : bb.constr R (fun y => ∑ x, C x y • bb x) (bb y) = ∑ x, C x y • bb x := bb.constr_basis R _ y
  refine (congrArg (fun t => bb.repr t x) h).trans ?_
  simp [Finsupp.single_apply]

theorem SlidesFor.map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {C Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R}
    (h : SlidesFor C Φ) : SlidesFor (fun x y => φ (C x y)) fun x y => φ (Φ x y) := fun x y z i j k => by
  simpa only [map_sum, map_mul] using congrArg φ (h x y z i j k)

theorem snake_sum {V : Type*} [AddCommGroup V] [Module R V] (b : Module.Basis (Fin 2) R V) (e : V ⊗[R] V →ₗ[R] R)
    (w : Fin 2 × Fin 2 → R) (h : ∀ m k, ∑ n, w (m, n) * e (b n ⊗ₜ[R] b k) = if m = k then 1 else 0)
    (S : (V ⊗[R] V) ⊗[R] V →ₗ[R] V ⊗[R] R) (hS : ∀ m n k, S ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k) = b m ⊗ₜ[R] e (b n ⊗ₜ[R] b k))
    (k : Fin 2) : S (∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k)) = b k ⊗ₜ[R] (1 : R) := by
  have t1 : ∀ m (r : R), (b m ⊗ₜ[R] r : V ⊗[R] R) = r • (b m ⊗ₜ[R] (1 : R)) := fun m r => by
    rw [← TensorProduct.tmul_smul, smul_eq_mul, mul_one]
  simp only [map_sum, map_smul, hS, t1 _ (e _), smul_smul, ← Finset.sum_smul, h, ite_smul, one_smul, zero_smul,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- A snake identity holds if it holds in coordinates. -/
theorem snake_of_sum_mul (g : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y) (e : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R))
    (w : Fin 2 × Fin 2 → R) (hw : g.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l))
    (h : ∀ m k, ∑ n, w (m, n) * e.hom (b n ⊗ₜ[R] b k) = if m = k then 1 else 0) :
    g ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ e = (λ_ Y).hom ≫ (ρ_ Y).inv := by
  obtain ⟨e', he'⟩ : ∃ e' : Y ⊗[R] Y →ₗ[R] R, e' = e.hom := ⟨_, rfl⟩
  obtain ⟨S, hS⟩ : ∃ S : (Y ⊗[R] Y) ⊗[R] Y →ₗ[R] Y ⊗[R] R, S = ((α_ Y Y Y).hom ≫ Y ◁ e).hom := ⟨_, rfl⟩
  have s1 : ∀ m n k, S ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k) = b m ⊗ₜ[R] e' (b n ⊗ₜ[R] b k) := fun m n k => by rw [hS, he']; rfl
  refine ModuleCat.hom_ext (TensorProduct.ext (LinearMap.ext_ring (b.ext fun k => ?_)))
  have e1 : (g ▷ Y).hom ((1 : R) ⊗ₜ[R] b k) = ∑ m, ∑ n, w (m, n) • ((b m ⊗ₜ[R] b n) ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y) :=
    (congrArg (fun t : Y ⊗[R] Y => (t ⊗ₜ[R] b k : (Y ⊗[R] Y) ⊗[R] Y)) hw).trans (by
      simp only [TensorProduct.sum_tmul, ← TensorProduct.smul_tmul'])
  have e2 : ((λ_ Y).hom ≫ (ρ_ Y).inv).hom ((1 : R) ⊗ₜ[R] b k) = (((1 : R) • b k : Y) ⊗ₜ[R] (1 : R) : Y ⊗[R] R) := rfl
  have e3 : (g ▷ Y ≫ (α_ Y Y Y).hom ≫ Y ◁ e).hom ((1 : R) ⊗ₜ[R] b k) = S ((g ▷ Y).hom ((1 : R) ⊗ₜ[R] b k)) := by
    rw [hS]; rfl
  rw [one_smul] at e2
  refine e3.trans (((congrArg S e1).trans ?_).trans e2.symm)
  exact snake_sum b e' w (by rw [he']; exact h) S s1 k

end Modules

section Basis

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V]

/-- Two vectors with a unit as determinant form a basis. -/
theorem exists_basis_of_det (b : Module.Basis (Fin 2) R V) {x y z t : R} (h : IsUnit (x * t - y * z)) :
    ∃ b' : Module.Basis (Fin 2) R V, b' 0 = x • b 0 + y • b 1 ∧ b' 1 = z • b 0 + t • b 1 := by
  obtain ⟨d, hd⟩ := h.exists_left_inv
  let f : V →ₗ[R] V := b.constr R ![x • b 0 + y • b 1, z • b 0 + t • b 1]
  let g : V →ₗ[R] V := b.constr R ![(d * t) • b 0 - (d * y) • b 1, (d * x) • b 1 - (d * z) • b 0]
  have f0 : f (b 0) = x • b 0 + y • b 1 := b.constr_basis R _ 0
  have f1 : f (b 1) = z • b 0 + t • b 1 := b.constr_basis R _ 1
  have g0 : g (b 0) = (d * t) • b 0 - (d * y) • b 1 := b.constr_basis R _ 0
  have g1 : g (b 1) = (d * x) • b 1 - (d * z) • b 0 := b.constr_basis R _ 1
  have fg : f ∘ₗ g = LinearMap.id := b.ext fun i => by
    fin_cases i <;> simp [f0, f1, g0, g1]
    · linear_combination (norm := module) hd • b 0
    · linear_combination (norm := module) hd • b 1
  have gf : g ∘ₗ f = LinearMap.id := b.ext fun i => by
    fin_cases i <;> simp [f0, f1, g0, g1]
    · linear_combination (norm := module) hd • b 0
    · linear_combination (norm := module) hd • b 1
  exact ⟨b.map (LinearEquiv.ofLinear f g fg gf), by simpa using f0, by simpa using f1⟩

theorem form_tmul (e : V ⊗[R] V →ₗ[R] R) (v v' : V) (x y z t : R) : e ((x • v + y • v') ⊗ₜ[R] (z • v + t • v')) =
    x * z * e (v ⊗ₜ[R] v) + x * t * e (v ⊗ₜ[R] v') + y * z * e (v' ⊗ₜ[R] v) + y * t * e (v' ⊗ₜ[R] v') := by
  simp only [TensorProduct.add_tmul, TensorProduct.tmul_add, ← TensorProduct.smul_tmul', TensorProduct.tmul_smul, map_add,
    map_smul, smul_eq_mul]
  ring

end Basis

section Coordinates

variable {R : Type*} [CommRing R]

/-- If the form `e` is zero on `e₀ ⊗ e₀` and `e₁ ⊗ e₁`, and `e₁₀ = -s² e₀₁`, then `a + s (w ⊗ e)` is `s • braiding a²`. -/
theorem kauffman_eq_smul_braiding {a s : R} (has : a * s = 1) {w e : Fin 2 × Fin 2 → R}
    (hw : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) (h0 : e (0, 0) = 0) (h1 : e (1, 1) = 0)
    (h : e (1, 0) = -(s ^ 2 * e (0, 1))) {q : Rˣ} (hq : (q : R) = a ^ 2) (hq' : ((q⁻¹ : Rˣ) : R) = s ^ 2) :
    kauffman a s w e = s • braiding q := by
  obtain ⟨k, hk, w0, w1, w2, w3⟩ := exists_coform_eq hw
  rw [h0, h1, h] at hk
  have hk' : k * e (0, 1) * e (0, 1) = a ^ 2 := by
    linear_combination a ^ 2 * hk - k * e (0, 1) * e (0, 1) * (a * s + 1) * has
  funext ⟨i, j⟩ ⟨m, n⟩
  rw [Pi.smul_apply, Pi.smul_apply, braiding_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;> fin_cases m <;> fin_cases n <;>
    simp [kauffman, w0, w1, w2, w3, h0, h1, h, hq, hq']
  · linear_combination -a * has
  · linear_combination -s * hk' - a * has
  · linear_combination s * hk
  · linear_combination s * hk
  · linear_combination -(s ^ 5) * hk' - (a + s ^ 3 * (a * s + 1)) * has
  · linear_combination -a * has

end Coordinates

section Eigenbasis

variable {R : Type u} [CommRing R] {Y : ModuleCat.{u} R} (b : Module.Basis (Fin 2) R Y)

/-- Let `ev` and `coev` satisfy a snake identity, let the loop value be `-(a² + s²)` with `a s = 1`, and let `a² - s²` be a
unit. If one of two elements of the ring is a unit, there is a basis in which `a + s (ev ≫ coev)` is `s • braiding a²`. -/
theorem exists_basis_kauffman {a s : R} (has : a * s = 1) (coev : 𝟙_ (ModuleCat.{u} R) ⟶ Y ⊗ Y)
    (ev : Y ⊗ Y ⟶ 𝟙_ (ModuleCat.{u} R)) {w e : Fin 2 × Fin 2 → R}
    (he : e = fun x => ev.hom (b x.1 ⊗ₜ[R] b x.2)) (hw : coev.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l))
    (hs : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) (hd : ∑ x, w x * e x = -(a ^ 2 + s ^ 2))
    (hu : IsUnit (a ^ 2 - s ^ 2)) {D : R} (hD : D = e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0))
    (hx : IsUnit (e (0, 0) * e (1, 1) - e (0, 1) ^ 2 + s ^ 2 * D) ∨ IsUnit (e (0, 0) * e (1, 1) - e (1, 0) ^ 2 + s ^ 2 * D))
    {q : Rˣ} (hq : (q : R) = a ^ 2) (hq' : ((q⁻¹ : Rˣ) : R) = s ^ 2) :
    ∃ b' : Module.Basis (Fin 2) R Y, pairCoeff b' (a • 𝟙 _ + s • (ev ≫ coev)) = s • braiding q := by
  obtain ⟨k, hk, w0, w1, w2, w3⟩ := exists_coform_eq hs
  rw [← hD] at hk
  have hDu : IsUnit D := ⟨⟨D, k, by rw [mul_comm]; exact hk, hk⟩, rfl⟩
  have hsn := snake_of_sum_mul b coev ev w hw (by rw [he] at hs; exact hs)
  obtain ⟨e', he'⟩ : ∃ e' : Y ⊗[R] Y →ₗ[R] R, e' = ev.hom := ⟨_, rfl⟩
  rw [← he'] at he
  have hv : ∀ x y z t : R, e' ((x • b 0 + y • b 1) ⊗ₜ[R] (z • b 0 + t • b 1)) =
      x * z * e (0, 0) + x * t * e (0, 1) + y * z * e (1, 0) + y * t * e (1, 1) := fun x y z t => by
    rw [he]
    exact form_tmul e' (b 0) (b 1) x y z t
  have key : ∀ x y z t : R, IsUnit (x * t - y * z) →
      x * x * e (0, 0) + x * y * e (0, 1) + y * x * e (1, 0) + y * y * e (1, 1) = 0 →
      z * z * e (0, 0) + z * t * e (0, 1) + t * z * e (1, 0) + t * t * e (1, 1) = 0 →
      z * x * e (0, 0) + z * y * e (0, 1) + t * x * e (1, 0) + t * y * e (1, 1) =
        -(s ^ 2 * (x * z * e (0, 0) + x * t * e (0, 1) + y * z * e (1, 0) + y * t * e (1, 1))) →
      ∃ b' : Module.Basis (Fin 2) R Y, pairCoeff b' (a • 𝟙 _ + s • (ev ≫ coev)) = s • braiding q := by
    intro x y z t hu h0 h1 h2
    obtain ⟨b', b0, b1⟩ := exists_basis_of_det b hu
    obtain ⟨w', hw'⟩ := exists_coform_coord b' coev
    refine ⟨b', (pairCoeff_add_smul b' a s coev ev w' hw').trans ?_⟩
    refine kauffman_eq_smul_braiding has (sum_mul_of_snake b' coev ev hsn w' hw') ?_ ?_ ?_ hq hq' <;>
      simp only [← he', b0, b1]
    · exact (hv x y x y).trans h0
    · exact (hv z t z t).trans h1
    · exact (hv z t x y).trans (h2.trans (congrArg (fun r => -(s ^ 2 * r)) (hv x y z t).symm))
  rw [Fintype.sum_prod_type] at hd
  simp only [Fin.sum_univ_two, w0, w1, w2, w3] at hd
  generalize e (0, 0) = p at *
  generalize e (0, 1) = l at *
  generalize e (1, 0) = m at *
  generalize e (1, 1) = n at *
  have hl : (a ^ 2 + s ^ 2) * D = l ^ 2 + m ^ 2 - 2 * p * n := by
    linear_combination D * hd + (l ^ 2 + m ^ 2 - 2 * p * n) * hk
  have huv : a ^ 2 * D * (s ^ 2 * D) = D ^ 2 := by linear_combination D ^ 2 * (a * s + 1) * has
  have h1 : a ^ 2 * s ^ 2 = 1 := by linear_combination (a * s + 1) * has
  obtain ⟨u, hu'⟩ : ∃ u, u = a ^ 2 * D := ⟨_, rfl⟩
  obtain ⟨v, hv'⟩ : ∃ v, v = s ^ 2 * D := ⟨_, rfl⟩
  rw [← hv'] at hx huv
  rw [← hu'] at huv
  rw [add_mul, ← hu', ← hv'] at hl
  have hsu : s ^ 2 * u = D := by rw [hu']; linear_combination D * h1
  have huvu : IsUnit (u - v) := by rw [hu', hv', ← sub_mul]; exact hu.mul hDu
  obtain rfl : u = l ^ 2 + m ^ 2 - 2 * p * n - v := by linear_combination hl
  subst hD
  rcases hx with hx | hx
  · refine key (p * n - l ^ 2 + v) (p * (l - m)) (n * (m - l)) (l ^ 2 - p * n - v) ?_ ?_ ?_ ?_
    · convert hx.mul huvu using 1; linear_combination -huv
    · linear_combination -p * huv
    · linear_combination -n * huv
    · linear_combination (-l ^ 3 + 2 * p * l * n - p * m * n + v * l) * hsu - (-l ^ 2 * m + p * l * n + v * m) * hv'
  · refine key (n * (m - l)) (p * n - m ^ 2 + v) (m ^ 2 - p * n - v) (p * (l - m)) ?_ ?_ ?_ ?_
    · convert (hx.mul huvu).neg using 1; linear_combination huv
    · linear_combination -n * huv
    · linear_combination -p * huv
    · linear_combination (-m ^ 3 - p * l * n + 2 * p * m * n + v * m) * hsu - (-l * m ^ 2 + p * m * n + v * l) * hv'

theorem pairCoeff_smul_one_add (x y : R) (c : Y ⊗ Y ⟶ Y ⊗ Y) :
    pairCoeff b (x • 𝟙 _ + y • c) = x • idEntry + y • pairCoeff b c := by
  obtain ⟨c', hc'⟩ : ∃ c' : Y ⊗[R] Y →ₗ[R] Y ⊗[R] Y, c' = c.hom := ⟨_, rfl⟩
  funext i j
  have h : (x • 𝟙 (Y ⊗ Y) + y • c).hom (b.tensorProduct b j) =
      (x • b.tensorProduct b j + y • c' (b.tensorProduct b j) : Y ⊗[R] Y) := by rw [hc']; rfl
  have h' : pairCoeff b c i j = (b.tensorProduct b).repr (c' (b.tensorProduct b j)) i := by rw [hc']; rfl
  refine (congrArg (fun t => (b.tensorProduct b).repr t i) h).trans ?_
  rw [Pi.add_apply, Pi.add_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, Pi.smul_apply, h', map_add, map_smul, map_smul,
    Module.Basis.repr_self, Finsupp.add_apply, Finsupp.smul_apply, Finsupp.smul_apply, Finsupp.single_apply, idEntry]
  simp only [eq_comm]

end Eigenbasis

section Local

variable {R : Type u} [CommRing R]

/-- Where `a² - s²`, `a² + s²` and one of two elements are units, the matrices that slide past a third strand for
`a + s (w ⊗ e)` are the matrices `α + β (w ⊗ e)`. -/
theorem exists_eq_kauffman_of_isUnit {a s : R} (has : a * s = 1) {w e : Fin 2 × Fin 2 → R}
    (hs : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) (hd : ∑ x, w x * e x = -(a ^ 2 + s ^ 2))
    (hu : IsUnit (a ^ 2 - s ^ 2)) (hu' : IsUnit (a ^ 2 + s ^ 2)) {D : R} (hD : D = e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0))
    (hx : IsUnit (e (0, 0) * e (1, 1) - e (0, 1) ^ 2 + s ^ 2 * D) ∨ IsUnit (e (0, 0) * e (1, 1) - e (1, 0) ^ 2 + s ^ 2 * D))
    {Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} (hΦ : SlidesFor (kauffman a s w e) Φ) : ∃ α β : R, Φ = kauffman α β w e := by
  let Y : ModuleCat.{u} R := ModuleCat.of R (Fin 2 → R)
  let b : Module.Basis (Fin 2) R Y := Pi.basisFun R (Fin 2)
  let coev : 𝟙_ (ModuleCat.{u} R) ⟶ (Y ⊗ Y : ModuleCat.{u} R) :=
    ModuleCat.ofHom (LinearMap.toSpanSingleton R (Y ⊗[R] Y) (∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l)))
  let ev : (Y ⊗ Y : ModuleCat.{u} R) ⟶ 𝟙_ (ModuleCat.{u} R) := ModuleCat.ofHom ((b.tensorProduct b).constr R e)
  have hw : coev.hom (1 : R) = ∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l) := one_smul R (∑ k, ∑ l, w (k, l) • (b k ⊗ₜ[R] b l))
  have he : e = fun x => ev.hom (b x.1 ⊗ₜ[R] b x.2) := funext fun x => by
    have := (b.tensorProduct b).constr_basis R e x
    rw [Module.Basis.tensorProduct_apply'] at this
    exact this.symm
  have h1 : a ^ 2 * s ^ 2 = 1 := by linear_combination (a * s + 1) * has
  let q : Rˣ := ⟨a ^ 2, s ^ 2, h1, by rw [mul_comm]; exact h1⟩
  obtain ⟨b', hb'⟩ := exists_basis_kauffman b has coev ev he hw hs hd hu hD hx (q := q) rfl rfl
  obtain ⟨g, hg⟩ := pairCoeff_surjective b Φ
  have hc : pairCoeff b (a • 𝟙 _ + s • (ev ≫ coev)) = kauffman a s w e := by rw [pairCoeff_add_smul b a s coev ev w hw, ← he]
  rw [← hc, ← hg, ← natural_iff_slidesFor, natural_iff_slidesFor b', hb'] at hΦ
  have hS : Slides q (pairCoeff b' g) := fun x y z i j k => by
    have h := hΦ x y z i j k
    have h2 : s * s * ∑ m, ∑ n, braidingPair q x y z m n k * pairCoeff b' g (m, n) (i, j) =
        s * s * ∑ m, ∑ n, pairCoeff b' g (y, z) (m, n) * braidingPair q x m n i j k := by
      simp only [Pi.smul_apply, smul_eq_mul, Fin.sum_univ_two] at h
      simp only [braidingPair, Fin.sum_univ_two]
      linear_combination h
    have h3 : a * a * (s * s) = 1 := by linear_combination h1
    rw [← one_mul (∑ m, ∑ n, _), ← h3, mul_assoc, h2, ← mul_assoc, h3, one_mul]
  have h4 : (q : R) ^ 4 - 1 ∈ nonZeroDivisors R := by
    refine IsUnit.mem_nonZeroDivisors ?_
    have : (q : R) ^ 4 - 1 = q * q * ((a ^ 2 - s ^ 2) * (a ^ 2 + s ^ 2)) := by
      change (a ^ 2) ^ 4 - 1 = a ^ 2 * a ^ 2 * _
      linear_combination (a ^ 2 * s ^ 2 + 1) * h1
    rw [this]
    exact (q.isUnit.mul q.isUnit).mul (hu.mul hu')
  obtain ⟨α, β, h5⟩ := (slides_iff_exists h4).1 hS
  have h6 : g = (α + β) • 𝟙 _ + (-(β * s)) • (a • 𝟙 _ + s • (ev ≫ coev)) := by
    refine pairCoeff_injective b' ?_
    rw [pairCoeff_smul_one_add, hb', h5, braiding, smul_smul, smul_sub, smul_smul, smul_smul]
    have h7 : -(β * s) * s * (q : R) = -β := by change -(β * s) * s * a ^ 2 = -β; linear_combination -β * h1
    rw [h7]
    module
  refine ⟨α + β - β * s * a, -(β * s * s), ?_⟩
  rw [← hg, h6, he, ← pairCoeff_add_smul b _ _ coev ev w hw]
  congr 1
  module

/-- The coefficients of `α + β (w ⊗ e)` are linear functions of its entries. -/
theorem kauffman_coeff {α β k : R} {w e : Fin 2 × Fin 2 → R} (hk : k * (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) = 1)
    (w1 : w (0, 1) = -(k * e (0, 1))) (w3 : w (1, 1) = k * e (0, 0)) :
    k * (e (1, 1) ^ 2 * kauffman α β w e (1, 1) (0, 0) - 2 * e (1, 0) * e (1, 1) * kauffman α β w e (1, 1) (0, 1) -
      e (0, 1) * e (1, 0) * kauffman α β w e (0, 1) (1, 0)) = β := by
  simp [kauffman, w1, w3]
  linear_combination β * (k * (e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0)) + 1) * hk

/-- If a power of `x` and a power of `y` kill `F`, and `x + y` is not a zero divisor, then `F = 0`. -/
theorem eq_zero_of_pow_mul {x y F : R} (hxy : x + y ∈ nonZeroDivisors R) {m n : ℕ} (hx : x ^ m * F = 0)
    (hy : y ^ n * F = 0) : F = 0 := by
  let I : Ideal R := LinearMap.ker (LinearMap.toSpanSingleton R R F)
  have hI : ∀ r, r ∈ I ↔ r * F = 0 := fun r => by simp [I]
  have h := I.add_pow_add_pred_mem_of_pow_mem ((hI _).2 hx) ((hI _).2 hy)
  exact (mul_left_mem_nonZeroDivisors_eq_zero_iff (pow_mem hxy _)).1 ((hI _).1 h)

/-- **Sliding matrices.** Let a coform `w` and a form `e` on a free module of rank two satisfy a snake identity, and let the
loop value be `δ = -(a² + s²)` with `a s = 1`. If `δ (δ² - 4)` is not a zero divisor, the matrices that slide past a third
strand for `a + s (w ⊗ e)` are the matrices `α + β (w ⊗ e)`. -/
theorem exists_eq_kauffman_of_slidesFor {a s : R} (has : a * s = 1) {w e : Fin 2 × Fin 2 → R}
    (hs : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0) (hd : ∑ x, w x * e x = -(a ^ 2 + s ^ 2))
    (h4 : (∑ x, w x * e x) * ((∑ x, w x * e x) ^ 2 - 4) ∈ nonZeroDivisors R)
    {Φ : Fin 2 × Fin 2 → Fin 2 × Fin 2 → R} (hΦ : SlidesFor (kauffman a s w e) Φ) : ∃ α β : R, Φ = kauffman α β w e := by
  obtain ⟨k, hk, w0, w1, w2, w3⟩ := exists_coform_eq hs
  obtain ⟨D, hD⟩ : ∃ D, D = e (0, 0) * e (1, 1) - e (0, 1) * e (1, 0) := ⟨_, rfl⟩
  obtain ⟨d, hd'⟩ : ∃ d, d = ∑ x, w x * e x := ⟨_, rfl⟩
  rw [← hd'] at hd h4
  have h1 : a ^ 2 * s ^ 2 = 1 := by linear_combination (a * s + 1) * has
  have h5 : d ^ 2 - 4 = (a ^ 2 - s ^ 2) ^ 2 := by rw [hd]; linear_combination 4 * h1
  obtain ⟨β, hβ⟩ : ∃ β, β = k * (e (1, 1) ^ 2 * Φ (1, 1) (0, 0) - 2 * e (1, 0) * e (1, 1) * Φ (1, 1) (0, 1) -
    e (0, 1) * e (1, 0) * Φ (0, 1) (1, 0)) := ⟨_, rfl⟩
  obtain ⟨α, hα⟩ : ∃ α, α = Φ (0, 0) (0, 0) - β * (w (0, 0) * e (0, 0)) := ⟨_, rfl⟩
  -- after inverting `d (d² - 4)` and one of the two elements, `Φ = α + β (w ⊗ e)`
  have key : ∀ c : R, c = e (0, 0) * e (1, 1) - e (0, 1) ^ 2 + s ^ 2 * D ∨ c = e (0, 0) * e (1, 1) - e (1, 0) ^ 2 + s ^ 2 * D →
      ∀ x y, ∃ n : ℕ, c ^ n * (Φ x y - kauffman α β w e x y) = 0 := fun c hc x y => by
    obtain ⟨L, _, _, _⟩ : ∃ (L : Type u) (_ : CommRing L) (_ : Algebra R L), IsLocalization.Away (c * (d * (d ^ 2 - 4))) L :=
      ⟨Localization.Away (c * (d * (d ^ 2 - 4))), inferInstance, inferInstance, inferInstance⟩
    obtain ⟨φ, hφ⟩ : ∃ φ : R →+* L, φ = algebraMap R L := ⟨_, rfl⟩
    have hu : IsUnit (φ (c * (d * (d ^ 2 - 4)))) := hφ ▸ IsLocalization.Away.algebraMap_isUnit _
    rw [map_mul, map_mul] at hu
    have hu1 := isUnit_of_mul_isUnit_left hu
    have hu2 := isUnit_of_mul_isUnit_left (isUnit_of_mul_isUnit_right hu)
    have hu3 := isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right hu)
    rw [h5, map_pow, isUnit_pow_iff two_ne_zero] at hu3
    have hK : ∀ α β, (fun x y => φ (kauffman α β w e x y)) = kauffman (φ α) (φ β) (fun x => φ (w x)) fun x => φ (e x) :=
      fun α β => by
        funext x y
        simp only [kauffman, map_add, map_mul, apply_ite φ, map_zero]
    have hΦ' := hΦ.map φ
    rw [hK] at hΦ'
    obtain ⟨α', β', h⟩ := exists_eq_kauffman_of_isUnit (a := φ a) (s := φ s) (by rw [← map_mul, has, map_one])
      (w := fun x => φ (w x)) (e := fun x => φ (e x))
      (fun m k => by
        have := congrArg φ (hs m k)
        simpa only [map_sum, map_mul, apply_ite φ, map_one, map_zero] using this)
      (by
        have := congrArg φ (hd'.symm.trans hd)
        simpa only [map_sum, map_mul, map_neg, map_add, map_pow] using this)
      (by simpa only [map_sub, map_pow] using hu3)
      (by
        rw [hd, map_neg, IsUnit.neg_iff] at hu2
        simpa only [map_add, map_pow] using hu2)
      (D := φ D) (by rw [hD]; simp only [map_sub, map_mul])
      (hc.imp (fun hc => by rw [hc] at hu1; simpa only [map_sub, map_add, map_mul, map_pow] using hu1)
        fun hc => by rw [hc] at hu1; simpa only [map_sub, map_add, map_mul, map_pow] using hu1) hΦ'
    have hv : ∀ x y, φ (Φ x y) = kauffman α' β' (fun x => φ (w x)) (fun x => φ (e x)) x y := fun x y =>
      congrFun (congrFun h x) y
    have hβ' : φ β = β' := by
      have h6 := kauffman_coeff (α := α') (β := β') (k := φ k) (w := fun x => φ (w x)) (e := fun x => φ (e x))
        (by simp only [← map_mul, ← map_sub, hk, map_one]) (by simp only [w1, map_neg, map_mul]) (by simp only [w3, map_mul])
      rw [← h6, hβ, ← hv, ← hv, ← hv]
      simp only [map_mul, map_sub, map_pow, map_ofNat]
    have hα' : φ α = α' := by
      rw [hα, map_sub, hv, map_mul, map_mul, hβ']
      simp [kauffman]
    have h7 : φ (Φ x y - kauffman α β w e x y) = 0 := by
      rw [map_sub, hv, sub_eq_zero, ← hα', ← hβ', ← hK]
    rw [hφ] at h7
    obtain ⟨⟨_, n, rfl⟩, hn⟩ := (IsLocalization.map_eq_zero_iff (Submonoid.powers (c * (d * (d ^ 2 - 4)))) L _).1 h7
    refine ⟨n, (mul_left_mem_nonZeroDivisors_eq_zero_iff (pow_mem h4 n)).1 ?_⟩
    simp only [mul_pow] at hn ⊢
    linear_combination hn
  have hD' : k * D = 1 := by rw [hD]; exact hk
  refine ⟨α, β, funext fun x => funext fun y => sub_eq_zero.1 ?_⟩
  obtain ⟨m, hm⟩ := key _ (Or.inl rfl) x y
  obtain ⟨n, hn⟩ := key _ (Or.inr rfl) x y
  refine eq_zero_of_pow_mul ?_ hm hn
  have h6 : a ^ 2 - s ^ 2 ∈ nonZeroDivisors R := by
    have := (mul_mem_nonZeroDivisors.1 h4).2
    rw [h5, sq (a ^ 2 - s ^ 2)] at this
    exact (mul_mem_nonZeroDivisors.1 this).1
  refine (mul_mem_nonZeroDivisors (b := -k) |>.1 ?_).1
  convert h6 using 1
  rw [Fintype.sum_prod_type] at hd'
  simp only [Fin.sum_univ_two, w0, w1, w2, w3] at hd'
  linear_combination hd' - hd - 2 * s ^ 2 * hD'

end Local

section Transcription

open Functor.LaxMonoidal Functor.OplaxMonoidal

variable {R : Type u} [CommRing R] {C : Type u₁} [Category.{v₁} C] [MonoidalCategory C] [BraidedCategory C]
variable (F : C ⥤ ModuleCat.{u} R) [F.Monoidal] (X : C)

/-- **The endomorphisms of two strands.** Let `F` be a monoidal functor from a braided category to the modules over `R`, let
`F X` be free of rank two, and let a coform and a form on `X` satisfy a snake identity, with loop value `δ`. If the image of
the braiding of `X` is `a + s (form ≫ coform)`, and `δ (δ² - 4)` is not a zero divisor, then the image of every endomorphism
of `X ⊗ X` is a combination of the identity and the image of the cup-cap, in exactly one way. -/
theorem existsUnique_fibreEnd_eq (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev)) {δ : R}
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ * (δ ^ 2 - 4) ∈ nonZeroDivisors R) (f : X ⊗ X ⟶ X ⊗ X) :
    ∃! p : R × R, fibreEnd F X f = p.1 • 𝟙 _ + p.2 • fibreEnd F X (ev ≫ coev) := by
  rw [← fibreForm_comp_fibreCoform] at hc ⊢
  obtain ⟨w, hw⟩ := exists_coform_coord b (fibreCoform F X coev)
  obtain ⟨e, he⟩ : ∃ e : Fin 2 × Fin 2 → R, e = fun x => (fibreForm F X ev).hom (b x.1 ⊗ₜ[R] b x.2) := ⟨_, rfl⟩
  have hp : ∀ α β : R, pairCoeff b (α • 𝟙 _ + β • (fibreForm F X ev ≫ fibreCoform F X coev)) = kauffman α β w e :=
    fun α β => by rw [he]; exact pairCoeff_add_smul b α β (fibreCoform F X coev) (fibreForm F X ev) w hw
  have hs : ∀ m k, ∑ n, w (m, n) * e (n, k) = if m = k then 1 else 0 := by
    rw [he]; exact sum_mul_of_snake b _ _ (fibreCoform_snake F X coev ev h) w hw
  obtain ⟨h1, h2⟩ := mul_eq_one_of_braiding F X b coev ev h hc
  have h5 : ∀ d : R, (d • 𝟙 (𝟙_ (ModuleCat.{u} R))).hom (1 : R) = d := fun d => mul_one d
  have hd : δ = -(a ^ 2 + s ^ 2) := by rw [← h5 δ, ← hδ, h2, h5]
  have hd' : ∑ x, w x * e x = δ := by
    have h6 : ε F ≫ F.map (coev ≫ ev) ≫ η F = fibreCoform F X coev ≫ fibreForm F X ev := by simp [fibreCoform, fibreForm]
    rw [h6, coform_comp_form b _ _ w hw] at hδ
    rw [he, ← h5 δ, ← hδ, h5]
  have hS := (natural_iff_slidesFor b).1 (fibreEnd_natural F X f)
  rw [hc, hp] at hS
  obtain ⟨α, β, h7⟩ := exists_eq_kauffman_of_slidesFor h1 hs (hd'.trans hd) (by rw [hd']; exact h4) hS
  refine ⟨(α, β), pairCoeff_injective b (h7.trans (hp α β).symm), fun p hp' => ?_⟩
  have h8 : kauffman p.1 p.2 w e = kauffman α β w e := by rw [← hp, ← hp', h7]
  obtain ⟨k, hk, w0, w1, w2, w3⟩ := exists_coform_eq hs
  have h9 : p.2 = β := by rw [← kauffman_coeff (α := p.1) (β := p.2) hk w1 w3, h8, kauffman_coeff hk w1 w3]
  have h10 := congrFun (congrFun h8 (0, 0)) (0, 0)
  rw [h9] at h10
  exact Prod.ext (by simpa [kauffman] using h10) h9

variable [Preadditive C] [Linear R C] [F.Additive] [F.Linear R]

/-- If `F` is linear and injective on the endomorphisms of `X ⊗ X`, these are the combinations of the identity and the
cup-cap, in exactly one way. -/
theorem existsUnique_eq_smul_add_cupCap (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev)) {δ : R}
    (hδ : ε F ≫ F.map (coev ≫ ev) ≫ η F = δ • 𝟙 _) (h4 : δ * (δ ^ 2 - 4) ∈ nonZeroDivisors R)
    (hF : ∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) (f : X ⊗ X ⟶ X ⊗ X) :
    ∃! p : R × R, f = p.1 • 𝟙 _ + p.2 • (ev ≫ coev) := by
  have hl : ∀ p : R × R, fibreEnd F X (p.1 • 𝟙 _ + p.2 • (ev ≫ coev)) = p.1 • 𝟙 _ + p.2 • fibreEnd F X (ev ≫ coev) :=
    fun p => by
      have h1 : F.map (p.1 • 𝟙 (X ⊗ X) + p.2 • (ev ≫ coev)) = p.1 • 𝟙 _ + p.2 • F.map (ev ≫ coev) := by
        rw [F.map_add, F.map_smul, F.map_smul, F.map_id]
      rw [fibreEnd, h1]
      simp [fibreEnd]
  obtain ⟨p, hp, hu⟩ := existsUnique_fibreEnd_eq F X b coev ev h hc hδ h4 f
  refine ⟨p, fibreCoeff_injective (b := b) hF ?_, fun p' hp' => hu p' (by rw [hp', hl])⟩
  rw [fibreCoeff, fibreCoeff, hl]
  exact congrArg (pairCoeff b) hp

/-- If also the loop is a unit, then `End (X ⊗ X)` is isomorphic to `R × R`, and the cup-cap corresponds to `(δ, 0)`. -/
theorem exists_algEquiv_prod_of_braiding (b : Module.Basis (Fin 2) R (F.obj X)) (coev : 𝟙_ C ⟶ X ⊗ X) (ev : X ⊗ X ⟶ 𝟙_ C)
    (h : coev ▷ X ≫ (α_ X X X).hom ≫ X ◁ ev = (λ_ X).hom ≫ (ρ_ X).inv) {a s : R}
    (hc : fibreEnd F X (β_ X X).hom = a • 𝟙 _ + s • fibreEnd F X (ev ≫ coev)) {δ : Rˣ}
    (hδ : coev ≫ ev = (δ : R) • 𝟙 (𝟙_ C)) (h4 : (δ : R) ^ 2 - 4 ∈ nonZeroDivisors R)
    (hF : ∀ f g : X ⊗ X ⟶ X ⊗ X, F.map f = F.map g → f = g) :
    ∃ φ : End (X ⊗ X) ≃ₐ[R] R × R, φ (ev ≫ coev : X ⊗ X ⟶ X ⊗ X) = ((δ : R), 0) := by
  have hδ' : ε F ≫ F.map (coev ≫ ev) ≫ η F = (δ : R) • 𝟙 _ := by
    rw [hδ, F.map_smul, F.map_id, Linear.smul_comp, Linear.comp_smul, Category.id_comp, Functor.Monoidal.ε_η]
  have he : (ev ≫ coev) ≫ ev ≫ coev = (δ : R) • (ev ≫ coev) := by
    rw [Category.assoc, ← Category.assoc coev, hδ, Linear.smul_comp, Category.id_comp, Linear.comp_smul]
  have key := existsUnique_eq_smul_add_cupCap F X b coev ev h hc hδ' (mul_mem δ.isUnit.mem_nonZeroDivisors h4) hF
  refine exists_algEquiv_prod_of_span (A := End (X ⊗ X)) (e := (ev ≫ coev : X ⊗ X ⟶ X ⊗ X)) he (fun f => ?_)
    fun x y hxy => ?_
  · obtain ⟨p, hp, -⟩ := key f
    exact ⟨p.1, p.2, hp⟩
  · have := (key 0).unique (y₁ := (x, y)) (y₂ := (0, 0)) hxy.symm (by simp)
    exact Prod.ext_iff.1 this

end Transcription

end MathlibExt.QuantumSL2
