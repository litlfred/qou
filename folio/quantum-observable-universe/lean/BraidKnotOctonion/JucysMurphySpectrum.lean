import HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
import HeckeTemperleyLieb.QJucysMurphyEigen
import Mathlib.RingTheory.Polynomial.Vieta

/-!
# The spectrum of the Jucys–Murphy central elements

In `H_{n+1}(q)` put `J_1 = 1` and `J_{k+1} = σ_k J_k σ_k`. The elementary symmetric polynomial
`e_ℓ(J_1, …, J_{n+1})` is central, and on the block of shape `λ ⊢ n + 1` it acts as the scalar

    e_ℓ({q^{2 c(x)} : x ∈ λ}),

`c(x)` the content of the cell `x` (`jm_esymm_central_and_spectrum`).

In the seminormal basis each `J_k` is diagonal, with entry `q^{2c}` at the tableau `T`, `c` the
content of the cell of `T` holding `k`. So `e_ℓ` is diagonal with entry `e_ℓ` of these numbers, and
as `k` runs over `1, …, n + 1` the cells of `λ` are met once each, whatever `T` is.

## Base ring (§7c)

Generic `[CommRing R]`; the spectrum needs the units of the seminormal form (`GenericUnits`),
centrality only `q · q⁻¹ = 1`.

LaTeX label: `prop:jucys-murphy-central-elements-qou`
-/

namespace QOU.SchurWeyl.JucysMurphySpectrum

open QOU.Mathlib QOU.SchurWeyl.TableauCells QOU.SchurWeyl.Seminormal QOU.SchurWeyl.SeminormalRep
open HeckeTemperleyLieb.GeneralNJucysMurphyAndBernsteinCenter
open HeckeTemperleyLieb.MalcevQuillenAndJucysMurphy

variable {R : Type*} [CommRing R]

/-- The Pascal rule for the elementary symmetric functions of a multiset. -/
theorem esymm_cons (a : R) (s : Multiset R) (d : ℕ) :
    (a ::ₘ s).esymm (d + 1) = s.esymm (d + 1) + a * s.esymm d := by
  unfold Multiset.esymm
  rw [Multiset.powersetCard_cons, Multiset.map_add, Multiset.sum_add, Multiset.map_map]
  congr 1
  rw [← Multiset.sum_map_mul_left]
  simp

/-- `elemSymmPrefix` in a commutative ring is the elementary symmetric function of the values. -/
theorem elemSymmPrefix_eq_esymm (f : ℕ → R) :
    ∀ m d : ℕ, elemSymmPrefix f m d = ((Multiset.range m).map f).esymm d
  | m, 0 => by cases m <;> simp [elemSymmPrefix, Multiset.esymm]
  | 0, d + 1 => by simp [elemSymmPrefix, Multiset.esymm]; rfl
  | m + 1, d + 1 => by
      rw [elemSymmPrefix, elemSymmPrefix_eq_esymm f m, elemSymmPrefix_eq_esymm f m,
        Multiset.range_succ, Multiset.map_cons, esymm_cons, mul_comm]

/-- The multiset `{q^{2 c(x)} : x ∈ μ}`. -/
noncomputable def contentMultiset (q : R) (μ : YoungDiagram) : Multiset R :=
  μ.cells.val.map fun c => GenericParameter.rzpow q (2 * cellContent c)

omit [CommRing R] in
/-- Reading the cells of a standard tableau in the order of its entries meets each cell once. -/
theorem map_cellOf_range {μ : YoungDiagram} (T : StandardYoungTableau μ) {n : ℕ}
    (hN : μ.cells.card = n + 1) (f : ℕ × ℕ → R) :
    (Multiset.range (n + 1)).map (fun k => f (cellOf T (k + 1))) = μ.cells.val.map f := by
  have h := sum_cellOf_range T hN fun c => ({f c} : Multiset R)
  have h1 : ∀ (s : Finset ℕ) (g : ℕ → R), ∑ k ∈ s, ({g k} : Multiset R) = s.val.map g := by
    intro s g
    exact (congrArg Multiset.sum (Multiset.map_map (fun a => ({a} : Multiset R)) g _)).symm.trans
      (Multiset.sum_map_singleton _)
  have h2 : ∑ c ∈ μ.cells, ({f c} : Multiset R) = μ.cells.val.map f := by
    exact (congrArg Multiset.sum (Multiset.map_map (fun a => ({a} : Multiset R)) f _)).symm.trans
      (Multiset.sum_map_singleton _)
  rw [h1, h2] at h
  exact h

/-- Prefix elementary symmetric polynomials of diagonal operators are diagonal. -/
theorem elemSymmPrefix_diag {A ι : Type*} [Ring A] [Fintype ι] [DecidableEq ι]
    (ρ : A → ι → ι → R) (hone : ∀ i j, ρ 1 i j = if i = j then 1 else 0)
    (hzero : ∀ i j, ρ 0 i j = 0) (hadd : ∀ x y i j, ρ (x + y) i j = ρ x i j + ρ y i j)
    (hmul : ∀ x y i j, ρ (x * y) i j = ∑ k, ρ x i k * ρ y k j) (f : ℕ → A) (g : ℕ → ι → R) :
    ∀ m d : ℕ, (∀ k < m, ∀ i j, ρ (f k) i j = if i = j then g k j else 0) →
      ∀ i j, ρ (elemSymmPrefix f m d) i j
        = if i = j then elemSymmPrefix (fun k => g k j) m d else 0
  | m, 0, _, i, j => by cases m <;> simp [elemSymmPrefix, hone]
  | 0, d + 1, _, i, j => by simp [elemSymmPrefix, hzero]
  | m + 1, d + 1, h, i, j => by
      have ih := elemSymmPrefix_diag ρ hone hzero hadd hmul f g m
      have h' : ∀ k < m, ∀ i j, ρ (f k) i j = if i = j then g k j else 0 :=
        fun k hk => h k (by omega)
      rw [elemSymmPrefix, hadd, hmul, ih (d + 1) h', elemSymmPrefix]
      simp only [ih d h', h m (by omega)]
      by_cases hij : i = j
      · subst hij; simp
      · simp [hij]

/-- The two recursive definitions of the Jucys–Murphy elements agree. -/
theorem heckeJM_eq_qJM (q qi : R) (n : ℕ) : ∀ k, heckeJM R q qi n k = qJM R q qi n k
  | 0 => rfl
  | k + 1 => by
      unfold heckeJM qJM
      split_ifs
      · rw [heckeJM_eq_qJM q qi n k]
      · exact heckeJM_eq_qJM q qi n k

/-- **Central, with content spectrum.** For every degree `ℓ`, the element `e_ℓ(J_1, …, J_{n+1})`
of `H_{n+1}(q)` commutes with everything, and on the seminormal representation of shape `μ`,
`|μ| = n + 1`, it is the scalar `e_ℓ({q^{2 c(x)} : x ∈ μ})`. -/
theorem jm_esymm_central_and_spectrum (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n d : ℕ) :
    (∀ x : Hecke R q qi n,
      heckeJMElemSymm R q qi n d * x = x * heckeJMElemSymm R q qi n d) ∧
    ∀ {μ : YoungDiagram} (hN : μ.cells.card = n + 1),
      seminormalRepOf q qi hqi hq2 n hN (heckeJMElemSymm R q qi n d)
        = (contentMultiset q μ).esymm d • 1 := by
  refine ⟨heckeJM_elemSymm_central R hqi n d, fun {μ} hN => ?_⟩
  set ρ := seminormalRepOf q qi hqi hq2 n hN with hρ
  have hJ : ∀ k < n + 1, ∀ S T : StandardYoungTableau μ, ρ (heckeJM R q qi n k) S T
      = if S = T then GenericParameter.rzpow q (2 * cellContent (cellOf T (k + 1))) else 0 := by
    intro k hk S T
    rw [heckeJM_eq_qJM, hρ, seminormalRepOf_qJM q qi hqi hq2 n hN k (by omega)]
    by_cases h : S = T
    · subst h; rw [jmDiagValR_diag, if_pos rfl]
    · rw [jmDiagValR_of_ne q _ h, if_neg h]
  funext S T
  have key := elemSymmPrefix_diag (fun x => (ρ x : StandardYoungTableau μ → _ → R))
    (fun i j => by simp only [map_one]; rfl) (fun i j => by simp only [map_zero]; rfl)
    (fun x y i j => by simp only [map_add]; rfl) (fun x y i j => by simp only [map_mul]; rfl)
    (heckeJM R q qi n) (fun k T => GenericParameter.rzpow q (2 * cellContent (cellOf T (k + 1))))
    (n + 1) d hJ S T
  have hmap := map_cellOf_range T hN fun c => GenericParameter.rzpow q (2 * cellContent c)
  rw [elemSymmPrefix_eq_esymm, hmap] at key
  refine key.trans ?_
  show _ = (contentMultiset q μ).esymm d • (if S = T then (1 : R) else 0)
  rw [smul_eq_mul, mul_ite, mul_one, mul_zero]
  rfl

/-- **The whole statement of `prop:jucys-murphy-central-elements-qou`**: the elements `J_1, …, J_n`
commute with each other, their elementary symmetric polynomials are central, and on the block of
shape `μ` these are the scalars `e_ℓ({q^{2 c(x)} : x ∈ μ})`. -/
theorem jm_commute_central_spectrum (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) :
    (∀ j k : Fin (n + 1),
      heckeJMFin R q qi n j * heckeJMFin R q qi n k
        = heckeJMFin R q qi n k * heckeJMFin R q qi n j) ∧
    ∀ d : ℕ, (∀ x : Hecke R q qi n,
        heckeJMElemSymm R q qi n d * x = x * heckeJMElemSymm R q qi n d) ∧
      ∀ {μ : YoungDiagram} (hN : μ.cells.card = n + 1),
        seminormalRepOf q qi hqi hq2 n hN (heckeJMElemSymm R q qi n d)
          = (contentMultiset q μ).esymm d • 1 :=
  ⟨fun j k => heckeJM_comm R q qi n j k, jm_esymm_central_and_spectrum q qi hqi hq2 n⟩

end QOU.SchurWeyl.JucysMurphySpectrum
