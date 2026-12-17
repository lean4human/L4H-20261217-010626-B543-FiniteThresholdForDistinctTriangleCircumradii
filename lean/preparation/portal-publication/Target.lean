import Mathlib

def erdos827_on_circle_of_radius
    (points : Finset (EuclideanSpace ℝ (Fin 2))) (radius : ℝ) : Prop :=
  ∃ center : EuclideanSpace ℝ (Fin 2), ∀ p ∈ points, dist p center = radius

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k →
    ∃ n : ℕ, ∀ X : Finset (EuclideanSpace ℝ (Fin 2)), X.card = n →
      (∀ T ⊆ X, T.card = 3 → ¬ Collinear ℝ (T : Set (EuclideanSpace ℝ (Fin 2)))) →
      (∀ Q ⊆ X, Q.card = 4 → ∀ r : ℝ, ¬ erdos827_on_circle_of_radius Q r) →
      ∃ Y ⊆ X, Y.card = k ∧
        ∀ T ⊆ Y, ∀ U ⊆ Y, T.card = 3 → U.card = 3 → T ≠ U →
          ∀ r : ℝ, erdos827_on_circle_of_radius T r → ¬ erdos827_on_circle_of_radius U r
