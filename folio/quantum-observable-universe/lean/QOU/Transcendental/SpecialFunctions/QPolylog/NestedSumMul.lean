import QOU.Transcendental.SpecialFunctions.QPolylog.TendstoTrunc

/-!
# A product of nested sums is a finite sum of nested sums

The limit of the quasi-shuffle identity `trunc_mul_trunc`.

Archimedean step: T3 exists_nestedSum_mul
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QPolylog

open Finset Filter Topology MathlibExt.NestedSum

variable {A : Type*} [NormedCommRing A] [NormOneClass A] [CompleteSpace A]

/-- For functions from a set `F` of absolutely summable functions closed under products, the product
of two nested sums is a finite sum of nested sums with functions from `F`. -/
theorem exists_nestedSum_mul {F : Set (ℕ → A)} (hF : ∀ f ∈ F, ∀ g ∈ F, f * g ∈ F)
    (hs : ∀ f ∈ F, Summable fun k => ‖f k‖) {m n : ℕ} (f : Fin m → ℕ → A) (g : Fin n → ℕ → A)
    (hf : ∀ i, f i ∈ F) (hg : ∀ i, g i ∈ F) :
    nestedSum f * nestedSum g ∈ AddSubmonoid.closure
      {a : A | ∃ (p : ℕ) (h : Fin p → ℕ → A), (∀ i, h i ∈ F) ∧ nestedSum h = a} := by
  have hlist : ∀ l : List (ℕ → A), (∀ f ∈ l, f ∈ F) → ∃ a ∈ {a : A | ∃ (p : ℕ) (h : Fin p → ℕ → A),
      (∀ i, h i ∈ F) ∧ nestedSum h = a}, Tendsto (trunc l) atTop (𝓝 a) := fun l hl => by
    have hh : ∀ i : Fin l.length, l.get i.rev ∈ F := fun i => hl _ (List.get_mem _ _)
    refine ⟨_, ⟨l.length, fun i => l.get i.rev, hh, rfl⟩, ?_⟩
    have := tendsto_trunc (fun i => l.get i.rev) fun i => hs _ (hh i)
    simpa only [Fin.rev_rev, List.ofFn_get] using this
  have hsum : ∀ L : List (List (ℕ → A)), (∀ l ∈ L, ∀ f ∈ l, f ∈ F) →
      ∃ a ∈ AddSubmonoid.closure {a : A | ∃ (p : ℕ) (h : Fin p → ℕ → A),
        (∀ i, h i ∈ F) ∧ nestedSum h = a},
        Tendsto (fun N => (L.map fun l => trunc l N).sum) atTop (𝓝 a) := fun L => by
    induction L with
    | nil => exact fun _ => ⟨0, zero_mem _, by simp⟩
    | cons l L ih =>
      intro h
      obtain ⟨a, ha, ha'⟩ := hlist l (h l (by simp))
      obtain ⟨b, hb, hb'⟩ := ih fun l hl => h l (by simp [hl])
      exact ⟨a + b, add_mem (AddSubmonoid.subset_closure ha) hb, by simpa using ha'.add hb'⟩
  obtain ⟨a, ha, h1⟩ := hsum _ (mem_of_mem_stuffle hF (List.ofFn fun i => f i.rev)
    (List.ofFn fun i => g i.rev) (by simp [List.mem_ofFn, hf]) (by simp [List.mem_ofFn, hg]))
  have h2 := (tendsto_trunc f fun i => hs _ (hf i)).mul (tendsto_trunc g fun i => hs _ (hg i))
  simp only [trunc_mul_trunc] at h2
  rwa [tendsto_nhds_unique h2 h1]

end QOU.SpecialFunctions.QPolylog
