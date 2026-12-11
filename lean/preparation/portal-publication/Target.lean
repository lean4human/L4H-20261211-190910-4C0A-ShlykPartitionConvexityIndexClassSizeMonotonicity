import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    let isPartition (x : Fin n → Fin (n + 1)) : Prop :=
      Finset.sum Finset.univ (fun s : Fin n => (s.val + 1) * (x s).val) = n
    let hasRepresentation (x : Fin n → Fin (n + 1)) (r : ℕ) : Prop :=
      ∃ (y : Fin r → Fin n → Fin (n + 1)) (weights : Fin r → ℝ),
        Function.Injective y ∧
        (∀ j, y j ≠ x) ∧
        (∀ j, isPartition (y j)) ∧
        (∀ j, 0 < weights j) ∧
        Finset.sum Finset.univ weights = 1 ∧
        (∀ s, ((x s).val : ℝ) =
          Finset.sum Finset.univ (fun j : Fin r => weights j * ((y j s).val : ℝ)))
    let classSize (k : ℕ) : ℕ :=
      Nat.card {x : Fin n → Fin (n + 1) //
        isPartition x ∧
        hasRepresentation x k ∧
        (∀ r : ℕ, hasRepresentation x r → k ≤ r)}
    ∀ k l : ℕ, 2 ≤ k → k < l → classSize l ≤ classSize k
