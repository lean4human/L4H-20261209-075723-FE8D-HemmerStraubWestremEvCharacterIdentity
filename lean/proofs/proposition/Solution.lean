-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Partitions.HemmerStraubWestrem

open D5.S3.Combinatorics.Partitions.HemmerStraubWestrem

private theorem evTypes_eq_upstream (parts : List ℕ) :
    HSWEvCharacter.evTypes parts = evTypes parts := by
  induction parts with
  | nil => rfl
  | cons a parts ih =>
      simp only [HSWEvCharacter.evTypes, evTypes, ih]

private theorem r3_eq_upstream (m : ℕ) :
    HSWEvCharacter.R3 m = R3 m := by
  apply Finset.ext
  intro μ
  simp only [HSWEvCharacter.R3, R3, Finset.mem_filter]

private theorem frobChar_eq_upstream (μ : Fin 3 → ℕ) (τ : List ℕ) :
    HSWEvCharacter.frobChar μ τ = frobChar μ τ := by
  simp only [HSWEvCharacter.frobChar, frobChar, HSWEvCharacter.vandermonde3, vandermonde3,
    HSWEvCharacter.powerSumProd, powerSumProd]

theorem wishpool_solution : wishpool_target_prop := by
  have upstream := result
  unfold claim at upstream
  unfold wishpool_target_prop
  simpa only [evTypes_eq_upstream, r3_eq_upstream, frobChar_eq_upstream] using upstream
