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

/-- A finite collection of residue classes (may or may not cover ℤ). -/
structure ResidueClassCollection where
  classes : List ResidueClass

/-- A covering system is a collection that actually covers all integers. -/
def IsCoveringSystem (S : ResidueClassCollection) : Prop :=
  ∀ n : ℤ, ∃ r ∈ S.classes, n ≡ r.representative mod r.modulus

/-- A covering system structure (guaranteed to cover). -/
structure CoveringSystem where
  collection : ResidueClassCollection
  is_covering : IsCoveringSystem collection

/-- The moduli of a covering system. -/
def CoveringSystem.moduli (S : CoveringSystem) : Finset ℕ :=
  Finset.ofList (S.collection.classes.map (·.modulus))

/-- An incongruent collection has no modulus dividing another. -/
def ResidueClassCollection.IsIncongruent (S : ResidueClassCollection) : Prop :=
  ∀ r₁ r₂ ∈ S.classes, r₁ ≠ r₂ → ¬(r₁.modulus ∣ r₂.modulus ∨ r₂.modulus ∣ r₁.modulus)

/-- A covering system with all odd moduli. -/
structure OddCoveringSystem where
  collection : ResidueClassCollection
  is_covering : IsCoveringSystem collection
  all_odd : ∀ r ∈ collection.classes, Odd r.modulus
  incongruent : collection.IsIncongruent

/-- Get the underlying moduli as a finset for convenience. -/
def OddCoveringSystem.moduliSet (S : OddCoveringSystem) : Finset ℕ :=
  Finset.ofList (S.collection.classes.map (·.modulus))

/-- The LCM of the moduli of an odd covering system. -/
def OddCoveringSystem.lcm_moduli (S : OddCoveringSystem) : ℕ :=
  S.moduliSet.lcm id

/-- Valuation/multiplicity of p in the moduli set. -/
def prime_multiplicity (S : OddCoveringSystem) (p : ℕ) : ℕ :=
  ∑ m in S.moduliSet, padicValNat p m

/-- Coverage probability in the Chinese Remainder Theorem ring. -/
def coverage_probability (S : OddCoveringSystem) : ℝ :=
  ∏ m in S.moduliSet, (1 - 1/(m : ℝ))

/-- An antichain in the divisibility poset. -/
def IsAntichain (A : Finset ℕ) : Prop :=
  ∀ m n ∈ A, m ≠ n → ¬(m ∣ n ∨ n ∣ m)