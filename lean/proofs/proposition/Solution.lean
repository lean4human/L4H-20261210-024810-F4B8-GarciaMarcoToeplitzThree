-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.LinearAlgebra.Matrix.ToeplitzAllRanksThree

theorem wishpool_solution : wishpool_target_prop := by
  classical
  have sharp := ToeplitzAllRanksThree.sharp_factor_count.1
  unfold wishpool_target_prop
  constructor
  · intro A
    refine ⟨ToeplitzAllRanksThree.toeplitzNumber A, ?_, ?_⟩
    · exact sharp.2 ⟨A, rfl⟩
    · change ToeplitzAllRanksThree.HasToeplitzDecomposition A
        (ToeplitzAllRanksThree.toeplitzNumber A)
      unfold ToeplitzAllRanksThree.toeplitzNumber
      exact Nat.find_spec _
  · obtain ⟨A, hA⟩ := sharp.1
    refine ⟨A, ?_⟩
    intro k hk
    change ToeplitzAllRanksThree.HasToeplitzDecomposition A k at hk
    rw [← hA]
    unfold ToeplitzAllRanksThree.toeplitzNumber
    exact Nat.find_min' _ hk
