/-!
# Definitions for Erdős Problem #7

This file contains the basic definitions for covering systems and related concepts.
-/

import Mathlib.Data.Nat.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Parity
import Mathlib.NumberTheory.Basic

/-- A residue class modulo m with representative a. -/
structure ResidueClass where
  modulus : ℕ
  representative : ℕ
  rep_valid : representative < modulus

/-- A covering system is a finite collection of residue classes that cover ℤ. -/
structure CoveringSystem where
  classes : List ResidueClass
  covers_all : ∀ n : ℤ, ∃ r ∈ classes, n ≡ r.representative mod r.modulus

/-- The moduli of a covering system. -/
def CoveringSystem.moduli (S : CoveringSystem) : Finset ℕ :=
  Finset.ofList (S.classes.map (·.modulus))

/-- An incongruent covering system has no modulus dividing another. -/
def CoveringSystem.IsIncongruent (S : CoveringSystem) : Prop :=
  ∀ r₁ r₂ ∈ S.classes, r₁ ≠ r₂ → ¬(r₁.modulus ∣ r₂.modulus ∨ r₂.modulus ∣ r₁.modulus)

/-- A covering system with all odd moduli. -/
structure OddCoveringSystem extends CoveringSystem where
  all_odd : ∀ r ∈ classes, Odd r.modulus
  incongruent : IsIncongruent toCoveringSystem

/-- Get the underlying moduli as a finset for convenience. -/
def OddCoveringSystem.moduliSet (S : OddCoveringSystem) : Finset ℕ :=
  S.toCoveringSystem.moduli

/-- Valuation/multiplicity of p in the moduli set. -/
def prime_multiplicity (S : OddCoveringSystem) (p : ℕ) : ℕ :=
  ∑ m in S.moduliSet, padicValNat p m

/-- Coverage probability in the Chinese Remainder Theorem ring. -/
def coverage_probability (S : OddCoveringSystem) : ℝ :=
  ∏ m in S.moduliSet, (1 - 1/(m : ℝ))

/-- An antichain in the divisibility poset. -/
def IsAntichain (A : Finset ℕ) : Prop :=
  ∀ m n ∈ A, m ≠ n → ¬(m ∣ n ∨ n ∣ m)