import Mathlib

abbrev GarciaMarcoToeplitzThree.Mat3 := Matrix (Fin 3) (Fin 3) ℂ

/-- Equation (1) of arXiv:2506.16432v1 for complex matrices of size three. -/
def GarciaMarcoToeplitzThree.isOrdinaryToeplitz (T : GarciaMarcoToeplitzThree.Mat3) : Prop :=
  ∀ (i j : Fin 3) (hi : i.val + 1 < 3) (hj : j.val + 1 < 3),
    T i j = T ⟨i.val + 1, hi⟩ ⟨j.val + 1, hj⟩

/-- The factors are ordered by their indices and the length is positive. -/
def GarciaMarcoToeplitzThree.hasToeplitzDecomposition
    (A : GarciaMarcoToeplitzThree.Mat3) (k : ℕ) : Prop :=
  0 < k ∧ ∃ F : Fin k → GarciaMarcoToeplitzThree.Mat3,
    (∀ i, GarciaMarcoToeplitzThree.isOrdinaryToeplitz (F i)) ∧ A = (List.ofFn F).prod

/-- Conjecture 5.3 for size three. The uniform bound is attained. -/
def wishpool_target_prop : Prop :=
  (∀ A : GarciaMarcoToeplitzThree.Mat3,
    ∃ k : ℕ, k ≤ 3 ∧ GarciaMarcoToeplitzThree.hasToeplitzDecomposition A k) ∧
  (∃ A : GarciaMarcoToeplitzThree.Mat3,
    ∀ k : ℕ, GarciaMarcoToeplitzThree.hasToeplitzDecomposition A k → 3 ≤ k)
