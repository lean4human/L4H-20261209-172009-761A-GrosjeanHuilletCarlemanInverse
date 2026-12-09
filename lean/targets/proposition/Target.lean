import Mathlib

open scoped BigOperators Matrix

/-- Principal truncation of the coefficient matrix of the powers of the source series. -/
noncomputable def GrosjeanHuilletCarlemanInverse.carleman (α : ℕ → ℝ) (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => PowerSeries.coeff (j.val + 1) ((PowerSeries.mk α) ^ (i.val + 1))

/-- The source's normalized upper triangular Jordan chain, with indices shifted by one. -/
def GrosjeanHuilletCarlemanInverse.IsJordanChain (α : ℕ → ℝ) (n : ℕ) (w : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  (∀ j, (GrosjeanHuilletCarlemanInverse.carleman α n - 1) *ᵥ (fun i => w i j) =
    if h : j.val = 0 then 0 else fun i => w i ⟨j.val - 1, by omega⟩) ∧
  (∀ i j, i.val = 0 → w i j = if j.val = 0 then 1 else 0) ∧
  (∀ i j, j < i → w i j = 0)

/-- Increasing-path sum: append the final edge to each shorter path from index zero.
The zero-edge path has weight one exactly at index zero. -/
noncomputable def GrosjeanHuilletCarlemanInverse.sigma (α : ℕ → ℝ) (n : ℕ) : ℕ → Fin n → ℝ
  | 0, j => if j.val = 0 then 1 else 0
  | m + 1, j => ∑ i : Fin n,
      if i < j then GrosjeanHuilletCarlemanInverse.sigma α n m i * GrosjeanHuilletCarlemanInverse.carleman α n i j else 0

/-- Every critical principal truncation has a normalized Jordan chain, and every such
chain has inverse entries given by the source's increasing-path sum. -/
def wishpool_target_prop : Prop :=
  ∀ α : ℕ → ℝ, α 0 = 0 → α 1 = 1 → α 2 ≠ 0 →
    ∀ n : ℕ, 0 < n →
      (∃ w, GrosjeanHuilletCarlemanInverse.IsJordanChain α n w) ∧
      ∀ w, GrosjeanHuilletCarlemanInverse.IsJordanChain α n w →
        IsUnit w.det ∧ ∀ k j : Fin n, k ≤ j → w⁻¹ k j = GrosjeanHuilletCarlemanInverse.sigma α n k.val j
