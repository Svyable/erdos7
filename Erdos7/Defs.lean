/-!
# Definitions for Erdős Problem #7

This file contains the basic definitions for covering systems and related concepts.
-/

import Mathlib.Data.Nat.Basic
import Mathlib.Data.Finset.Basic

/-- A covering system is a finite collection of arithmetic progressions that cover ℤ. -/
def CoveringSystem (m : ℕ) := Finset (Fin m)

/-- An incongruent covering system has no modulus dividing another. -/
def IsIncongruent (S : Finset ℕ) : Prop :=
  ∀ m n ∈ S, m ≠ n → ¬(m ∣ n ∨ n ∣ m)

/-- A covering system with all odd moduli. -/
def OddCoveringSystem := { S : Finset ℕ // ∀ m ∈ S, Odd m ∧ IsIncongruent S }