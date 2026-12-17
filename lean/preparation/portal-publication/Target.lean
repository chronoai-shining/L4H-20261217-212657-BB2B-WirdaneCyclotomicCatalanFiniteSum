import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.RingTheory.RootsOfUnity.Complex

open scoped BigOperators

def wirdaneAvoids312 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j l : Fin n, i < j → j < l → ¬ (π j < π l ∧ π l < π i)

instance {n : ℕ} (π : Equiv.Perm (Fin n)) : Decidable (wirdaneAvoids312 π) := by
  unfold wirdaneAvoids312
  infer_instance

def wirdaneCumulative312 (n k : ℕ) : Finset (Equiv.Perm (Fin n)) :=
  Finset.univ.filter fun π =>
    wirdaneAvoids312 π ∧ (∀ i : Fin n, (π i).val + 1 = n → i.val ≤ k)

def wirdaneInversionPairs {n : ℕ} (π : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun ij => ij.1 < ij.2 ∧ π ij.2 < π ij.1

/-- The larger value is given its one-based label. Residue zero represents index μ. -/
def wirdaneInversionResidue {n : ℕ} (π : Equiv.Perm (Fin n)) (μ : ℕ)
    (ij : Fin n × Fin n) : ℕ :=
  ((π ij.1).val + 1) % μ

noncomputable def wirdaneCyclotomicRoot (μ : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (μ : ℂ))

/-- Definitions 6.1 and 6.2 evaluated at the same complex root in each variable. -/
noncomputable def wirdaneCyclotomicEntry (n k μ : ℕ) : ℂ :=
  ∑ π ∈ wirdaneCumulative312 n k,
    ∏ r ∈ Finset.range μ, wirdaneCyclotomicRoot μ ^
      ((wirdaneInversionPairs π).filter fun ij => wirdaneInversionResidue π μ ij = r).card

/-- For a weakly increasing sequence, bounding each entry by `k` bounds its last entry by `k`. -/
noncomputable def wirdaneAdmissibleIndices (n k : ℕ) : Finset (Fin n → Fin n) :=
  Finset.univ.filter fun j =>
    (∀ i : Fin n, j i ≤ i ∧ (j i).val ≤ k) ∧
      (∀ a b : Fin n, a ≤ b → j a ≤ j b)

/-- A finite-sum formula for Section 9, item (3), of arXiv:2605.14682v1. -/
def wishpool_target_prop : Prop :=
  ∀ n k μ : ℕ, 1 ≤ n → k ≤ n → 0 < μ →
    wirdaneCyclotomicEntry n k μ =
      ∑ j ∈ wirdaneAdmissibleIndices n k,
        wirdaneCyclotomicRoot μ ^ (∑ i : Fin n, (i.val - (j i).val))
