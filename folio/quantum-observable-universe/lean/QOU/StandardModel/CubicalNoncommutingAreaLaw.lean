import MathlibExt.NoncommutingAreaBound
import QOU.StandardModel.CubicalNeighbourhoods

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Area law on the cubic lattice for link observables that do not commute

The cells are the plaquettes of a finite part `Λ` of the lattice `(ℤ × ℤ) × T` with transverse
directions `D`, and the sites are the links. A plaquette shares a link with at most `4 (2 #D + 1)`
others (`card_nbrs_le`), and at most `(2 #D + 2) · 2 (Rt + Rx)` plaquettes touch a rectangular loop
(`card_touching_sides_le`).

`noncommuting_area_law_dim_four`: in four dimensions, if each weight is `1 + r` with `r` of size
at most `ρ / 109`, `0 ≤ ρ ≤ 1`, then

`|I (∏ (1 + r) · W)| ≤ D · (21/20) ^ (12 (Rt + Rx)) · ρ ^ (Rt Rx) · |I (∏ (1 + r))|`

for every finite `Λ` and every order of the factors. The observables on a common link need not
commute, and no positivity is assumed. This is a strong-coupling statement.
-/

namespace QOU.StandardModel.CubicalNoncommutingAreaLaw

open Finset
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open PeelingAreaBound PeelingAreaBound.LocalModel

variable {T D : Type*} [AddCommGroup T] [DecidableEq T] [Fintype D] [LinearOrder D]

/-- The links of a plaquette of `Λ`. -/
def site (ε : D → T) (Λ : Finset (Cell T D)) (q : cells Λ) : Finset (Edge T D) :=
  letters (pword ε q.1)

/-- A plaquette of `Λ` as a cell of the lattice. -/
theorem cell_mem (Λ : Finset (Cell T D)) (q : cells Λ) : IsOrdered q.1 := by
  obtain ⟨c, -, hc⟩ := mem_map.1 q.2
  exact hc ▸ c.2

/-- The plaquettes of `Λ` that contain the link `e`. -/
def at_ (ε : D → T) (Λ : Finset (Cell T D)) (e : Edge T D) : Finset (cells Λ) :=
  univ.filter fun q => e ∈ site ε Λ q

theorem card_at_le (ε : D → T) (Λ : Finset (Cell T D)) (e : Edge T D) :
    (at_ ε Λ e).card ≤ 2 * Fintype.card D + 2 := by
  refine le_trans ?_ (card_around_le ε e)
  refine card_le_card_of_injOn (fun q => (⟨q.1, cell_mem Λ q⟩ : Cell T D)) (fun q hq => ?_)
    fun q _ q' _ h => Subtype.ext (congrArg (fun c : Cell T D => c.1) h)
  exact mem_around ε e _ (mem_filter.1 hq).2

theorem touching_subset (ε : D → T) (Λ : Finset (Cell T D)) (Y : Finset (Edge T D)) :
    touching (site ε Λ) Y ⊆ Y.biUnion (at_ ε Λ) := by
  intro q hq
  obtain ⟨e, he, heY⟩ := not_disjoint_iff.1 (mem_filter.1 hq).2
  exact mem_biUnion.2 ⟨e, heY, mem_filter.2 ⟨mem_univ _, he⟩⟩

/-- A plaquette shares a link with at most `4 (2 #D + 1)` others. -/
theorem card_nbrs_le (ε : D → T) (Λ : Finset (Cell T D)) (q : cells Λ) :
    (nbrs (site ε Λ) q).card ≤ 4 * (2 * Fintype.card D + 1) := by
  have h1 : nbrs (site ε Λ) q ⊆ (site ε Λ q).biUnion fun e => (at_ ε Λ e).erase q := by
    intro q' hq'
    obtain ⟨hne, hq'⟩ := mem_erase.1 hq'
    obtain ⟨e, he, h⟩ := mem_biUnion.1 (touching_subset ε Λ _ hq')
    exact mem_biUnion.2 ⟨e, he, mem_erase.2 ⟨hne, h⟩⟩
  refine (card_le_card h1).trans ((card_biUnion_le_card_mul _ _ (2 * Fintype.card D + 1)
    fun e he => ?_).trans (Nat.mul_le_mul_right _ (card_links_le ε ⟨q.1, cell_mem Λ q⟩)))
  have hmem : q ∈ at_ ε Λ e := mem_filter.2 ⟨mem_univ _, he⟩
  rw [card_erase_of_mem hmem]
  have := card_at_le ε Λ e
  omega

theorem card_touching_sides_le (ε : D → T) (Λ : Finset (Cell T D)) (Rt Rx : ℕ) :
    (touching (site ε Λ) (sides T D Rt Rx)).card ≤
      2 * (Rt + Rx) * (2 * Fintype.card D + 2) :=
  (card_le_card (touching_subset ε Λ _)).trans
    ((card_biUnion_le_card_mul _ _ _ fun e _ => card_at_le ε Λ e).trans
      (Nat.mul_le_mul_right _ (card_sides_le Rt Rx)))

variable {R K 𝒜 : Type*} [Ring 𝒜] [CommRing R] [CommRing K] [LinearOrder K]
  [IsStrictOrderedRing K] {p : ℕ} [Fact p.Prime]

/-- **Area law without commutativity or positivity**, in any dimension. -/
theorem noncommuting_area_law {v : AbsoluteValue R K} (ε : D → T) (Λ : Finset (Cell T D))
    (Rt Rx : ℕ) {I : 𝒜 →+ R} {r : cells Λ → 𝒜} {W : 𝒜} {x₀ ρ u β B : K}
    (h : Rates (4 * (2 * Fintype.card D + 1)) x₀ u β) (h0 : 0 ≤ ρ) (h1 : ρ ≤ 1)
    (m : LocalModel v (lbd (ZMod p) ε (cells Λ)) (loop (ZMod p) T D Rt Rx) I (site ε Λ)
      (sides T D Rt Rx) r W (ρ * x₀) B)
    {L : List (cells Λ)} (hL : L.Nodup) (hall : ∀ q, q ∈ L) :
    v (I ((L.map fun q => 1 + r q).prod * W)) ≤
      B * β ^ (2 * (Rt + Rx) * (2 * Fintype.card D + 2)) * ρ ^ (Rt * Rx) *
        v (I (L.map fun q => 1 + r q).prod) := by
  have hB : 0 ≤ B := (m.N_nonneg W).trans m.W_le
  refine (noncommuting_area_bound h h0 h1 m (card_nbrs_le ε Λ)
    (fun n hn => area_le ε (cells Λ) hn) hL hall).trans ?_
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ h.one_le_β (card_touching_sides_le ε Λ Rt Rx)) hB) (pow_nonneg h0 _))
    (v.nonneg _)

/-- The numbers in four dimensions: `β = 21/20`, `u = 1/41`, `x₀ = 1/109`. -/
theorem rates_dim_four {x₀ u β : K} (hx : 109 * x₀ = 1) (hu : 41 * u = 1) (hβ : 20 * β = 21) :
    Rates 20 x₀ u β where
  x_nonneg := by linarith
  u_lt_one := by linarith
  one_le_β := by linarith
  pay := by
    have h20 : (0 : K) < 20 ^ 20 * (109 * 41) := by norm_num
    refine le_of_mul_le_mul_left ?_ h20
    calc (20 : K) ^ 20 * (109 * 41) * (x₀ * β ^ 20) = 41 * (20 * β) ^ 20 * (109 * x₀) := by ring
      _ = 41 * 21 ^ 20 := by rw [hβ, hx, mul_one]
      _ ≤ 20 ^ 20 * 109 := by norm_num
      _ = 20 ^ 20 * 109 * (41 * u) := by rw [hu, mul_one]
      _ = _ := by ring
  close := by
    have : 820 * (β * (1 - u)) = 41 * (20 * β) - 20 * β * (41 * u) := by ring
    rw [hu, hβ] at this
    linarith

/-- **Area law in four dimensions** (`D = Fin 2`), for weights of size at most `ρ / 109` with
`0 ≤ ρ ≤ 1`. Here `β = 21/20`. -/
theorem noncommuting_area_law_dim_four {v : AbsoluteValue R K} (ε : Fin 2 → T)
    (Λ : Finset (Cell T (Fin 2))) (Rt Rx : ℕ) {I : 𝒜 →+ R} {r : cells Λ → 𝒜} {W : 𝒜}
    {x₀ u β ρ B : K} (hx : 109 * x₀ = 1) (hu : 41 * u = 1) (hβ : 20 * β = 21) (h0 : 0 ≤ ρ)
    (h1 : ρ ≤ 1)
    (m : LocalModel v (lbd (ZMod p) ε (cells Λ)) (loop (ZMod p) T (Fin 2) Rt Rx) I (site ε Λ)
      (sides T (Fin 2) Rt Rx) r W (ρ * x₀) B)
    {L : List (cells Λ)} (hL : L.Nodup) (hall : ∀ q, q ∈ L) :
    v (I ((L.map fun q => 1 + r q).prod * W)) ≤
      B * β ^ (12 * (Rt + Rx)) * ρ ^ (Rt * Rx) * v (I (L.map fun q => 1 + r q).prod) := by
  have hr : Rates (4 * (2 * Fintype.card (Fin 2) + 1)) x₀ u β := by
    rw [Fintype.card_fin]; exact rates_dim_four hx hu hβ
  have he : 2 * (Rt + Rx) * (2 * Fintype.card (Fin 2) + 2) = 12 * (Rt + Rx) := by
    rw [Fintype.card_fin]; ring
  have key := noncommuting_area_law ε Λ Rt Rx hr h0 h1 m hL hall
  rwa [he] at key

end QOU.StandardModel.CubicalNoncommutingAreaLaw
