import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Fin.Tuple.NatAntidiagonal
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs

open MvPolynomial
open scoped BigOperators

noncomputable def HSWEvCharacter.powerSumProd (τ : List ℕ) : MvPolynomial (Fin 3) ℤ :=
  (τ.map (MvPolynomial.psum (Fin 3) ℤ)).prod

noncomputable def HSWEvCharacter.vandermonde3 : MvPolynomial (Fin 3) ℤ :=
  (X 0 - X 1) * (X 0 - X 2) * (X 1 - X 2)

/-- The three-variable Frobenius coefficient for a padded shape and a cycle type. -/
noncomputable def HSWEvCharacter.frobChar (μ : Fin 3 → ℕ) (τ : List ℕ) : ℤ :=
  (HSWEvCharacter.vandermonde3 * HSWEvCharacter.powerSumProd τ).coeff
    (Finsupp.equivFunOnFinite.symm fun i => μ i + (2 - (i : ℕ)))

/-- List the independent replacements, retaining every occurrence of each cycle type. -/
def HSWEvCharacter.evTypes : List ℕ → List (List ℕ)
  | [] => [[]]
  | a :: l =>
    (HSWEvCharacter.evTypes l).map (2 * a :: ·) ++
      (HSWEvCharacter.evTypes l).map (fun τ => a :: a :: τ)

/-- Partitions of m with at most three parts, each even, padded by zeros. -/
def HSWEvCharacter.R3 (m : ℕ) : Finset (Fin 3 → ℕ) :=
  (Finset.Nat.antidiagonalTuple 3 m).filter fun μ =>
    μ 1 ≤ μ 0 ∧ μ 2 ≤ μ 1 ∧ ∀ i, Even (μ i)

/-- Hemmer–Straub–Westrem, arXiv:2509.02796v1, Conjecture 2.3, equation (2.4). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → ∀ lam : Nat.Partition n,
    ((HSWEvCharacter.evTypes lam.parts.toList).map fun τ =>
        ∑ μ ∈ HSWEvCharacter.R3 (2 * n), (-1 : ℤ) ^ τ.length * HSWEvCharacter.frobChar μ τ).sum =
      ((HSWEvCharacter.evTypes lam.parts.toList).map fun τ =>
        HSWEvCharacter.frobChar ![n, n, 0] τ).sum
